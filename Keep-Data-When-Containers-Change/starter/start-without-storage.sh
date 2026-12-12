#!/usr/bin/env bash
# Starts the ledger with NO volume. Records are lost when this container is removed.
set -eu
docker run -d --name event-ledger storage-practice:v1
