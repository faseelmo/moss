#!/bin/bash

# Get the directory where the script is located
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Create the folder inside the script's directory
mkdir -p "$SCRIPT_DIR/certs"

# Generate the certificates inside that specific folder
openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
  -keyout "$SCRIPT_DIR/certs/localhost.key" \
  -out "$SCRIPT_DIR/certs/localhost.crt" \
  -subj "/C=US/ST=State/L=City/O=MOSS/CN=localhost"

echo "Certificates generated in $SCRIPT_DIR/certs"