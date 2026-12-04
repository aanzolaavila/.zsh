# Work-specific configuration, selected with $WORK (e.g. WORK=five9)
if [[ -n $WORK && -r $ZSH_LOCATION/work/$WORK/init.zsh ]]; then
  source $ZSH_LOCATION/work/$WORK/init.zsh
fi
