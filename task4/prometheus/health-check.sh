#!/usr/bin/env bash
set -euo pipefail

echo "=== Master health ==="
uptime -p
vcgencmd measure_temp
vcgencmd get_throttled
free -h

echo "=== Nodes reachability & metrics ==="
for h in sensor-node pi3-node{1..8}; do
  echo "--- $h ---"
  ping -c1 -W2 "$h" >/dev/null && ssh -o ConnectTimeout=5 "$h" 'uptime -p; vcgencmd measure_temp; vcgencmd get_throttled' || echo "DOWN"
done

echo "=== Prometheus active targets ==="
curl -s http://127.0.0.1:9090/api/v1/targets | python3 -c 'import sys,json; d=json.load(sys.stdin)["data"]["activeTargets"]; print("Total:", len(d)); [print(t["labels"].get("node","-"), "|", t["labels"].get("job","-"), "|", t["health"], "|", t["labels"].get("instance","-")) for t in d]'

echo "=== Grafana health ==="
curl -s -i http://127.0.0.1:3000/api/health | head -n 1
