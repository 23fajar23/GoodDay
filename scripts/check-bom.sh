#!/bin/sh

APP_DIR="/opt/e-statment/GoodDay"
LOG="$APP_DIR/logs/bom-check.log"

cd "$APP_DIR" || exit 1

echo "================================" >> "$LOG"
echo "Pemeriksaan BOM: $(date)" >> "$LOG"

python3 - <<'PY' >> "$LOG"
import os

found = []

for root, dirs, files in os.walk("."):
    dirs[:] = [
        d for d in dirs
        if d not in ["vendor", "node_modules", ".git"]
    ]

    for name in files:
        if name.endswith((".php", ".blade.php")):
            path = os.path.join(root, name)

            try:
                with open(path, "rb") as f:
                    if f.read(3) == b"\xef\xbb\xbf":
                        found.append(path)
            except OSError:
                pass

if found:
    print("BOM DITEMUKAN:")
    for path in found:
        print(path)
else:
    print("AMAN: Tidak ditemukan BOM.")
PY
