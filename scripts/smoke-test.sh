#!/usr/bin/env bash
set -euo pipefail

COMPOSE="${COMPOSE:-docker compose}"
PHOENIX_URL="${PHOENIX_URL:-http://127.0.0.1:6006}"

echo "Starting AgentSeek Phoenix smoke stack..."
$COMPOSE up -d --build seekdb phoenix

echo "Waiting for Phoenix at ${PHOENIX_URL}..."
for _ in $(seq 1 60); do
  if curl -fsS "${PHOENIX_URL}" >/dev/null; then
    break
  fi
  sleep 5
done

curl -fsS "${PHOENIX_URL}" >/dev/null

echo "Checking OceanBase seekdb SQL connectivity..."
$COMPOSE exec -T seekdb mysql -h127.0.0.1 -P2881 -uroot -e "SELECT 1"

echo "AgentSeek Phoenix smoke test passed."
