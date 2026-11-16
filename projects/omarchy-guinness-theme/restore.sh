#!/usr/bin/env bash
set -euo pipefail

THEME_NAME="guinness"
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$BASE_DIR/theme/$THEME_NAME"
DEST="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/themes/$THEME_NAME"

if ! command -v omarchy >/dev/null 2>&1; then
  echo "error: omarchy not found on PATH" >&2
  exit 1
fi

if [[ ! -d $SRC ]]; then
  echo "error: theme sources not found at $SRC" >&2
  exit 1
fi

if ! pacman -Qq yaru-icon-theme >/dev/null 2>&1; then
  echo "warning: yaru-icon-theme is not installed; Yaru-yellow icons will not apply" >&2
  echo "  install with: omarchy pkg add yaru-icon-theme" >&2
fi

if [[ -d $DEST ]]; then
  BACKUP="$DEST.bak.$(date +%Y%m%d-%H%M%S)"
  cp -a "$DEST" "$BACKUP"
  echo "Existing theme backed up to $BACKUP"
fi

mkdir -p "$DEST/backgrounds"
cp -a "$SRC"/. "$DEST"/

omarchy theme set "$THEME_NAME"
echo "Guinness theme restored and applied."
