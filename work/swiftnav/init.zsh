function _zsh_load_swiftnav(){
  # Go config
  export GOPRIVATE="github.com/swift-nav"

  path=("$HOME/.zsh/work/swiftnav/scripts" "$HOME/.tgenv/bin" $path)

  export WALLPAPER_DIR="$HOME/.config/variety/Downloaded"

  # Secrets
  load_secret GITHUB_AUTH "$SECRETS_DIR/swift-nav/github-auth"
}

_zsh_load_swiftnav
