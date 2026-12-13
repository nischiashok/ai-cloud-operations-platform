# Cloud Operations Platform
### Automated Cloud Infrastructure Deployment, Monitoring and CI/CD on Google Cloud Platform

## 1. Project Overview

The Cloud Operations Platform is a cloud-based application monitoring and deployment project built on Google Cloud Platform (GCP).

It demonstrates how to provision cloud infrastructure using Terraform, containerize a Python application using Docker, monitor application health using Prometheus and Grafana, configure email alerts using Alertmanager, and automate application deployment using GitHub Actions.

The platform provides application health monitoring, request and error tracking, infrastructure deployment automation, and email notifications when alerts fire or resolve.

## 2. Project Objectives

- Provision GCP infrastructure using Terraform.
- Deploy a FastAPI application on a GCP Compute Engine VM.
- Containerize the application using Docker.
- Manage application services using Docker Compose.
- Collect application metrics using Prometheus.
- Visualize monitoring metrics using Grafana.
- Configure automated email notifications using Alertmanager.
- Implement CI/CD using GitHub Actions.
- Authenticate GitHub Actions with GCP using Workload Identity Federation.
- Deploy container images through Artifact Registry.
- Maintain secure access to cloud resources.

## 3. Technology Stack

| Category | Technologies |
|---|---|
| Cloud Platform | Google Cloud Platform |
| Infrastructure as Code | Terraform |
| Programming | Python |
| Application Framework | FastAPI |
| Containerization | Docker |
| Container Orchestration | Docker Compose |
| Metrics Collection | Prometheus |
| Visualization | Grafana |
| Alert Management | Alertmanager |
| CI/CD | GitHub Actions |
| Container Registry | Artifact Registry |
| Authentication | Workload Identity Federation |
| Server OS | Debian 12 |
| Version Control | Git and GitHub |
| Access Management | GCP IAM and IAP |

## 4. System Architecture

### High-Level Architecture

Developer
   |
   v
GitHub Repository
   |
   v
GitHub Actions CI/CD
   |
   v
Python Automated Tests
   |
   v
Google Cloud Workload Identity Federation
   |
   v
GCP Authentication
   |
   v
Docker Build
   |
   v
Artifact Registry
   |
   v
IAP SSH Deployment
   |
   v
Compute Engine VM
   |
   v
Docker Compose
   |
   +------------------+
   |                  |
   v                  v
 FastAPI          Prometheus
 Application      Metrics Collection
   |                  |
   |                  v
   |               Grafana
   |               Dashboards
   |
   v
 Application Metrics
   |
   v
 Prometheus Alert Rules
   |
   v
 Alertmanager
   |
   v
 Gmail Notifications

## 5. GCP Infrastructure

Terraform provisions the cloud infrastructure.

### Infrastructure Components

- GCP Compute Engine VM.
- Custom Virtual Private Cloud.
- VPC subnet.
- Firewall rules.
- Artifact Registry repository.
- VM service account.
- GitHub Actions deployment service account.
- IAM permissions.
- Workload Identity Federation.
- GitHub Actions identity provider.

### Infrastructure Configuration

| Resource | Configuration |
|---|---|
| Cloud Platform | GCP |
| Region | asia-south1 |
| Zone | asia-south1-a |
| VM Name | ai-cloud-vm |
| Machine Type | e2-small |
| Operating System | Debian 12 |
| VPC | ai-cloud-vpc |
| Subnet | ai-cloud-subnet |
| Subnet CIDR | 10.10.0.0/24 |
| Artifact Registry | ai-cloud-images |

Terraform manages 16 infrastructure resources.

### Terraform Workflow

1. Configure the GCP provider.
2. Define infrastructure resources.
3. Configure variables and outputs.
4. Initialize Terraform.
5. Format configuration files.
6. Validate configuration.
7. Review the execution plan.
8. Apply infrastructure changes.
9. Verify deployed resources.

## 6. FastAPI Application

The application is developed using Python and FastAPI.

### Application Endpoints

| Endpoint | Purpose |
|---|---|
| `/` | Application information |
| `/health` | Application health status |
| `/test-error` | Generates a controlled HTTP 500 response |
| `/metrics` | Exposes Prometheus metrics |
| `/docs` | Swagger API documentation |

### Application Monitoring Metrics

- `app_requests_total`: Total application requests.
- `app_errors_total`: Total application errors.

The application exposes these metrics through the `/metrics` endpoint.

Prometheus collects the metrics at regular intervals.

## 7. Docker Containerization

Docker packages the FastAPI application and its dependencies into a container image.

### Implementation

- Created Dockerfile.
- Created `.dockerignore`.
- Installed application dependencies.
- Built the Docker image.
- Configured container port.
- Configured a non-root application user.
- Tested container execution.
- Verified application logs.
- Verified application health.

