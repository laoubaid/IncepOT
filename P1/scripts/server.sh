#!/usr/bin/bash
# K3s server
set -euo pipefail
: "${NODE_IP:?}" "${K3S_TOKEN:?}"

IFACE=$(ip -o -4 addr show | awk -v ip="$NODE_IP" 'index($4, ip "/") == 1 {print $2}')

# it reads token from enviremnts
curl -sSfL https://get.k3s.io | sh -s - server \
  --node-ip "$NODE_IP" --flannel-iface "$IFACE" --write-kubeconfig-mode 644

# bash completion for kubectl
dnf install -y bash-completion
/usr/local/bin/kubectl completion bash > /etc/bash_completion.d/kubectl
