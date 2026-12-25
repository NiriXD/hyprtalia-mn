#!/usr/bin/env bash
set -e

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.hyprtalia_backup_$(date +%Y%m%d_%H%M%S)"

ask() {
    read -r -p "$1 [y/N]: " ans
    [[ "$ans" =~ ^[Yy]$ ]]
}

backup_item() {
    local target="$1"
    if [ -e "$target" ]; then
        mkdir -p "$BACKUP_DIR"
        cp -rf "$target" "$BACKUP_DIR/"
    fi
}

echo "========================================"
echo "       Hyprtalia Interactive Installer  "
echo "========================================"
echo ""

if ask "Install required Arch packages via pacman (hyprland, waybar, rofi, foot, fish, starship, hyprlock, hyprsunset, swaybg, mako, grim, slurp, cava, fastfetch, pcmanfm)?"; then
    sudo pacman -S --needed hyprland waybar rofi foot fish starship hyprlock hyprsunset swaybg mako grim slurp cava fastfetch pcmanfm
fi

echo ""
echo "--- Configs ---"
mkdir -p "$HOME/.config"

for item in "$DIR/.config/"*; do
    name="$(basename "$item")"
    if ask "Overwrite ~/.config/$name?"; then
        backup_item "$HOME/.config/$name"
        rm -rf "$HOME/.config/$name"
        cp -rf "$item" "$HOME/.config/"
        echo "  -> Installed $name"
    else
        echo "  -> Skipped $name"
    fi
done

echo ""
echo "--- Fonts & Wallpapers ---"

if [ -d "$DIR/.local/share/fonts" ] && ask "Install MapleMono font to ~/.local/share/fonts?"; then
    mkdir -p "$HOME/.local/share/fonts"
    cp -rf "$DIR/.local/share/fonts/"* "$HOME/.local/share/fonts/"
    fc-cache -fv >/dev/null
    echo "  -> Fonts installed and cache updated"
fi

if [ -d "$DIR/Pictures/Wallpapers" ] && ask "Copy wallpapers to ~/Pictures/Wallpapers?"; then
    mkdir -p "$HOME/Pictures/Wallpapers"
    cp -rf "$DIR/Pictures/Wallpapers/"* "$HOME/Pictures/Wallpapers/"
    echo "  -> Wallpapers copied"
fi

echo ""
if [ -d "$BACKUP_DIR" ]; then
    echo "==> Backed up overwritten configs to: $BACKUP_DIR"
fi

if command -v hyprctl >/dev/null 2>&1; then
    if ask "Reload Hyprland now?"; then
        hyprctl reload || true
    fi
fi

echo ""
echo "==> Installation complete!"
