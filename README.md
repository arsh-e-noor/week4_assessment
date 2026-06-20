# Week 4 DevOps Assessment

## Project Overview

This project demonstrates a complete DevOps workflow using Infrastructure as Code (IaC), Configuration Management, and Monitoring tools.

The objective was to provision cloud infrastructure, configure servers automatically, deploy a web application, and implement a monitoring solution.

---

## Architecture

```text
Terraform
    ↓
AWS Infrastructure
(VPC, Subnet, Security Group, EC2)

    ↓

Ansible
(Server Configuration)

    ↓

Nginx Web Server
(Custom Landing Page)

    ↓

Prometheus
(Metrics Collection)

    ↓

Grafana
(Monitoring Dashboard)
```

---

## Technologies Used

### Infrastructure as Code

* Terraform

### Cloud Platform

* AWS EC2
* AWS VPC
* AWS Subnet
* AWS Security Groups

### Configuration Management

* Ansible

### Web Server

* Nginx

### Monitoring

* Prometheus
* Grafana
* Node Exporter

### Containerization

* Docker
* Docker Compose

---

# Project Structure

```text
week4_assessment/

├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── terraform.tfvars
│   └── modules/
│       ├── network/
│       └── ec2/
│
├── ansible/
│   ├── inventory.ini
│   ├── ansible.cfg
│   ├── deploy.yml
│   ├── files/
│   │   ├── index.html
│   │   └── style.css
│   └── templates/
│
├── monitoring/
│   ├── docker-compose.yml
│   ├── prometheus.yml
│   └── README.md
│
├── screenshots/
│
└── README.md
```

---

# Part 1 – Infrastructure Provisioning

Terraform was used to provision AWS infrastructure.

### Resources Created

* VPC
* Public Subnet
* Internet Gateway
* Route Table
* Security Group
* EC2 Instance

### Features

* Reusable Terraform modules
* Variables and outputs
* Infrastructure as Code approach
* Automated resource provisioning

---

# Part 2 – Configuration Management

Ansible was used to configure the EC2 instance.

### Tasks Performed

* Update package repository
* Install Nginx
* Enable and start Nginx service
* Deploy custom website files
* Restart web service automatically

### Outcome

A custom landing page was successfully deployed on the EC2 instance using Ansible automation.

---

# Part 3 – Monitoring Stack

Docker Compose was used to deploy the monitoring solution.

### Components

#### Prometheus

Responsible for collecting and storing system metrics.

#### Node Exporter

Provides system-level metrics such as:

* CPU Usage
* Memory Usage
* Disk Usage
* Network Statistics

#### Grafana

Visualizes collected metrics through dashboards.

---

# Monitoring Dashboard

The following metrics are monitored:

* CPU Utilization
* Memory Usage
* Disk Usage
* System Load
* Network Traffic

Dashboard used:

Node Exporter Full Dashboard (ID: 1860)

---

# Deployment Steps

## Terraform

```bash
cd terraform

terraform init

terraform plan

terraform apply
```

## Ansible

```bash
cd ansible

ansible-playbook deploy.yml
```

## Monitoring

```bash
cd monitoring

docker compose up -d
```

---

# Access URLs

## Website

```text
http://<EC2-PUBLIC-IP>
```

## Prometheus

```text
http://localhost:9090
```

## Grafana

```text
http://localhost:3001
```

Default Credentials:

```text
Username: admin
Password: admin
```

---

# Screenshots

The screenshots directory contains:

* Terraform Infrastructure Creation
* EC2 Instance Running
* Ansible Deployment
* Website Deployment
* Docker Containers
* Prometheus Targets
* Prometheus Metrics
* Grafana Dashboard

---

# Key Learning Outcomes

Through this assessment, the following DevOps concepts were implemented:

* Infrastructure as Code (Terraform)
* Cloud Resource Provisioning (AWS)
* Configuration Management (Ansible)
* Automated Web Deployment
* Containerized Monitoring Stack
* Metrics Collection with Prometheus
* Dashboard Visualization with Grafana
* End-to-End DevOps Workflow

---

# Conclusion

This project successfully demonstrates a complete DevOps workflow from infrastructure provisioning to monitoring. Terraform was used to automate AWS resource creation, Ansible was used for server configuration and application deployment, and Prometheus with Grafana was used to implement monitoring and visualization. The project showcases practical experience with modern DevOps tools and best practices.
