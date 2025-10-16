#!/bin/bash

echo "🚀 Starting Library Management System..."
echo ""

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker Desktop first."
    exit 1
fi

echo "✓ Docker is running"
echo ""

# Ask if user wants to do a clean install
read -p "Do you want to start fresh? (This will delete existing data) [y/N]: " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "🧹 Cleaning up old data..."
    docker-compose down -v
    rm -rf db_data/*
    echo "✓ Cleanup complete"
    echo ""
fi

# Start services
echo "🐳 Starting Docker containers..."
docker-compose up -d

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Services started successfully!"
    echo ""
    echo "⏳ Waiting for database initialization (30 seconds)..."
    
    for i in {30..1}; do
        echo -ne "\r   $i seconds remaining...   "
        sleep 1
    done
    echo ""
    echo ""
    echo "🎉 Library Management System is ready!"
    echo ""
    echo "📱 Access the application at:"
    echo "   • Web Interface:  http://localhost:8080"
    echo "   • phpMyAdmin:     http://localhost:8081"
    echo "     (Username: root, Password: root)"
    echo ""
    echo "📚 To view logs:        docker-compose logs -f"
    echo "🛑 To stop services:    docker-compose down"
    echo ""
    
    # Offer to open in browser
    read -p "Open in browser now? [y/N]: " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        if [[ "$OSTYPE" == "darwin"* ]]; then
            open http://localhost:8080
        elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
            xdg-open http://localhost:8080
        fi
    fi
else
    echo "❌ Failed to start services. Check the error messages above."
    exit 1
fi
