# bash completion for lsn
# Installed to: /usr/share/bash-completion/completions/lsn

_lsn()
{
  local cur prev words cword
  # Minimal, no dependency on _init_completion
  COMPREPLY=()
  cur="${COMP_WORDS[COMP_CWORD]}"
  prev="${COMP_WORDS[COMP_CWORD-1]}"

  case "$prev" in
    -w|--write|-d|--delete)
      # complete files & dirs
      COMPREPLY=( $(compgen -o plusdirs -f -- "$cur") )
      return 0
      ;;
  esac

  # flags + directory completion
  COMPREPLY=(
    $(compgen -W "-r -n -w --write -d --delete -h --help" -- "$cur")
    $(compgen -o plusdirs -d -- "$cur")
  )
  return 0
}

complete -F _lsn lsn

