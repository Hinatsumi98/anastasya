# This script is meant to be sourced.
# It's not for directly running.
printf "${STY_CYAN}[$0]: 3. Copying config files\n${STY_RST}"

# shellcheck shell=bash

function warning_overwrite(){
  printf "${STY_YELLOW}"
  printf "The command below overwrites the destination.\n"
  printf "${STY_RST}"
}
function auto_backup_configs(){
  local backup=false
  case $ask in
    false) if [[ ! -d "$BACKUP_DIR" ]]; then local backup=true;fi;;
    *)
      printf "${STY_RED}"
      printf "Would you like to backup clashing dirs/files to \"$BACKUP_DIR\"?\n"
      printf "${STY_RST}"
      while true;do
        echo "  y = Yes, backup"
        echo "  n/s = No, skip to next"
        local p; read -p "====> " p
        case $p in
          [yY]) echo -e "${STY_BLUE}OK, doing backup...${STY_RST}"
            local backup=true;break ;;
          [nNsS]) echo -e "${STY_BLUE}Alright, skipping...${STY_RST}"
            local backup=false;break ;;
          *) echo -e "${STY_RED}Please enter [y/n/s].${STY_RST}";;
        esac
      done
      ;;
  esac
  if $backup;then
    backup_clashing_targets dots/.config "$XDG_CONFIG_HOME" "${BACKUP_DIR}/.config"
    backup_clashing_targets dots/.local/share "$XDG_DATA_HOME" "${BACKUP_DIR}/.local/share"
    printf "${STY_BLUE}Backup into \"${BACKUP_DIR}\" finished.${STY_RST}\n"
  fi
}
function gen_firstrun(){
  x mkdir -p "$(dirname "${FIRSTRUN_FILE}")"
  x touch "${FIRSTRUN_FILE}"
  x mkdir -p "$(dirname "${INSTALLED_LISTFILE}")"
  realpath -se "${FIRSTRUN_FILE}" >> "${INSTALLED_LISTFILE}"
}
cp_file(){
  # NOTE: This function is only for using in other functions
  x mkdir -p "$(dirname "$2")"
  x cp -f "$1" "$2"
  x mkdir -p "$(dirname "${INSTALLED_LISTFILE}")"
  realpath -se "$2" >> "${INSTALLED_LISTFILE}"
}
rsync_dir(){
  # NOTE: This function is only for using in other functions
  x mkdir -p "$2"
  local dest="$(realpath -se "$2")"
  x mkdir -p "$(dirname "${INSTALLED_LISTFILE}")"
  rsync -a --out-format='%i %n' "$1"/ "$2"/ | awk -v d="$dest" '$1 ~ /^>/{ sub(/^[^ ]+ /,""); printf d "/" $0 "\n" }' >> "${INSTALLED_LISTFILE}"
}
rsync_dir__ignore_existing(){
  # NOTE: This function is only for using in other functions
  x mkdir -p "$2"
  local dest="$(realpath -se "$2")"
  x mkdir -p "$(dirname "${INSTALLED_LISTFILE}")"
  rsync -a --ignore-existing --out-format='%i %n' "$1"/ "$2"/ | awk -v d="$dest" '$1 ~ /^>/{ sub(/^[^ ]+ /,""); printf d "/" $0 "\n" }' >> "${INSTALLED_LISTFILE}"
}
rsync_dir__sync(){
  # NOTE: This function is only for using in other functions
  # `--delete' for rsync to make sure that
  # original dotfiles and new ones in the SAME DIRECTORY
  # (eg. in ~/.config/hypr) won't be mixed together
  x mkdir -p "$2"
  local dest="$(realpath -se "$2")"
  x mkdir -p "$(dirname "${INSTALLED_LISTFILE}")"
  rsync -a --delete --out-format='%i %n' "$1"/ "$2"/ | awk -v d="$dest" '$1 ~ /^>/{ sub(/^[^ ]+ /,""); printf d "/" $0 "\n" }' >> "${INSTALLED_LISTFILE}"
}
rsync_dir__sync_exclude(){
  # NOTE: This function is only for using in other functions
  # Same as rsync_dir__sync but with exclude patterns support
  # Usage: rsync_dir__sync_exclude <src> <dest> <exclude_pattern1> [<exclude_pattern2> ...]
  local src="$1"
  local dest_dir="$2"
  shift 2
  local excludes=()
  for pattern in "$@"; do
    excludes+=(--exclude "$pattern")
  done
  x mkdir -p "$dest_dir"
  local dest="$(realpath -se "$dest_dir")"
  x mkdir -p "$(dirname "${INSTALLED_LISTFILE}")"
  rsync -a --delete "${excludes[@]}" --out-format='%i %n' "$src"/ "$dest_dir"/ | awk -v d="$dest" '$1 ~ /^>/{ sub(/^[^ ]+ /,""); printf d "/" $0 "\n" }' >> "${INSTALLED_LISTFILE}"
}
function install_file(){
  # NOTE: Do not add prefix `v` or `x` when using this function
  local s=$1
  local t=$2
  if [ -f "$t" ];then
    warning_overwrite
  fi
  v cp_file "$s" "$t"
}
function install_file__auto_backup(){
  # NOTE: Do not add prefix `v` or `x` when using this function
  local s=$1
  local t=$2
  if [ -f "$t" ];then
    echo -e "${STY_YELLOW}[$0]: \"$t\" already exists.${STY_RST}"
    if ${INSTALL_FIRSTRUN};then
      echo -e "${STY_BLUE}[$0]: It seems to be the firstrun.${STY_RST}"
      v mv "$t" "$t.old"
      v cp_file "$s" "$t"
    else
      echo -e "${STY_BLUE}[$0]: It seems not a firstrun.${STY_RST}"
      v cp_file "$s" "$t.new"
    fi
  else
    echo -e "${STY_GREEN}[$0]: \"$t\" does not exist yet.${STY_RST}"
    v cp_file "$s" "$t"
  fi
}
function install_dir(){
  # NOTE: Do not add prefix `v` or `x` when using this function
  local s=$1
  local t=$2
  if [ -d "$t" ];then
    warning_overwrite
  fi
  v rsync_dir "$s" "$t"
}
function install_dir__sync(){
  # NOTE: Do not add prefix `v` or `x` when using this function
  local s=$1
  local t=$2
  if [ -d "$t" ];then
    warning_overwrite
  fi
  v rsync_dir__sync "$s" "$t"
}
function install_dir__skip_ifexist(){
  # NOTE: Do not add prefix `v` or `x` when using this function
  local s=$1
  local t=$2
  if [ -d "$t" ];then
    echo -e "${STY_BLUE}[$0]: \"$t\" already exists, will not do anything.${STY_RST}"
  else
    echo -e "${STY_YELLOW}[$0]: \"$t\" does not exist yet.${STY_RST}"
    v rsync_dir "$s" "$t"
  fi
}
function install_dir__ignore_existing(){
  # NOTE: Do not add prefix `v` or `x` when using this function
  local s=$1
  local t=$2
  if [ -d "$t" ];then
    echo -e "${STY_BLUE}[$0]: \"$t\" already exists, will not do anything.${STY_RST}"
  else
    echo -e "${STY_YELLOW}[$0]: \"$t\" does not exist yet.${STY_RST}"
    v rsync_dir__ignore_existing "$s" "$t"
  fi
}
function install_dir__sync_exclude(){
  # NOTE: Do not add prefix `v` or `x` when using this function
  # Sync directory with exclude patterns
  # Usage: install_dir__sync_exclude <src> <dest> <exclude_pattern1> [<exclude_pattern2> ...]
  local s=$1
  local t=$2
  shift 2
  if [ -d "$t" ];then
    warning_overwrite
  fi
  v rsync_dir__sync_exclude "$s" "$t" "$@"
}
function install_google_sans_flex(){
  local font_name="Google Sans Flex"
  local src_name="google-sans-flex"
  local src_url="https://github.com/end-4/google-sans-flex"
  local src_dir="$REPO_ROOT/cache/$src_name"
  local target_dir="${XDG_DATA_HOME}/fonts/illogical-impulse-$src_name"
  if fc-list | grep -qi "$font_name"; then return; fi
  x mkdir -p "$src_dir"
  x cd "$src_dir"
  try git init -b main
  try git remote add origin $src_url
  x git pull origin main 
  x git submodule update --init --recursive
  warning_overwrite
  rsync_dir "$src_dir" "$target_dir" 
  x fc-cache -fv
  x cd "${REPO_ROOT}"
  x mkdir -p "$(dirname "${INSTALLED_LISTFILE}")"
  realpath -se "$target_dir" >> "${INSTALLED_LISTFILE}"
}

