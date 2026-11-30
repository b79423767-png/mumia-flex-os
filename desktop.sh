#!/bin/bash
set -euo pipefail
D="$1"
S="$D/etc/skel/.config"
X="$S/xfce4/xfconf/xfce-perchannel-xml"
mkdir -p "$X" "$S/autostart" "$S/gtk-3.0" "$D/usr/share/backgrounds/mumia" "$D/usr/share/icons/hicolor/scalable/apps" "$D/usr/share/applications" "$D/usr/local/bin" "$D/etc/lightdm/lightdm.conf.d" "$D/etc/lightdm" "$D/etc/default" "$D/etc/systemd/system/multi-user.target.wants"
cat > "$D/usr/share/backgrounds/mumia/aurora.svg" <<'EOF'
<svg xmlns="http://www.w3.org/2000/svg" width="1920" height="1080" viewBox="0 0 1920 1080">
<defs><linearGradient id="sky" x2="0.9" y2="1"><stop stop-color="#172c64"/><stop offset=".48" stop-color="#5d80c7"/><stop offset="1" stop-color="#f5b9ba"/></linearGradient><linearGradient id="wave" x2=".8" y2="1"><stop stop-color="#eef3ff"/><stop offset=".45" stop-color="#92a7ec"/><stop offset="1" stop-color="#614caa"/></linearGradient><linearGradient id="front" x2=".9" y2="1"><stop stop-color="#4758b2"/><stop offset="1" stop-color="#17284f"/></linearGradient></defs>
<rect width="1920" height="1080" fill="url(#sky)"/><circle cx="1510" cy="210" r="125" fill="#f6e7f4" opacity=".78"/><path d="M0 600 Q420 210 860 550 T1920 440 V1080 H0Z" fill="url(#wave)"/><path d="M0 790 Q450 510 900 740 T1920 575 V1080 H0Z" fill="#95a0df"/><path d="M0 940 Q600 670 1120 890 T1920 740 V1080 H0Z" fill="url(#front)"/>
</svg>
EOF
cat > "$D/usr/share/icons/hicolor/scalable/apps/mumia-flex.svg" <<'EOF'
<svg xmlns="http://www.w3.org/2000/svg" width="128" height="128" viewBox="0 0 128 128"><rect x="8" y="8" width="112" height="112" rx="30" fill="#344a8c"/><path d="M28 89V39L64 66 100 39V89" fill="none" stroke="#f1f5ff" stroke-width="12" stroke-linecap="round" stroke-linejoin="round"/><path d="M28 34H100M43 104H85" stroke="#a2c7ff" stroke-width="5" stroke-linecap="round"/></svg>
EOF
cat > "$X/xsettings.xml" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xsettings" version="1.0">
 <property name="Net" type="empty"><property name="ThemeName" type="string" value="Adwaita"/><property name="IconThemeName" type="string" value="Papirus"/></property>
 <property name="Gtk" type="empty"><property name="FontName" type="string" value="Noto Sans 10"/><property name="CursorThemeName" type="string" value="Adwaita"/></property>
