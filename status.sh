#!/bin/bash

# Check ELK Stack Status
# This script shows Docker container status and Elasticsearch cluster health

echo "============================================"
echo "ELK Stack Status Check"
echo "============================================"
echo

echo "Container Status:"
echo "--------------------------------------------"
docker compose ps

echo
echo "============================================"
echo "Elasticsearch Cluster Health:"
echo "============================================"
echo

# Check if Elasticsearch is responding
if curl -k -s -u elastic:changeme 'https://localhost:9200/_cluster/health?pretty' 2>/dev/null; then
    echo
    echo "--------------------------------------------"
    echo "Elasticsearch Nodes:"
    echo "--------------------------------------------"
    curl -k -s -u elastic:changeme 'https://localhost:9200/_cat/nodes?v' 2>/dev/null

    echo
    echo "--------------------------------------------"
    echo "Elasticsearch Indices:"
    echo "--------------------------------------------"
    curl -k -s -u elastic:changeme 'https://localhost:9200/_cat/indices?v' 2>/dev/null
else
    echo "✗ Elasticsearch is not responding"
    echo "  The cluster may still be starting up or there may be an issue"
    echo "  Check container logs with: docker compose logs -f es01"
fi

echo
echo "============================================"
echo "Logstash Status:"
echo "============================================"
echo

# Check Logstash API
if curl -s http://localhost:9600/_node/stats?pretty 2>/dev/null | head -20; then
    echo "..."
    echo "✓ Logstash is responding (showing first 20 lines)"
else
    echo "✗ Logstash API is not responding"
fi

echo
echo "============================================"
echo "Quick Access:"
echo "============================================"
echo "  • Kibana UI:        http://localhost:5601"
echo "  • Elasticsearch:    https://localhost:9200"
echo "  • Logstash API:     http://localhost:9600"
echo "  • NGINX:            http://localhost:8080"
echo
echo "Credentials: elastic / changeme"
echo
