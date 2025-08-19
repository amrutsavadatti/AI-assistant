#!/bin/bash

# Production Build Script for AI Assistant
echo "🚀 Building and starting AI Assistant in production mode..."

# Stop any existing containers
echo "🛑 Stopping existing containers..."
docker-compose down --remove-orphans

# Remove old images to ensure fresh build
echo "🧹 Cleaning up old images..."
docker system prune -f

# Build and start production services
echo "🔨 Building production containers..."
docker-compose -f docker-compose.prod.yml up --build -d

# Wait for services to be healthy
echo "⏳ Waiting for services to be healthy..."
sleep 30

# Check service status
echo "📊 Checking service status..."
docker-compose -f docker-compose.prod.yml ps

# Show logs
echo "📝 Recent logs:"
docker-compose -f docker-compose.prod.yml logs --tail=20

echo "✅ Production build complete!"
echo "🌐 Frontend available at: http://localhost"
echo "🔧 Backend API available at: http://localhost/api"
echo "📊 Redis available at: localhost:6379" 