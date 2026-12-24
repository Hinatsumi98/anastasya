#!/usr/bin/env bash
set -euo pipefail

# Stage the Anastasya preset and guide the user through Firefox's supported
# add-on install + NightTab restore flow. Firefox does not install an XPI just
# because it is copied into profile/extensions, and NightTab stores its data in
# extension storage rather than reading a JSON file from the profile.
XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
PRESET_SOURCE="${REPO_ROOT}/dots-extra/firefox/nighttab/anastasya-cryo.json"
PRESET_DIR="${XDG_CONFIG_HOME}/illogical-impulse/nighttab"
PRESET_PATH="${PRESET_DIR}/anastasya-cryo.json"
AMO_URL="https://addons.mozilla.org/firefox/addon/nighttab/"

if [[ ! -f "$PRESET_SOURCE" ]]; then
  printf '[nighttab] Preset not found at %s; skipping.\n' "$PRESET_SOURCE" >&2
  exit 1
fi

mkdir -p "$PRESET_DIR"
cp -f -- "$PRESET_SOURCE" "$PRESET_PATH"

mapfile -t profiles < <(find "${XDG_CONFIG_HOME}/mozilla/firefox" "$HOME/.mozilla/firefox" -maxdepth 2 -name prefs.js -print 2>/dev/null | while IFS= read -r prefs; do dirname "$prefs"; done | sort -u)
if (( ${#profiles[@]} == 0 )); then
  printf '[nighttab] No Firefox profile found. Preset staged at: %s\n' "$PRESET_PATH"
  printf '[nighttab] Install NightTab from: %s\n' "$AMO_URL"
  exit 0
fi

installed=false
for profile in "${profiles[@]}"; do
  # Keep the Firefox theme CSS in place and enable userChrome/userContent CSS.
  mkdir -p "$profile/chrome"
  if [[ -f "${REPO_ROOT}/dots-extra/firefox/chrome/userChrome.css" ]]; then
    cp -f -- "${REPO_ROOT}/dots-extra/firefox/chrome/userChrome.css" "$profile/chrome/userChrome.css"
  fi
  if [[ -f "${REPO_ROOT}/dots-extra/firefox/chrome/userContent.css" ]]; then
    cp -f -- "${REPO_ROOT}/dots-extra/firefox/chrome/userContent.css" "$profile/chrome/userContent.css"
  fi
  if ! grep -q 'toolkit\.legacyUserProfileCustomizations\.stylesheets' "$profile/user.js" 2>/dev/null; then
    printf '%s\n' 'user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);' >> "$profile/user.js"
  fi

  if [[ -f "$profile/extensions.json" ]] && grep -qi 'nighttab' "$profile/extensions.json"; then
    installed=true
  fi
done

printf '[nighttab] Preset staged at: %s\n' "$PRESET_PATH"
if [[ "$installed" != true ]]; then
  printf '[nighttab] NightTab is not registered in the detected Firefox profiles.\n'
  printf '[nighttab] Install it from Mozilla Add-ons: %s\n' "$AMO_URL"
  if command -v xdg-open >/dev/null 2>&1; then
    xdg-open "$AMO_URL" >/dev/null 2>&1 &
  fi
fi
printf '[nighttab] After installing (or opening a new tab), use NightTab Menu > Data > Restore > Import from file, then choose:\n'
printf '          %s\n' "$PRESET_PATH"
printf '[nighttab] Import Theme, Bookmarks, and Settings, then confirm Import.\n'