</channel>
EOF
cat > "$X/xfwm4.xml" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfwm4" version="1.0"><property name="general" type="empty">
<property name="theme" type="string" value="Flex-Mac"/><property name="button_layout" type="string" value="CHM|"/><property name="use_compositing" type="bool" value="true"/><property name="show_frame_shadow" type="bool" value="true"/><property name="frame_opacity" type="int" value="95"/><property name="title_font" type="string" value="Noto Sans Bold 10"/>
</property></channel>
EOF
cat > "$S/gtk-3.0/gtk.css" <<'EOF'
headerbar, .titlebar { border-radius: 11px 11px 0 0; }
button { border-radius: 7px; }
entry { border-radius: 7px; }
.xfce4-panel button { border-radius: 8px; padding: 2px 5px; }
.xfce4-panel { background-color: rgba(238, 242, 248, 0.9); color: #263247; }
.xfce4-panel .tasklist { background-color: transparent; }
.xfce4-panel button:checked { background-color: #d4ddf0; }
.xfce4-panel button:hover { background-color: #cbd8eb; }
thunar .sidebar { background-color: #edf1f7; }

EOF
cat > "$X/xfce4-panel.xml" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfce4-panel" version="1.0">
 <property name="configver" type="int" value="2"/>
 <property name="panels" type="array">
  <value type="int" value="1"/>
  <property name="panel-1" type="empty">
   <property name="position" type="string" value="p=6;x=0;y=0"/><property name="position-locked" type="bool" value="true"/><property name="size" type="uint" value="24"/><property name="length" type="uint" value="100"/>
   <property name="plugin-ids" type="array"><value type="int" value="1"/><value type="int" value="2"/><value type="int" value="3"/><value type="int" value="4"/><value type="int" value="5"/><value type="int" value="7"/><value type="int" value="6"/></property>
  </property>
 </property>
 <property name="plugins" type="empty">
  <property name="plugin-1" type="string" value="applicationsmenu"><property name="button-title" type="string" value="Múmia"/><property name="button-icon" type="string" value="mumia-flex"/><property name="show-button-title" type="bool" value="true"/></property>
  <property name="plugin-2" type="string" value="tasklist"/>
  <property name="plugin-3" type="string" value="separator"><property name="expand" type="bool" value="true"/><property name="style" type="uint" value="0"/></property>
  <property name="plugin-4" type="string" value="systray"/>
  <property name="plugin-5" type="string" value="clock"><property name="digital-format" type="string" value="%a %d %b  %H:%M"/></property>
  <property name="plugin-6" type="string" value="actions"/>
  <property name="plugin-7" type="string" value="launcher"><property name="items" type="array"><value type="string" value="flex-control.desktop"/></property></property>
 </property>
</channel>
EOF
for entry in 'flex-browser|Flex Browser|firefox-esr|firefox-esr|Network;WebBrowser;' 'flex-finder|Flex Finder|thunar|system-file-manager|System;FileManager;' 'flex-settings|Configurações Flex|xfce4-settings-manager|preferences-system|Settings;' 'flex-store|Flex Store|synaptic-pkexec|system-software-install|System;PackageManager;' 'flex-appearance|Aparência Flex|flex-appearance|preferences-desktop-theme|Settings;' 'flex-monitor|Monitor do sistema|xfce4-taskmanager|utilities-system-monitor|System;' 'flex-about|Sobre o Múmia Flex OS|flex-about|mumia-flex|System;'; do
 IFS='|' read -r id name cmd icon categories <<< "$entry"
 printf '[Desktop Entry]\nType=Application\nName=%s\nExec=%s\nIcon=%s\nTerminal=false\nCategories=%s\n' "$name" "$cmd" "$icon" "$categories" > "$D/usr/share/applications/$id.desktop"
done
cat > "$D/usr/local/bin/flex-appearance" <<'EOF'
#!/bin/sh
if [ "$(xfconf-query -c xsettings -p /Net/ThemeName)" = Adwaita-dark ]; then
 xfconf-query -c xsettings -p /Net/ThemeName -s Adwaita
 xfconf-query -c xsettings -p /Net/IconThemeName -s Papirus
else
 xfconf-query -c xsettings -p /Net/ThemeName -s Adwaita-dark
 xfconf-query -c xsettings -p /Net/IconThemeName -s Papirus-Dark
fi
EOF
cat > "$D/usr/local/bin/flex-about" <<'EOF'
#!/bin/sh
zenity --info --title="Sobre o Múmia Flex OS" --text="Múmia Flex OS 1.4\nDebian 12 • 32 bits • XFCE\nInterface Flex — Português brasileiro"
EOF
cat > "$D/usr/local/bin/flex-first-login" <<'EOF'
#!/bin/sh
marker="$HOME/.config/mumia-flex-initialized-1.4"
[ -e "$marker" ] && exit 0
for i in $(seq 1 10); do
 keys="$(xfconf-query -c xfce4-desktop -l | grep '/last-image$' || true)"
 if [ -z "$keys" ]; then
  sleep 1
  continue
 fi
 printf '%s\n' "$keys" | while IFS= read -r key; do xfconf-query -c xfce4-desktop -p "$key" -s /usr/share/backgrounds/mumia/aurora.svg || true; done
 xfconf-query -c xfce4-desktop -p /desktop-icons/style -n -t int -s 2 2>/dev/null || xfconf-query -c xfce4-desktop -p /desktop-icons/style -s 2 || true
 touch "$marker"
 break
done
EOF
cat > "$S/autostart/flex-first-login.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Configuração visual Flex
Exec=flex-first-login
OnlyShowIn=XFCE;
EOF
cat > "$D/etc/lightdm/lightdm.conf.d/50-flex.conf" <<'EOF'
[Seat:*]
greeter-session=lightdm-gtk-greeter
user-session=xfce
EOF
cat > "$D/etc/lightdm/lightdm-gtk-greeter.conf" <<'EOF'
[greeter]
background=/usr/share/backgrounds/mumia/aurora.svg
theme-name=Adwaita
icon-theme-name=Papirus
font-name=Noto Sans 11
EOF
printf 'Múmia Flex OS 1.4\n' > "$D/etc/issue"
printf 'LANG=pt_BR.UTF-8\n' > "$D/etc/default/locale"
cat > "$D/usr/local/bin/flex-smoke" <<'EOF'
#!/bin/sh
set -eu
printf 'Flex test service started\n'
if ! /usr/local/bin/flex-image-check; then
 printf 'FLEX_SMOKE_FAILED\n'
 exit 1
fi
printf 'Flex image checks passed, waiting for XFCE\n'
live_home=$(getent passwd flex | cut -d : -f 6)
if [ -z "$live_home" ]; then
 printf 'Live user flex was not created\nFLEX_SMOKE_FAILED\n'
 exit 1
fi
for attempt in $(seq 1 180); do
 if [ "$((attempt % 15))" -eq 1 ]; then
  printf 'LightDM state: '
  systemctl is-active lightdm || true
  loginctl list-sessions --no-legend || true
 fi
 if [ -f "$live_home/.cache/flex-smoke-ok" ]; then
  if ! systemctl is-active --quiet lightdm; then
   printf 'LightDM stopped after the XFCE checks\nFLEX_SMOKE_FAILED\n'
   exit 1
  fi
  cat "$live_home/.cache/flex-smoke.log"
  printf 'FLEX_SMOKE_OK\n'
  exit 0
 fi
 if [ -f "$live_home/.cache/flex-smoke-failed" ]; then
  break
 fi
 sleep 2
done
printf 'Flex graphical verification timed out or failed\n'
systemctl --no-pager status lightdm || true
journalctl -b -u lightdm --no-pager -n 40 || true
for file in /var/log/lightdm/lightdm.log /var/log/lightdm/x-0.log "$live_home/.cache/flex-smoke.log"; do
 if [ -r "$file" ]; then
  printf '\n--- %s ---\n' "$file"
  tail -n 60 "$file"
 fi
done
printf 'FLEX_SMOKE_FAILED\n'
exit 1
EOF
cat > "$D/etc/systemd/system/flex-smoke.service" <<'EOF'
[Unit]
Description=Flex automated boot smoke test
ConditionKernelCommandLine=flex-smoke=1
After=live-config.service
[Service]
Type=simple
StandardOutput=file:/dev/ttyS1
StandardError=inherit
ExecStart=/usr/local/bin/flex-smoke
[Install]
WantedBy=multi-user.target
EOF
ln -s ../flex-smoke.service "$D/etc/systemd/system/multi-user.target.wants/flex-smoke.service"
chmod 755 "$D/usr/local/bin/"flex-*

mkdir -p "$D/etc/firefox-esr" "$D/etc/sysctl.d"
cat > "$D/etc/default/zramswap" <<'EOF'
ALGO=lz4
PERCENT=50
PRIORITY=100
EOF
cat > "$D/etc/sysctl.d/90-flex-memory.conf" <<'EOF'
vm.swappiness=120
vm.page-cluster=0
EOF
mkdir -p "$D/usr/lib/firefox-esr/distribution"
cat > "$D/usr/lib/firefox-esr/distribution/policies.json" <<'EOF'
{
  "policies": {
    "DisableTelemetry": true,
    "FirefoxHome": {
      "TopSites": false,
      "SponsoredTopSites": false,
      "Highlights": false,
      "Pocket": false,
      "SponsoredPocket": false,
      "Snippets": false
    },
    "Preferences": {
      "dom.ipc.processCount": {
        "Value": 2,
        "Status": "default"
      },
      "dom.ipc.processCount.webIsolated": {
        "Value": 2,
        "Status": "default"
      },
      "browser.sessionstore.interval": {
        "Value": 60000,
        "Status": "default"
      }
    }
  }
}
EOF

# Lightweight original traffic-light window decorations.
T="$D/usr/share/themes/Flex-Mac/xfwm4"
mkdir -p "$T"
cat > "$T/themerc" <<'EOF'
active_text_color=#303030
inactive_text_color=#777777
title_alignment=center
button_offset=8
button_spacing=5
full_width_title=true
EOF
python3 - "$T" <<'PY'
import sys, pathlib
p=pathlib.Path(sys.argv[1])
def xpm(name, rows, colors):
    w=len(rows[0]); h=len(rows)
    (p/(name+'.xpm')).write_text('/* XPM */\nstatic char * image[] = {\n'+',\n'.join('"'+v+'"' for v in [f'{w} {h} {len(colors)} 1']+[f'{k} c {v}' for k,v in colors.items()]+rows)+'\n};\n')
for state,bg in [('active','#eeeeee'),('inactive','#e4e4e4')]:
    for n in ['title-1','title-2','title-3','title-4','title-5','top-left','top-right']:
        xpm(n+'-'+state,['.'*8]*28,{'.':bg})
    for n in ['left','right','bottom','bottom-left','bottom-right']:
        xpm(n+'-'+state,['.']*3,{'.':bg})
for button,color in [('close','#ff5f57'),('hide','#febc2e'),('maximize','#28c840'),('menu','#999999'),('shade','#999999'),('stick','#999999')]:
    for state in ['active','inactive','prelight','pressed','toggled-active','toggled-inactive','toggled-prelight','toggled-pressed']:
        rows=[''.join('o' if (x-7.5)**2+(y-13.5)**2<=36 else '.' for x in range(16)) for y in range(28)]
        xpm(button+'-'+state,rows,{'.':'None','o': '#bcbcbc' if 'inactive' in state else color})
PY
# System-wide defaults also apply to users created by the installer.
mkdir -p "$D/etc/xdg/xfce4/xfconf/xfce-perchannel-xml" "$D/etc/xdg/autostart"
cp "$X/"*.xml "$D/etc/xdg/xfce4/xfconf/xfce-perchannel-xml/"
cp "$S/autostart/flex-first-login.desktop" "$D/etc/xdg/autostart/"

# Flex 1.4 desktop enhancements
mkdir -p "$D/usr/local/bin" "$S/autostart" "$S/plank/dock1/launchers"
cat > "$D/usr/local/bin/flex-control" <<'EOF'
#!/bin/sh
choice=$(zenity --list --title="Central de controle Flex" --column="Configuração" "Wi-Fi e rede" "Som" "Bluetooth" "Data e hora" "Aparência" "Tela" "Energia" "Desempenho" --height=400 --width=330) || exit 0
case "$choice" in
 "Wi-Fi e rede") exec nm-connection-editor;;
 Som) exec pavucontrol;;
 Bluetooth) exec blueman-manager;;
 "Data e hora") exec flex-clock;;
 Aparência) exec flex-appearance;;
 Tela) exec xfce4-display-settings;;
 Energia) exec xfce4-power-manager-settings;;
 Desempenho) exec flex-performance;;
