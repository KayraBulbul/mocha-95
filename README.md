# Mocha 95

An Omarchy theme: Catppuccin Mocha colours with a mid-90s desktop look. Square
thick window frames, accent title bars on floating windows, a bar of boxed
cells, a pixel font and pixel app icons, a squared-off Ardia, and a coffee
mug for the fetch logo.

Everything retro applies only while this theme is set. Switching to any other
theme puts the font, icons, browser and fetch logo back as they were.

## Install

```bash
git clone git@github.com:KayraBulbul/mocha-95.git ~/Work/mocha-95
~/Work/mocha-95/install
omarchy theme set mocha-95
```

`install` symlinks the theme, the bar plugin and the theme-set hook into
`~/.config/omarchy`, and downloads Terminess Nerd Font into
`~/.local/share/fonts/mocha-95`. It needs `uv`, which runs `align-font` to
move the font's `~` down to the middle of the line and center its icons.

## What is where

| File | What it styles |
|---|---|
| `colors.toml`, `neovim.lua`, `vscode.json`, `ghostty.conf` | The palette, the same as Catppuccin |
| `hyprland.lua` | Window frames and floating title bars |
| `shell.toml` | Bar, menus, launcher, notifications, lock screen |
| `plugin/` | The boxed cells on the bar |
| `hook` | Font, icons, Ardia and fetch logo, on entering and leaving |
| `ardia.json` | Ardia's colours, fonts and corners |
| `about.txt` | The fetch logo |
| `align-font` | Moves `~` down and centers icons in the font files, at install |
| `backgrounds/` | Pixel-art wallpapers from Wallhaven |

## Limits

- Leaving restores the font by name with `omarchy font set`, which rewrites each
  terminal's font setting. A terminal config with extra fallback fonts would
  lose them.
- A font, icon set, Ardia theme or fetch logo you pick while on Mocha 95
  is kept on leaving, in place of the one from before.
