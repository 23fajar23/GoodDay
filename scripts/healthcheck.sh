#!/usr/bin/env bash
set -euo pipefail

# ==========================================================
# GOODDAY HEALTHCHECK - KIND / KUBERNETES
# ==========================================================

NAMESPACE="${NAMESPACE:-default}"
SERVICE="${SERVICE:-goodday-app}"
BASE_URL="${1:-http://localhost:8080}"
HEALTH_URL="${BASE_URL%/}/health"
EXPECTED_CONTEXT="${EXPECTED_CONTEXT:-kind-goodday}"

status=0

cd "$(dirname "$0")/.."

log() {
    echo "$(TZ=Asia/Jakarta date '+%Y-%m-%d %H:%M:%S %Z') [healthcheck] $*"
}

fail() {
    log "FAIL: $*"
    status=1
}

pass() {
    log "PASS: $*"
}

# ==========================================================
# 1. Cek kubectl
# ==========================================================

if ! command -v kubectl >/dev/null 2>&1; then
    fail "kubectl tidak ditemukan"
    log "RESULT: FAIL"
    exit 1
fi

pass "kubectl tersedia"

# ==========================================================
# 2. Cek koneksi Kubernetes
# ==========================================================

if ! kubectl cluster-info >/dev/null 2>&1; then
    fail "Kubernetes cluster tidak bisa diakses"
    log "RESULT: FAIL"
    exit 1
fi

pass "Kubernetes cluster dapat diakses"

# ==========================================================
# 3. Cek context KIND
# ==========================================================

context=$(kubectl config current-context 2>/dev/null || true)

if [[ "$context" == "$EXPECTED_CONTEXT" ]]; then
    pass "Context Kubernetes: ${context}"
else
    fail "Context tidak sesuai. Current: ${context}, Expected: ${EXPECTED_CONTEXT}"
fi

# ==========================================================
# 4. Cek node Kubernetes
# ==========================================================

if ! nodes=$(kubectl get nodes --no-headers 2>/dev/null); then
    fail "Tidak bisa mengambil daftar node"
else
    if [[ -z "$nodes" ]]; then
        fail "Tidak ada node Kubernetes"
    else
        while IFS= read -r line; do
            [[ -z "$line" ]] && continue

            node=$(awk '{print $1}' <<< "$line")
            node_status=$(awk '{print $2}' <<< "$line")

            if [[ "$node_status" == "Ready" ]]; then
                pass "Node ${node} Ready"
            else
                fail "Node ${node} status ${node_status}"
            fi
        done <<< "$nodes"
    fi
fi

# ==========================================================
# 5. Cek Deployment Kubernetes
# ==========================================================

if ! deployments=$(kubectl get deployments \
    -n "$NAMESPACE" --no-headers 2>/dev/null); then

    fail "Tidak bisa mengambil Deployment namespace ${NAMESPACE}"

elif [[ -z "$deployments" ]]; then
    fail "Tidak ada Deployment di namespace ${NAMESPACE}"

else
    while IFS= read -r line; do
        [[ -z "$line" ]] && continue

        name=$(awk '{print $1}' <<< "$line")
        ready=$(awk '{print $2}' <<< "$line")

        desired="${ready#*/}"
        available="${ready%/*}"

        if [[ "$desired" =~ ^[0-9]+$ ]] &&
           [[ "$available" == "$desired" ]] &&
           (( desired > 0 )); then

            pass "Deployment ${name}: ${ready} READY"
        else
            fail "Deployment ${name}: ${ready} READY"
        fi
    done <<< "$deployments"
fi

# ==========================================================
# 6. Cek Pod Kubernetes
# ==========================================================

if ! pods=$(kubectl get pods \
    -n "$NAMESPACE" --no-headers 2>/dev/null); then

    fail "Tidak bisa mengambil daftar Pod"

elif [[ -z "$pods" ]]; then
    fail "Tidak ada Pod di namespace ${NAMESPACE}"

else
    while IFS= read -r line; do
        [[ -z "$line" ]] && continue

        pod=$(awk '{print $1}' <<< "$line")
        ready=$(awk '{print $2}' <<< "$line")
        pod_status=$(awk '{print $3}' <<< "$line")

        # Pod Completed dari Job tidak dianggap gagal.
        if [[ "$pod_status" == "Completed" ]]; then
            pass "Pod ${pod} Completed"
            continue
        fi

        if [[ "$pod_status" == "Running" ]] &&
           [[ "$ready" =~ ^([0-9]+)/([0-9]+)$ ]] &&
           [[ "${BASH_REMATCH[1]}" == "${BASH_REMATCH[2]}" ]]; then

            pass "Pod ${pod} Running (${ready})"
        else
            fail "Pod ${pod}: Status=${pod_status}, Ready=${ready}"
        fi
    done <<< "$pods"
fi

# ==========================================================
# 7. Cek Service GoodDay
# ==========================================================

if kubectl get service "$SERVICE" \
    -n "$NAMESPACE" >/dev/null 2>&1; then

    pass "Service ${SERVICE} ditemukan"

    endpoints=$(kubectl get endpoints "$SERVICE" \
        -n "$NAMESPACE" \
        -o jsonpath='{.subsets[*].addresses[*].ip}' 2>/dev/null) || endpoints=""

    if [[ -n "$endpoints" ]]; then
        pass "Service ${SERVICE} memiliki endpoint: ${endpoints}"
    else
        fail "Service ${SERVICE} tidak memiliki endpoint aktif"
    fi
else
    fail "Service ${SERVICE} tidak ditemukan"
fi

# ==========================================================
# 8. HTTP Health Check
# ==========================================================

body_file=$(mktemp)
trap 'rm -f "$body_file"' EXIT

http_code=$(curl -sS \
    --connect-timeout 3 \
    --max-time 10 \
    -o "$body_file" \
    -w '%{http_code}' \
    "$HEALTH_URL" 2>/dev/null) || http_code="000"

if [[ "$http_code" == "200" ]]; then
    pass "GET ${HEALTH_URL} HTTP ${http_code}"
else
    fail "GET ${HEALTH_URL} HTTP ${http_code}"
fi

if [[ -s "$body_file" ]]; then
    log "Response: $(head -c 500 "$body_file")"
fi

# ==========================================================
# 9. HASIL AKHIR
# ==========================================================

echo

if (( status == 0 )); then
    log "RESULT: PASS - GoodDay Kubernetes sehat"
else
    log "RESULT: FAIL - Ada komponen yang bermasalah"
fi

exit "$status"

