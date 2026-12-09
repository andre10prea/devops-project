#!/usr/bin/env bash
# safe-update.sh - installs the pending package updates on this server.
# Version 5: also installs new packages that updates need (for example a new kernel).
# Usage: sudo ./safe-update.sh

set -euo pipefail

LOG_DIR="/var/log/safe-update"                                    # NEW
LOG_FILE="$LOG_DIR/$(date '+%Y-%m-%d_%H-%M-%S').log"              # NEW

# Stop if the script does not run as root.
if [ "$(id -u)" -ne 0 ]; then
    echo "ERROR: run this script as root: sudo $0" >&2
    exit 1
fi

main() {                                                          # NEW
    echo "Host: $(hostname)"
    echo "Start: $(date '+%Y-%m-%d %H:%M:%S')"

    apt-get update
    echo "Pending updates:"
    apt list --upgradable 2>/dev/null

    DEBIAN_FRONTEND=noninteractive apt-get upgrade -y --with-new-pkgs

    if [ -f /var/run/reboot-required ]; then
        echo "REBOOT REQUIRED. Packages:"
        cat /var/run/reboot-required.pkgs 2>/dev/null || echo "(no package list)"
    else
        echo "No reboot required."
    fi

    echo "End: $(date '+%Y-%m-%d %H:%M:%S')"                      # NEW
    echo "Done."
}                                                                 # NEW

mkdir -p "$LOG_DIR"                                               # NEW
main 2>&1 | tee -a "$LOG_FILE"                                    # NEW
echo "Log file: $LOG_FILE"                                        # NEW
