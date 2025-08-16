#!/bin/bash

# Detect OS and set configuration paths
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    echo "Detected OS: Linux"
    DOCKER_COMPOSE_FILE="docker-compose.linux.yml"
    PROMETHEUS_CONFIG="config/prometheus/prometheus.linux.yml"
    GRAFANA_CONFIG="config/grafana/grafana.linux.ini"
elif [[ "$OSTYPE" == "darwin"* ]]; then
    echo "Detected OS: Mac"
    DOCKER_COMPOSE_FILE="docker-compose.mac.yml"
    PROMETHEUS_CONFIG="config/prometheus/prometheus.mac.yml"
    GRAFANA_CONFIG="config/grafana/grafana.mac.ini"
else
    echo "OS not supported. Exiting."
    exit 1
fi

# Link OS-specific configs to root
echo "Linking config files..."
ln -sf "$PROMETHEUS_CONFIG" ./prometheus.yml
ln -sf "$GRAFANA_CONFIG" ./grafana.yml

# Start Docker stack
echo "Starting stack with $DOCKER_COMPOSE_FILE..."
docker-compose -f "$DOCKER_COMPOSE_FILE" up -d --build

echo "Waiting a few seconds for services to start..."
sleep 5

# Verify services
echo "Checking services..."
services=("prometheus" "grafana" "cadvisor" "node-exporter")
for service in "${services[@]}"; do
    if docker ps | grep -q "$service"; then
        echo "$service is running"
    else
        echo "$service FAILED to start!"
        docker logs "$service" | tail -n 10
    fi
done

# Display access info
echo -e "\n Access URLs:"
echo "Prometheus:    http://localhost:9090"
echo "Grafana:       http://localhost:3000 (admin/admin)"
echo "cAdvisor:      http://localhost:8080"
echo "Node Exporter: http://localhost:9100"

echo "Opening interfaces in browser..."

if [[ "$OSTYPE" == "darwin"* ]]; then
    open http://localhost:9090
    open http://localhost:3000
    open http://localhost:8080
    open http://localhost:9100
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    xdg-open http://localhost:9090
    xdg-open http://localhost:3000
    xdg-open http://localhost:8080
    xdg-open http://localhost:9100
fi

docker-compose -f "$DOCKER_COMPOSE_FILE" down
docker-compose -f "$DOCKER_COMPOSE_FILE" up -d --build