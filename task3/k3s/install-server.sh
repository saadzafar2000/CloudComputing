set -e
D=/home/group3/k3s; V=$(cat $D/version)
install -m 755 $D/k3s-arm64 /usr/local/bin/k3s
mkdir -p /etc/rancher/k3s; install -m 600 $D/server-config.yaml /etc/rancher/k3s/config.yaml
INSTALL_K3S_SKIP_DOWNLOAD=true INSTALL_K3S_EXEC=server sh $D/install.sh
mkdir -p /home/group3/.kube; install -o group3 -g group3 -m 600 /etc/rancher/k3s/k3s.yaml /home/group3/.kube/config; chown group3:group3 /home/group3/.kube
