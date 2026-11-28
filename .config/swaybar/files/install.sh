#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

sudo pacman -S --needed i3status-rust swaync fuzzel blueman network-manager-applet \
    pavucontrol brightnessctl playerctl pacman-contrib ttf-jetbrains-mono-nerd \
    swayidle swaylock foot

mkdir -p ~/.config/i3status-rust
cp config.toml ~/.config/i3status-rust/config.toml
install -m 755 powermenu.sh ~/.config/i3status-rust/powermenu.sh

echo
echo "Done. Now paste sway-snippet.conf into ~/.config/sway/config and reload (Mod+Shift+c)."
echo "Test the bar config on its own with:  i3status-rs ~/.config/i3status-rust/config.toml"
