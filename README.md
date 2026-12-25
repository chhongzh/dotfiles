# dotfiles

个人配置备份，目前包含 VS Code 和 JetBrains 全家桶。macOS 和 Windows 通用。

## 目录

```
vscode/
  settings.json        编辑器设置：布局、主题、字体、光标、各语言格式化器等
  extensions.txt       已安装扩展清单（code --list-extensions）
jetbrains/
  colors/              自定义编辑器配色方案（.icls）
  codestyles/          代码风格（Default.xml）
  options/             字体、UI、编辑器行为等设置
install.sh             macOS / Linux 安装脚本
install.ps1            Windows 安装脚本
```

## 安装

**macOS**

```bash
git clone https://github.com/chhongzh/dotfiles.git ~/Projects/dotfiles
cd ~/Projects/dotfiles && ./install.sh
```

**Windows**

```powershell
git clone https://github.com/chhongzh/dotfiles.git "$HOME\Projects\dotfiles"
cd "$HOME\Projects\dotfiles"
.\install.ps1
```

两个脚本做同样的事：

- 把 `vscode/settings.json` 复制到 VS Code 用户配置目录（macOS: `~/Library/Application Support/Code/User/`，Windows: `%APPDATA%\Code\User\`）
- 按 `vscode/extensions.txt` 逐个安装扩展
- 把 `jetbrains/` 下的文件复制到本机每个已存在的 JetBrains IDE 配置目录（`options/` 目录存在才复制）

覆盖已有文件前会把原文件备份成 `*.bak`。**安装 JetBrains 部分前先退出 IDE**，否则 IDE 退出时会把内存里的设置写回去，覆盖掉刚复制的文件。

## 说明

- 配置里不包含任何密钥。原来 `wakatime.apiKey` 已删除。
- 以下两个设置因机器而异，没有放进仓库，需要时在对应机器的 VS Code 里自己设置：
  - `dart.flutterSdkPath`（Flutter SDK 路径）
  - `githubLocalActions.dockerDesktopPath`（Docker Desktop 路径）
- JetBrains 的配色方案 `One Dark Vivid` / `Islands Dark` 和 UI 主题 `laf.xml` 依赖插件 **One Dark Theme**（`com.markskelton.one-dark-theme`），换机器后先在 IDE 里装这个插件，否则会回退到默认主题。
- JetBrains 只同步了配色、代码风格、字体、编辑器行为这几类；项目路径、SSH 主机、数据库连接、授权文件等一概没有放进来。
