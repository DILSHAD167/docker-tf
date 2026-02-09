#!/bin/bash
set -e

# Log everything (VERY important for debugging)
exec > /var/log/user-data.log 2>&1

apt-get update -y

# Install packages
apt-get install -y docker.io docker-compose git

# Start & enable Docker
systemctl start docker
systemctl enable docker

# Use ubuntu home directory
cd /home/ubuntu

# Clone repo
git clone https://github.com/DILSHAD167/nodejs-with-docker.git

# Permissions
chown -R ubuntu:ubuntu nodejs-with-docker
# Run docker-compose
cd nodejs-with-docker
docker build -t node .
docker run -d --name nodeapp -p 3000:3000 node