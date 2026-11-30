#!/bin/bash
set -euo pipefail
D="$1"
S="$D/etc/skel/.config"
X="$S/xfce4/xfconf/xfce-perchannel-xml"
mkdir -p "$X" "$S/autostart" "$S/gtk-3.0" "$D/usr/share/backgrounds/mumia" "$D/usr/share/icons/hicolor/scalable/apps" "$D/usr/share/applications" "$D/usr/local/bin" "$D/etc/lightdm/lightdm.conf.d" "$D/etc/lightdm" "$D/etc/default" "$D/etc/systemd/system/graphical.target.wants"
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
<property name="theme" type="string" value="Flex-Mac"/><property name="button_layout" type="string" value="CHM|"/><property name="use_compositing" type="bool" value="true"/><property name="show_frame_shadow" type="bool" value="false"/><property name="title_font" type="string" value="Noto Sans Bold 10"/>
</property></channel>
EOF
cat > "$S/gtk-3.0/gtk.css" <<'EOF'
headerbar, .titlebar { border-radius: 11px 11px 0 0; }
button { border-radius: 7px; }
entry { border-radius: 7px; }
.xfce4-panel button { border-radius: 8px; padding: 2px 5px; }
.xfce4-panel { background-color: #eef2f8; color: #263247; }
.xfce4-panel button:hover { background-color: #cbd8eb; }
thunar .sidebar { background-color: #edf1f7; }

EOF
cat > "$X/xfce4-panel.xml" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfce4-panel" version="1.0">
 <property name="configver" type="int" value="2"/>
 <property name="panels" type="array">
  <value type="int" value="1"/><value type="int" value="2"/>
  <property name="panel-1" type="empty">
   <property name="position" type="string" value="p=6;x=0;y=0"/><property name="position-locked" type="bool" value="true"/><property name="size" type="uint" value="24"/><property name="length" type="uint" value="100"/>
   <property name="plugin-ids" type="array"><value type="int" value="1"/><value type="int" value="2"/><value type="int" value="3"/><value type="int" value="4"/><value type="int" value="5"/><value type="int" value="6"/></property>
  </property>
  <property name="panel-2" type="empty">
   <property name="position" type="string" value="p=10;x=0;y=0"/><property name="position-locked" type="bool" value="true"/><property name="size" type="uint" value="46"/><property name="length" type="uint" value="15"/><property name="length-adjust" type="bool" value="true"/><property name="autohide-behavior" type="uint" value="0"/><property name="enter-opacity" type="uint" value="100"/><property name="leave-opacity" type="uint" value="100"/>
   <property name="plugin-ids" type="array"><value type="int" value="7"/><value type="int" value="8"/><value type="int" value="9"/><value type="int" value="10"/><value type="int" value="11"/><value type="int" value="12"/></property>
  </property>
 </property>
 <property name="plugins" type="empty">
  <property name="plugin-1" type="string" value="applicationsmenu"><property name="button-title" type="string" value="Múmia"/><property name="button-icon" type="string" value="mumia-flex"/><property name="show-button-title" type="bool" value="true"/></property>
  <property name="plugin-2" type="string" value="tasklist"/>
  <property name="plugin-3" type="string" value="separator"><property name="expand" type="bool" value="true"/><property name="style" type="uint" value="0"/></property>
  <property name="plugin-4" type="string" value="systray"/>
  <property name="plugin-5" type="string" value="clock"><property name="digital-format" type="string" value="%a %d %b  %H:%M"/></property>
  <property name="plugin-6" type="string" value="actions"/>
  <property name="plugin-7" type="string" value="showdesktop"/>
  <property name="plugin-8" type="string" value="launcher"><property name="items" type="array"><value type="string" value="flex-finder.desktop"/></property></property>
  <property name="plugin-9" type="string" value="launcher"><property name="items" type="array"><value type="string" value="flex-browser.desktop"/></property></property>
  <property name="plugin-10" type="string" value="launcher"><property name="items" type="array"><value type="string" value="flex-store.desktop"/></property></property>
  <property name="plugin-11" type="string" value="launcher"><property name="items" type="array"><value type="string" value="flex-settings.desktop"/></property></property>
  <property name="plugin-12" type="string" value="launcher"><property name="items" type="array"><value type="string" value="flex-appearance.desktop"/></property></property>
 </property>
</channel>
EOF
for entry in 'flex-browser|Flex Browser|firefox-esr|firefox-esr|Network;WebBrowser;' 'flex-finder|Flex Finder|thunar|system-file-manager|System;FileManager;' 'flex-settings|Configurações Flex|xfce4-settings-manager|preferences-system|Settings;' 'flex-store|Flex Store|synaptic-pkexec|system-software-install|System;PackageManager;' 'flex-appearance|Aparência Flex|flex-appearance|preferences-desktop-theme|Settings;' 'flex-about|Sobre o Múmia Flex OS|flex-about|mumia-flex|System;'; do
 IFS='|' read -r id name cmd icon categories <<< "$entry"
 printf '[Desktop Entry]\nType=Application\nName=%s\nExec=%s\nIcon=%s\nTerminal=false\nCategories=%s\n' "$name" "$cmd" "$icon" "$categories" > "$D/usr/share/applications/$id.desktop"
done
for pair in '8 flex-finder' '9 flex-browser' '10 flex-store' '11 flex-settings' '12 flex-appearance'; do
 read -r number app <<< "$pair"
 mkdir -p "$S/xfce4/panel/launcher-$number"
 cp "$D/usr/share/applications/$app.desktop" "$S/xfce4/panel/launcher-$number/"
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
zenity --info --title="Sobre o Múmia Flex OS" --text="Múmia Flex OS 1.3\nDebian 12 • 32 bits • XFCE\nInterface Flex — Português brasileiro"
EOF
cat > "$D/usr/local/bin/flex-first-login" <<'EOF'
#!/bin/sh
marker="$HOME/.config/mumia-flex-initialized-1.3"
[ -e "$marker" ] && exit 0
for i in $(seq 1 30); do
 sleep 2
 keys="$(xfconf-query -c xfce4-desktop -l | grep '/last-image$' || true)"
 [ -n "$keys" ] || continue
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
printf 'Múmia Flex OS 1.3\n' > "$D/etc/issue"
printf 'LANG=pt_BR.UTF-8\n' > "$D/etc/default/locale"
cat > "$D/usr/local/bin/flex-smoke" <<'EOF'
#!/bin/sh
set -eu
[ "$(dpkg --print-architecture)" = i386 ]
for app in firefox-esr thunar synaptic-pkexec xfce4-settings-manager lightdm; do command -v "$app" >/dev/null; done
systemctl is-active --quiet lightdm
printf 'FLEX_SMOKE_OK\n' > /dev/ttyS0
EOF
cat > "$D/etc/systemd/system/flex-smoke.service" <<'EOF'
[Unit]
Description=Flex automated boot smoke test
ConditionKernelCommandLine=flex-smoke=1
After=display-manager.service
[Service]
Type=oneshot
ExecStart=/usr/local/bin/flex-smoke
[Install]
WantedBy=graphical.target
EOF
ln -s ../flex-smoke.service "$D/etc/systemd/system/graphical.target.wants/flex-smoke.service"
chmod 755 "$D/usr/local/bin/"flex-*

mkdir -p "$D/etc/firefox-esr" "$D/etc/sysctl.d"
cat > "$D/etc/default/zramswap" <<'EOF'
ALGO=lz4
PERCENT=50
PRIORITY=100
EOF
cat > "$D/etc/sysctl.d/90-flex-memory.conf" <<'EOF'
vm.swappiness=100
vm.page-cluster=0
EOF
mkdir -p "$D/usr/lib/firefox-esr/distribution"
cat > "$D/usr/lib/firefox-esr/distribution/policies.json" <<'EOF'
{"policies":{"DisableTelemetry":true,"Preferences":{"dom.ipc.processCount":{"Value":2,"Status":"default"},"browser.sessionstore.interval":{"Value":60000,"Status":"default"}}}}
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
mkdir -p "$D/etc/xdg/xfce4/xfconf/xfce-perchannel-xml" "$D/etc/xdg/autostart" "$D/etc/xdg/xfce4/panel"
cp "$X/"*.xml "$D/etc/xdg/xfce4/xfconf/xfce-perchannel-xml/"
cp -r "$S/xfce4/panel/"* "$D/etc/xdg/xfce4/panel/"
cp "$S/autostart/flex-first-login.desktop" "$D/etc/xdg/autostart/"

# Flex 1.3 desktop enhancements
mkdir -p "$D/usr/local/bin" "$S/autostart" "$S/plank/dock1/launchers"
cat > "$D/usr/local/bin/flex-control" <<'EOF'
#!/bin/sh
choice=$(zenity --list --title="Central de controle Flex" --column="Configuração" "Wi-Fi e rede" "Som" "Bluetooth" "Data e hora" "Aparência" "Tela" "Energia" --height=340 --width=330) || exit 0
case "$choice" in
 "Wi-Fi e rede") exec nm-connection-editor;;
 Som) exec pavucontrol;;
 Bluetooth) exec blueman-manager;;
 "Data e hora") exec flex-clock;;
 Aparência) exec flex-appearance;;
 Tela) exec xfce4-display-settings;;
 Energia) exec xfce4-power-manager-settings;;
