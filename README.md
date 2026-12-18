<div align="center">
  <h1>❄ Anastasya — Hyprland & Quickshell Dotfiles ❄</h1>
  <p><em>A dark, moody Snezhnaya / Cryo Archon (Genshin Impact) desktop rice built on Hyprland + Quickshell.</em></p>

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

**Anastasya** is a custom Cryo-themed edition of [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland) (`illogical-impulse` / Quickshell), redesigned around obsidian-navy glass surfaces, glacial Cryo blue highlights, imperial amethyst gradients, and subtle Fatui crimson accents.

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

## Included Customizations

- **Hyprland (Lua) & Matugen:** Dual-tone Cryo-to-amethyst active borders (`#9BD4FF` → `#C19AE0`), Fatui crimson pinned window borders, obsidian backdrop, tuned blur/shadow depth, and matching `matugen` templates that preserve the gradient across wallpaper changes.
- **Quickshell (`ii`):** Full Material 3 & ANSI 16 Cryo palette in `Appearance.qml`, floating frosted-glass bar, custom `anastasya-symbolic.svg` Cryo emblem, `"Burn away the old world for me."` clock quote, and an `ii-Anastasya.md` sidebar AI persona.
- **Wallpapers (4K 3840×2160):**
  - `dots/.config/quickshell/ii/assets/images/default_wallpaper.png` — Anastasya overlooking Zapolyarny Palace under Snezhnaya's aurora.
  - `dots/.config/quickshell/ii/assets/images/anastasya_aurora_4k.png` — Minimalist dark Cryo Aurora & Palestar Emblem variant.
- **Lockscreens, Launcher & Logout:** Themed `hyprlock.conf` (with Zapolyarny Palace subtitle), `hyprlock/colors.conf`, `dots-extra/swaylock/config`, `fuzzel`, and `wlogout`.
- **Terminals, Prompt & Qt/KDE:** Synchronized Cryo schemes for `kitty`, `foot`, `konsole` (`Anastasya.colorscheme`), `starship.toml`, `kdeglobals`, and `Kvantum/MaterialAdw`.

---

## Installation

> **Note:** Requires Hyprland 0.55+ (Lua config support) and Quickshell.

```bash
git clone --recurse-submodules https://github.com/Hinatsumi98/anastasya.git
cd anastasya
./setup install
```

Useful keybinds after logging in:
- `Super + /` — Open keybind cheatsheet
- `Super + Enter` — Terminal
- `Super + I` — Settings app

---

## Credits & License

- Built on [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland) (`illogical-impulse`) and [Quickshell](https://quickshell.outfoxxed.me/).
- Licensed under the **GNU General Public License v3.0** — see [LICENSE](LICENSE).
