# Task 4: Monitoring, Fault Tolerance, and Evaluation

Monitoring stack (Prometheus, Node Exporter, Grafana), Telegram alerting, fault-tolerance checks, and baseline evaluation for the Raspberry Pi cluster (master, sensor-node, and pi3-node1..8).

## Files

| File | Purpose |
| :--- | :--- |
| prometheus/health-check.sh | Read-only cluster health, temperature, throttling, and target checks |
| prometheus/prometheus.yml.example | Sanitized Prometheus scrape configuration template |
| grafana/datasource.yml | Grafana Prometheus datasource provisioning example |
| telegram/alert-test.sh.example | Sanitized Telegram alert test script (placeholders only) |
| task4.docx | Baseline report, fault-tolerance test results, and screenshots |
| assets/ | Verification screenshots |

## Notes

Run checks on master as group3. Real Telegram bot tokens, private chat IDs, and SSH keys are intentionally excluded from this repository.