esac
EOF
cat > "$D/usr/local/bin/flex-performance" <<'EOF'
#!/bin/sh
mode=$(zenity --list --title="Desempenho" --column="Modo" "Visual Flex" "Leve (sem transparências)" --height=220) || exit 0
case "$mode" in
 "Visual Flex") enabled=true;;
 "Leve (sem transparências)") enabled=false;;
 *) exit 0;;
esac
xfconf-query -c xfwm4 -p /general/use_compositing -s "$enabled" ||
 xfconf-query -c xfwm4 -p /general/use_compositing -n -t bool -s "$enabled"
EOF
cat > "$D/usr/local/bin/flex-clock" <<'EOF'
#!/bin/sh
choice=$(zenity --list --title="Data e hora" --column="Opção" "Sincronizar automaticamente" "Ajustar data e hora" "Fuso horário de Brasília") || exit 0
case "$choice" in
 "Sincronizar automaticamente") pkexec timedatectl set-ntp true;;
 "Fuso horário de Brasília") pkexec timedatectl set-timezone America/Sao_Paulo;;
 "Ajustar data e hora")
 day=$(zenity --calendar --date-format=%Y-%m-%d) || exit 0
 time=$(zenity --entry --title="Hora" --text="Hora no formato HH:MM:SS" --entry-text="$(date +%H:%M:%S)") || exit 0
 pkexec timedatectl set-ntp false && pkexec timedatectl set-time "$day $time";;
