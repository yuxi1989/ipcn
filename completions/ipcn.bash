# bash completion for ipcn
# Source it manually, or install via Homebrew (auto-installed with the formula):
#   source /opt/homebrew/etc/bash_completion.d/ipcn

_ipcn() {
  local cur prev
  COMPREPLY=()
  cur="${COMP_WORDS[COMP_CWORD]}"
  prev="${COMP_WORDS[COMP_CWORD-1]}"

  case "$prev" in
    -l|--lang)
      COMPREPLY=( $(compgen -W "zh en" -- "$cur") )
      return 0
      ;;
    -F|--fields)
      COMPREPLY=( $(compgen -W "ip country region city timezone lat lon ptr is_cn isp org as_text asn bgp_prefix bgp_cc input domain" -- "$cur") )
      return 0
      ;;
    -f|--file)
      COMPREPLY=( $(compgen -f -- "$cur") )
      return 0
      ;;
    -t|--timeout|-r|--retries)
      return 0
      ;;
  esac

  if [[ "$cur" == -* ]]; then
    COMPREPLY=( $(compgen -W "-a --all-ips -T --table -4 --ipv4 -6 --ipv6 -f --file -l --lang -F --fields -j --json -c --csv --no-color -t --timeout -r --retries -v --version -h --help" -- "$cur") )
  fi
  return 0
}
complete -o default -F _ipcn ipcn
