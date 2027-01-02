#!/bin/bash
# Joins this Pi to the k3s cluster; reads the join token from standard input
set -e
read -r TOKEN
D=/home/group3/k3s; n=$(hostname)
install -m 755 $D/k3s-arm64 /usr/local/bin/k3s
mkdir -p /etc/rancher/k3s; umask 077
cat > /etc/rancher/k3s/config.yaml <<CFG
server: https://10.0.0.1:6443
token: $TOKEN
node-ip: $(getent ahostsv4 $n | head -1 | cut -d' ' -f1)
flannel-iface: eth0
CFG
umask 022
INSTALL_K3S_SKIP_DOWNLOAD=true INSTALL_K3S_EXEC=agent sh $D/install.sh
rm -f $D/k3s-arm64
