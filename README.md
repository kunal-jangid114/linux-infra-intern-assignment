# Linux Infrastructure Internship Assignment

## Project Overview

This project demonstrates Linux server provisioning, service management, automation, validation, and basic security hardening on RHEL 9. The objective is to automate infrastructure setup and ensure that services remain operational after system reboot.

## Architecture

Components used in this project:

* RHEL 9 Virtual Machine
* Nginx Web Service
* Systemd Service Unit
* Systemd Timer
* Firewalld
* Bash Automation Scripts
* Validation Scripts

## Requirements

* RHEL 9
* systemd
* firewalld
* nginx
* git
* curl

## Installation

Clone the repository:

git clone <repository-url>

Move into the project directory:

cd linux-infra-intern-assignment

## Provisioning

Run the provisioning script:

./scripts/provision.sh

This script performs:

* Package installation
* User creation
* Firewall configuration
* Service setup
* Initial system configuration

## Validation

Run:

./scripts/validate.sh

Validation checks:

* Service status
* Firewall configuration
* User existence
* Open ports
* System logs

## Reboot Testing

The system was rebooted after provisioning.

After reboot:

* Services started successfully
* Timer remained active
* Validation completed successfully

## Troubleshooting

Common issues:

### Nginx fails to start

Check:

systemctl status nginx

### Port already in use

Check:

ss -tulpn

### Timer not running

Check:

systemctl status infra-maintenance.timer

## Hardening

Security measures applied:

* Disabled root SSH login
* Enabled firewall
* Created non-root administrative user
* Restricted file permissions
* Updated packages
* Disabled unnecessary services

## AI Assistance Notes

AI tools were used for:

* Understanding systemd configuration
* Reviewing shell scripts
* Generating documentation structure

All commands and configurations were manually tested and verified on RHEL 9 before submission.

## Demo Video

Demo Video Link:
https://drive.google.com/file/d/10G1F3_JArVWawc62DaQRX6vH2aPwgqZi/view?usp=sharing
