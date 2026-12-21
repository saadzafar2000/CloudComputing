#!/usr/bin/env bash
set -euo pipefail

curl -s http://127.0.0.1:9090/api/v1/targets | python3 -c '
import sys, json
d = json.load(sys.stdin)["data"]["activeTargets"]
print("Total:", len(d))
for t in d:
    print(t["labels"].get("node", "-"), "|", t["labels"]["job"], "|", t["health"], "|", t["labels"]["instance"])
'
