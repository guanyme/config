# https://docs.brew.sh/Manpage#shellenv-shell-
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv zsh)"
fi
# macOS path_helper may reorder login paths.
path=("$HOME/.local/share/mise/shims" "$HOME/.local/bin" "$BUN_INSTALL/bin" "$MAVEN_HOME/bin" $path)
