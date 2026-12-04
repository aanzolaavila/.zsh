# Make sure the tmux servers exist; attach when starting outside tmux.
# Inside tmux the servers are already running, so skip all of it.

if [[ -z $TMUX ]]; then
  () {
    local -a sockets=(${TMUX_TMPDIR:-/private/tmp}/tmux-$UID/*(N))
    (( $#sockets )) && return

    local server
    for server in default personal; do
      tmux -L $server start
    done

    # Only attach from a real terminal (not from scripts or editors)
    [[ -t 0 && -t 1 ]] && tat $HOME
  }
fi
