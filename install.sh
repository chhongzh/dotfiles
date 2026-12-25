#!/usr/bin/env bash
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

backup() {
  if [ -e "$1" ]; then cp "$1" "$1.bak"; fi
}

# --- VS Code ---
if [ "$(uname -s)" = "Darwin" ]; then
  VSCODE_USER="$HOME/Library/Application Support/Code/User"
  JB_ROOT="$HOME/Library/Application Support/JetBrains"
else
  VSCODE_USER="$HOME/.config/Code/User"
  JB_ROOT="$HOME/.config/JetBrains"
fi

mkdir -p "$VSCODE_USER"
backup "$VSCODE_USER/settings.json"
cp "$REPO/vscode/settings.json" "$VSCODE_USER/settings.json"

if command -v code >/dev/null 2>&1; then
  while IFS= read -r ext; do
    if [ -n "$ext" ]; then code --install-extension "$ext" --force >/dev/null; fi
  done < "$REPO/vscode/extensions.txt"
else
  echo "code CLI not found, skipping extension install"
fi

# --- JetBrains ---
for dir in "$JB_ROOT"/*/; do
  [ -d "$dir/options" ] || continue
  echo "JetBrains: $dir"
  mkdir -p "$dir/colors" "$dir/codestyles"
  cp "$REPO/jetbrains/colors/"*.icls "$dir/colors/"
  backup "$dir/codestyles/Default.xml"
  cp "$REPO/jetbrains/codestyles/Default.xml" "$dir/codestyles/Default.xml"
  for f in "$REPO/jetbrains/options/"*.xml; do
    target="$dir/options/$(basename "$f")"
    backup "$target"
    cp "$f" "$target"
  done
done
