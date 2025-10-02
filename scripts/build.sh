#!/bin/bash
set -e

echo "Starting cloud-native build with builders..."

# Install dependencies
cd app
pip install -r requirements.txt

# Build with Cloud Native builders
pack build my-app:${BUILD_NUMBER:-latest} \
--builder gcr.io/builders/builder:v1 \
--config ../ci/buildpacks.yml \
--env BP_PYTHON_VERSION=3.9 \
--env BP_WEB_SERVER=web-server

echo "Cloud native build completed successfully"