## 8. Docker Compose

Docker Compose manages the four application services.

| Container | Responsibility |
|---|---|
| FastAPI | Runs the application |
| Prometheus | Collects and evaluates metrics |
| Grafana | Displays monitoring dashboards |
| Alertmanager | Handles alert notifications |

### Additional Configuration

- Container restart policies.
- Persistent Grafana data volume.
- Prometheus configuration.
- Alert rules.
- Grafana datasource provisioning.
- Alertmanager SMTP configuration.
- Secure SMTP password file mounting.

All four services use the `unless-stopped` restart policy.

## 9. Prometheus Monitoring

Prometheus collects metrics from the FastAPI application.

### Configuration

- Configured Prometheus scrape interval.
- Configured FastAPI scrape target.
- Configured metrics endpoint.
- Created application alert rules.
- Verified Prometheus target health.
- Verified alert rule loading.

### Scrape Target

`fastapi:8000`

### Application Availability Query

```promql
up{job="fastapi"}
```

Interpretation:

- 1 = Target is UP.
- 0 = Target is DOWN.

### Request Rate Query

```promql
rate(app_requests_total[5m])
```

### Application Error Rate Query

```promql
100 * rate(app_errors_total[5m]) / rate(app_requests_total[5m])
```

### FastAPI Down Alert

```promql
up{job="fastapi"} == 0
```

The alert rule uses a one-minute evaluation duration before firing.

## 10. Grafana Dashboards

Grafana connects to Prometheus and visualizes application monitoring data.

### Dashboard Panels

- Total Application Requests.
- Total Application Errors.
- FastAPI Service Availability.
- Application Request Rate.
- Application Error Rate.

The dashboard uses Stat, Gauge and Time series visualizations.

The service availability panel uses value mappings:

- 1 = UP.
- 0 = DOWN.

## 11. Alertmanager and Email Notifications

Alertmanager receives alerts generated by Prometheus and sends notifications through Gmail SMTP.

### Implementation

- Configured Alertmanager.
- Configured email receiver.
- Configured Gmail SMTP server.
- Configured SMTP authentication.
- Stored SMTP credentials in a protected password file.
- Mounted the password file read-only.
- Configured resolved-alert notifications.
- Verified Alertmanager health.

### Notification Testing

Successfully tested:

1. Firing notification.
2. Resolved notification.

Both email notifications were received in the configured Gmail inbox.

## 12. Terraform-Based Infrastructure Security

The project uses GCP IAM and Workload Identity Federation.

### Security Implementation

- Dedicated VM service account.
- Dedicated GitHub Actions deployment service account.
- Workload Identity Federation for GitHub authentication.
- Repository and branch restrictions for GitHub identity.
- IAP-based SSH access.
- Restricted firewall configuration.
- No public inbound firewall rule for port 8000.
- Protected environment configuration files.
- Protected SMTP password file.
- No service account JSON key stored in GitHub.

The GitHub Actions workflow does not transfer application secrets to the VM.

## 13. GitHub Actions CI/CD Pipeline

GitHub Actions automates application testing, image building and deployment.

### Workflow Trigger

- Push to the `main` branch.
- Manual execution through `workflow_dispatch`.

### CI/CD Execution Flow

Step 1. Developer pushes code to GitHub.

Step 2. GitHub Actions starts the workflow.

Step 3. Checkout the repository.

Step 4. Configure Python.

Step 5. Install application dependencies.

Step 6. Execute automated Python tests using pytest.

Step 7. Authenticate with GCP through Workload Identity Federation.

Step 8. Configure Google Cloud SDK.

Step 9. Authenticate Docker with Artifact Registry.

Step 10. Build the FastAPI Docker image.

Step 11. Tag the image using the Git commit SHA.

Step 12. Push the image to Artifact Registry.

Step 13. Transfer deployment configuration files to the VM through IAP.

Step 14. Connect to the VM through IAP SSH.

Step 15. Validate required VM configuration and secret files.

Step 16. Pull the new Docker image.

Step 17. Deploy services using Docker Compose.

Step 18. Verify FastAPI health.

Step 19. Display the running container status.

### CI/CD Benefits

- Automated testing.
- Consistent image builds.
- Version-specific image tags.
- Secure GCP authentication.
- Automated deployment.
- Deployment health verification.
- Reduced manual deployment steps.

## 14. Automated Python Testing

Pytest is used to validate application endpoints.

### Tests Implemented

- Home endpoint test.
- Health endpoint test.
- Controlled error endpoint test.
- Prometheus metrics endpoint test.

### Test Execution

```bash
pytest -v
```

All four application tests passed locally and in the GitHub Actions workflow.

## 15. Project Validation and Testing

The deployed platform was verified through practical tests.

