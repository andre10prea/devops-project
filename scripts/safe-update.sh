#!/usr/bin/env bash
# safe-update.sh - shows the pending updates on this server.
# Version 1: nothing is installed yet.

echo "Host: $(hostname)"
echo "Date: $(date)"

sudo apt-get update
apt list --upgradable
