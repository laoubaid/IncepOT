#!/usr/bin/bash
# K3s agent (worker)
set -euo pipefail
: "${NODE_IP:?}" "${SERVER_IP:?}" "${K3S_TOKEN:?}"

IFACE=$(ip -o -4 addr show | awk -v ip="$NODE_IP" 'index($4, ip "/") == 1 {print $2}')

curl -sSfL https://get.k3s.io | K3S_URL="https://${SERVER_IP}:6443" sh -s - agent \
  --node-ip "$NODE_IP" --flannel-iface "$IFACE"
