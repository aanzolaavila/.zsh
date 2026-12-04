# Core: things every later stage may rely on. Keep this fork-free.

export ZSH_EVALCACHE_DIR="/tmp/.zsh-evalcache"

# Platform checks without forking `uname`
is_darwin() { [[ $OSTYPE == darwin* ]] }
is_linux()  { [[ $OSTYPE == linux* ]] }

# Oh-My-Zsh variables, needed by the ohmyzsh plugins loaded through zim
# Reference: https://github.com/ohmyzsh/ohmyzsh/blob/62afbdebb96bf91c044a92b75d86f85a67da67a7/oh-my-zsh.sh
: ${ZSH:=$ZSH_LOCATION} ${ZSH_CUSTOM:=$ZSH/custom} ${ZSH_CACHE_DIR:=$ZSH/cache}
export ZSH ZSH_CUSTOM ZSH_CACHE_DIR
[[ -d $ZSH_CACHE_DIR/completions ]] || mkdir -p $ZSH_CACHE_DIR/completions

# Terminal colors
CSI='\033['
OSC='\033]'
BEL='\a'

export F_BLACK="${CSI}30m"
export F_RED="${CSI}31m"
export F_GREEN="${CSI}32m"
export F_YELLOW="${CSI}33m"
export F_BLUE="${CSI}34m"
export F_MAGENTA="${CSI}35m"
export F_CYAN="${CSI}36m"
export F_WHITE="${CSI}37m"
export F_RESET="${CSI}39m"

export B_BLACK="${CSI}40m"
export B_RED="${CSI}41m"
export B_GREEN="${CSI}42m"
export B_YELLOW="${CSI}43m"
export B_BLUE="${CSI}44m"
export B_MAGENTA="${CSI}45m"
export B_CYAN="${CSI}46m"
export B_WHITE="${CSI}47m"
export B_RESET="${CSI}49m"