esac
EOF
cat > "$D/usr/local/bin/flex-session" <<'EOF'
#!/bin/sh
config_dir="${XDG_CONFIG_HOME:-$HOME/.config}"
dock="$config_dir/plank/dock1"
if [ ! -d "$dock/launchers" ]; then
 mkdir -p "$dock"
 cp -R /etc/skel/.config/plank/dock1/launchers "$dock/"
fi
schema=net.launchpad.plank.dock.settings:/net/launchpad/plank/docks/dock1/
if [ ! -e "$dock/.flex-configured" ]; then
 if gsettings set "$schema" zoom-enabled true &&
    gsettings set "$schema" zoom-percent 130 &&
    gsettings set "$schema" icon-size 40; then
  touch "$dock/.flex-configured"
 fi
fi
exec plank
EOF
cat > "$D/usr/local/bin/flex-live-shortcut" <<'EOF'
#!/bin/sh
set -eu
grep -qw 'boot=live' /proc/cmdline || exit 0
xdg-user-dirs-update
desktop=$(xdg-user-dir DESKTOP)
if [ -z "$desktop" ] || [ "$desktop" = "$HOME" ]; then
 desktop="$HOME/Área de trabalho"
 mkdir -p "$desktop"
 xdg-user-dirs-update --set DESKTOP "$desktop"
