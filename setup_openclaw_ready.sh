#!/bin/bash

set -e

echo "===== UPDATE SYSTEM ====="
# Update dan upgrade package system
sudo apt update && sudo apt upgrade -y

echo "===== INSTALL DEPENDENCIES ====="
# Install dependency dasar untuk build dan HTTPS repo
sudo apt install -y curl ca-certificates gnupg git build-essential

echo "===== INSTALL NODEJS 24 ====="
# Setup repository NodeSource untuk NodeJS 24
curl -fsSL https://deb.nodesource.com/setup_24.x | sudo -E bash -

# Install NodeJS
sudo apt install -y nodejs

echo "===== CHECK NODE VERSION ====="
# Validasi instalasi NodeJS dan NPM
node -v
npm -v

echo "===== INSTALL OPENCLAW ====="
# Install OpenClaw via script resmi
curl -fsSL https://openclaw.ai/install.sh | bash

echo "===== VERIFY OPENCLAW ====="
# Cek apakah OpenClaw sudah terinstall
openclaw --version

echo "===== SETUP OPENCLAW SERVICE ====="
# Install daemon/service OpenClaw (systemd)
openclaw onboard --install-daemon

echo "===== ENABLE & START SERVICE ====="
# Reload systemd agar service baru terbaca
sudo systemctl daemon-reexec
sudo systemctl daemon-reload

# Enable agar otomatis jalan saat boot
sudo systemctl enable openclaw

# Start service sekarang juga
sudo systemctl start openclaw

echo "===== CHECK SERVICE STATUS ====="
# Cek status service
sudo systemctl status openclaw --no-pager

echo "===== INSTALLATION COMPLETE ====="