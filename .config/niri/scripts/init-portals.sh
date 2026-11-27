#!/bin/sh
set -eu

# Portal processes keep the environment and backend choices from their startup.
# Refresh them only after this Niri session has exported its display variables.
: "${WAYLAND_DISPLAY:?Run this from the active Niri session}"
dbus-update-activation-environment --systemd \
    DISPLAY WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE NIRI_SOCKET

systemctl --user reset-failed \
    xdg-desktop-portal.service \
    xdg-desktop-portal-gnome.service \
    xdg-desktop-portal-gtk.service
systemctl --user restart \
    xdg-desktop-portal-gnome.service \
    xdg-desktop-portal-gtk.service
systemctl --user restart xdg-desktop-portal.service
