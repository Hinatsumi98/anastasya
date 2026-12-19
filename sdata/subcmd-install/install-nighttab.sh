#!/usr/bin/env bash
set -euo pipefail

# Installs NightTab XPI into Firefox profiles (if bundled) and applies Anastasya Cryo preset/policy.
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
XPI_PATH="${REPO_ROOT}/dots-extra/firefox/nighttab/nighttab.xpi"
PRESET_PATH="${REPO_ROOT}/dots-extra/firefox/nighttab/anastasya-cryo.json"
AMO_URL="https://addons.mozilla.org/firefox/downloads/latest/nighttab/nighttab.xpi"

if [ ! -f "$XPI_PATH" ] && command -v curl >/dev/null 2>&1; then
  mkdir -p "$(dirname "$XPI_PATH")"
  curl -fsSL "$AMO_URL" -o "$XPI_PATH" || true
fi

mapfile -t profiles < <(find "$HOME/.config/mozilla/firefox" "$HOME/.mozilla/firefox" -maxdepth 2 -name "prefs.js" 2>/dev/null | xargs -r -n1 dirname)
if (( ${#profiles[@]} == 0 )); then
  echo "[nighttab] No Firefox profile found yet; skipping XPI install."
  exit 0
fi

for profile in "${profiles[@]}"; do
  mkdir -p "$profile/extensions"
  if [ -f "$XPI_PATH" ]; then
    cp -f "$XPI_PATH" "$profile/extensions/nighttab@zombieFox.xpi"
    echo "[nighttab] Installed NightTab XPI into $profile/extensions/"
  else
    echo "[nighttab] XPI not bundled and download unavailable; install from https://addons.mozilla.org/en-US/firefox/addon/nighttab/"
  fi
  if [ -f "$PRESET_PATH" ]; then
    mkdir -p "$profile/chrome"
    cp -f "$PRESET_PATH" "$profile/chrome/nighttab-anastasya-cryo.json"
  fi
done
