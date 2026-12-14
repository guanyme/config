# config

⚙︎ Guany 的 macOS 和 Windows Shell、Git 与开发工具配置

[English](README.md)

## 安装

先备份已有文件，再合并需要保留的设置。

### Shell

在 macOS 上，将 [.zshenv](.zshenv)、[.zprofile](.zprofile) 和 [.zshrc](.zshrc) 复制到用户主目录。使用 Bash 时，改用 [.profile](.profile) 和 [.bashrc](.bashrc)。

在 Windows 或 macOS 上使用 PowerShell 7 时，请参照 [PowerShell 配置说明](https://github.com/guanyme/powershell-profile)。

### Git 和 1Password

共享配置默认给提交和标签签名。首次提交前，请先配置签名密钥。

1. 启用 [1Password SSH 代理](https://www.1password.dev/ssh/get-started)。
2. 将对应系统的模板复制到 `~/.gitconfig.local`。如果文件已存在，请合并设置。
   - [macOS](.gitconfig.local.macos.example) 使用 1Password 套接字。在 `~/.ssh/config` 中保留 `IdentityAgent`。
   - [Windows](.gitconfig.local.windows.example) 使用命名管道。安装 Windows OpenSSH，确认 `core.sshCommand` 指向它的客户端。
3. 将 [1Password 签名配置片段](https://www.1password.dev/ssh/git-commit-signing) 中的 `user.signingkey` 和 `gpg.ssh.program` 复制到本地文件。取消对应配置段的注释。私钥留在 1Password 中。
4. 核对 [.gitconfig](.gitconfig) 中的姓名和邮箱。将文件复制到 `~/.gitconfig`。Git 会在最后加载本机设置。

## 使用说明

### 检查 Git 签名

在 Zsh 或 PowerShell 中执行以下命令。两个值都应来自 `~/.gitconfig.local`。

```sh
git config --global --includes --show-origin --get user.signingkey
git config --global --includes --show-origin --get gpg.ssh.program
```

在 Windows 上执行 `git config --global --includes --get core.sshCommand`，应返回 `C:/Windows/System32/OpenSSH/ssh.exe`。macOS 使用默认客户端时无需设置此项。

下次提交后执行 `git log -1 --pretty=raw`。看到 `BEGIN SSH SIGNATURE` 表示提交带有签名。这一步无法验证签名者身份。

### 检查 Shell

打开新终端。如果没有安装 Oh My Zsh，Zsh 会跳过加载。如果找不到 `grok-build`，Zsh 会保留原有编辑器设置。执行 `git var GIT_EDITOR` 查看 Git 实际使用的编辑器。

## 使用许可

[MIT](LICENSE) © Guany
