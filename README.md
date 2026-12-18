# PrimeOS Classic (`4.9.194`) Ultimate Gaming & Fix Hub

**Crafted by Israil** · Official Companion Website: https://primeos-fix-hub.vercel.app/

## Included Verified Fixes
1. **`fix-primeos.sh`:** Self-healing `e2fsck` repair for `/primeos/data.img` & `/primeos/system.img` + automatic kernel/initrd & GRUB recovery.
2. **`grub_40_custom_primeos.sh`:** Clean PrimeOS boot entries (`SRC=/primeos`, `androidboot.selinux=permissive`, Software GL `HWACCEL=0`, Safe Graphics `nomodeset`, Debug Console).
3. **`grub-wait-enter.snippet`:** `GRUB_TIMEOUT=-1` so dual-boot GRUB waits cleanly for Enter instead of auto-booting Linux.
4. **`setup-primeos-shared-bridge.sh` + Shared Downloads/Music Guide:** Share APKs, Downloads, and Music cleanly between antiX/Debian Linux & PrimeOS without corrupting `data.img`.
5. **RTL8188FU USB Wi-Fi (`0bda:f179`) Kernel `4.9.194-primeos+` Build Notes:** Verified Android-platform module layout under `/system/lib/modules/4.9.194-primeos+/extra/rtl8188fu.ko`.
