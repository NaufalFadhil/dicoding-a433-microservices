#!/bin/bash

# Kriteria 2:
# Membuat Script untuk Build dan Push Docker Image

IMAGE_URL="naufalfadhil/shipping-service:latest"

# Membuat Docker image dari Dockerfile
echo "Building Docker image..."
docker build -t "$IMAGE_URL" .

# Melihat daftar image di lokal
echo "Showing local Docker images..."
docker images

# Login ke Docker Hub menggunakan username dan password dari environment variable
echo "Login to Docker Hub..."
echo "$PASSWORD_DOCKER_HUB" | docker login -u naufalfadhil --password-stdin

# Push image ke Docker Hub
echo "Pushing Docker image to Docker Hub..."
docker push "$IMAGE_URL"
