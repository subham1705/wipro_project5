#!/bin/bash
set -e
trap 'echo "Error on line $LINENO"; exit 1' ERR

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"

while true; do
  clear
  echo "==============================="
  echo "  SYSTEM MAINTENANCE SUITE"
  echo "==============================="
  echo "1) Run Backup"
  echo "2) System Update & Cleanup"
  echo "3) Monitor Logs"
  echo "4) Run All Tasks"
  echo "5) Exit"
  echo "-------------------------------"
  read -rp "Enter your choice [1-5]: " choice

  case $choice in
    1) bash "$BASE_DIR/backup.sh" ;;
    2) bash "$BASE_DIR/update_cleanup.sh" ;;
    3) bash "$BASE_DIR/log_monitor.sh" ;;
    4)
       bash "$BASE_DIR/backup.sh"
       bash "$BASE_DIR/update_cleanup.sh"
       bash "$BASE_DIR/log_monitor.sh"
       ;;
    5) echo "Exiting..."; exit 0 ;;
    *) echo "Invalid choice";;
  esac
  read -rp "Press Enter to continue..."
done