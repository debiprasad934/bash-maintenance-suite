
set -euo pipefail

LOG="$HOME/maintenance.log"
touch "$LOG"

run() {
  local script="$1"
  {
    echo "----------------------------------------"
    echo "$(date +'%F %T') : Running $script"
    bash "$script"
  } >>"$LOG" 2>&1
  local code=$?
  if [[ $code -eq 0 ]]; then
    echo " $script completed."
  else
    echo " $script failed (exit $code). Check $LOG"
  fi
}

echo " Starting maintenance (log: $LOG)"
run backup.sh
run update_cleanup.sh
run log_monitor.sh
echo " All tasks finished."
