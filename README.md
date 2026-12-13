# GCP Cloud Operations Platform

A cloud infrastructure and monitoring platform built on Google Cloud Platform (GCP). This project demonstrates Infrastructure as Code, containerized application deployment, monitoring, alerting, and CI/CD automation.

## 1. Project Overview

The platform runs a containerized FastAPI application on a GCP Compute Engine VM.

It integrates:

- Terraform for GCP infrastructure provisioning
- Docker and Docker Compose for containerization
- GitHub Actions for CI/CD automation
- Workload Identity Federation for secure GitHub authentication
- Artifact Registry for Docker image storage
- Prometheus for application metrics collection
- Grafana for monitoring dashboards
- Alertmanager for alert routing and Gmail notifications

## 2. Architecture

```text
Developer
    |
    v
GitHub Repository
    |
    v
GitHub Actions
    |
    v
Workload Identity Federation
    |
    v
Docker Image Build
    |
    v
Artifact Registry
    |
    v
GCP Compute Engine VM
    |
    v
Docker Compose
    |
    +----------+-------------+-------------+
    |          |             |             |
  FastAPI   Prometheus    Grafana     Alertmanager
    |          |             |             |
    +----------+-------------+-------------+
               |
        Metrics and Alerts
               |
          Gmail SMTP
```

## 3. GCP Infrastructure

Terraform provisions the following resources:

| Resource | Purpose |
|---|---|
| Compute Engine | Hosts the application and monitoring services |
| VPC Network | Provides private cloud networking |
| Subnet | Provides the VM network range |
| Firewall Rules | Controls network access |
| Service Accounts | Provides application and deployment identities |
| Artifact Registry | Stores Docker images |
| Workload Identity Pool | Establishes GitHub identity federation |
| Workload Identity Provider | Validates GitHub OIDC tokens |
| Custom IAM Role | Grants required VM SSH permissions |
| IAP IAM Binding | Allows secure SSH tunneling |

### Infrastructure Configuration

- Region: asia-south1
- Zone: asia-south1-a
- VM: ai-cloud-vm
- Machine type: e2-small
- Operating system: Debian 12
- VPC: ai-cloud-vpc
- Subnet: ai-cloud-subnet
- Subnet CIDR: 10.10.0.0/24
- Artifact Registry: ai-cloud-images

Terraform configuration and validation have been completed. The latest Terraform plan reported no infrastructure changes.

## 4. Technology Stack

| Category | Technology |
|---|---|
| Cloud | Google Cloud Platform |
| Infrastructure as Code | Terraform |
| Compute | Compute Engine |
| Networking | VPC, Subnets, Firewall Rules |
| Operating System | Debian 12 |
| Backend | Python, FastAPI |
| Containerization | Docker |
| Container Orchestration | Docker Compose |
| Monitoring | Prometheus |
| Visualization | Grafana |
| Alerting | Alertmanager |
| CI/CD | GitHub Actions |
| Image Registry | Artifact Registry |
| Authentication | Workload Identity Federation |
| Secure VM Access | IAP SSH |

## 5. FastAPI Application

FastAPI provides the application endpoints and exposes metrics for Prometheus.

### Endpoints

| Endpoint | Purpose |
|---|---|
| `/` | Application information |
| `/health` | Application health check |
| `/metrics` | Prometheus metrics endpoint |
| `/docs` | FastAPI Swagger documentation |

### Implemented Features

- Environment variable configuration
- Application logging
- Health endpoint
- Prometheus metrics integration
- Request monitoring

## 6. Docker and Docker Compose

The application is packaged into a Docker image using a Dockerfile.

Docker Compose manages four containers:

| Container | Purpose |
|---|---|
| FastAPI | Runs the application |
| Prometheus | Collects application metrics |
| Grafana | Displays monitoring dashboards |
| Alertmanager | Handles alert notifications |

### Container Configuration

- Docker image builds
- Container networking
- Restart policies
- Health checks
- Persistent Grafana storage
- Environment variable configuration
- Non-root FastAPI application user

## 7. Prometheus Monitoring

Prometheus collects metrics from the FastAPI application.

Configuration includes:

- Scrape interval of 15 seconds
- FastAPI metrics endpoint
- Application health monitoring
- Alert rule evaluation
- Alertmanager integration

The FastAPI application exposes its metrics through `/metrics`.

