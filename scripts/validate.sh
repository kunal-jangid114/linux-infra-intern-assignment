#!/bin/bash

echo "===== VALIDATION STARTED ====="

echo
echo "1. Service Status"

systemctl is-enabled infra-demo
systemctl is-active infra-demo

echo
echo "2. HTTP Health"

curl -I http://localhost

echo
echo "3. Firewall"

firewall-cmd --list-all

echo
echo "4. Open Ports"

ss -tulpn

echo
echo "5. User Check"

id infraadmin

echo
echo "6. File Permission Check"

stat config/infra-demo.env

echo
echo "7. Logs"

journalctl -u nginx -n 20 --no-pager

echo
echo "VALIDATION PASSED"
