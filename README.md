<div align="center">
  <h1>❄ Anastasya — Hyprland & Quickshell Dotfiles ❄</h1>
  <p><em>A dark, moody Snezhnaya / Cryo Archon (Genshin Impact) desktop rice built on Hyprland (Lua) + Quickshell.</em></p>

  <p>
    <a href="https://github.com/Hinatsumi98/anastasya/commits/main"><img src="https://img.shields.io/github/last-commit/Hinatsumi98/anastasya?style=for-the-badge&color=9bd4ff&logo=git&logoColor=e6effa&labelColor=0b0f19" alt="Last Commit"/></a>
    <a href="https://github.com/Hinatsumi98/anastasya/stargazers"><img src="https://img.shields.io/github/stars/Hinatsumi98/anastasya?style=for-the-badge&color=d4b3e8&logo=github&logoColor=e6effa&labelColor=0b0f19" alt="Stars"/></a>
    <a href="https://github.com/Hinatsumi98/anastasya"><img src="https://img.shields.io/github/repo-size/Hinatsumi98/anastasya?style=for-the-badge&color=8ee3d4&label=SIZE&logo=files&logoColor=e6effa&labelColor=0b0f19" alt="Repo Size"/></a>
    <a href="LICENSE"><img src="https://img.shields.io/badge/LICENSE-GPL--3.0-9bd4ff?style=for-the-badge&labelColor=0b0f19" alt="GPL-3.0"/></a>
  </p>

  <img src=".github/assets/anastasya-banner.jpg" alt="Anastasya Snezhnaya Desktop Wallpaper" width="100%" />
</div>

---

## Overview

**Anastasya** is a custom Cryo-themed edition of [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland) (`illogical-impulse` / Quickshell), redesigned around obsidian-navy frosted glass surfaces, Glacial Cryo blue accents, Imperial Amethyst gradients, and subtle Fatui crimson highlights.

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

## What's Included & Recent Changes

- **Hyprland (Lua) & Matugen**
  - Dual-tone Cryo-to-amethyst active borders using Hyprland 0.55+ Lua table syntax (`{ colors = { "rgba(9bd4ffcc)", "rgba(c19ae0aa)" }, angle = 45 }`) in `dots/.config/hypr/hyprland/colors.lua`, `general.lua`, and `matugen/templates/hyprland/colors.lua` (fixing `general.col.active_border` invalid color errors and `pin = true` window rules).
  - Updated `dots/.config/hypr/hyprland/rules.lua` to center and enable Hyprland blur (`no_blur = false`) on `Anastasya Settings`, `.*Welcome`, Dolphin (`org.kde.dolphin` with `0.94 0.88` opacity), and terminals (`kitty`, `foot`, `org.kde.konsole`).
- **Quickshell (`ii`) & Settings Overhaul**
  - Full Material 3 & ANSI 16 Cryo palette in `dots/.config/quickshell/ii/modules/common/Appearance.qml`, with `colLayer0Border` set to translucent Glacial Cryo so bars, sidebars, dock, OSD, and popups share unified frost borders.
  - `dots/.config/quickshell/ii/settings.qml` rebranded to **Anastasya Settings** with a translucent obsidian-navy backdrop, `anastasya-symbolic` titlebar emblem, Cryo-to-amethyst hairline divider, and Cryo-bordered content pane.
  - Shared widget theming across `ContentSection.qml` (frosted Cryo cards & dividers), `NavigationRailTabArray.qml` & `NavigationRailButton.qml` (deep-Cryo active pill + gradient notch), `MaterialTextArea.qml` (rounded glass inputs), and `modules/settings/QuickConfig.qml` (fixed wallpaper preview mask & Cryo frame).
  - Fixed `SessionActionButton.qml` (`RippleButton` background border overlay so `shell.qml` loads cleanly), added `assets/icons/anastasya-symbolic.svg`, `defaults/ai/prompts/ii-Anastasya.md`, and updated `welcome.qml` & `About.qml`.
