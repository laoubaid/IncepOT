#!/bin/bash
set -euo pipefail

token=$(cat /vagrant/.token)

curl -sfL https://get.k3s.io | \
      K3S_URL="https://192.168.56.110:6443" \
      K3S_TOKEN="$token" \
      INSTALL_K3S_EXEC="agent --node-ip 192.168.56.111 --flannel-iface eth1" \
      sh -