| Test | Result |
|---|---|
| Terraform formatting | Passed |
| Terraform validation | Passed |
| Terraform plan | Passed |
| VM connectivity through IAP | Passed |
| Docker installation | Passed |
| Docker Compose configuration | Passed |
| FastAPI health endpoint | Passed |
| Prometheus metrics endpoint | Passed |
| Prometheus target scraping | Passed |
| Prometheus alert rules | Passed |
| Grafana health | Passed |
| Grafana datasource connection | Passed |
| Grafana dashboard | Created |
| Alertmanager health | Passed |
| Gmail firing notification | Passed |
| Gmail resolved notification | Passed |
| Four containers running | Passed |
| Docker restart policies | Passed |
| Python automated tests | Passed |
| GitHub Actions deployment | Passed |

## 16. Challenges and Solutions

### Challenge 1. GitHub Actions VM Permission Error

Problem:
The GitHub Actions runner could not directly access protected application files.

Solution:
Executed protected-file and directory permission checks using the VM application owner through `sudo -u nishchi`.

### Challenge 2. SMTP Password File Permission Error

Problem:
Alertmanager ran as UID 65534 (`nobody`) and could not read the protected SMTP password file.

Solution:
Configured a restricted ACL granting read access to UID 65534 while preserving access restrictions for other users.

### Challenge 3. Secure GCP Authentication

Problem:
The deployment pipeline needed GCP authentication without storing a service account JSON key in GitHub.

Solution:
Configured Workload Identity Federation with repository and branch restrictions.

### Challenge 4. Monitoring Verification

Problem:
A running application alone does not prove that monitoring and notifications work.

Solution:
Tested application metrics, Prometheus scraping, alert rules, Grafana connectivity, firing alerts and resolved alerts.

## 17. Repository Structure

```text
ai-cloud-operations-platform/
│
├── .github/
│   └── workflows/
│       └── deploy.yml
│
├── alertmanager/
│   └── alertmanager.yml
│
├── grafana/
│   └── provisioning/
│       └── datasources/
│           └── prometheus.yml
│
├── prometheus/
│   ├── prometheus.yml
│   └── alert_rules.yml
│
├── tests/
│   └── test_main.py
│
├── main.py
├── Dockerfile
├── docker-compose.yml
├── requirements.txt
├── pytest.ini
├── .dockerignore
├── .gitignore
└── README.md
```

Terraform configuration files are maintained in the project repository. Add their exact paths to this structure if they are stored in a separate directory.

Sensitive files such as `.env`, SMTP passwords, Terraform state files and local environment files must not be committed.

## 18. How to Run the Application

### Clone the repository

```bash
git clone https://github.com/nischiashok/ai-cloud-operations-platform.git
cd ai-cloud-operations-platform
```

### Create a Python virtual environment

```bash
python3 -m venv venv
source venv/bin/activate
```

### Install dependencies

```bash
pip install -r requirements.txt
```

### Run application tests

```bash
pytest -v
```

### Build Docker image

```bash
docker build -t ai-cloud-operations-platform:v1 .
```

### Start the monitoring stack

Configure the required environment and secret files first.

```bash
docker compose up -d --build
```

### Verify containers

```bash
docker compose ps
```

### Stop services

```bash
docker compose down
```

The commands above describe the application and container workflow. GCP deployment also requires the configured cloud infrastructure, service accounts and deployment permissions.

## 19. Key Learning Outcomes

Through this project, I gained practical experience in:

- GCP infrastructure provisioning.
- Terraform resource management.
- Linux VM administration.
- VPC and firewall configuration.
- IAM and service accounts.
- Workload Identity Federation.
- Docker image creation.
- Docker Compose service management.
- FastAPI application development.
- Prometheus metrics and alert rules.
- Grafana monitoring dashboards.
- Alertmanager email notifications.
- Python automated testing.
- GitHub Actions CI/CD.
- Cloud deployment troubleshooting.
- Application and secret security.

## 20. Future Improvements

- Add infrastructure and VM-level monitoring.
- Add more detailed application performance metrics.
- Improve dashboard visualizations.
- Add deployment rollback automation.
- Add CI security and dependency scanning.
- Improve centralized log analysis.
- Add infrastructure drift detection.
- Expand automated integration testing.

## 21. Project Summary

This project demonstrates an end-to-end cloud operations workflow using Google Cloud Platform.

Terraform provisions the infrastructure. Docker packages the application. Docker Compose manages application and monitoring services. Prometheus collects metrics. Grafana visualizes application health and performance. Alertmanager sends Gmail notifications. GitHub Actions automates testing, image building and deployment using Workload Identity Federation.

The project demonstrates practical skills in cloud infrastructure, containerization, monitoring, alerting, security and CI/CD automation.

## GitHub Repository

https://github.com/nischiashok/ai-cloud-operations-platform

**Project Focus:** GCP Cloud Engineering | Terraform | Docker | Monitoring | CI/CD
