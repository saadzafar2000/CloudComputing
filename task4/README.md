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

## Provisioned Alerting Verification (Updated)
- **Provisioned Config:** Added `drone_camera_offline_rule` (`drone_cameras_active{instance="sensor-node:9100"} < 2`, `for: 1m`, `severity: warning`, datasource UID `PBFA97CFB590B2093`) alongside `cluster_node_down_rule` in `ClusterHealthAlerts` (`/etc/grafana/provisioning/alerting/telegram-alerts.yaml`; backup `telegram-alerts.yaml.bak.2026-12-29_163056` created before editing).
- **Grafana Apply:** `grafana-server.service` does not support `systemctl reload`, so `sudo systemctl restart grafana-server` was used and provisioning completed cleanly.
- **Live Camera Test (`@group3_drone_monitor_bot`):** Disabling USB camera `1-2` (`authorized=0` -> `drone_cameras_active = 1`) triggered **Firing** (`A=1, B=1, C=1`); restoring (`authorized=1` -> `drone_cameras_active = 2`, `drone_video_nodes_total = 4`) triggered **Resolved**.
