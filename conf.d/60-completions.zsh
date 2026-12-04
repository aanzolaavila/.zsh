# Completions for tools that generate their own (cached by evalcache)

(( $+commands[ngrok] )) && _evalcache ngrok completion
# (( $+commands[pip] )) && _evalcache pip completion --zsh
(( $+commands[jj] )) && _evalcache jj util completion zsh

if (( $+commands[pipx] )); then
  if (( ! $+commands[register-python-argcomplete] )); then
    pipx install argcomplete
  fi
  _evalcache register-python-argcomplete pipx
fi
