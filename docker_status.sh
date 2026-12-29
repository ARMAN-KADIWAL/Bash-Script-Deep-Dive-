#!/bin/bash
# docker_status.sh - Docker ki basic health ek nazar me dikhata hai
# Arman Docker seekh raha hai; ye script roz ke check ke liye hai.

# Step 1: Docker installed hai ya nahi, pehle ye check karo
if ! command -v docker > /dev/null 2>&1; then
  echo "Docker installed nahi hai."
  exit 1
fi

# Step 2: Docker version dikhao (client + server dono)
echo "=== Docker Version ==="
docker --version

# Step 3: Chal rahe containers ki list (naam, image, status, ports)
echo ""
echo "=== Running Containers ==="
docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}"

# Step 4: Saari images gin kar dikhao (header line hata kar)
echo ""
echo "=== Images ==="
image_count=$(docker images -q | wc -l)
echo "Total images: $image_count"

# Step 5: Docker kitni disk use kar raha hai (images, containers, volumes)
echo ""
echo "=== Disk Usage ==="
docker system df
