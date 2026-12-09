# 🚀 GCP Cloud Infrastructure Monitoring and Automated Recovery Platform

A production-style cloud operations platform built on **Google Cloud Platform (GCP)** demonstrating infrastructure management, containerized application deployment, CI/CD automation, monitoring, alerting, and container recovery.

This project simulates how Cloud and DevOps Engineers manage modern applications in a cloud environment using Infrastructure as Code, container orchestration, observability tools, and automated deployment pipelines.

---

## 📌 Project Overview

The platform deploys a containerized FastAPI application on a Google Cloud Compute Engine VM and integrates:

- Automated CI/CD with GitHub Actions
- Secure authentication using Workload Identity Federation
- Container image management with Artifact Registry
- Application monitoring using Prometheus
- Dashboard visualization with Grafana
- Alert routing through Alertmanager
- Automatic container recovery using Docker restart policies

---

## 🎯 Real-World Problem

Organizations running applications in the cloud need to:

✅ Provision and manage infrastructure

✅ Deploy application updates safely

✅ Monitor health and performance

✅ Collect operational metrics

✅ Detect failures quickly

✅ Generate and route alerts

✅ Recover services automatically

This project demonstrates these cloud operations through a working deployment on Google Cloud Platform.

---

# 🏗️ Architecture

```text
Developer
    │
    ▼
GitHub Repository
    │
    ▼
GitHub Actions CI/CD
    │
    ├── Workload Identity Federation
    │
    ▼
Docker Image Build
    │
    ▼
Artifact Registry
    │
    ▼
GCP Compute Engine VM
    │
    ▼
Docker Compose
 ┌───────────────┬───────────────┬───────────────┬───────────────┐
 │   FastAPI     │ Prometheus    │ Grafana       │ Alertmanager  │
 └───────────────┴───────────────┴───────────────┴───────────────┘
```

---

## 🔄 Deployment Workflow

1. Developer pushes code to GitHub
2. GitHub Actions pipeline starts automatically
3. GitHub authenticates to GCP using Workload Identity Federation
4. Docker image is built
5. Image is pushed to Artifact Registry
6. Pipeline connects securely to VM through IAP
7. VM pulls the latest image
8. Docker Compose updates services
9. Health check verifies deployment
10. Prometheus monitors application metrics
11. Grafana visualizes system performance
12. Alertmanager handles alert routing

---

# ☁️ GCP Infrastructure

### Google Cloud Components

- Compute Engine VM
- VPC Network
- Firewall Rules
- Artifact Registry
- Service Accounts
- Workload Identity Federation
- Identity-Aware Proxy (IAP)

The Compute Engine VM hosts all application and monitoring containers.

---

# 🛠️ Technology Stack

| Category | Technology |
|-----------|------------|
| Cloud | Google Cloud Platform |
| Compute | Compute Engine |
| Networking | VPC, Firewall Rules |
| Backend | Python, FastAPI |
| Containerization | Docker |
| Container Management | Docker Compose |
| Monitoring | Prometheus |
| Visualization | Grafana |
| Alerting | Alertmanager |
| CI/CD | GitHub Actions |
| Security | Workload Identity Federation, IAP |
| Image Registry | Artifact Registry |
| IaC | Terraform |
| OS | Ubuntu Linux |

---

# 📦 Application Features

### Available Endpoints

| Endpoint | Description |
|-----------|------------|
| `/` | Home Endpoint |
| `/health` | Health Check |
| `/metrics` | Prometheus Metrics |
| `/test-error` | Error Testing |
| `/docs` | Swagger Documentation |

### Implemented Features

- Environment variable configuration
- Application logging
- Health monitoring
- Error handling
- Request count metrics
- Prometheus integration

---

# 🐳 Containerized Services

Docker Compose manages four services:

### 1. FastAPI
Main application service

### 2. Prometheus
Metrics collection and alert evaluation

### 3. Grafana
Monitoring dashboards and visualization

### 4. Alertmanager
Alert routing and notification management

### Container Features

- Dockerfile-based builds
- Container networking
- Restart policies
- Persistent logging
- Multi-service orchestration

---

# ⚙️ CI/CD Pipeline

GitHub Actions automates deployments using:

- Workload Identity Federation
- Artifact Registry
- IAP Tunnel Access
- Docker Build & Push
- Automated Health Verification

### Deployment Flow

```text
GitHub Push
      │
      ▼
GitHub Actions
      │
      ▼
Build Docker Image
      │
      ▼
Push to Artifact Registry
      │
      ▼
Connect to VM through IAP
      │
      ▼
Pull Latest Image
      │
      ▼
Docker Compose Deployment
      │
      ▼
Health Check Validation
```

---

# 📊 Monitoring & Alerting

## Prometheus

Configured for:

- Application scraping
- Metrics collection
- Alert rule evaluation
- Health monitoring

## Grafana

Provides dashboards for:

- Application performance
- Request metrics
- Service health
- Operational visibility

## Alertmanager

Handles:

- Alert routing
- Alert grouping
- Notification configuration

## Container Recovery

Docker restart policies provide basic automated container recovery when failures occur.

---

# ✅ Project Verification

The deployment was successfully validated through:

- FastAPI endpoint testing
- Health endpoint verification
- Docker container status checks
- Successful GitHub Actions workflow execution
- Artifact Registry image deployment
- Docker Compose validation

---

# 🔐 Security Implementation

Security controls implemented:

- Workload Identity Federation
- Identity-Aware Proxy (IAP)
- Service Account Permissions
- GitHub Secrets Management
- `.gitignore` for sensitive files

---

# 📸 Screenshots

| Screenshot | Description |
|------------|-------------|
| 01 | Compute Engine VM |
| 02 | VPC & Firewall Rules |
| 03 | Artifact Registry |
| 04 | Grafana Dashboard |
| 05 | Prometheus Targets |
| 06 | FastAPI Swagger UI |
| 07 | Docker Containers |
| 08 | GitHub Actions Workflow |
| 09 | Workload Identity Federation |
| 10 | Deployment Verification |
| 11 | Terraform Configuration |
| 12 | Architecture Diagram |

---

# 🌱 Learning Outcomes

Through this project I gained hands-on experience with:

- Google Cloud Platform (GCP)
- Compute Engine
- Cloud Networking
- Linux Administration
- Docker & Docker Compose
- FastAPI Development
- GitHub Actions CI/CD
- Workload Identity Federation
- Identity-Aware Proxy
- Artifact Registry
- Prometheus Monitoring
- Grafana Dashboards
- Alertmanager
- Cloud Application Deployment

---

# 🚧 Terraform Status

Terraform is included in the architecture design.

Current Status:

✅ Terraform folder structure created

✅ Infrastructure architecture planned

⏳ `main.tf` implementation pending

⏳ Infrastructure migration to Terraform pending

Current infrastructure is operational and managed manually while Terraform implementation is under development.

---

# 🔮 Future Enhancements

- Complete Terraform provisioning
- Infrastructure automation through IaC
- Advanced alert notification channels
- Log aggregation and centralized logging
- SSL/TLS configuration
- Monitoring verification expansion
- Multi-environment deployments
- Automated rollback strategy

---

# 📂 Repository

**GitHub Repository**

🔗 https://github.com/nischiashok/ai-cloud-operations-platform

---

### 👩‍💻 Author

**Nishchitha**

Cloud | DevOps | Infrastructure Automation | CI/CD | Observability | GCP
