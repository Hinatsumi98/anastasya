# This script is meant to be sourced.
# It's not for directly running.
# shellcheck shell=bash

printf "${STY_CYAN}=== Anastasya Selective Uninstaller ===${STY_RST}\n"
printf "${STY_YELLOW}Note:${STY_RST} Pick and choose which components installed by \"./setup install\" you want to remove.\n"
if [[ "${UNINSTALL_DRY_RUN}" == true ]]; then
  printf "${STY_GREEN}[DRY-RUN] No files, groups, or packages will be modified.${STY_RST}\n"
fi
echo

# ------------------------------------------------------------------------------
# Helper functions
# ------------------------------------------------------------------------------
view_listfile(){
  local listfile="$1"
  if command -v less >/dev/null 2>&1; then
    less "$listfile"
  else
    cat "$listfile"
  fi
}

edit_listfile(){
  local listfile="$1"
  for ed in "${EDITOR:-}" nano vim nvim vi; do
    if [[ -n "$ed" ]] && command -v "$ed" >/dev/null 2>&1; then
      x "$ed" "$listfile"
      return
    fi
  done
  printf "Failed to find an available editor, please manually edit \"%s\".\n" "$listfile"
}

remove_path(){
  local path="$1"
  if [[ ! -e "$path" && ! -L "$path" ]]; then
    printf "${STY_YELLOW}  [skip] Not found: %s${STY_RST}\n" "$path"
    return 0
  fi
  if [[ "${UNINSTALL_DRY_RUN}" == true ]]; then
    printf "${STY_CYAN}  [dry-run] Would remove: %s${STY_RST}\n" "$path"
    return 0
  fi
  if [[ "$path" == "$HOME"* ]]; then
    if [[ -d "$path" ]]; then
      x rm -rf -- "$path"
    else
      x rm -f -- "$path"
    fi
  else
    while true; do
      printf "WARNING: \"%s\" is outside \$HOME. Still delete? [y/n]: " "$path"
      read -n1 -r ans < /dev/tty
      echo
      case "$ans" in
        y|Y)
          if [[ -d "$path" ]]; then
            x rm -rf -- "$path"
          else
            x rm -f -- "$path"
          fi
          break
          ;;
        n|N)
          printf "  Skipped %s\n" "$path"
          break
          ;;
      esac
    done
  fi
}

delete_targets(){
  local listfile="$1"
  if [[ ! -f "$listfile" ]]; then
    printf "${STY_YELLOW}List file not found: %s${STY_RST}\n" "$listfile"
    return 0
  fi
  local targets=()
  readarray -t targets < "$listfile"
  for path in "${targets[@]}"; do
    [[ -z "$path" ]] && continue
    remove_path "$path"
  done
}

deletion_prompt(){
  local listfile="$1"
  local label="$2"
  while true; do
    printf "${STY_BOLD}%s${STY_RST} (%s)\n" "$label" "$listfile"
    printf "  v=View list  e=Edit list  s=Skip  y=Delete listed items\n"
    read -n1 -r -p "> " choice < /dev/tty
    echo
    case "$choice" in
      s|S|q|Q)
        printf "  Skipped.\n"
        break
        ;;
      y|Y)
        delete_targets "$listfile"
        break
        ;;
      v|V)
        view_listfile "$listfile"
        ;;
      e|E)
        edit_listfile "$listfile"
        ;;
    esac
  done
}

# ------------------------------------------------------------------------------
# Interactive Pick-and-Choose Menu
# ------------------------------------------------------------------------------
MENU_IDS=(
  "config_files"
  "empty_dirs"
  "firefox_theme"
  "nighttab_ext"
  "spicetify_theme"
  "kate_theme"
  "kde_colors"
  "fastfetch"
  "system_groups"
  "dependencies"
  "legacy_theme"
)

MENU_LABELS=(
  "Config files & dotfiles (from INSTALLED_LISTFILE)"
  "Empty config directories (~/.config, ~/.local/share/konsole)"
  "Firefox Anastasya Cryo CSS & NightTab preset (chrome/)"
  "NightTab Firefox extension XPI (nighttab@zombieFox.xpi)"
  "Spicetify Anastasya theme (~/.config/spicetify/Themes/Anastasya)"
  "Kate syntax theme (anastasya-cryo.theme)"
  "KDE color scheme (AnastasyaCryo.colors)"
  "Fastfetch config & portrait (~/.config/fastfetch)"
  "System groups & i2c-dev.conf (video, i2c, input)"
  "Installed distro packages/dependencies (uninstall-deps.sh)"
  "Legacy dynamic theming leftovers (matugen, generated colors, GTK CSS)"
)

