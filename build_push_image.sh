#!/bin/bash

# Membuat Docker image dari Dockerfile
echo "Building Docker image..."
docker build -t item-app:v1 .

# Melihat daftar image di lokal
echo "Showing local Docker images..."
docker images

# Mengubah nama image sesuai format Docker Hub
echo "Tagging Docker image..."
docker tag item-app:v1 naufalfadhil/item-app:v1

# Login ke Docker Hub menggunakan username dan password dari environment variable
echo "Login to Docker Hub..."
echo "$PASSWORD_DOCKER_HUB" | docker login -u naufalfadhil --password-stdin

# Push image ke Docker Hub
echo "Pushing Docker image to Docker Hub..."
docker push naufalfadhil/item-app:v1