#####################################################################################
# In case some dirs does not exists
for i in "$XDG_BIN_HOME" "$XDG_CACHE_HOME" "$XDG_CONFIG_HOME" "$XDG_DATA_HOME"; do
  if ! test -e "$i"; then
    v mkdir -p "$i"
  fi
done
case "${INSTALL_FIRSTRUN}" in
  # When specify --firstrun
  true) sleep 0 ;;
  # When not specify --firstrun
  *)
    if test -f "${FIRSTRUN_FILE}"; then
      INSTALL_FIRSTRUN=false
    else
      INSTALL_FIRSTRUN=true
    fi
    ;;
esac


showfun auto_update_git_submodule
v auto_update_git_submodule

# Backup
if [[ ! "${SKIP_BACKUP}" == true ]]; then auto_backup_configs; fi

# Anastasya is now fully static. Remove artifacts from the old matugen /
# kde-material-you-colors stack and drop obsolete settings from the user config.
showfun cleanup_legacy_dynamic_theme
v cleanup_legacy_dynamic_theme
showfun migrate_legacy_shell_config
v migrate_legacy_shell_config

# Anastasya extras: KDE color schemes & fastfetch config/portrait
install_anastasya_extras() {
  if [ -d "dots/.local/share/color-schemes" ]; then
    install_dir "dots/.local/share/color-schemes" "${XDG_DATA_HOME}/color-schemes"
  fi
  if [ -d "dots/.config/fastfetch" ]; then
    install_dir__ignore_existing "dots/.config/fastfetch" "${XDG_CONFIG_HOME}/fastfetch"
    if [ -f "dots/.config/fastfetch/anastasya.png" ]; then
      install_file "dots/.config/fastfetch/anastasya.png" "${XDG_CONFIG_HOME}/fastfetch/anastasya.png"
    fi
  fi
  if [ -d "dots/.config/kate" ]; then
    install_dir "dots/.config/kate" "${XDG_CONFIG_HOME}/kate"
  fi
  if [ -d "dots/.local/share/org.kde.syntax-highlighting/themes" ]; then
    install_dir "dots/.local/share/org.kde.syntax-highlighting/themes" "${XDG_DATA_HOME}/org.kde.syntax-highlighting/themes"
  fi
  if [ -d "dots/.config/spicetify/Themes/Anastasya" ]; then
    install_dir "dots/.config/spicetify/Themes/Anastasya" "${XDG_CONFIG_HOME}/spicetify/Themes/Anastasya"
  fi
}

