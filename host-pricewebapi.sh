#!/bin/bash

# Configuration - modify these variables as needed
CERT_PASSWORD="${CERT_PASSWORD:-}"
CERT_VOLUME="certs"
DATA_VOLUME="data"
HTTP_PORT="8080"
HTTPS_PORT="8081"
IMAGE="igncdev/price-web-api:arm64"

# Validate required variables
if [ -z "$CERT_PASSWORD" ]; then
    echo "Error: CERT_PASSWORD environment variable is not set"
    echo "Usage: CERT_PASSWORD=yourpassword ./host-pricewebapi.sh"
    exit 1
fi

# Run the container
sudo docker run \
    -v "${CERT_VOLUME}:/certs" \
    -v "${DATA_VOLUME}:/data" \
    -e CERT_PASSWORD="$CERT_PASSWORD" \
    -p "${HTTP_PORT}:8080" \
    -p "${HTTPS_PORT}:8081" \
    "$IMAGE"