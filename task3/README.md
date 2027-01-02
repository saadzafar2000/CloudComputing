# Task 3: Distributed Backend and Communication

The backend receives detection events from the sensor node, stores them on the cluster and shows them on a web page. The full design, test results and known limits are in the [status report](task3.pdf) of 16 December 2026.

## Status

| Stage | Content | Status |
|---|---|---|
| 0 | Cluster check | Done |
| 1a | Node preparation | Done |
| 1b | k3s on the master and eight workers | Done |
| 2 | Message broker (RabbitMQ) | Planned |
| 3 | Database (PostgreSQL) and object storage (SeaweedFS) | Planned |
| 4 | Event processor and API | Planned |
| 5 | Forwarder on the sensor node | Planned |
| 6 | Web page and failure tests | Planned |

## Files

| File | Purpose |
|---|---|
| `prep.sh` | Sets the cluster names and turns on the memory cgroup |
| `k3s/server-config.yaml` | k3s settings for the master |
| `k3s/install-server.sh` | Installs k3s on the master |
| `k3s/install-agent.sh` | Installs k3s on a worker; started by `join.sh` |
| `k3s/join.sh` | Defines `join`, which adds a worker to the cluster |
| `task3.tex`, `task3.pdf` | Status report |

## Installation

Run all commands on the master as `group3`. Place `prep.sh` in `~` and the `k3s` files in `~/k3s`. These files are not in the repository:

- `~/cluster-hosts`: list of cluster addresses and names
- `~/k3s/k3s-arm64`: k3s binary, version v1.37.3+k3s1
- `~/k3s/install.sh`: official k3s install script
- `~/k3s/version`: k3s version number

**1. Prepare each node.** Start with one worker and check it before continuing. Prepare the master last.

```bash
scp ~/prep.sh ~/cluster-hosts pi3-node1:
ssh -t pi3-node1 'sudo bash ~/prep.sh && sudo reboot'
```

**2. Install the master.**

```bash
sudo bash ~/k3s/install-server.sh
```

**3. Add the workers.** `PW` is the `sudo` password and `TK` is the join token. Neither may be stored in Git.

```bash
read -rs PW
TK=$(sudo cat /var/lib/rancher/k3s/server/node-token)
source ~/k3s/join.sh
for i in {1..8}; do join pi3-node$i; done
```

**4. Check the result.** All nine nodes must be `Ready`.

```bash
kubectl get nodes
```
