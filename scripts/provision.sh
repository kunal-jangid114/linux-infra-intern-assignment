#!/bin/bash

set -e

echo "===== Provisioning Started ====="

if [ -f /etc/os-release ]; then
    . /etc/os-release
    echo "OS Detected: $NAME $VERSION_ID"
fi

sudo hostnamectl set-hostname infra-server

sudo timedatectl set-timezone Asia/Kolkata

sudo dnf update -y

sudo dnf install -y \
nginx \
git \
curl \
firewalld \
sudo

if ! id infraadmin &>/dev/null
then
    sudo useradd -m infraadmin
    sudo passwd infraadmin
    sudo usermod -aG wheel infraadmin
fi

sudo mkdir -p /var/log/infra-demo

sudo chown infraadmin:infraadmin /var/log/infra-demo

sudo systemctl enable nginx
sudo systemctl start nginx

sudo systemctl enable firewalld
sudo systemctl start firewalld

if ! firewall-cmd --list-ports | grep -q 80/tcp
then
    sudo firewall-cmd --permanent --add-service=http
fi

sudo firewall-cmd --reload

sudo systemctl disable cups 2>/dev/null || true

echo "Provisioning Complete"
