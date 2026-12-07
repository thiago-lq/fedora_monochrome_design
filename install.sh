#!/usr/bin/env bash

set -e

cd "$(dirname "$0")"

# Install dependencies and extensions
sudo dnf install -y \
    papirus-icon-theme \
    gnome-tweaks \
    gnome-shell-extension-dash-to-dock \
    gnome-shell-extension-blur-my-shell \
    gnome-shell-extension-user-theme

# Create directories
mkdir -p ~/.local/share/icons
mkdir -p ~/.local/share/themes

# Install themes and icons
cp -a themes/. ~/.local/share/themes/
cp -a icons/. ~/.local/share/icons/

# Apply themes and icons
gsettings set org.gnome.desktop.interface gtk-theme 'Graphite-Dark'
gsettings set org.gnome.desktop.interface icon-theme 'Apps-Folders'
gsettings set org.gnome.desktop.interface cursor-theme 'Graphite-dark-cursors'

# Configure system appearance
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
gsettings set org.gnome.desktop.interface accent-color 'slate'

# Apply GNOME Shell theme
dconf write /org/gnome/shell/extensions/user-theme/name "'Graphite-dark'"

# Restore extensions settings
dconf load /org/gnome/shell/extensions/dash-to-dock < configs/dash-to-dock.ini
dconf load /org/gnome/shell/extensions/hidetopbar < configs/hide-top-bar.ini
dconf load /org/gnome/shell/extensions/blur-my-shell < configs/blur-my-shell.ini

echo "Customization installed successfully!"
echo "Please log out and log back in."