fi

mkdir -p "$desktop"
install -m 755 /usr/share/mumia-flex/flex-install.desktop "$desktop/flex-install.desktop"
EOF
cat > "$D/usr/local/bin/flex-install" <<'EOF'
#!/bin/sh
if grep -qw 'boot=live' /proc/cmdline && command -v debian-installer-launcher >/dev/null; then
 if debian-installer-launcher live; then
  exit 0
 fi
fi
exec zenity --error --title="Instalar no disco" --text="O instalador não abriu nesta sessão. Reinicie pelo pendrive e escolha Instalação gráfica no menu de boot."
EOF
for entry in 'flex-control|Central de controle|flex-control|preferences-system' 'flex-clock|Data e hora|flex-clock|preferences-system-time'; do
 IFS='|' read -r id name cmd icon <<< "$entry"
 printf '[Desktop Entry]\nType=Application\nName=%s\nExec=%s\nIcon=%s\nTerminal=false\nCategories=Settings;\n' "$name" "$cmd" "$icon" > "$D/usr/share/applications/$id.desktop"
done
for panel_dir in "$S/xfce4/panel" "$D/etc/xdg/xfce4/panel"; do
 mkdir -p "$panel_dir/launcher-7"
 cp "$D/usr/share/applications/flex-control.desktop" "$panel_dir/launcher-7/"
done
mkdir -p "$D/usr/share/mumia-flex"
cat > "$D/usr/share/mumia-flex/flex-install.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Instalar no disco
Exec=flex-install
Icon=system-software-install
Terminal=false
EOF
for app in flex-finder flex-browser flex-store flex-settings flex-appearance flex-control; do
 printf '[PlankDockItemPreferences]\nLauncher=file:///usr/share/applications/%s.desktop\n' "$app" > "$S/plank/dock1/launchers/$app.dockitem"
