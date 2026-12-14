# config

⚙︎ Guany's shell, Git, and development tool settings for macOS and Windows

[简体中文](README.zh.md)

## Install

Back up your existing files. Merge any settings you want to keep.

### Shell

On macOS, copy [.zshenv](.zshenv), [.zprofile](.zprofile), and [.zshrc](.zshrc) to your home directory. For Bash, use [.profile](.profile) and [.bashrc](.bashrc).

For PowerShell 7 on Windows or macOS, follow the [PowerShell profile instructions](https://github.com/guanyme/powershell-profile).

### Git and 1Password

The shared configuration signs commits and tags by default. Set up your signing key before you commit.

1. Enable the [1Password SSH agent](https://www.1password.dev/ssh/get-started).
2. Copy the template for your platform to `~/.gitconfig.local`. If the file exists, merge the settings.
   - [macOS](.gitconfig.local.macos.example) uses the 1Password socket. Keep `IdentityAgent` in `~/.ssh/config`.
   - [Windows](.gitconfig.local.windows.example) uses a named pipe. Install Windows OpenSSH and check that `core.sshCommand` points to its client.
3. Copy `user.signingkey` and `gpg.ssh.program` from the [1Password signing snippet](https://www.1password.dev/ssh/git-commit-signing) into the local file. Uncomment the relevant sections. Keep the private key in 1Password.
4. Check the name and email in [.gitconfig](.gitconfig). Copy the file to `~/.gitconfig`. Git loads your local settings last.

## Usage

### Check Git signing

Run these commands in Zsh or PowerShell. Both values should come from `~/.gitconfig.local`.

```sh
git config --global --includes --show-origin --get user.signingkey
git config --global --includes --show-origin --get gpg.ssh.program
```

On Windows, run `git config --global --includes --get core.sshCommand`. Expect `C:/Windows/System32/OpenSSH/ssh.exe`. On macOS, the default client needs no override.

After your next commit, run `git log -1 --pretty=raw`. The marker `BEGIN SSH SIGNATURE` confirms the presence of a signature. It does not verify the signer.

### Check the shell

Open a new terminal. Zsh skips Oh My Zsh if it is missing. If `grok-build` is unavailable, Zsh keeps your existing editor. Run `git var GIT_EDITOR` to see which editor Git uses.

## License

[MIT](LICENSE) © Guany
