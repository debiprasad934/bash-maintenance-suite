set -euo pipefail

LOG_FILE="/var/log/syslog"
OUT="$HOME/log_alerts.txt"
PATTERN='error|fail|critical|warn|panic'

echo " Scanning $LOG_FILE..."
sudo grep -iE "$PATTERN" "$LOG_FILE" > "$OUT" || true

if [[ -s "$OUT" ]]; then
  echo "  Alerts found → $OUT"
else
  echo " No critical entries."
fi
