#!/usr/bin/env bash
# Safe helper to inspect /primeos images and create a shared folder bridge directory in Linux.
set -euo pipefail
SHARED="${HOME}/PrimeOS_Shared"
mkdir -p "${SHARED}/Downloads" "${SHARED}/Music"
echo "[PrimeOS Fix] Shared folder ready at: ${SHARED}"
echo "[PrimeOS Fix] Run 'sudo ./fix-primeos.sh manual' to check /primeos/data.img, system.img & GRUB entries."
