#!/bin/bash
LOCAL_DESKTOP="$HOME/.local/share/applications/mencos-start.desktop"
mkdir -p "$HOME/.local/share/applications"
cp -f /usr/share/applications/mencos-start.desktop "$LOCAL_DESKTOP"
sed -i 's#Icon=.*#Icon=/usr/share/pixmaps/mencos-banana-open.png#' "$LOCAL_DESKTOP"
xfce4-panel -r 2>/dev/null &
xfce4-popup-applicationsmenu 2>/dev/null
sleep 1.5
sed -i 's#Icon=.*#Icon=/usr/share/pixmaps/mencos-banana-closed.png#' "$LOCAL_DESKTOP"
xfce4-panel -r 2>/dev/null &
