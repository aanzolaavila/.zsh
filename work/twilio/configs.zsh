# GO
export GOPRIVATE="code.hq.twilio.com"

export SUMO_HOME=/usr/local/opt/sumo/share/sumo

# jEnv
function _zsh_load_jenv() {
  path=("$HOME/.jenv/bin" $path)
  _evalcache jenv init -
}

_zsh_load_jenv
