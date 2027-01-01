#!/usr/bin/bash
set -euo pipefail

sudo apt update

# docker installation
curl -fsSL https://get.docker.com | sh
sudo usermod -aG docker $USER

# kubectl install
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
sudo install -m 0755 kubectl /usr/local/bin/kubectl
rm kubectl

# k3d install
curl -s https://raw.githubusercontent.com/k3d-io/k3d/main/install.sh | bash

