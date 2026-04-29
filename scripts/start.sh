#!/bin/bash

# Change the working directory to the project root (one level up from this script)
cd "$(dirname "$0")/.." || exit

# Run the docker compose command
docker compose up -d --build
