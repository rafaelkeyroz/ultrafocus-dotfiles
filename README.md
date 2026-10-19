# Ultrafocus

My personal, minimal Hyprland rice for Fedora Linux.

## Components

- Hyprland — Wayland compositor
- Waybar — Status bar
- Kitty — Terminal
- Wofi — Application launcher
- Thunar — File manager
- Fastfetch — System information
- Swaybg — Wallpapers
- YAD — Volume popup

## Installation

Clone this repository:

    git clone https://github.com/rafaelqueiirooz/ultrafocus-dotfiles.git
    cd ultrafocus-dotfiles

Copy the configuration files:

    cp -r hypr kitty waybar wofi fastfetch ~/.config/
    mkdir -p ~/.local/bin
    cp scripts/* ~/.local/bin/
    chmod +x ~/.local/bin/ultrafocus-*

Review monitor names and wallpaper paths in hypr/hyprland.lua before starting Hyprland.

## Notes

- Tested with Hyprland 0.56.2 on Fedora 44.
- Monitor configuration is specific to the ThinkPad T14 and LG UltraGear.
- Wallpapers, fonts and GTK themes must be installed separately.