case "${EXPERIMENTAL_FILES_SCRIPT}" in
  true)source sdata/subcmd-install/3.files-exp.sh;;
  *)source sdata/subcmd-install/3.files-legacy.sh;;
esac
showfun install_anastasya_extras
v install_anastasya_extras

apply_anastasya_spicetify() {
  if ! command -v spicetify >/dev/null 2>&1; then
    return 0
  fi

  local spicetify_config="${XDG_CONFIG_HOME:-$HOME/.config}/spicetify/config-xpui.ini"
  if [[ ! -d "/opt/spotify" && ! -d "/usr/share/spotify" && ! -f "$spicetify_config" ]]; then
    return 0
  fi

  # Initialize config if needed, select Anastasya before the first backup/apply,
  # then apply once. `backup apply` before selecting the theme applies the old
  # configuration and can leave the initial backup metadata empty on failure.
  if [[ ! -f "$spicetify_config" ]]; then
    x spicetify config
  fi
  x spicetify config current_theme Anastasya color_scheme Anastasya inject_theme_js 1 inject_css 1 replace_colors 1 overwrite_assets 1
  x spicetify backup apply
  printf "${STY_CYAN}[$0]: Spicetify Anastasya theme configured. Restart Spotify if it was already open.${STY_RST}\n"
}
showfun apply_anastasya_spicetify
v apply_anastasya_spicetify

