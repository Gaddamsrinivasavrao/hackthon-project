#!/bin/bash
echo "====================================="
echo "Starting Snake Game with VNC Access"
echo "====================================="
echo ""
echo "Access methods:"
echo "  • Web Browser: http://localhost:8080/vnc.html"
echo "  • VNC Client: localhost:5901 (password: password)"
echo ""
echo "Starting services..."

# Start the container
docker-compose up

# Show logs
docker-compose logs -f
