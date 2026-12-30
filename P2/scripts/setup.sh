#!/usr/bin/bash

set -euo pipefail
: "${VM_IP:?}"

IFACE=$(ip -o -4 addr show | awk -v ip="$VM_IP" 'index($4, ip "/") == 1 {print $2}')

curl -sSfL https://get.k3s.io | sh -s - server \
  --node-ip "$VM_IP" --flannel-iface "$IFACE" --write-kubeconfig-mode 644

# bash completion for kubectl
dnf install -y bash-completion
/usr/local/bin/kubectl completion bash > /etc/bash_completion.d/kubectl

