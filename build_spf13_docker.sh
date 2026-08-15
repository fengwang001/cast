#!/bin/bash
set -e
IMAGE_NAME=my-project
DOCKER_PLATFORM=linux/amd64
docker build --platform $DOCKER_PLATFORM -f spf13.Dockerfile -t $IMAGE_NAME .
echo "✅ Docker image built: $IMAGE_NAME"
