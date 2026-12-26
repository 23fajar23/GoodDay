#!/usr/bin/env bash
set -Eeuo pipefail

# ==========================================
# BACKUP DATABASE MYSQL - KUBERNETES / KIND
# TIMEZONE: WIB (UTC+7)
# ==========================================

# Timezone khusus script, tidak mengubah timezone VPS
export TZ="Asia/Jakarta"

APP_DIR="/data/e-statment/GoodDay/BackupDB"
BACKUP_DIR="$APP_DIR/db"
LOG_DIR="$APP_DIR/logs"

NAMESPACE="default"
POD_SELECTOR="app=mysql"

# Backup disimpan selama 3 hari
RETENTION_DAYS=3

# Timestamp menggunakan WIB
TIMESTAMP=$(date '+%Y-%m-%d_%H-%M-%S')

BACKUP_FILE="$BACKUP_DIR/mysql-backup-$TIMESTAMP.sql.gz"
TEMP_FILE="$BACKUP_FILE.tmp"
LOG_FILE="$LOG_DIR/backup-database.log"

mkdir -p "$BACKUP_DIR" "$LOG_DIR"

# ==========================================
# LOG APPEND (TIDAK MENGHAPUS LOG LAMA)
# ==========================================

exec >> "$LOG_FILE" 2>&1

echo
echo "=================================================="
echo "BACKUP DATABASE MYSQL"
echo "Timezone    : Asia/Jakarta (WIB / UTC+7)"
echo "Mulai       : $(date '+%Y-%m-%d %H:%M:%S WIB')"
echo "=================================================="

# ==========================================
# ERROR HANDLER
# ==========================================

cleanup() {
    rm -f "$TEMP_FILE"
}

handle_error() {
    EXIT_CODE=$?

    echo
    echo "[ERROR] Backup gagal!"
    echo "[ERROR] Exit code: $EXIT_CODE"
    echo "[ERROR] Waktu: $(date '+%Y-%m-%d %H:%M:%S WIB')"
    echo "=================================================="

    exit "$EXIT_CODE"
}

trap cleanup EXIT
trap handle_error ERR

# ==========================================
# LOCK
# ==========================================

exec 9>"$BACKUP_DIR/backup.lock"

if ! flock -n 9; then
    echo "[INFO] Backup lain sedang berjalan."
    echo "[INFO] Proses dibatalkan."
    exit 0
fi

# ==========================================
# PERIKSA KUBECTL
# ==========================================

if ! command -v kubectl >/dev/null 2>&1; then
    echo "[ERROR] kubectl tidak ditemukan."
    exit 1
fi

# ==========================================
# PERIKSA KONEKSI KUBERNETES
# ==========================================

if ! kubectl cluster-info >/dev/null 2>&1; then
    echo "[ERROR] Tidak dapat terhubung ke Kubernetes."
    exit 1
fi

# ==========================================
# CARI POD MYSQL
# ==========================================

MYSQL_POD=$(kubectl get pods \
    -n "$NAMESPACE" \
    -l "$POD_SELECTOR" \
    --field-selector=status.phase=Running \
    -o jsonpath='{.items[0].metadata.name}')

if [[ -z "$MYSQL_POD" ]]; then
    echo "[ERROR] Pod MySQL tidak ditemukan."
    echo "[INFO] Namespace: $NAMESPACE"
    echo "[INFO] Selector: $POD_SELECTOR"
    exit 1
fi

echo "[INFO] Pod MySQL: $MYSQL_POD"
echo "[INFO] Memulai proses mysqldump..."

# ==========================================
# BACKUP DATABASE
# ==========================================

kubectl exec -n "$NAMESPACE" "$MYSQL_POD" -- sh -c '
    set -eu

    if [ -n "${MYSQL_ROOT_PASSWORD_FILE:-}" ] && [ -f "$MYSQL_ROOT_PASSWORD_FILE" ]; then
        MYSQL_ROOT_PASSWORD=$(cat "$MYSQL_ROOT_PASSWORD_FILE")
    fi

    if [ -z "${MYSQL_ROOT_PASSWORD:-}" ]; then
        echo "MYSQL_ROOT_PASSWORD tidak tersedia di environment Pod." >&2
        exit 1
    fi

    export MYSQL_PWD="$MYSQL_ROOT_PASSWORD"

    if command -v mysqldump >/dev/null 2>&1; then
        DUMP_CMD=mysqldump
    elif command -v mariadb-dump >/dev/null 2>&1; then
        DUMP_CMD=mariadb-dump
    else
        echo "mysqldump atau mariadb-dump tidak ditemukan." >&2
        exit 1
    fi

    "$DUMP_CMD" -uroot \
        --all-databases \
        --single-transaction \
        --routines \
        --triggers \
        --events \
        --hex-blob
' | gzip -c > "$TEMP_FILE"

# ==========================================
# VALIDASI BACKUP
# ==========================================

if [[ ! -s "$TEMP_FILE" ]]; then
    echo "[ERROR] File backup kosong."
    exit 1
fi

if ! gzip -t "$TEMP_FILE"; then
    echo "[ERROR] File gzip tidak valid."
    exit 1
fi

# ==========================================
# SIMPAN BACKUP
# ==========================================

mv "$TEMP_FILE" "$BACKUP_FILE"

echo "[SUCCESS] Backup berhasil dibuat."
echo "[FILE] $BACKUP_FILE"
echo "[SIZE] $(du -h "$BACKUP_FILE" | awk '{print $1}')"

# ==========================================
# HAPUS BACKUP LAMA
# ==========================================

echo "[INFO] Menghapus backup lebih dari $RETENTION_DAYS hari..."

find "$BACKUP_DIR" \
    -maxdepth 1 \
    -type f \
    -name 'mysql-backup-*.sql.gz' \
    -mtime +"$RETENTION_DAYS" \
    -print -delete

# ==========================================
# SELESAI
# ==========================================

echo "[SUCCESS] Backup selesai."
echo "[TIME] $(date '+%Y-%m-%d %H:%M:%S WIB')"
echo "=================================================="

