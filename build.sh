#!/bin/bash
set -euo pipefail
export LC_ALL=C
ROOT="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$ROOT/live"
cd "$ROOT/live"
lb config --distribution bookworm --architectures i386 --linux-flavours 686-pae --binary-image iso-hybrid --bootloaders syslinux --debian-installer live --debian-installer-gui true --archive-areas "main contrib non-free-firmware" --firmware-chroot true --firmware-binary true --bootappend-live "boot=live components locales=pt_BR.UTF-8 keyboard-layouts=br username=flex hostname=mumia-flex" --bootappend-install "locale=pt_BR.UTF-8 keymap=br" --iso-application "Mumia Flex OS" --iso-volume "MUMIA_FLEX"
mkdir -p config/package-lists config/includes.chroot
cat > config/package-lists/flex.list.chroot <<'EOF'
xserver-xorg
xfce4
xfce4-terminal
xfce4-taskmanager
xdg-user-dirs
x11-utils
xfce4-pulseaudio-plugin
xfce4-power-manager
xfce4-notifyd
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
firefox-esr
firefox-esr-l10n-pt-br
thunar
xfce4-settings
synaptic
papirus-icon-theme
network-manager-gnome
locales
dbus-x11
sudo
bluez
blueman
zram-tools
zenity
plank
systemd-timesyncd
debian-installer-launcher
python3
EOF
bash "$ROOT/desktop.sh" "$PWD/config/includes.chroot"
mkdir -p config/hooks/live
cat > config/hooks/live/0990-flex-image-check.hook.chroot <<'EOF'
#!/bin/sh
exec /usr/local/bin/flex-image-check
EOF
chmod 755 config/hooks/live/0990-flex-image-check.hook.chroot
lb build
mkdir -p "$ROOT/dist"
cp ./*.iso "$ROOT/dist/Mumia-Flex-OS-1.4-i386.iso"
cd "$ROOT/dist"
sha256sum *.iso > SHA256SUMS
