#!/bin/bash
set -e

echo "Running tests..."

cd app

# Run unit tests
python -m test-runner tests/ --junit-xml=../ci/junit.xml --cov=src --cov-report=xml:../ci/coverage.xml

echo "Tests completed successfully"