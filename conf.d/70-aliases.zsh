# Aliases and small interactive helpers

# Notifications
case $OSTYPE in
linux*) {
  alias notify='notify-send -u low'
  alias notify-sound='echo -e "\a"; notify-send -u critical'
} ;;
darwin*) {
  alias notify='terminal-notifier -title "Terminal" -message'
  alias notify-sound='tput bel; terminal-notifier -title "Terminal" -message'
} ;;
esac

(( $+commands[bat] )) && {
  alias cat="bat"
  alias cata="bat -A"
}

(( $+commands[terragrunt] )) && {
  alias tg="terragrunt"
}

(( $+commands[terraform] )) && {
  alias tfins='terraform state show $(terraform state list | fzf) | bat'
}

(( $+commands[gh] )) && {
  alias ghforreview='gh pr list --json "isDraft,url" --jq ".[] | select(.isDraft == false) | .url"'
  alias ghallforreview='gh search prs --owner "treble-ai" --assignee "aanzolaavila" --state "open" --draft=false --json "url" --jq ".[] | .url"'
  alias ghpending='gh search prs --owner "treble-ai" --assignee "aanzolaavila" --state "open" --draft'
  alias ghalltomain='gh pr list --json number --assignee aanzolaavila | jq -r ".[].number" | xargs -I {} gh pr edit {} --base main'
  alias ghalltomaster='gh pr list --json number --assignee aanzolaavila | jq -r ".[].number" | xargs -I {} gh pr edit {} --base master'
  alias ghls='gh pr list --author @me'
  alias ghlsa='gh pr list'
}

(( $+commands[nvim] )) && {
  alias v="nvim"
}

alias cl="clear"
alias la="ls -al"

(( $+commands[lazygit] )) && {
  alias lg="lazygit"
}

(( $+commands[todo.sh] )) && {
  alias t="todo.sh"
}

alias prettycsv="column -t -s, | less -S -N"
alias openports="sudo lsof -i -P -n | grep LISTEN"
alias prettycert="{ openssl crl2pkcs7 -nocrl -certfile /dev/stdin | openssl pkcs7 -print_certs -text -noout }"

# From Oh My Zsh: https://github.com/ohmyzsh/ohmyzsh/blob/e86c6f5e7fc9f024a427e2870ab70644b5454725/lib/directories.zsh
alias -g ...='../..'
alias -g ....='../../..'
alias -g .....='../../../..'
alias -g ......='../../../../..'

alias -- -='cd -'
alias 1='cd +1'
alias 2='cd +2'
alias 3='cd +3'
alias 4='cd +4'
alias 5='cd +5'
alias 6='cd +6'
alias 7='cd +7'
alias 8='cd +8'
alias 9='cd +9'

alias md='mkdir -p'
alias rd=rmdir

function d() {
  if [[ -n $1 ]]; then
    dirs "$@"
  else
    dirs -v | head -n 10
  fi
}
compdef _dirs d

# Copy a Bitwarden item's password onto another item
sync_bw_item_password() {
  local from=$1
  local to=$2

  local from_password="$(bw get password $from)"
  local to_password="$(bw get password $to)"

  if [[ "$from_password" != "$to_password" ]]; then
    bw get item "$to" | jq ".login.password=\"$from_password\"" | bw encode | bw edit item "$to"
  fi
}
