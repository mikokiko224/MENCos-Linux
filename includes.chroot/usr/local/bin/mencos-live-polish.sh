#!/bin/bash
sleep 4
mkdir -p "$HOME/Obrazy" "$HOME/Pictures" "$HOME/.config/xfce4/panel/launcher-1"
cp -n /usr/share/backgrounds/xfce/mencos-*.png "$HOME/Obrazy/" 2>/dev/null
cp -n /usr/share/backgrounds/xfce/mencos-*.png "$HOME/Pictures/" 2>/dev/null
cp -f /usr/share/applications/mencos-start.desktop "$HOME/.config/xfce4/panel/launcher-1/mencos-start.desktop" 2>/dev/null
cp -f /etc/skel/Desktop/trener-inf02.desktop /etc/skel/Desktop/Instrukcja-INF02.txt "$HOME/Desktop/" 2>/dev/null
chmod +x "$HOME/Desktop/trener-inf02.desktop" 2>/dev/null

for d in "$HOME/Desktop"/*.desktop; do
  if [ -f "$d" ] && grep -qi "calamares\|debian" "$d"; then
    sed -i 's#Name=.*#Name=Zainstaluj MENCos#g; s#Name\[pl\]=.*#Name[pl]=Zainstaluj MENCos#g; s#Icon=.*#Icon=/usr/share/pixmaps/mencos-installer.png#g' "$d"
  fi
done

WALL="/usr/share/backgrounds/xfce/mencos-tapeta1.png"
for prop in $(xfconf-query -c xfce4-desktop -l); do
  case "$prop" in
    *last-image|*image-path)
      xfconf-query -c xfce4-desktop -p "$prop" -s "$WALL" 2>/dev/null
      ;;
  esac
done
for m in monitor0 monitorVirtual1 monitorVirtual-1 monitorHDMI-1 monitoreDP-1; do
  xfconf-query -c xfce4-desktop -p "/backdrop/screen0/$m/workspace0/last-image" -n -t string -s "$WALL" 2>/dev/null
  xfconf-query -c xfce4-desktop -p "/backdrop/screen0/$m/workspace0/image-style" -n -t int -s 4 2>/dev/null
done
xfdesktop --reload 2>/dev/null
