# Niri WM config

This is a [niri](https://niri-wm.github.io/niri/) config, a scrollable tiling Wayland compositor.
Key bindings and column behaviour mirror the OmniWM config used on macOS.

## Packages

```bash
# base: wm, login, bar, lock, idle
niri-git                # until a release ships ext-image-copy-capture (screen sharing)
xwayland-satellite      # X11 apps, started on demand by niri
greetd
greetd-tuigreet
waybar                  # >= 0.16 for the niri workspace taskbar
swaybg
swayidle
swaylock-effects

# notifications and OSD
avizo
swaync

# launcher, logout menu
rofi
rofi-calc
rofi-emoji
wlogout

# settings and wallpaper
azote
nwg-look

# gtk auth window
polkit-gnome

# portals (file dialogs, screen sharing)
xdg-desktop-portal
xdg-desktop-portal-gtk
xdg-desktop-portal-wlr  # >= 0.8 for ext-image-copy-capture

# utilities
blueberry
clipman
imagemagick             # color picker
jq                      # dropdown terminal and recorder
pavucontrol
playerctl
psmisc                  # killall
wl-clipboard

# screenshot and recorder
grim
slurp
wf-recorder

# general apps
alacritty
```

## Extra settings

- `/etc/greetd/config.toml`: start `niri-session` (copy in [etc/greetd/config.toml](../etc/greetd/config.toml)).
- Screen sharing uses `xdg-desktop-portal-wlr` with a rofi source picker
  (`~/.config/xdg-desktop-portal/niri-portals.conf` and `~/.config/xdg-desktop-portal-wlr/config`).
  `xdg-desktop-portal-gnome` is not used, as it pulls nautilus and a file indexer.
