<div align="center"> <h1>❄ Anastasya — Hyprland & Quickshell Dotfiles ❄</h1> <p><em>A dark, moody Snezhnaya / Cryo Archon (Genshin Impact) desktop rice built on Hyprland (Lua) + Quickshell.</em></p>

<p> <a href="https://github.com/Hinatsumi98/anastasya/commits/main"><img src="https://img.shields.io/github/last-commit/Hinatsumi98/anastasya?style=for-the-badge&color=9bd4ff&logo=git&logoColor=e6effa&labelColor=0b0f19" alt="Last Commit"/></a> <a href="https://github.com/Hinatsumi98/anastasya/stargazers"><img src="https://img.shields.io/github/stars/Hinatsumi98/anastasya?style=for-the-badge&color=d4b3e8&logo=github&logoColor=e6effa&labelColor=0b0f19" alt="Stars"/></a> <a href="https://github.com/Hinatsumi98/anastasya"><img src="https://img.shields.io/github/repo-size/Hinatsumi98/anastasya?style=for-the-badge&color=8ee3d4&label=SIZE&logo=files&logoColor=e6effa&labelColor=0b0f19" alt="Repo Size"/></a> <a href="LICENSE"><img src="https://img.shields.io/badge/LICENSE-GPL--3.0-9bd4ff?style=for-the-badge&labelColor=0b0f19" alt="GPL-3.0"/></a> </p>

<img src=".github/assets/anastasya-banner.jpg" alt="Anastasya Snezhnaya Desktop Wallpaper" width="100%" /> </div>

---

## Overview

**Anastasya** is a Cryo-themed edition of [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland) (`illogical-impulse` / Quickshell) built around obsidian-navy frosted glass surfaces, Glacial Cryo accents, Imperial Amethyst gradients, and subtle Fatui crimson highlights.

### Anastasya Cryo Palette

| Role | Token | Hex |
| :--- | :--- | :--- |
| **Background / Surface** | Obsidian Winter | `#0B0F19` |
| **Surface Lowest** | Abyssal Night | `#07090F` |
| **Surface Layers** | Zapolyarny Slate | `#101624` / `#151D2F` / `#1C273D` / `#25324D` |
| **Primary Accent** | Glacial Cryo | `#9BD4FF` |
| **Primary Container** | Deep Cryo Glass | `#123A5C` |
| **Secondary Accent** | Silvered Ice | `#B6C7E8` |
| **Tertiary Accent** | Imperial Amethyst | `#D4B3E8` |
| **Alert / Error** | Fatui Crimson | `#FF8A9E` / `#7D1128` |
| **Success / Aurora** | Polar Aurora | `#8EE3D4` |
| **Foreground** | Crisp Snowfall | `#E6EFFA` |

---

## Repository Structure

| Path | Purpose |
| :--- | :--- |
| `setup` | Main CLI entrypoint for installing, uninstalling, updating, and dev subcommands. |
| `diagnose` | Standalone environment and version collector writing `diagnose.result`. |
| `publish.sh` | Git/GitHub CLI helper for submodule registration, commits, and pushing. |
| `dots/` | Core Hyprland, Quickshell, terminal, shell, KDE, and Spicetify configs. |
| `dots-extra/` | Optional/extra themes and lockscreen configs (including Firefox & NightTab). |
| `sdata/` | Shared libraries, distro installers, and subcommand scripts. |
| `licenses/` & `LICENSE` | Repository and upstream license texts (GPL-3.0). |

---

## Installation & CLI

> **Requirements & Safety:** Requires Hyprland 0.55+ (Lua config support) and Quickshell. Run `./setup` and `./diagnose` as a normal user (never `root` or `sudo`).

```bash
git clone --recurse-submodules https://github.com/Hinatsumi98/anastasya.git ~/anastasya
cd ~/anastasya
chmod +x ./setup ./diagnose ./publish.sh
./setup install
```

### Interactive Installer (`./setup install`)

* Uses a `whiptail` checklist when available, with a numbered terminal fallback (`all` or blank selects all steps).
* Lets you pick any combination of:
  1. `0. Greeting & notes` (`SKIP_ALLGREETING`)
  2. `1. Install dependencies` (`SKIP_ALLDEPS`)
  3. `2. Setup permissions & services` (`SKIP_ALLSETUPS`)
  4. `3. Copy config files` (`SKIP_ALLFILES`)
* Respects explicit `SKIP_*` overrides loaded from `./sdata/subcmd-install/options.sh`.
* Starts `sudo_init_keepalive` (with cleanup traps) only when `deps` or `setups` is active.

### Subcommands & Scripts

| Command | Description |
| :--- | :--- |
| `./setup install` | Interactive pick-and-choose installer. |
| `./setup install-deps` | Run step `1. Install dependencies`. |
| `./setup install-setups` | Run step `2. Setup permissions & services`. |
| `./setup install-files` | Run step `3. Copy config files`. |
| `./setup uninstall` | Interactive pick-and-choose uninstaller. |
| `./setup resetfirstrun` | Reset firstrun state. |
| `./setup exp-update` | *(Experimental)* Update without a full reinstall. |
| `./setup exp-merge` | *(Experimental)* Merge upstream changes via `git rebase`. |
| `./setup virtmon` | *(Dev only)* Create virtual monitors for multi-monitor testing. |
| `./setup checkdeps` | *(Dev only)* Check package availability in Arch repos/AUR. |
| `./diagnose` | Collect repo, distro, XDG/venv, and Hyprland/Quickshell versions into `diagnose.result` (with optional `0x0.st` upload). |
| `./publish.sh [owner] [--public\|--private]` | Init/stage/commit, register the `shapes` submodule if needed, and publish/push via `gh`. |

