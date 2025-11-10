#!/bin/bash

# Start the ELK Stack
# This script starts all services using Docker Compose and shows the status

set -e

echo "============================================"
echo "Starting ELK Stack..."
echo "============================================"
echo

# Start all services in detached mode
docker compose up -d

echo
echo "============================================"
echo "Waiting for services to initialize..."
echo "============================================"
echo

# Give services a few seconds to start
sleep 3

# Show the status
echo
echo "============================================"
echo "Container Status:"
echo "============================================"
docker compose ps

echo
echo "============================================"
echo "Checking Elasticsearch cluster health..."
echo "============================================"
echo

# Wait a bit more for ES to be ready
sleep 2

# Try to get cluster health (may fail if ES is still starting)
if curl -k -s -u elastic:changeme 'https://localhost:9200/_cluster/health?pretty' 2>/dev/null; then
    echo
    echo "✓ Elasticsearch cluster is responding"
else
    echo "⚠ Elasticsearch is still starting up..."
    echo "  Run './status.sh' in a few moments to check again"
fi

echo
echo "============================================"
echo "ELK Stack started successfully!"
echo "============================================"
echo
echo "Access points:"
echo "  • Kibana UI:        http://localhost:5601"
echo "  • Elasticsearch:    https://localhost:9200"
echo "  • Logstash (Beats): localhost:5044"
echo "  • Logstash (TCP):   localhost:5001"
echo "  • Logstash (UDP):   localhost:5002"
echo "  • NGINX:            http://localhost:8080"
echo
echo "Default credentials: elastic / changeme"
echo