- **Terminals, Shell & Fastfetch Stat Bar**
  - Added `dots/.config/fastfetch/config.jsonc` (Cryo stat bars for CPU/GPU temp, load, RAM, swap, and disk) and a true 1024×1024 PNG portrait at `dots/.config/fastfetch/anastasya.png`.
  - Updated `dots/.config/fish/config.fish` with a per-terminal `fastfetch` wrapper (`kitty-direct` for Kitty, `kitty` for Konsole, `sixel` for Foot) inside `fish_greeting` to prevent startup races and duplicate runs.
  - Fixed `dots/.config/foot/foot.ini` (`[colors]` → `[colors-dark]`) and kept Cryo schemes synced for `kitty`, `konsole` (`Anastasya.colorscheme`), `scheme-base.json`, and `starship.toml`.
- **Spicetify & Kate Theming**
  - Added the **Anastasya** Spicetify remodel (`dots/.config/spicetify/Themes/Anastasya/color.ini` and `user.css`) with frosted glass panels, Glacial Cryo/Amethyst gradients, and automated `backup apply` + `apply` hooks in the installer.
  - Added the **Anastasya Cryo** Kate syntax theme (`dots/.local/share/org.kde.syntax-highlighting/themes/anastasya-cryo.theme`) and `dots/.config/kate/katerc`, plus `spicetify-cli` and `kate` dependency checks in `sdata/dist-arch/install-deps.sh`.
- **Firefox Anastasya Cryo Theme**
  - Added `dots-extra/firefox/chrome/userChrome.css`, `userContent.css`, and `dots-extra/firefox/nighttab/anastasya-cryo.json` (NightTab preset) styling the full browser UI, rounded cards/popups without stacked/excess borders, `about:*` pages, and scrollbars. Also added `sdata/subcmd-install/install-nighttab.sh` (hooked into `3.files.sh`) to install the NightTab extension into detected Firefox profiles.
  - Added `firefox` to `sdata/dist-arch/install-deps.sh` and `install_anastasya_firefox_theme()` in `sdata/subcmd-install/3.files.sh` to auto-detect both `~/.config/mozilla/firefox` and `~/.mozilla/firefox` profiles and enable `toolkit.legacyUserProfileCustomizations.stylesheets`.
- **Dolphin & KDE / Qt Integration**
  - Added `dots/.local/share/color-schemes/AnastasyaCryo.colors` and pinned `dots/.config/dolphinrc` to `ColorScheme=AnastasyaCryo`.
  - Updated `dots/.config/darklyrc` (translucent sidebar/menu opacity & rounded corners) and `dots/.config/kde-material-you-colors/config.conf` (Cryo colors + `Fidelity` variant).
- **4K Wallpapers & Lockscreens**
  - `dots/.config/quickshell/ii/assets/images/default_wallpaper.png` (3840×2160 Anastasya over Zapolyarny Palace) and `anastasya_aurora_4k.png` (3840×2160 Cryo Aurora emblem).
  - Themed `hyprlock.conf` / `colors.conf` (Zapolyarny Palace subtitle) and `dots-extra/swaylock/config`.
- **Repository & Publishing**
  - Rebranded `setup`, `sdata/lib/dist-determine.sh`, `.github/ISSUE_TEMPLATE/`, `.github/CONTRIBUTING.md`, and `dots/.config/zshrc.d/anastasya.zsh`; removed upstream-only `FUNDING.yml` and bot workflows; included `publish.sh`.

---

## Installation

> **Note:** Requires Hyprland 0.55+ (Lua config support) and Quickshell.

```bash
git clone --recurse-submodules https://github.com/Hinatsumi98/anastasya.git
cd anastasya
./setup install
```

To copy the KDE color scheme if you sync `.local/share` manually:

```bash
mkdir -p ~/.local/share/color-schemes
cp dots/.local/share/color-schemes/AnastasyaCryo.colors ~/.local/share/color-schemes/
```

Useful keybinds after logging in:
- `Super + /` — Open keybind cheatsheet
- `Super + Enter` — Terminal
- `Super + I` — Settings app

---

## Credits & License

- Built on [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland) (`illogical-impulse`) and [Quickshell](https://quickshell.outfoxxed.me/).
- Licensed under the **GNU General Public License v3.0** — see [LICENSE](LICENSE).
