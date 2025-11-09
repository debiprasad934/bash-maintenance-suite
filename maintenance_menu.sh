
set -euo pipefail

while true; do
  clear
  echo "=============================="
  echo "🔧 System Maintenance Menu"
  echo "=============================="
  echo "1) Run Backup"
  echo "2) Update & Cleanup"
  echo "3) Monitor Logs"
  echo "4) Exit"
  echo "=============================="
  read -rp "Select an option [1-4]: " opt

  case "${opt:-}" in
    1) ./backup.sh ; read -rp "Press Enter to continue..." ;;
    2) ./update_cleanup.sh ; read -rp "Press Enter to continue..." ;;
    3) ./log_monitor.sh ; read -rp "Press Enter to continue..." ;;
    4) echo " Bye!"; exit 0 ;;
    *) echo " Invalid option"; sleep 1 ;;
  esac
done
