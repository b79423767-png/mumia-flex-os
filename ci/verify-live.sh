#!/bin/bash
set -euo pipefail

cd dist
sha256sum -c SHA256SUMS
iso=Mumia-Flex-OS-1.4-i386.iso
xorriso -indev "$iso" -report_el_torito plain
live="$RUNNER_TEMP/flex-live"
diagnostics="$RUNNER_TEMP/flex-diagnostics"
mkdir -p "$live" "$diagnostics"
xorriso -osirrox on -indev "$iso" -extract /live "$live"
kernel=$(find "$live" -maxdepth 1 -name 'vmlinuz*' -print -quit)
initrd=$(find "$live" -maxdepth 1 -name 'initrd*' -print -quit)
test -n "$kernel" && test -n "$initrd"

accel=(-accel tcg -cpu qemu32)
if [[ -c /dev/kvm ]] && sudo test -w /dev/kvm; then
  accel=(-accel kvm -cpu host)
fi
echo "QEMU options: ${accel[*]}"
monitor="$RUNNER_TEMP/flex-monitor.sock"
boot_log="$diagnostics/boot.log"
smoke_log="$diagnostics/smoke.log"
touch "$boot_log" "$smoke_log"
sudo qemu-system-i386 -machine pc "${accel[@]}" -m 2048 -smp 2 \
  -cdrom "$iso" -kernel "$kernel" -initrd "$initrd" \
  -append "boot=live components locales=pt_BR.UTF-8 keyboard-layouts=br username=flex hostname=mumia-flex console=ttyS0 console=tty0 flex-smoke=1" \
  -vga std -display none -serial "file:$boot_log" -serial "file:$smoke_log" \
  -monitor "unix:$monitor,server=on,wait=off" -no-reboot \
  > "$diagnostics/qemu.log" 2>&1 &
pid=$!
tail -n +1 -F "$smoke_log" &
tail_pid=$!
trap 'kill "$tail_pid" 2>/dev/null || true; sudo kill "$pid" 2>/dev/null || true' EXIT

for attempt in $(seq 1 180); do
  if grep -q '^FLEX_SMOKE_OK[[:space:]]*$' "$smoke_log"; then
    cat "$smoke_log"
    exit 0
  fi
  if grep -q '^FLEX_SMOKE_FAILED[[:space:]]*$' "$smoke_log"; then break; fi
  kill -0 "$pid" 2>/dev/null || break
  sleep 5
done

if sudo test -S "$monitor"; then
  sudo python3 - "$monitor" "$diagnostics/screen.ppm" <<'PY' || true
import socket
import sys

with socket.socket(socket.AF_UNIX) as connection:
    connection.settimeout(5)
    connection.connect(sys.argv[1])
    connection.sendall(f"screendump {sys.argv[2]}\n".encode())
    response = b""
    while response.count(b"(qemu)") < 2:
        chunk = connection.recv(4096)
        if not chunk:
            break
        response += chunk
PY
fi
cat "$diagnostics/qemu.log" "$smoke_log"
tail -n 160 "$boot_log"
exit 1
