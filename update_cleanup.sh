#!/bin/bash
set -e
trap 'echo "Error on line $LINENO"; exit 1' ERR

sudo apt update && sudo apt upgrade -y
sudo apt autoremove -y && sudo apt autoclean -y

echo "System update and cleanup complete"
