#!/bin/bash

echo "==================================="
echo "Snake Game with Docker Build Script"
echo "==================================="

# Create src directory if not exists
mkdir -p src

# Check if Java files exist
if [ ! -f "src/SnakeGame.java" ]; then
    echo "Error: Java files not found in src/ directory!"
    exit 1
fi

# Build Docker image
echo "Building Docker image..."
docker-compose build

# Check build status
if [ $? -eq 0 ]; then
    echo "✓ Build successful!"
    echo ""
    echo "To start the game:"
    echo "  docker-compose up"
    echo ""
    echo "To access the game:"
    echo "  Browser: http://localhost:8080/vnc.html"
    echo "  VNC Client: localhost:5901 (password: password)"
    echo ""
    echo "To stop:"
    echo "  docker-compose down"
else
    echo "✗ Build failed!"
    exit 1
fi
