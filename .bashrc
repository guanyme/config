for dir in "$HOME/.local/bin" "$HOME/.local/share/mise/shims"; do
  case ":$PATH:" in
    *":$dir:"*) ;;
    *) PATH="$dir:$PATH" ;;
  esac
done
unset dir
export PATH
if command -v grok-build >/dev/null 2>&1; then
  export EDITOR='grok-build --wait'
fi
