# Monitoring Stack for License Project

## Components
- Prometheus (metrics collection)
- Grafana (visualization)
- cAdvisor (container monitoring)
- node-exporter (host metrics)

## Prerequisites
- Docker and Docker Compose installed

## Usage
1. Clone the repository
2. Run the setup script:
   ```bash
   chmod +x start.sh
   ./start.sh

andreicristianpahome@Andreis-MacBook-Air monitoring-stack % top -l 1 | grep "CPU usage"

CPU usage: 7.67% user, 12.54% sys, 79.77% idle
andreicristianpahome@Andreis-MacBook-Air monitoring-stack %

docker ps