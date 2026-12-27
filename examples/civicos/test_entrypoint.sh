#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"

docker compose -f docker-compose.yaml up -d --build

TIMEOUT=180
WAIT_INTERVAL=2
elapsed_time=0

echo "Waiting for CivicOS Consent candidate to become ready..."

while [ $elapsed_time -lt $TIMEOUT ]; do
    if curl -kfsS "https://localhost:8888/health/" >/dev/null 2>&1 \
        && curl -kfsS "https://localhost:8888/service/policy/1/" >/dev/null 2>&1; then
        echo "CivicOS Consent candidate started!"
        echo "HTTPS: https://localhost:8888/api"
        echo "HTTP:  http://localhost:8080/api"
        exit 0
    fi
    sleep $WAIT_INTERVAL
    elapsed_time=$((elapsed_time + WAIT_INTERVAL))
done

echo "Timeout: CivicOS Consent candidate did not start within $TIMEOUT seconds."
docker compose -f docker-compose.yaml logs --tail=80
exit 1
