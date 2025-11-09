
set -euo pipefail

SOURCE="${1:-/home/$USER/Documents}"
DEST="/home/$USER/Backup"
STAMP="$(date +'%Y-%m-%d_%H-%M-%S')"
OUT="$DEST/backup_$STAMP.tar.gz"

mkdir -p "$DEST"
echo " Backing up: $SOURCE"
tar -czf "$OUT" "$SOURCE"
echo " Backup created at: $OUT"
