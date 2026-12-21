# Handle args for subcmd: uninstall
# shellcheck shell=bash

UNINSTALL_DRY_RUN=false
UNINSTALL_SELECT_ALL=false

showhelp(){
echo -e "Syntax: $0 uninstall [OPTIONS]...

Interactive pick-and-choose uninstaller for items installed by "./setup install".

Options:
  -h, --help       Show this help message
  -a, --all        Pre-select all uninstall components
  -n, --dry-run    Show what would be removed without deleting anything
"
}

para=$(getopt   -o han   -l help,all,dry-run   -n "$0" -- "$@")
[ $? != 0 ] && echo "$0: Error when getopt, please recheck parameters." && exit 1

eval set -- "$para"
while true ; do
  case "$1" in
    -h|--help) showhelp; exit ;;
    -a|--all) UNINSTALL_SELECT_ALL=true; shift ;;
    -n|--dry-run) UNINSTALL_DRY_RUN=true; shift ;;
    --) break ;;
    *) shift ;;
  esac
done