Manual KDE color scheme copy (if syncing `.local/share` separately):

```bash
mkdir -p ~/.local/share/color-schemes
cp dots/.local/share/color-schemes/AnastasyaCryo.colors ~/.local/share/color-schemes/
```

### Keybinds

* `Super + /` — Open keybind cheatsheet
* `Super + Enter` — Terminal
* `Super + I` — Settings app

---

## What's Included & Recent Changes

* **Hyprland (Lua) & Static Cryo Theming**
  * Dual-tone Cryo-to-amethyst active borders in Hyprland 0.55+ Lua table syntax (`{ colors = { "rgba(9bd4ffcc)", "rgba(c19ae0aa)" }, angle = 45 }`) across `dots/.config/hypr/hyprland/colors.lua` and `general.lua`, resolving `general.col.active_border` errors and `pin = true` rules.
  * Anastasya theming is fully static: no dynamic color generation, generated theme files, or runtime palette swizzling. The Cryo palette in `Appearance.qml`, terminals, KDE, GTK, Firefox/NightTab and the shell stays consistent regardless of wallpaper.
  * Centered and blur-enabled (`no_blur = false`) rules in `dots/.config/hypr/hyprland/rules.lua` for `Anastasya Settings`, `.*Welcome`, Dolphin (`org.kde.dolphin` at `0.94 0.88` opacity), and terminals (`kitty`, `foot`, `org.kde.konsole`).
* **Quickshell (`ii`) & Settings Overhaul**
  * Material 3 and ANSI 16 Cryo palette in `dots/.config/quickshell/ii/modules/common/Appearance.qml` with translucent Glacial Cryo `colLayer0Border` across bars, sidebars, dock, OSD, and popups.
  * Rebranded `dots/.config/quickshell/ii/settings.qml` (**Anastasya Settings**) with obsidian-navy glass backdrop, `anastasya-symbolic` emblem, Cryo-to-amethyst divider, and Cryo-bordered content pane.
  * Unified theming across `ContentSection.qml`, `NavigationRailTabArray.qml`, `NavigationRailButton.qml`, `MaterialTextArea.qml`, `modules/settings/QuickConfig.qml`, `welcome.qml`, `About.qml`, `assets/icons/anastasya-symbolic.svg`, and `defaults/ai/prompts/ii-Anastasya.md`, plus the `SessionActionButton.qml` border-overlay fix.
* **Terminals, Shell & Fastfetch**
  * Added `dots/.config/fastfetch/config.jsonc` and a 1024×1024 portrait at `dots/.config/fastfetch/anastasya.png`.
  * Per-terminal `fastfetch` wrapper in `dots/.config/fish/config.fish` (`kitty-direct` for Kitty, `kitty` for Konsole, `sixel` for Foot) inside `fish_greeting`.
  * Updated `dots/.config/foot/foot.ini` (`[colors]` → `[colors-dark]`) and synced Cryo schemes for `kitty`, `foot`, `konsole` (`Anastasya.colorscheme`), and `starship.toml`.
* **Spicetify & Kate**
  * Added `dots/.config/spicetify/Themes/Anastasya/` (`color.ini`, `user.css`) with installer `backup apply` / `apply` hooks.
  * Added `dots/.local/share/org.kde.syntax-highlighting/themes/anastasya-cryo.theme`, `dots/.config/kate/katerc`, and `spicetify-cli` / `kate` checks in `sdata/dist-arch/install-deps.sh`.
* **Firefox & NightTab**
  * Added `dots-extra/firefox/chrome/userChrome.css`, `userContent.css`, `dots-extra/firefox/nighttab/anastasya-cryo.json`, and `sdata/subcmd-install/install-nighttab.sh` (hooked into `3.files.sh`).
  * Added `firefox` to `sdata/dist-arch/install-deps.sh` and `install_anastasya_firefox_theme()` in `3.files.sh` with profile detection for `~/.config/mozilla/firefox` and `~/.mozilla/firefox` plus `toolkit.legacyUserProfileCustomizations.stylesheets`.
* **Dolphin & KDE / Qt**
  * Added `dots/.local/share/color-schemes/AnastasyaCryo.colors`, pinned `ColorScheme=AnastasyaCryo` in `dots/.config/dolphinrc` and `dots/.config/kdeglobals`, and updated `dots/.config/darklyrc`.
* **4K Wallpapers & Lockscreens**
  * Bundled `default_wallpaper.png` and `anastasya_aurora_4k.png` (3840×2160) under `dots/.config/quickshell/ii/assets/images/`, and themed `hyprlock.conf` / `colors.conf` and `dots-extra/swaylock/config`.
* **Branding & Repo Cleanup**
  * Rebranded `setup`, `sdata/lib/dist-determine.sh`, `.github/ISSUE_TEMPLATE/`, `.github/CONTRIBUTING.md`, and `dots/.config/zshrc.d/anastasya.zsh`; removed upstream `FUNDING.yml` and bot workflows.

---

## Credits & License

* Adapted from [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland) (`illogical-impulse`) and [Quickshell](https://quickshell.outfoxxed.me/).
* Licensed under **GPL-3.0** — see [LICENSE](LICENSE).