# Linux Infrastructure & Security Lab (SOC Portfolio Project)

## Overview
This project simulates a small-scale SOC (Security Operations Center) environment built on Linux.
It demonstrates infrastructure setup, network segmentation, log monitoring, and basic threat detection using Bash.

The lab is designed to reflect real-world SOC analyst responsibilities rather than a simple demo.

---

## Architecture

**Host Environment**
- Ubuntu Server (via Vagrant)
- Docker & Docker Compose

**Network Segmentation**
- DMZ Network: Public-facing services
- Internal Network: Internal application services

**Services**
- Nginx Web Server (DMZ)
- Internal Application Container
- Attack Simulation Container (failed login attempts)

---

## Infrastructure Provisioning

The environment is provisioned using **Vagrant**:
- Automated OS setup
- Docker & Docker Compose installation
- User and permission preparation

This separation reflects real-world infrastructure-as-code practices.

---

## Security Controls Implemented

- Linux user privilege separation
- Network segmentation using Docker networks
- Firewall-ready host (UFW compatible)
- Centralized log storage

---

## Log Monitoring & Detection

A custom Bash script performs:
- Real-time log monitoring
- Pattern-based detection of suspicious activity
- Alert generation on failed login attempts

### Example Detection Rule
- Trigger alert on `FAILED LOGIN` events in authentication logs

Alerts are written to a dedicated alerts log for further analysis.

---

## Project Structure

SOC-Linux-Infrastructure-Lab/
├── vagrant/ # Infrastructure provisioning
├── docker/ # Containerized services
├── scripts/ # Detection & monitoring logic
├── logs/ # Centralized logs
├── alerts/ # Generated security alerts
└── README.md


---

## Skills Demonstrated

- Linux Administration
- Docker & Container Networking
- Infrastructure as Code (Vagrant)
- Log Analysis & Monitoring
- Bash Scripting
- SOC Mindset & Incident Detection

---

## Future Improvements

- Fail2Ban integration
- SIEM stack (ELK / Wazuh)
- GeoIP-based alerting
- Brute-force threshold detection
- Incident response playbooks

---

## Author
Daniel Wolf Bogatko  
SOC Analyst | Linux | Security Monitoring
