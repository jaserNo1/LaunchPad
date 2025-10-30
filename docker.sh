#!/bin/bash

echo "🧹 Cleaning up old containers and volumes..."
docker-compose down -v

echo "🏗️  Building optimized production images..."
docker-compose build --no-cache

echo "🚀 Starting containers..."
docker-compose up -d

echo "✅ Done! Services are starting..."
echo "📊 Strapi: http://localhost:1338"
echo "🌐 Next.js: http://localhost:3001"
echo ""
echo "📝 View logs with: docker-compose logs -f"
