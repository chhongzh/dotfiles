$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $MyInvocation.MyCommand.Path

function Backup-File($path) {
  if (Test-Path $path) { Copy-Item $path "$path.bak" -Force }
}

# --- VS Code ---
$vscodeUser = Join-Path $env:APPDATA 'Code\User'
New-Item -ItemType Directory -Force -Path $vscodeUser | Out-Null
$target = Join-Path $vscodeUser 'settings.json'
Backup-File $target
Copy-Item (Join-Path $repo 'vscode\settings.json') $target -Force

if (Get-Command code -ErrorAction SilentlyContinue) {
  Get-Content (Join-Path $repo 'vscode\extensions.txt') | Where-Object { $_.Trim() } | ForEach-Object {
    code --install-extension $_.Trim() --force | Out-Null
  }
} else {
  Write-Host 'code CLI not found: in VS Code run "Shell Command: Install ''code'' command in PATH", then rerun.'
}

# --- JetBrains ---
$jbRoot = Join-Path $env:APPDATA 'JetBrains'
if (Test-Path $jbRoot) {
  Get-ChildItem $jbRoot -Directory | Where-Object { Test-Path (Join-Path $_.FullName 'options') } | ForEach-Object {
    $dir = $_.FullName
    Write-Host "JetBrains: $dir"
    New-Item -ItemType Directory -Force -Path (Join-Path $dir 'colors'), (Join-Path $dir 'codestyles') | Out-Null
    Copy-Item (Join-Path $repo 'jetbrains\colors\*.icls') (Join-Path $dir 'colors') -Force
    $cs = Join-Path $dir 'codestyles\Default.xml'
    Backup-File $cs
    Copy-Item (Join-Path $repo 'jetbrains\codestyles\Default.xml') $cs -Force
    Get-ChildItem (Join-Path $repo 'jetbrains\options\*.xml') | ForEach-Object {
      $dst = Join-Path $dir ('options\' + $_.Name)
      Backup-File $dst
      Copy-Item $_.FullName $dst -Force
    }
  }
}
