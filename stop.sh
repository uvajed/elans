#!/bin/bash

# Stop the ELK Stack
# This script gracefully stops all services while preserving data volumes

set -e

echo "============================================"
echo "Stopping ELK Stack..."
echo "============================================"
echo

# Stop all services (preserves volumes and data)
docker compose down

echo
echo "============================================"
echo "ELK Stack stopped successfully!"
echo "============================================"
echo
echo "✓ All containers have been stopped"
echo "✓ Data volumes have been preserved"
echo
echo "To start the stack again, run: ./start.sh"
echo
echo "⚠  WARNING: To completely remove all data, run:"
echo "   docker compose down -v"
echo
