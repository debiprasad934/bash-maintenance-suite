#!/usr/bin/env bash
set -euo pipefail

echo " Updating packages..."
sudo apt update -y
echo "  Upgrading..."
sudo apt upgrade -y
echo " Cleaning up..."
sudo apt autoremove -y
sudo apt autoclean -y
echo " Done."
