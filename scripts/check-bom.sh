
#!/usr/bin/env bash
set -Eeuo pipefail

# ==========================================================
# GOODDAY BOM CHECKER
# Memeriksa UTF-8 BOM pada file PHP dan Blade
# ==========================================================

# Lokasi project otomatis berdasarkan lokasi script
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
APP_DIR="${APP_DIR:-$(dirname "$SCRIPT_DIR")}"
LOG_DIR="$APP_DIR/logs"
LOG="$LOG_DIR/bom-check.log"

# ==========================================================
# LOGGING
# ==========================================================

mkdir -p "$LOG_DIR"

log() {
    echo "$(TZ=Asia/Jakarta date '+%Y-%m-%d %H:%M:%S %Z') [bom-check] $*" | tee -a "$LOG"
}

# ==========================================================
# VALIDASI PROJECT
# ==========================================================

if [[ ! -d "$APP_DIR" ]]; then
    log "FAIL: Direktori project tidak ditemukan: $APP_DIR"
    exit 1
fi

if ! command -v python3 >/dev/null 2>&1; then
    log "FAIL: Python3 tidak ditemukan"
    exit 1
fi

cd "$APP_DIR"

log "=============================================="
log "Memulai pemeriksaan BOM"
log "Project : $APP_DIR"
log "=============================================="

# ==========================================================
# PEMERIKSAAN BOM MENGGUNAKAN PYTHON
# ==========================================================

set +e

python3 - "$APP_DIR" 2>&1 <<'PY' | tee -a "$LOG"
import os
import sys

APP_DIR = os.path.abspath(sys.argv[1])

EXCLUDED_DIRS = {
    "vendor",
    "node_modules",
    ".git",
    ".idea",
    ".vscode",
    "__pycache__",
    ".next",
    ".nuxt",
    "storage",
    "cache",
}

EXTENSIONS = (
    ".php",
    ".phtml",
)

BOM = b"\xef\xbb\xbf"

found = []
scanned = 0
errors = []

for current_root, dirs, files in os.walk(APP_DIR, followlinks=False):

    # Hindari direktori yang tidak perlu diperiksa
    dirs[:] = [
        d for d in dirs
        if d not in EXCLUDED_DIRS
        and not os.path.islink(os.path.join(current_root, d))
    ]

    for filename in files:

        if not filename.lower().endswith(EXTENSIONS):
            continue

        filepath = os.path.join(current_root, filename)
        relative_path = os.path.relpath(filepath, APP_DIR)

        try:
            with open(filepath, "rb") as f:
                first_bytes = f.read(3)

            scanned += 1

            if first_bytes == BOM:
                found.append(relative_path)

        except (OSError, PermissionError) as exc:
            errors.append(f"{relative_path}: {exc}")

print(f"Project       : {APP_DIR}")
print(f"File diperiksa: {scanned}")

if found:
    print()
    print("BOM DITEMUKAN:")
    for path in found:
        print(f"  [FAIL] {path}")

else:
    print()
    print("AMAN: Tidak ditemukan UTF-8 BOM.")

if errors:
    print()
    print("FILE GAGAL DIPERIKSA:")

    for error in errors:
        print(f"  [ERROR] {error}")

    sys.exit(2)

if found:
    sys.exit(1)

sys.exit(0)
PY

check_status=${PIPESTATUS[0]}

set -e

# ==========================================================
# HASIL AKHIR
# ==========================================================

case "$check_status" in
    0)
        log "RESULT: PASS - Tidak ditemukan BOM"
        ;;
    1)
        log "RESULT: FAIL - Ditemukan file dengan BOM"
        ;;
    *)
        log "RESULT: ERROR - Pemeriksaan tidak selesai dengan normal"
        ;;
esac

exit "$check_status"

