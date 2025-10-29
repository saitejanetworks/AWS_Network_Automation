# AWS Network Automation & Monitoring Project (Windows Compatible)

## Overview
This project automates the setup and monitoring of an AWS-based network using **Terraform**, **Ansible**, **Python**, **Prometheus**, and **Grafana**.

It provisions a VPC, subnets, and EC2 instances, installs monitoring agents, and exposes metrics for visualization.

---

## Tools Required
- AWS CLI configured (`aws configure`)
- Terraform v1.5+
- Python 3.10+
- Ansible (Windows WSL or Ansible for Windows)
- Prometheus & Grafana (Docker or local install)

---

## Setup Instructions

### 1. Configure AWS CLI
```powershell
aws configure
# Enter AWS Access Key, Secret, region (e.g., us-east-1), and output format json
```

### 2. Terraform Infrastructure
```powershell
cd terraform
terraform init
terraform apply -auto-approve
```

### 3. Deploy Monitoring Agent
```powershell
cd ..\ansible
ansible-playbook playbook.yml -i inventory.yml
```

### 4. Start Python Prometheus Exporter
```powershell
cd ..\python
python monitor.py
```

### 5. Grafana Setup
- Import dashboard from `grafana/dashboards/network_dashboard.json`
- Connect Prometheus as data source (`http://localhost:9090`)

---

## Expected Output
- Terraform creates EC2, VPC, and Security Groups.
- Ansible installs monitoring agent on EC2.
- Python exposes metrics at `http://<ec2-ip>:8000/metrics`.
- Grafana displays bandwidth, latency, CPU usage, and uptime.

