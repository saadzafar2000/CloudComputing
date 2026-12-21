# Task 4: Monitoring, Fault Tolerance, and Evaluation

Group 3 — Edge-Computing Drone Detection Cluster (`master`, `sensor-node`, `pi3-node1`–`pi3-node8`).

## Status
- **Prometheus:** Running on `master` (`:9090`), all 10 `node_exporter` (`:9100`) targets `UP`.
- **Grafana:** Running on `master` (`:3000`, `13.4.0`), Prometheus datasource provisioned.
- **Telegram Alerting:** Verified end-to-end via `@group3_drone_monitor_bot` (Firing & Resolved).
- **Fault Tests:** Node failure, network interruption (`tc netem` + cleanup), and sensor-node restart verified; camera failure, backend service failure, and unavailable storage pending dependencies.

## Files
- `prometheus/prometheus.yml.example` — Scrape config template (no secrets)
- `prometheus/health-check.sh` — Cluster health and exporter verification script
- `grafana/datasource.yml` — Grafana Prometheus datasource config
- `telegram/alert-test.sh.example` — Telegram alert test template (env-var based)
- `scripts/check-targets.sh` — Queries Prometheus `/api/v1/targets`
- `scripts/netem-test.sh` — Checks `eth0` `qdisc` state and `ping` to `10.0.0.10`
- `assets/` — Supporting screenshots/evidence
- `Task_4_Monitoring_Fault_Tolerance_Evaluation.pdf` — Task 4 evaluation report and baseline/fault-test evidence

## Verification
- `bash ~/CloudComputing/task4/scripts/check-targets.sh`
- `bash ~/CloudComputing/task4/scripts/netem-test.sh`