## 8. Grafana Dashboards

Grafana connects to Prometheus as its data source.

It provides visibility into:

- Application health
- Request metrics
- Python process metrics
- Service monitoring

Grafana uses persistent Docker volume storage.

## 9. Alertmanager and Notifications

Alertmanager receives alerts from Prometheus.

The configuration includes:

- Alert routing
- Alert grouping
- Gmail SMTP notification settings
- Resolved alert notifications

SMTP credentials are stored in a separate password file on the VM. The secret file is mounted into the Alertmanager container as read-only.

The application and monitoring configuration do not contain the Gmail password.

## 10. Terraform Infrastructure as Code

Terraform manages the GCP infrastructure.

### Terraform Concepts Implemented

- Google Cloud provider
- Resources
- Variables
- Outputs
- IAM permissions
- Service accounts
- Workload Identity Federation
- Artifact Registry
- Compute Engine
- VPC and subnet
- Firewall configuration
- Terraform state management

### Validation Performed

- `terraform fmt -check -recursive`
- `terraform validate`
- `terraform plan`

The latest plan reported:

`No changes. Your infrastructure matches the configuration.`

## 11. GitHub Actions CI/CD

The project includes a GitHub Actions deployment workflow.

### Intended Pipeline

1. Developer pushes changes to the main branch.
2. GitHub Actions starts.
3. GitHub authenticates to GCP using Workload Identity Federation.
4. Docker builds the FastAPI image.
5. The image is pushed to Artifact Registry.
6. GitHub Actions connects to the VM through IAP.
7. Deployment configuration files are transferred to the VM.
8. Docker pulls the new application image.
9. Docker Compose starts or updates all four services.
10. FastAPI health verification runs.

### Security

- No service account key file is stored in GitHub.
- GitHub authenticates using OIDC and Workload Identity Federation.
- Repository and branch restrictions are configured.
- VM access uses IAP tunneling.

The workflow configuration has been prepared and locally validated. The first complete GitHub Actions deployment is pending.

## 12. Security Implementation

Security measures include:

- Workload Identity Federation
- Dedicated GitHub Actions service account
- Dedicated VM service account
- IAM permissions
- IAP SSH access
- Restricted SSH firewall access
- Protected environment variables
- SMTP password stored separately
- `.gitignore` for sensitive files
- `.dockerignore` to exclude secrets from Docker build context
- Non-root FastAPI container user

## 13. Deployment Verification

The following implementation checks have been completed:

| Component | Verification |
|---|---|
| Terraform | Validation successful |
| Terraform plan | No changes |
| Dockerfile | Image build successful |
| FastAPI image | Built successfully |
| Artifact Registry | Image push successful |
| Artifact Registry | Image listing verified |
| VM authentication | Successful |
| VM Docker authentication | Successful |
| VM image pull | Successful |
| Docker Compose | Configuration validation successful |
| GitHub Actions YAML | Syntax validation successful |

The complete automated GitHub Actions deployment is still pending.

## 14. Screenshots

Project screenshots are available in the `screenshots/` directory.

They include:

- Compute Engine VM
- VPC configuration
- Firewall configuration
- Artifact Registry
- Grafana dashboard
- Prometheus targets
- FastAPI Swagger UI
- Docker containers
- Workload Identity Federation
- Deployment verification
- Terraform configuration
- Architecture diagram

## 15. Learning Outcomes

This project provides hands-on experience with:

- GCP infrastructure provisioning
- Terraform and Infrastructure as Code
- Linux administration
- VPC and firewall configuration
- IAM and service accounts
- Docker and Docker Compose
- FastAPI application deployment
- Prometheus monitoring
- Grafana dashboards
- Alertmanager notifications
- Artifact Registry
- GitHub Actions
- Workload Identity Federation
- IAP SSH access
- Cloud deployment troubleshooting

## 16. Future Improvements

- Complete and verify the automated GitHub Actions deployment.
- Add automated deployment rollback.
- Improve centralized log monitoring.
- Add additional alert rules.
- Implement HTTPS and domain configuration.
- Expand monitoring dashboards.
- Add automated infrastructure testing.

## 17. Repository

GitHub: https://github.com/nischiashok/ai-cloud-operations-platform

## Author

Nishchitha

Cloud Engineering | GCP | Terraform | Docker | CI/CD | Monitoring