done
cat > "$S/autostart/flex-session.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Flex Dock
Exec=flex-session
OnlyShowIn=XFCE;
EOF
cat > "$S/autostart/flex-live-shortcut.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Atalho de instalação Flex
Exec=flex-live-shortcut
OnlyShowIn=XFCE;
EOF
cp "$S/autostart/flex-session.desktop" "$S/autostart/flex-live-shortcut.desktop" "$D/etc/xdg/autostart/"
chmod 755 "$D/usr/local/bin/"flex-*
cat > "$D/usr/local/bin/flex-graphical-smoke" <<'EOF'
#!/bin/sh
set -eu
grep -qw 'flex-smoke=1' /proc/cmdline || exit 0

wait_for_window() {
 for attempt in $(seq 1 75); do
  for window in $(xprop -root _NET_CLIENT_LIST | grep -o '0x[0-9a-fA-F]*'); do
   if xprop -id "$window" WM_CLASS | grep -qi "$1"; then
    return 0
   fi
  done
  sleep 1
 done
 printf 'Window did not appear: %s\n' "$1"
 return 1
}

mkdir -p "$HOME/.cache"
exec > "$HOME/.cache/flex-smoke.log" 2>&1
trap 'if [ "$?" -ne 0 ]; then touch "$HOME/.cache/flex-smoke-failed"; fi' EXIT
printf "Waiting for the desktop shortcut and Plank\n"
uid=$(id -u)
for attempt in $(seq 1 45); do
 if [ -x "$(xdg-user-dir DESKTOP)/flex-install.desktop" ] &&
    pgrep -u "$uid" -x xfdesktop >/dev/null &&
    pgrep -u "$uid" -x xfce4-panel >/dev/null &&
    pgrep -u "$uid" -x plank >/dev/null; then
  break
 fi
 sleep 1
done
shortcut="$(xdg-user-dir DESKTOP)/flex-install.desktop"
if [ ! -x "$shortcut" ] || ! grep -qx 'Exec=flex-install' "$shortcut"; then
 printf 'Install shortcut is missing, not executable, or points to the wrong app: %s\n' "$shortcut"
 exit 1
fi
for process in xfdesktop xfce4-panel plank; do
 if ! pgrep -u "$uid" -x "$process" >/dev/null; then
  printf 'Desktop process did not start: %s\n' "$process"
  exit 1
 fi
done
printf 'Desktop, panel, Dock and install shortcut are ready\n'

printf "Opening Thunar\n"
thunar "$HOME" &
wait_for_window thunar
printf "Opening Mousepad\n"
mousepad &
wait_for_window mousepad
printf "Opening Firefox ESR\n"
firefox-esr about:blank &
wait_for_window firefox
touch "$HOME/.cache/flex-smoke-ok"
EOF
chmod 755 "$D/usr/local/bin/flex-graphical-smoke"
cat > "$D/etc/xdg/autostart/flex-graphical-smoke.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Teste da sessão Flex
Exec=flex-graphical-smoke
OnlyShowIn=XFCE;
EOF
cat > "$D/usr/local/bin/flex-image-check" <<'EOF'
#!/bin/sh
set -eu
export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
[ "$(dpkg --print-architecture)" = i386 ]
for app in firefox-esr thunar synaptic-pkexec xfce4-settings-manager lightdm plank flex-control flex-clock flex-install debian-installer-launcher mousepad ristretto file-roller xfce4-taskmanager nm-connection-editor pavucontrol blueman-manager xfce4-display-settings xfce4-power-manager-settings; do
 command -v "$app" >/dev/null || { printf 'Missing command: %s\n' "$app"; exit 1; }
done
for file in /usr/share/backgrounds/mumia/aurora.svg \
 /usr/share/icons/hicolor/scalable/apps/mumia-flex.svg \
 /usr/share/themes/Flex-Mac/xfwm4/close-active.xpm \
 /etc/xdg/xfce4/panel/launcher-7/flex-control.desktop \
 /etc/skel/.config/plank/dock1/launchers/flex-finder.dockitem \
 /usr/share/mumia-flex/flex-install.desktop; do
 [ -s "$file" ] || { printf 'Missing file: %s\n' "$file"; exit 1; }
done
EOF
chmod 755 "$D/usr/local/bin/flex-image-check"
