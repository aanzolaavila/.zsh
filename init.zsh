# Loads every stage in conf.d/ in numeric order: 00-*, 10-*, 20-*, ...
#
# Rules:
#   - Each stage is a plain file that runs top to bottom when sourced.
#   - Order is the number in the file name, nothing else.
#   - Disable a stage by renaming it (e.g. 50-tools.zsh.off).
#
# Profile startup with: ZSH_PROFILE=1 zsh -i -c exit

[[ -n $ZSH_PROFILE ]] && zmodload zsh/zprof

() {
  local f
  # <->  : any number, (N) : no error if empty, (n) : numeric sort
  for f in ${ZSH_LOCATION:-$HOME/.zsh}/conf.d/<->-*.zsh(Nn); do
    # Compile to bytecode; `source` picks up the newer .zwc automatically
    [[ $f.zwc -nt $f ]] || zcompile -R -- $f.zwc $f 2>/dev/null
    source $f
  done
}

[[ -n $ZSH_PROFILE ]] && zprof