esac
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
sleep 3
xfconf-query -c xfce4-panel -p /panels -n -a -t int -s 1 || true
xfconf-query -c xfwm4 -p /general/use_compositing -s true || true
xfconf-query -c xfwm4 -p /general/frame_opacity -n -t int -s 95 || true
gsettings set net.launchpad.plank.dock.settings:/net/launchpad/plank/docks/dock1/ zoom-enabled true || true
gsettings set net.launchpad.plank.dock.settings:/net/launchpad/plank/docks/dock1/ zoom-percent 130 || true
gsettings set net.launchpad.plank.dock.settings:/net/launchpad/plank/docks/dock1/ icon-size 40 || true
if grep -qw 'boot=live' /proc/cmdline && command -v debian-installer-launcher >/dev/null; then
 desktop=$(xdg-user-dir DESKTOP)
 mkdir -p "$desktop"
 cp /usr/share/applications/flex-install.desktop "$desktop/"
 chmod +x "$desktop/flex-install.desktop"
fi
exec plank
EOF
for entry in 'flex-control|Central de controle|flex-control|preferences-system' 'flex-clock|Data e hora|flex-clock|preferences-system-time'; do
 IFS='|' read -r id name cmd icon <<< "$entry"
 printf '[Desktop Entry]\nType=Application\nName=%s\nExec=%s\nIcon=%s\nTerminal=false\nCategories=Settings;\n' "$name" "$cmd" "$icon" > "$D/usr/share/applications/$id.desktop"
done
cat > "$D/usr/share/applications/flex-install.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Instalar no disco
Exec=debian-installer-launcher
Icon=system-software-install
Terminal=false
NoDisplay=true
EOF
for app in flex-finder flex-browser flex-store flex-settings flex-control; do
 printf '[PlankDockItemPreferences]\nLauncher=file:///usr/share/applications/%s.desktop\n' "$app" > "$S/plank/dock1/launchers/$app.dockitem"
done
cat > "$S/autostart/flex-session.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Flex Dock
Exec=flex-session
OnlyShowIn=XFCE;
EOF
cp "$S/autostart/flex-session.desktop" "$D/etc/xdg/autostart/"
chmod 755 "$D/usr/local/bin/"flex-*
