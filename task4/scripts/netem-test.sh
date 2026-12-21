#!/usr/bin/env bash
set -euo pipefail

tc qdisc show dev eth0
ping -c 4 10.0.0.10
