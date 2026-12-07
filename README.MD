# Fedora Setup

This repository contains the themes, icons, and cursors I use on my Fedora Workstation with GNOME.

I put everything together in one place so I can easily restore the look of my desktop after a fresh installation without having to download and configure each theme again.

The idea is to keep things simple. This is not a complete Fedora post-installation script, just a collection of visual customizations that I personally enjoy using.

## What's included

- Graphite Dark GTK theme, including HDPI and XHDPI variants.
- Graphite Dark cursor theme.
- A custom icon theme based on Papirus, with monochrome folders and custom application icons.
- A simple Bash script to install the themes and icons.

## Installation

First, make sure Papirus is installed, as the custom icon theme depends on it:

```bash
sudo dnf install papirus-icon-theme
```

Clone or download this repository, open a terminal inside its directory, and run:

```bash
chmod +x install.sh
./install.sh
```

The script copies the files to the following directories:

- `~/.local/share/themes/`
- `~/.local/share/icons/`

Once the installation is complete, use GNOME Tweaks to select the themes, icons, and cursors. If you don't have GNOME Tweaks installed, you can install it with:

```bash
sudo dnf install gnome-tweaks
```

To apply the GNOME Shell theme as well, you will need the User Themes extension.

## Credits

Credit goes to the original creators and contributors of the Graphite themes, Papirus, and the included icons. This repository simply brings these customizations together for personal use and easier installation.