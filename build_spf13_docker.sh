#!/bin/bash
set -e
IMAGE_NAME=${1:-my-project}
docker build --platform linux/amd64 -f spf13.Dockerfile -t $IMAGE_NAME .
