# Omarchy Guinness Theme Backup

Backup of the custom `Guinness` theme for [Omarchy](https://omarchy.org/), so it can be
restored after a laptop reinstall or while switching between machines.

Snapshot taken on 2026-11-16 from `~/.config/omarchy/themes/guinness` on Omarchy 4.5.0-3
(Hyprland 0.56.2).

## Contents

```
theme/guinness/
├── colors.toml                    # palette (dark, gold accent, cream foreground)
├── icons.theme                    # icon theme: Yaru-yellow
└── backgrounds/
    ├── stout-night.svg            # source artwork, 3840×2160
    └── stout-night.png            # rendered background, 3840×2160
```

An Omarchy theme is generated from `colors.toml` when applied: the Hyprland, terminal
(Alacritty, Foot, Ghostty, Kitty), Neovim, VS Code and btop configs are templated from it, so
those generated files are not part of this backup. Only the theme inputs are stored.

## Requirements

- Omarchy with the `omarchy` CLI on `PATH`.
- `yaru-icon-theme` package (provides `Yaru-yellow`, referenced by `icons.theme`).

## Restore

From this directory:

```bash
./restore.sh
```

The script copies `theme/guinness` to `~/.config/omarchy/themes/guinness`, moves any existing
theme directory to a timestamped `.bak` copy first, and applies the theme with
`omarchy theme set guinness`.

Manual equivalent:

```bash
mkdir -p ~/.config/omarchy/themes/guinness
cp -a theme/guinness/. ~/.config/omarchy/themes/guinness/
omarchy theme set guinness
```

## Notes

- The background is a stock-file copy; Omarchy themes it at apply time. To use a different
  background for this theme, drop images in `~/.config/omarchy/backgrounds/guinness/` on the
  target machine.
- `.bak.*` files present in the original theme directory were editing leftovers, not theme
  inputs, and were deliberately left out of this backup.
- If the theme is ever changed locally, re-run the copy and commit the diff here:

  ```bash
  rsync -a --exclude '*.bak.*' ~/.config/omarchy/themes/guinness/ theme/guinness/
  ```