declare -a SELECTED
default_state=0
[[ "${UNINSTALL_SELECT_ALL}" == true ]] && default_state=1
for i in "${!MENU_IDS[@]}"; do
  SELECTED[$i]=$default_state
done

while true; do
  echo
  printf "${STY_CYAN}${STY_BOLD}Select items to uninstall:${STY_RST}\n"
  for i in "${!MENU_IDS[@]}"; do
    mark="[ ]"
    [[ "${SELECTED[$i]}" -eq 1 ]] && mark="${STY_GREEN}[x]${STY_RST}"
    printf "  %2d) %b %s\n" $((i + 1)) "$mark" "${MENU_LABELS[$i]}"
  done
  echo
  printf "Commands: numbers (e.g. \"1 3 5\") to toggle | a=All | n=None | d=Done & run | q=Quit\n"
  read -r -p "> " input < /dev/tty
  case "$input" in
    q|Q)
      printf "Cancelled. Nothing was removed.\n"
      exit 0
      ;;
    a|A)
      for i in "${!MENU_IDS[@]}"; do SELECTED[$i]=1; done
      ;;
    n|N)
      for i in "${!MENU_IDS[@]}"; do SELECTED[$i]=0; done
      ;;
    d|D)
      break
      ;;
    *)
      for tok in $input; do
        if [[ "$tok" =~ ^[0-9]+$ ]]; then
          idx=$((tok - 1))
          if (( idx >= 0 && idx < ${#MENU_IDS[@]} )); then
            if [[ "${SELECTED[$idx]}" -eq 1 ]]; then
              SELECTED[$idx]=0
            else
              SELECTED[$idx]=1
            fi
          fi
        fi
      done
      ;;
  esac
done

# Collect selected IDs
has_selected=false
declare -A DO_REMOVE
for i in "${!MENU_IDS[@]}"; do
  if [[ "${SELECTED[$i]}" -eq 1 ]]; then
    DO_REMOVE["${MENU_IDS[$i]}"]=1
    has_selected=true
  fi
done

if [[ "$has_selected" != true ]]; then
  printf "${STY_YELLOW}No items selected. Exiting.${STY_RST}\n"
  exit 0
fi

# ------------------------------------------------------------------------------
# Execute Selected Removals
# ------------------------------------------------------------------------------
echo
if [[ "${DO_REMOVE[config_files]:-0}" -eq 1 ]]; then
  printf "${STY_CYAN}[1] Config files (Step 3 undo)...${STY_RST}\n"
  if [[ -f "${INSTALLED_LISTFILE}" ]]; then
    deletion_prompt "${INSTALLED_LISTFILE}" "Tracked config files"
  else
    printf "${STY_YELLOW}  No INSTALLED_LISTFILE found at %s; skipping.${STY_RST}\n" "${INSTALLED_LISTFILE}"
  fi
fi

if [[ "${DO_REMOVE[empty_dirs]:-0}" -eq 1 ]]; then
  printf "${STY_CYAN}[2] Empty directories cleanup...${STY_RST}\n"
  empty_dir_listfile=$(mktemp)
  scan_paths=("${XDG_CONFIG_HOME:-$HOME/.config}" "${XDG_DATA_HOME:-$HOME/.local/share}/konsole")
  for dir in "${scan_paths[@]}"; do
    [[ -d "$dir" ]] && find "$dir" -type d -empty -print >> "$empty_dir_listfile"
  done
  if declare -F dedup_and_sort_listfile >/dev/null 2>&1; then
    x dedup_and_sort_listfile "$empty_dir_listfile" "$empty_dir_listfile"
  else
    sort -u -o "$empty_dir_listfile" "$empty_dir_listfile"
  fi
  if [[ -s "$empty_dir_listfile" ]]; then
    deletion_prompt "$empty_dir_listfile" "Empty directories"
  else
    printf "  No empty directories found.\n"
  fi
  rm -f "$empty_dir_listfile"
fi

# Locate Firefox profiles for Firefox / NightTab options
mapfile -t FF_PROFILES < <(find "$HOME/.config/mozilla/firefox" "$HOME/.mozilla/firefox" -maxdepth 2 -name "prefs.js" 2>/dev/null | xargs -r -n1 dirname)

if [[ "${DO_REMOVE[firefox_theme]:-0}" -eq 1 ]]; then
  printf "${STY_CYAN}[3] Firefox Anastasya Cryo CSS & NightTab preset...${STY_RST}\n"
  for profile in "${FF_PROFILES[@]}"; do
    remove_path "$profile/chrome/userChrome.css"
    remove_path "$profile/chrome/userContent.css"
    remove_path "$profile/chrome/nighttab-anastasya-cryo.json"
  done
fi

if [[ "${DO_REMOVE[nighttab_ext]:-0}" -eq 1 ]]; then
  printf "${STY_CYAN}[4] NightTab Firefox extension XPI...${STY_RST}\n"
  for profile in "${FF_PROFILES[@]}"; do
    remove_path "$profile/extensions/nighttab@zombieFox.xpi"
  done
fi

if [[ "${DO_REMOVE[spicetify_theme]:-0}" -eq 1 ]]; then
  printf "${STY_CYAN}[5] Spicetify Anastasya theme...${STY_RST}\n"
  remove_path "${XDG_CONFIG_HOME:-$HOME/.config}/spicetify/Themes/Anastasya"
fi

if [[ "${DO_REMOVE[kate_theme]:-0}" -eq 1 ]]; then
  printf "${STY_CYAN}[6] Kate syntax theme...${STY_RST}\n"
  remove_path "${XDG_DATA_HOME:-$HOME/.local/share}/org.kde.syntax-highlighting/themes/anastasya-cryo.theme"
fi

if [[ "${DO_REMOVE[kde_colors]:-0}" -eq 1 ]]; then
  printf "${STY_CYAN}[7] KDE color scheme...${STY_RST}\n"
  remove_path "${XDG_DATA_HOME:-$HOME/.local/share}/color-schemes/AnastasyaCryo.colors"
fi

if [[ "${DO_REMOVE[fastfetch]:-0}" -eq 1 ]]; then
  printf "${STY_CYAN}[8] Fastfetch config & portrait...${STY_RST}\n"
  remove_path "${XDG_CONFIG_HOME:-$HOME/.config}/fastfetch"
fi

if [[ "${DO_REMOVE[system_groups]:-0}" -eq 1 ]]; then
  printf "${STY_CYAN}[9] System groups & i2c-dev.conf (Step 2 undo)...${STY_RST}\n"
  user=$(whoami)
  printf "${STY_YELLOW}WARNING: Removing groups/modules can affect brightness/input/hardware tools.${STY_RST}\n"
  if [[ "${UNINSTALL_DRY_RUN}" == true ]]; then
    printf "${STY_CYAN}  [dry-run] Would run: sudo gpasswd -d %s video|i2c|input & sudo rm /etc/modules-load.d/i2c-dev.conf${STY_RST}\n" "$user"
  else
    v sudo gpasswd -d "$user" video
    v sudo gpasswd -d "$user" i2c
    v sudo gpasswd -d "$user" input
    v sudo rm -f /etc/modules-load.d/i2c-dev.conf
  fi
fi

if [[ "${DO_REMOVE[dependencies]:-0}" -eq 1 ]]; then
  printf "${STY_CYAN}[10] Distro dependencies (Step 1 undo)...${STY_RST}\n"
  if [[ "${UNINSTALL_DRY_RUN}" == true ]]; then
    printf "${STY_CYAN}  [dry-run] Would source sdata/dist-%s/uninstall-deps.sh${STY_RST}\n" "${OS_GROUP_ID}"
  elif test -f "sdata/dist-${OS_GROUP_ID}/uninstall-deps.sh"; then
    source "sdata/dist-${OS_GROUP_ID}/uninstall-deps.sh"
  else
    printf "${STY_YELLOW}  Automatic dependency uninstallation is not available for your distro. Skipping...${STY_RST}\n"
  fi
fi

if [[ "${DO_REMOVE[legacy_theme]:-0}" -eq 1 ]]; then
  printf "${STY_CYAN}[11] Legacy dynamic theming leftovers...${STY_RST}\n"
  cleanup_legacy_dynamic_theme "${UNINSTALL_DRY_RUN}"
fi

echo
printf "${STY_GREEN}Selective uninstall finished.${STY_RST}\n"
printf "${STY_CYAN}Hint:${STY_RST} Backups created during \"./setup install\" can be found under \"%s\".\n" "${BACKUP_DIR}"
