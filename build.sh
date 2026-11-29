#!/bin/bash
set -euo pipefail
mkdir -p live
cd live
lb config --distribution bookworm --architectures i386 --linux-flavours 686-pae --binary-images iso-hybrid --debian-installer live --archive-areas "main contrib non-free-firmware" --bootappend-live "boot=live components locales=pt_BR.UTF-8 keyboard-layouts=br" --iso-application "Mumia Flex OS" --iso-volume "MUMIA_FLEX"
mkdir -p config/package-lists config/includes.chroot/etc/skel/.config/autostart
cat > config/package-lists/flex.list.chroot <<'EOF'
task-xfce-desktop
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
printf 'Múmia Flex OS 1.0 experimental\n' > config/includes.chroot/etc/issue
lb build
mkdir -p ../dist
cp ./*.iso ../dist/Mumia-Flex-OS-1.0-i386.iso
cd ../dist
sha256sum *.iso > SHA256SUMS
