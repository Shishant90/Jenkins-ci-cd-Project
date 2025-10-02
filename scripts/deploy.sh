#!/bin/bash
set -e

echo "Starting deployment..."

# Push Docker image to registry
docker push my-app:${BUILD_NUMBER}

# Deploy using Ansible
ansible-playbook -i infra/ansible/inventory infra/ansible/playbook.yml -e "app_image=my-app:${BUILD_NUMBER}"

echo "Deployment completed successfully"