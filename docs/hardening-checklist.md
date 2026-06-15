# Hardening Checklist

## Applied Security Measures

### 1. Disabled Root SSH Login

Configuration:

* Edited `/etc/ssh/sshd_config`
* Set `PermitRootLogin no`

Reason:
Prevent direct remote login as the root user. Administrators should use a normal account and elevate privileges using sudo.

---

### 2. Firewall Enabled

Configuration:

* Enabled and started firewalld
* Opened only required service ports

Commands Used:

```
systemctl enable firewalld
systemctl start firewalld
firewall-cmd --permanent --add-port=8080/tcp
firewall-cmd --reload
```

Reason:
Reduce network exposure by allowing only required traffic.

---

### 3. Non-Root Administrative User Created

Configuration:

* Created user `infraadmin`
* Added user to wheel group

Commands Used:

```
useradd -m infraadmin
usermod -aG wheel infraadmin
```

Reason:
Avoid performing routine administration tasks as root.

---

### 4. Restricted File Permissions

Configuration:

* Applied secure permissions on configuration files.

Commands Used:

```
chmod 640 config/infra-demo.env
chown root:root config/infra-demo.env
```

Reason:
Prevent unauthorized modification of configuration files.

---

### 5. Package Updates Applied

Configuration:

* Updated installed packages using DNF.

Commands Used:

```
dnf update -y
```

Reason:
Ensure latest security patches are installed.

---

### 6. Disabled Unused Services

Configuration:

* Disabled services not required for the assignment where applicable.

Example:

```
systemctl disable cups
```

Reason:
Reduce attack surface and unnecessary resource usage.

---

## Security Controls Intentionally Not Applied

### 1. SELinux Customization

Reason:
RHEL 9 already provides SELinux protection by default. Custom policies were outside the scope of this assignment.

### 2. Fail2Ban

Reason:
Not installed to keep the environment lightweight and focused on core Linux administration tasks.

### 3. SSH Key-Only Authentication

Reason:
Password authentication was retained for simplicity during testing inside the local VM environment.

---

## Conclusion

The server was hardened using practical baseline security measures including firewall protection, restricted SSH access, non-root administration, secure permissions, package updates, and service reduction while maintaining system usability.
