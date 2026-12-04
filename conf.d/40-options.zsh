# Shell options and key bindings

# Ignore EOF (Ctrl+D) to avoid closing the terminal by accident
setopt ignore_eof

# This is done because 'zmodule input' makes the terminal crash everytime it does <Enter>
# Taken from https://github.com/zimfw/input/blob/master/init.zsh
zmodload -F zsh/terminfo +b:echoti +p:terminfo
typeset -gA key_info
key_info=(
  Control      '\C-'
  ControlLeft  '\e[1;5D \e[5D \e\e[D \eOd \eOD'
  ControlRight '\e[1;5C \e[5C \e\e[C \eOc \eOC'
  Escape       '\e'
  Meta         '\M-'
  Backspace    '^?'
  Delete       '^[[3~'
  BackTab      "${terminfo[kcbt]}"
  Left         "${terminfo[kcub1]}"
  Down         "${terminfo[kcud1]}"
  Right        "${terminfo[kcuf1]}"
  Up           "${terminfo[kcuu1]}"
  End          "${terminfo[kend]}"
  F1           "${terminfo[kf1]}"
  F2           "${terminfo[kf2]}"
  F3           "${terminfo[kf3]}"
  F4           "${terminfo[kf4]}"
  F5           "${terminfo[kf5]}"
  F6           "${terminfo[kf6]}"
  F7           "${terminfo[kf7]}"
  F8           "${terminfo[kf8]}"
  F9           "${terminfo[kf9]}"
  F10          "${terminfo[kf10]}"
  F11          "${terminfo[kf11]}"
  F12          "${terminfo[kf12]}"
  Home         "${terminfo[khome]}"
  Insert       "${terminfo[kich1]}"
  PageDown     "${terminfo[knp]}"
  PageUp       "${terminfo[kpp]}"
)

# <Ctrl-x><Ctrl-e> to edit command-line in EDITOR
autoload -Uz edit-command-line && zle -N edit-command-line && \
    bindkey "${key_info[Control]}x${key_info[Control]}e" edit-command-line

# History substring search (plugin loaded by zim)
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

# Linux desktop input tweaks: once per terminal, inherited by child shells
if is_linux && [[ -z $ZSH_LINUX_INPUT_DONE ]]; then
  export ZSH_LINUX_INPUT_DONE=1
  [[ -d /home/linuxbrew/.linuxbrew ]] && _evalcache /home/linuxbrew/.linuxbrew/bin/brew shellenv
  setxkbmap -option caps:swapescape  # Caps Lock -> Escape
  xset r rate 150 45                 # key repetition
fi
