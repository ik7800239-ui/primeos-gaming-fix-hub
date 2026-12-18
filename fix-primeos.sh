#!/bin/sh
# Self-healing check & repair utility for /primeos (run at antiX boot via /etc/rc.local or manually)
set -u
LOG="/var/log/primeos-autorepair.log"
MODE="${1:-manual}"
ts() { date "+%Y-%m-%d %H:%M:%S"; }
log() { echo "[$(ts)] $*" >> "$LOG"; [ "$MODE" = "manual" ] && echo "$*"; }

is_loop_mounted() {
  losetup -j "$1" 2>/dev/null | grep -q .
}

repair_img() {
  img="$1"
  [ -f "$img" ] || return 0
  if is_loop_mounted "$img"; then
    log "SKIP $img (currently loop-mounted)"
    return 0
  fi
  if /sbin/e2fsck -p "$img" >> "$LOG" 2>&1; then
    log "OK $img"
  else
    rc=$?
    if [ "$rc" -ge 4 ]; then
      log "REPAIRING $img with e2fsck -fy (rc=$rc)"
      /sbin/e2fsck -fy "$img" >> "$LOG" 2>&1 || log "WARN e2fsck -fy finished with rc=$?"
    else
      log "RECOVERED $img (rc=$rc)"
    fi
  fi
}

# Keep /var/log/primeos-autorepair.log bounded
[ -f "$LOG" ] && [ "$(wc -c < "$LOG" 2>/dev/null || echo 0)" -gt 262144 ] && tail -n 200 "$LOG" > "${LOG}.tmp" && mv "${LOG}.tmp" "$LOG"

# Restore critical kernel/initrd/ramdisk if accidentally deleted
for f in kernel initrd.img ramdisk.img; do
  if [ ! -s "/primeos/$f" ] && [ -s "/primeos/.boot_backup/$f" ]; then
    cp -a "/primeos/.boot_backup/$f" "/primeos/$f"
    log "RESTORED /primeos/$f from backup"
  fi
done

repair_img /primeos/data.img
repair_img /primeos/system.img

# Ensure GRUB custom PrimeOS entries remain intact
if [ -f /primeos/.boot_backup/40_custom ] && ! grep -q 'menuentry "PrimeOS"' /etc/grub.d/40_custom 2>/dev/null; then
  cp -a /primeos/.boot_backup/40_custom /etc/grub.d/40_custom
  chmod +x /etc/grub.d/40_custom
  update-grub >> "$LOG" 2>&1 || true
  log "RESTORED /etc/grub.d/40_custom and ran update-grub"
fi

if [ "$MODE" = "manual" ] && ! grep -q 'menuentry "PrimeOS"' /boot/grub/grub.cfg 2>/dev/null; then
  update-grub >> "$LOG" 2>&1 || true
  log "UPDATED /boot/grub/grub.cfg"
fi

exit 0
