#!/usr/bin/env bash
set -euo pipefail

REPO_OWNER="${1:-Hinatsumi98}"
REPO_NAME="anastasya"
VISIBILITY="${2:---public}" # pass --private as 2nd arg if desired

cd "$(dirname "$0")"

if [ ! -d .git ]; then
    git init -b main
fi

# Register the upstream rounded-polygon-qmljs submodule cleanly if not already tracked
SUBMOD_PATH="dots/.config/quickshell/ii/modules/common/widgets/shapes"
if [ -f .gitmodules ] && ! git ls-files --stage "$SUBMOD_PATH" | grep -q '^160000'; then
    rm -rf "$SUBMOD_PATH"
    git submodule add -f https://github.com/end-4/rounded-polygon-qmljs.git "$SUBMOD_PATH" || true
fi

git add -A
if ! git diff --cached --quiet; then
    git commit -m "Initial commit: Anastasya (Snezhnaya Cryo) Hyprland & Quickshell dotfiles"
fi

if command -v gh >/dev/null 2>&1; then
    if ! gh auth status >/dev/null 2>&1; then
        echo "GitHub CLI is not authenticated. Run 'gh auth login' first."
        exit 1
    fi
    if gh repo view "${REPO_OWNER}/${REPO_NAME}" >/dev/null 2>&1; then
        git remote remove origin 2>/dev/null || true
        git remote add origin "https://github.com/${REPO_OWNER}/${REPO_NAME}.git"
        git push -u origin main
    else
        gh repo create "${REPO_OWNER}/${REPO_NAME}" "$VISIBILITY" \
            --description "Anastasya (The Tsaritsa / Snezhnaya Cryo) themed Hyprland & Quickshell dotfiles" \
            --source=. --remote=origin --push
    fi
    echo "Published: https://github.com/${REPO_OWNER}/${REPO_NAME}"
else
    echo "GitHub CLI (gh) not found. Create an empty repo named '${REPO_NAME}' on GitHub, then run:"
    echo "  git remote add origin https://github.com/${REPO_OWNER}/${REPO_NAME}.git"
    echo "  git push -u origin main"
fi
