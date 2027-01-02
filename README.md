# CloudComputing

Drone detection on a Raspberry Pi cluster. Semester project of Group 3, [Cloud Computing WS 2026/27](https://www.christianbaun.de/CGC2627/index.html).

Cameras on a sensor node detect movement and save each event. The cluster stores the events and makes them available on a web page. The system is designed to keep working when a worker node or a service fails.

## Hardware

| Name | Device | Role | Address |
|---|---|---|---|
| `master` | Raspberry Pi 4, 8 GB | Gateway, k3s control plane, monitoring | 10.0.0.1 |
| `sensor-node` | Raspberry Pi 5, 8 GB | Cameras, motion detection, event buffer | 10.0.0.10 |
| `pi3-node1` to `pi3-node8` | Raspberry Pi 3 | Workers | 10.0.0.21 to 10.0.0.28 |

## Tasks

| Task | Topic |
|---|---|
| 1 | Sensor node and camera infrastructure |
| 2 | Drone detection and classification |
| 3 | Distributed backend and communication (branch `task3-distributed-backend`) |
| 4 | Monitoring, fault tolerance and evaluation (branch `task4-monitoring-fault-tolerance`)|
| 5 | High-Performance LINPACK and MPI |
| 6 | Automatic camera control and object tracking |
| 7 | Documentation and presentation |

## Working in this repository

- Use one branch and one folder per task, for example `task3-distributed-backend` and `task3/`.
- Merge into `main` through a pull request.
- Never commit passwords, tokens or keys.
