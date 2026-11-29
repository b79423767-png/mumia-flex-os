#!/bin/bash
set -euo pipefail
mkdir -p live
cd live
lb config --distribution bookworm --architectures i386 --linux-flavours 686-pae --binary-images iso-hybrid --debian-installer live --archive-areas "main contrib non-free-firmware" --bootappend-live "boot=live components locales=pt_BR.UTF-8 keyboard-layouts=br" --iso-application "Mumia Flex OS" --iso-volume "MUMIA_FLEX"
mkdir -p config/package-lists config/includes.chroot/etc/skel/.config/autostart
cat > config/package-lists/flex.list.chroot <<'EOF'
xfce4
xfce4-goodies
lightdm
lightdm-gtk-greeter
policykit-1
mate-polkit
pulseaudio
pavucontrol
firmware-linux-free
firmware-iwlwifi
firmware-realtek
firmware-atheros
fonts-noto-core
mousepad
ristretto
file-roller
udisks2
gvfs
packagekit
gnome-software
firefox-esr
firefox-esr-l10n-pt-br
thunar
xfce4-settings
synaptic
plank
papirus-icon-theme
network-manager-gnome
locales
EOF
cat > config/includes.chroot/etc/skel/.config/autostart/plank.desktop <<'EOF'
[Desktop Entry]
Type=Application
Name=Flex Dock
Exec=plank
EOF
printf 'Múmia Flex OS 1.0\n' > config/includes.chroot/etc/issue
mkdir -p config/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml
cat > config/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xsettings.xml <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xsettings" version="1.0">
 <property name="Net" type="empty">
  <property name="ThemeName" type="string" value="Adwaita"/>
  <property name="IconThemeName" type="string" value="Papirus"/>
 </property>
 <property name="Gtk" type="empty"><property name="FontName" type="string" value="Noto Sans 10"/></property>
</channel>
EOF
mkdir -p config/includes.chroot/usr/share/applications
for entry in 'flex-browser|Flex Browser|firefox-esr|firefox-esr' 'flex-finder|Flex Finder|thunar|system-file-manager' 'flex-settings|Configurações Flex|xfce4-settings-manager|preferences-system' 'flex-store|Flex Store|gnome-software|system-software-install'; do
 IFS='|' read -r id name cmd icon <<< "$entry"
 printf '[Desktop Entry]\nType=Application\nName=%s\nExec=%s\nIcon=%s\nTerminal=false\nCategories=Utility;\n' "$name" "$cmd" "$icon" > "config/includes.chroot/usr/share/applications/$id.desktop"
done
lb build
mkdir -p ../dist
cp ./*.iso ../dist/Mumia-Flex-OS-1.0-i386.iso
cd ../dist
sha256sum *.iso > SHA256SUMS
