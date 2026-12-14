# 非交互式 zsh 也需要 mise shims。https://zsh.sourceforge.io/Doc/Release/Files.html
typeset -U path PATH
[[ -r "$HOME/.cargo/env" ]] && source "$HOME/.cargo/env"
if [[ ! -o interactive && -r "$HOME/.config/vite-plus/env" ]]; then
  source "$HOME/.config/vite-plus/env"
fi

export MAVEN_HOME="/usr/local/maven"
export BUN_INSTALL="$HOME/.bun"
# https://mise.jdx.dev/dev-tools/shims.html
path=(
  "$HOME/.local/share/mise/shims" "$HOME/.local/bin"
  "$BUN_INSTALL/bin" "$MAVEN_HOME/bin"
  /opt/homebrew/bin /opt/homebrew/sbin /usr/local/bin
  $path "$HOME/.docker/bin"
)
if (( $+commands[grok-build] )); then
  export EDITOR='grok-build --wait'
fi
