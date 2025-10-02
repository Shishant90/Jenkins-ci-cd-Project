#!/bin/bash

echo "Cleaning up..."

# Remove temporary files
rm -rf temp/
rm -f *.tmp

# Clean Docker images (keep last 5)
docker image prune -f
docker images my-app --format "table {{.Repository}}:{{.Tag}}\t{{.ID}}" | tail -n +6 | awk '{print $2}' | xargs -r docker rmi

echo "Cleanup completed"