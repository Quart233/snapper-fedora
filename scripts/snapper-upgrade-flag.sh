#!/usr/bin/env bash

# snapper-upgrade-flag.sh
# -----------------------
# Records whether the current DNF5 transaction upgrades at least one package.
#
# Called from goal_resolved, which finishes before pre_transaction:
# - "clear" drops a stale flag for this PID (PackageKit reuses its process)
# - action "U" marks the transaction so snapper-pre.sh will snapshot root
#
# Plain installs (I) and removals (E) do not set the flag.
#
# Project: sysguides-snapper-fedora
# Author: Madhu Desai (SysGuides)
# Website: https://sysguides.com
# GitHub: https://github.com/SysGuides/sysguides-snapper-fedora

PID="$1"
ACTION="$2"
STATE_DIR="/run/snapper-actions"
FLAG="$STATE_DIR/snapper_upgrade_${PID}"

[[ "$PID" =~ ^[0-9]+$ ]] || exit 0

mkdir -p "$STATE_DIR"
chmod 700 "$STATE_DIR"

case "$ACTION" in
    clear)
        rm -f "$FLAG"
        ;;
    U)
        : > "$FLAG"
        ;;
esac

exit 0
