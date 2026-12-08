#!/usr/bin/env bash
# safe-update.sh - shows the pending package updates on this server.
# Version 2: stops at the first error.

set -euo pipefail                          # NEW

echo "Host: $(hostname)"
echo "Date: $(date '+%Y-%m-%d %H:%M:%S')"  # NEW format

sudo apt-get update
apt list --upgradable 2>/dev/null          # NEW: 2>/dev/null
echo "Done."                               # NEW
