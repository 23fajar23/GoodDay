#!/usr/bin/env bash
set -euo pipefail

BASE_URL="${1:-http://10.101.110.252}"
HEALTH_URL="${BASE_URL%/}/health"
status=0

cd "$(dirname "$0")/.."

body_file=$(mktemp)
trap 'rm -f "$body_file"' EXIT

log() {
  echo "$(TZ=Asia/Jakarta date '+%Y-%m-%d %H:%M:%S %Z') [healthcheck] $*"
}

# 1. Status container
if ! services=$(docker compose config --services) ||
   ! running=$(docker compose ps --status running --services); then
  log "FAIL: Docker Compose tidak bisa diakses"
  exit 1
fi

for service in $services; do
  if grep -qx -- "$service" <<< "$running"; then
    log "PASS: container ${service} running"
  else
    log "FAIL: container ${service} tidak running"
    status=1
  fi
done

# 2. GET /health
http_code=$(curl -sS --connect-timeout 3 --max-time 10 -o "$body_file" -w '%{http_code}' "$HEALTH_URL") || true

if [[ "$http_code" == "200" ]]; then
  log "PASS: GET ${HEALTH_URL} (HTTP ${http_code})"
else
  log "FAIL: GET ${HEALTH_URL} (HTTP ${http_code})"
  status=1
fi
log "body: $(cat "$body_file")"

# 3. Hasil akhir
if (( status == 0 )); then
  log "RESULT: PASS"
else
  log "RESULT: FAIL"
fi
exit "$status"