install_anastasya_firefox_theme() {
  local src_dir="dots-extra/firefox/chrome"
  if [ ! -d "$src_dir" ]; then
    return 0
  fi
  local -a profiles=()
  while IFS= read -r prefs; do
    profiles+=("$(dirname "$prefs")")
  done < <(find "$HOME/.config/mozilla/firefox" "$HOME/.mozilla/firefox" -maxdepth 2 -name "prefs.js" 2>/dev/null)
  if (( ${#profiles[@]} == 0 )); then
    return 0
  fi
  for profile in "${profiles[@]}"; do
    install_dir "$src_dir" "$profile/chrome"
    grep -q "legacyUserProfileCustomizations.stylesheets" "$profile/user.js" 2>/dev/null || \
      echo 'user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);' >> "$profile/user.js"
    grep -q "widget.content.gtk-theme-override" "$profile/user.js" 2>/dev/null || \
      echo 'user_pref("widget.content.gtk-theme-override", "Adwaita-dark");' >> "$profile/user.js"
    grep -q "browser.theme.dark-private-windows" "$profile/user.js" 2>/dev/null || \
      echo 'user_pref("browser.theme.dark-private-windows", true);' >> "$profile/user.js"
  done
}
showfun install_anastasya_firefox_theme
v install_anastasya_firefox_theme

install_anastasya_nighttab() {
  local helper="sdata/subcmd-install/install-nighttab.sh"
  if [ -f "$helper" ]; then
    v bash "$helper"
  fi
}
showfun install_anastasya_nighttab
v install_anastasya_nighttab




if [[ ! "$OS_GROUP_ID" == "fedora" ]]; then
  showfun install_google_sans_flex
  v install_google_sans_flex
fi

#####################################################################################

v gen_firstrun
v dedup_and_sort_listfile "${INSTALLED_LISTFILE}" "${INSTALLED_LISTFILE}"

# Prevent hyprland from not fully loaded
sleep 1
try hyprctl reload

#####################################################################################
printf "\n"
printf "\n"
printf "\n"
printf "${STY_CYAN}[$0]: Finished${STY_RST}\n"
printf "\n"
printf "${STY_CYAN}When starting Hyprland from your display manager (login screen) ${STY_RED} DO NOT SELECT UWSM ${STY_RST}\n"
printf "\n"
printf "${STY_CYAN}If you are already running Hyprland,${STY_RST}\n"
printf "${STY_CYAN}Press ${STY_INVERT} Ctrl+Super+T ${STY_RST}${STY_CYAN} to select a wallpaper${STY_RST}\n"
printf "${STY_CYAN}Press ${STY_INVERT} Super+/ ${STY_RST}${STY_CYAN} for a list of keybinds${STY_RST}\n"
printf "\n"
printf "${STY_CYAN}For suggestions/hints after installation:${STY_RST}\n"
printf "${STY_CYAN}${STY_UNDERLINE} https://ii.clsty.link/en/ii-qs/01setup/#post-installation ${STY_RST}\n"
printf "\n"

if [[ -z "${ILLOGICAL_IMPULSE_VIRTUAL_ENV}" ]]; then
  printf "\n${STY_RED}[$0]: \!! Important \!! : Please ensure environment variable ${STY_RST} \$ILLOGICAL_IMPULSE_VIRTUAL_ENV ${STY_RED} is set to proper value (by default \"~/.local/state/quickshell/.venv\"), or Quickshell config will not work. We have already provided this configuration in ~/.config/hypr/hyprland/env.lua, but you need to ensure it is included in ~/.config/hypr/hyprland.lua, and also a restart is needed for applying it.${STY_RST}\n"
fi
