#!/usr/bin/env bash
set -Eeuo pipefail

# ==========================================
# BACKUP DATABASE MYSQL - KUBERNETES / KIND
# ==========================================

APP_DIR="/data/e-statment/GoodDay/BackupDB"
BACKUP_DIR="$APP_DIR/db"
LOG_DIR="$APP_DIR/logs"

NAMESPACE="default"
POD_SELECTOR="app=mysql"

# Backup disimpan selama 3 hari
RETENTION_DAYS=3

TIMESTAMP=$(date '+%Y-%m-%d_%H-%M-%S')
BACKUP_FILE="$BACKUP_DIR/mysql-backup-$TIMESTAMP.sql.gz"
TEMP_FILE="$BACKUP_FILE.tmp"
LOG_FILE="$LOG_DIR/backup-database.log"

mkdir -p "$BACKUP_DIR" "$LOG_DIR"

# Semua output masuk ke log
exec >> "$LOG_FILE" 2>&1

echo
echo "=========================================="
echo "Backup database dimulai: $(date '+%F %T')"
echo "=========================================="

cleanup() {
    rm -f "$TEMP_FILE"
}
trap cleanup EXIT

# Cegah dua proses backup berjalan bersamaan
exec 9>"$BACKUP_DIR/backup.lock"
if ! flock -n 9; then
    echo "[INFO] Backup lain sedang berjalan. Proses dibatalkan."
    exit 0
fi

# Periksa kubectl
if ! command -v kubectl >/dev/null 2>&1; then
    echo "[ERROR] kubectl tidak ditemukan."
    exit 1
fi

# Periksa koneksi Kubernetes
if ! kubectl cluster-info >/dev/null 2>&1; then
    echo "[ERROR] Tidak dapat terhubung ke Kubernetes."
    exit 1
fi

# Cari Pod MySQL yang sedang Running
MYSQL_POD=$(kubectl get pods \
    -n "$NAMESPACE" \
    -l "$POD_SELECTOR" \
    --field-selector=status.phase=Running \
    -o jsonpath='{.items[0].metadata.name}')

if [[ -z "$MYSQL_POD" ]]; then
    echo "[ERROR] Pod MySQL tidak ditemukan."
    echo "Namespace: $NAMESPACE"
    echo "Selector: $POD_SELECTOR"
    exit 1
fi

echo "[INFO] Pod MySQL: $MYSQL_POD"
echo "[INFO] Memulai proses mysqldump..."

# Jalankan dump di dalam Pod MySQL, lalu kompres di VPS.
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

# Pastikan file hasil backup valid
if [[ ! -s "$TEMP_FILE" ]]; then
    echo "[ERROR] File backup kosong."
    exit 1
fi

if ! gzip -t "$TEMP_FILE"; then
    echo "[ERROR] File gzip tidak valid."
    exit 1
fi

# Simpan hasil dengan nama final
mv "$TEMP_FILE" "$BACKUP_FILE"

echo "[SUCCESS] Backup berhasil dibuat."
echo "[FILE] $BACKUP_FILE"
echo "[SIZE] $(du -h "$BACKUP_FILE" | awk '{print $1}')"

# Hapus backup lama
echo "[INFO] Menghapus backup lebih dari $RETENTION_DAYS hari..."
find "$BACKUP_DIR" \
    -maxdepth 1 \
    -type f \
    -name 'mysql-backup-*.sql.gz' \
    -mtime +"$RETENTION_DAYS" \
    -print -delete

echo "[DONE] Backup selesai: $(date '+%F %T')"
echo "=========================================="
