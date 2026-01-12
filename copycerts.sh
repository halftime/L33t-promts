#!/bin/bash

# Configuration - modify these variables as needed
CERT_VOLUME="certs"
HOST_CERTS_PATH="/home/admin/certs"

# Create the docker volume
sudo docker volume create "$CERT_VOLUME"

# Copy certificates from host to docker volume
sudo docker run --rm \
    -v "${CERT_VOLUME}:/certs" \
    -v "${HOST_CERTS_PATH}:/source:ro" \
    alpine sh -c "cp -a /source/. /certs/"

echo "Copied HTTPS certs from '${HOST_CERTS_PATH}' to docker volume '${CERT_VOLUME}'"

sudo docker inspect "$CERT_VOLUME"