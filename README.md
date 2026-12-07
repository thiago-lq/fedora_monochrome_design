# Fedora Setup

This repository contains the visual customizations I use on Fedora Workstation with GNOME. I put everything in one place so I can restore the look of my desktop after a fresh installation without having to download the same themes or configure everything from scratch.

This is not a complete Fedora post-installation setup. It only covers the appearance of the desktop, leaving applications, drivers, and other system settings up to the user.

## What's included

- Graphite Dark GTK and GNOME Shell themes, including HDPI and XHDPI variants.
- Graphite Dark cursor theme.
- Custom icons based on Papirus.
- Dark appearance with a neutral accent color (Slate).
- Dash to Dock, Blur My Shell, and Hide Top Bar settings.

## Installation

Clone or download this repository and open a terminal in its directory. Run:

```bash
chmod +x install.sh
./install.sh
```

The script installs Papirus, GNOME Tweaks, Dash to Dock, Blur My Shell, and User Themes using DNF. It also copies the themes and icons to the appropriate user directories, applies the appearance settings, and restores the saved extension configurations.

Run the script as your regular user, not with `sudo`. It will request administrator privileges when installing packages.

Log out and back in once the installation is complete.

## GNOME extensions

After logging back in, enable the installed extensions with:

```bash
gnome-extensions enable dash-to-dock@micxgx.gmail.com
gnome-extensions enable blur-my-shell@aunetx
gnome-extensions enable user-theme@gnome-shell-extensions.gcampax.github.com
```

[Hide Top Bar](https://extensions.gnome.org/extension/545/hide-top-bar/) needs to be installed and enabled separately. Its saved settings are already restored by the installation script.

If anything needs adjusting, use GNOME Tweaks or the Extensions app. Keep in mind that themes and extensions may need updates when a new GNOME version is released.

## Repository structure

```text
Fedora_setup/
├── themes/
├── icons/
├── configs/
│   ├── dash-to-dock.ini
│   ├── blur-my-shell.ini
│   └── hide-top-bar.ini
├── install.sh
└── README.md
```

## Credits

The original themes, icons, cursors, and extensions belong to their respective creators and contributors. This repository brings them together with my personal settings for easier installation. Each third-party component remains subject to its original license.
