#!/usr/bin/bash

# shared confgs by both machins
set -euo pipefail
: "${NODE_IP:?}"

IFACE=$(ip -o -4 addr show | awk -v ip="$NODE_IP" 'index($4, ip "/") == 1 {print $2}')
[ -n "$IFACE" ] || { echo "No interface holds $NODE_IP" >&2; exit 1; }

# The host-only interface must never carry the default route.
ip route del default dev "$IFACE" 2>/dev/null || true

systemctl disable --now firewalld 2>/dev/null || true
