#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}=== ASCII Art Web Docker Build Script ===${NC}"

# Configuration
IMAGE_NAME="ascii-art-web-docker"
CONTAINER_NAME="dockerize"
PORT=8080

# Stop and remove existing container
echo -e "${YELLOW}Cleaning up existing containers...${NC}"
docker stop $CONTAINER_NAME 2>/dev/null
docker rm $CONTAINER_NAME 2>/dev/null

# Build the image
echo -e "${YELLOW}Building Docker image...${NC}"
docker build -t $IMAGE_NAME:latest .

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Image built successfully${NC}"
else
    echo -e "${RED}✗ Image build failed${NC}"
    exit 1
fi

# Run the container
echo -e "${YELLOW}Starting container...${NC}"
docker run -d -p $PORT:8080 --name $CONTAINER_NAME $IMAGE_NAME:latest

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Container started successfully${NC}"
    echo -e "${GREEN}Server running at: http://localhost:$PORT${NC}"
else
    echo -e "${RED}✗ Container failed to start${NC}"
    exit 1
fi

# Show container status
echo -e "${YELLOW}Container status:${NC}"
docker ps | grep $CONTAINER_NAME

echo -e "${GREEN}=== Build Complete ===${NC}"
