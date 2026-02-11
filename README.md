# ASCII Art Web - Docker Instructions

## Prerequisites
- Docker installed and running
- Go 1.24+ (for local development)

## Quick Start

### Using Build Script (Recommended)
```bash
./build.sh
```

### Manual Build
```bash
# 1. Build the image
docker build -t ascii-art-web-docker:latest .

# 2. Run the container
docker run -d -p 8080:8080 --name dockerize ascii-art-web-docker:latest

# 3. Access the application
Open browser to: http://localhost:8080
```

## Testing

### Verify Container is Running
```bash
docker ps
```

### View Logs
```bash
docker logs dockerize
```

### Access Container Shell
```bash
docker exec -it dockerize /bin/sh
```

### Stop Container
```bash
docker stop dockerize
```

### Remove Container
```bash
docker rm dockerize
```

## Cleanup
```bash
# Remove container
docker rm -f dockerize

# Remove image
docker rmi ascii-art-web-docker:latest

# Clean all unused Docker objects
docker system prune -a
```
