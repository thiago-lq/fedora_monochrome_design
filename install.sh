#!/usr/bin/env bash

set -e

cd "$(dirname "$0")"

# Install dependencies
sudo dnf install -y papirus-icon-theme

# Create directories
mkdir -p ~/.local/share/themes
mkdir -p ~/.local/share/icons

# Install themes and icons
cp -a themes/. ~/.local/share/themes/
cp -a icons/. ~/.local/share/icons/

# Apply customizations
gsettings set org.gnome.desktop.interface gtk-theme 'Graphite-Dark'
gsettings set org.gnome.desktop.interface icon-theme 'apps_pastas'
gsettings set org.gnome.desktop.interface cursor-theme 'Graphite-dark-cursors'
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'

echo "Themes and icons installed successfully!"

