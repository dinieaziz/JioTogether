#!/bin/sh

# Find all folders ending with "-service" in the current directory
service_folders=$(find . -type d -name '*-service')

# Loop through the service folders and build Docker images
for service_dir in $service_folders; do
  full_service_name=$(basename "$service_dir")
  service_name="${full_service_name%-service}" 
  echo "Building Docker image for ihl-harbor.apps.hackathon.cnasg.dellcsc.com/sit/$service_name..."
  docker build -t ihl-harbor.apps.hackathon.cnasg.dellcsc.com/sit/$service_name:latest "$service_dir"

  #Push to skyish registry
  docker push ihl-harbor.apps.hackathon.cnasg.dellcsc.com/sit/$service_name:latest
done

echo "Docker image build completed."