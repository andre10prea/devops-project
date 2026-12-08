#!/usr/bin/env bash
# safe-update.sh - installs the pending package updates on this server.
# Version 3: installs updates and reports if a reboot is needed.

set -euo pipefail

echo "Host: $(hostname)"
echo "Date: $(date '+%Y-%m-%d %H:%M:%S')"

sudo apt-get update
echo "Pending updates:"                                  # NEW
apt list --upgradable 2>/dev/null

sudo DEBIAN_FRONTEND=noninteractive apt-get upgrade -y   # NEW

if [ -f /var/run/reboot-required ]; then                 # NEW
    echo "REBOOT REQUIRED"
else
    echo "No reboot required."
fi

echo "Done."
