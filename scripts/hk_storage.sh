#!/usr/bin/env bash
set -euo pipefail

# Konfigurasi
SOURCE_DIRS="/opt/e-statment/GoodDay"
BACKUP_DIR="/backup/storage"
LOG_DIR="/var/log/hk_backup"
RETENTION_DAYS=7
DATE_TAG="$(date +'%Y-%m-%d_%H-%M-%S')"
ARCHIVE_NAME="backup_${DATE_TAG}.tar.gz"
LOG_FILE="${LOG_DIR}/hk_${DATE_TAG}.log"

mkdir -p "$BACKUP_DIR" "$LOG_DIR"

log() {
  echo "[$(date +'%Y-%m-%d %H:%M:%S')] $*" | tee -a "$LOG_FILE"
}

log "Mulai backup dari: $SOURCE_DIRS"

# Cek sisa ruang disk di partisi backup
df -h "$BACKUP_DIR" >> "$LOG_FILE"

# Kompres data
tar -czf "${BACKUP_DIR}/${ARCHIVE_NAME}" $SOURCE_DIRS
log "Arsip dibuat: ${BACKUP_DIR}/${ARCHIVE_NAME}"

# Sinkronisasi ke storage/server tujuan (jika aktif)
if [[ -n "$REMOTE_TARGET" ]]; then
  rsync -az --delete-excluded "${BACKUP_DIR}/${ARCHIVE_NAME}" "$REMOTE_TARGET" >> "$LOG_FILE" 2>&1
  log "Sync selesai ke: $REMOTE_TARGET"
fi

# Housekeeping: hapus backup lokal yang lebih lama dari RETENTION_DAYS
DELETED_COUNT=$(find "$BACKUP_DIR" -maxdepth 1 -type f -name "backup_*.tar.gz" -mtime +"$RETENTION_DAYS" -print -delete | wc -l)
log "Housekeeping selesai. File terhapus: ${DELETED_COUNT}"

# Housekeeping log (simpan 30 hari)
find "$LOG_DIR" -maxdepth 1 -type f -name "hk_*.log" -mtime +30 -delete
