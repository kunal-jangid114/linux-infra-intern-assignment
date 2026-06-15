Problem: Nginx service not starting.
Solution: Check systemctl status nginx and journalctl logs.

Problem: Port already in use.
Solution: Use ss -tulpn to identify conflicting service.

Problem: Firewall blocks access.
Solution: Verify firewall rules using firewall-cmd.

Problem: Timer not running.
Solution: Check systemctl status infra-maintenance.timer.
