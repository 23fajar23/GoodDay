MAX_SIZE=100M
LOG_DIR=/var/lib/docker/containers

find "$LOG_DIR" -name '*-json.log' -size +"$MAX_SIZE" -print -exec truncate -s 0 {} \;

echo "$(date '+%F %T') HK log docker selesai"
