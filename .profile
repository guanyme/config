[ -r "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
[ -r "$HOME/.config/vite-plus/env" ] && . "$HOME/.config/vite-plus/env"
case ":$PATH:" in
  *":$HOME/.docker/bin:"*) ;;
  *) PATH="$PATH:$HOME/.docker/bin" ;;
esac
[ -r "$HOME/.bashrc" ] && . "$HOME/.bashrc"
