# Azure Infrastructure CI/CD Pipeline
**Automated Infrastructure Provisioning, Security Validation & Monitoring with Terraform and GitHub Actions**

https://img.shields.io/badge/Terraform-IaC-7B42BC?logo=terraform https://img.shields.io/badge/Microsoft_Azure-Cloud-0078D4?logo=microsoftazure https://img.shields.io/badge/GitHub_Actions-CI%2FCD-2088FF?logo=githubactions https://img.shields.io/badge/Checkov-Security_Scanning-5C4EE5

## I. Project Overview

This project implements an automated Infrastructure as Code (IaC) delivery pipeline for Microsoft Azure using Terraform and GitHub Actions.

The solution provisions reusable Azure networking and monitoring infrastructure across development and production environments while integrating security scanning, automated drift detection, and controlled production deployments.

The project demonstrates practical Cloud and DevOps engineering concepts, including:

- Automated infrastructure provisioning and validation
- Reusable Terraform module architecture
- Multi-environment deployment workflows
- Secure authentication using OpenID Connect (OIDC)
- Infrastructure security scanning with Checkov
- Terraform remote-state management and locking
- Automated infrastructure drift detection
- Azure Monitor alerting and notifications
- Production deployment approval gates

The primary objective is to demonstrate how infrastructure can be deployed, secured, monitored, and maintained through a repeatable, version-controlled delivery process.

## II. Architecture

### I. Diagram

<Diagram>

The architecture diagram above illustrates the pull request validation path, deployment to Azure environments, production approval, remote Terraform state, scheduled drift detection, and monitoring alerts.

### II. Architecture Components

The solution uses GitHub Actions to orchestrate Terraform validation, security scanning, and infrastructure deployments to Azure.

#### Source Control

- GitHub repository
- Feature branches and pull requests
- Protected main branch

#### Continuous Integration

- Terraform formatting and validation
- Terraform plan generation
- Checkov security scanning

#### Continuous Deployment

- GitHub Actions deployment workflows
- OIDC authentication to Microsoft Azure
- Separate development and production environments
- Production approval requirements

#### Infrastructure

- Azure Resource Groups
- Azure Virtual Networks
- Azure Subnets
- Azure Network Security Groups

#### Monitoring

- Azure Monitor
- Log Analytics Workspaces
- Activity Log Alerts
- Action Groups

#### State Management

- Azure Blob Storage remote backend
- Terraform state locking
- Environment-specific state files
- Architecture Diagram

## III. Repository Structure
```text
azure-infrastructure-cicd-pipline/
│
├── .github/
│   └── workflows/
│       ├── terraform-ci.yml
│       ├── terraform-deploy.yml
│       └── terraform-drift.yml
│
├── terraform/
│   ├── modules/
│   │   ├── networking/
│   │   │   ├── main.tf
│   │   │   ├── variables.tf
│   │   │   └── outputs.tf
│   │   │
│   │   └── monitoring/
│   │       ├── main.tf
│   │       ├── variables.tf
│   │       └── outputs.tf
│   │
│   └── environments/
│       ├── dev/
│       │   ├── main.tf
│       │   ├── variables.tf
│       │   └── outputs.tf
│       │
│       └── prod/
│           ├── main.tf
│           ├── variables.tf
│           └── outputs.tf
│
├── docs/
|   ├── security.md
│   ├── monitoring.md
│   ├── drift-detection.md
│   └── images/
│       └── architecture.png
│
└── README.md
```
This structure separates reusable Terraform modules from environment-specific configurations.

## IV. Technology Stack
| Technology | Purpose |
|------------|---------|
|Microsoft Azure |	Cloud infrastructure platform |
|Terraform |	Infrastructure provisioning and management |
|GitHub Actions |	CI/CD automation |
|Checkov |	Infrastructure as Code security scanning |
|Microsoft Entra ID |	Identity and authentication |
|Azure RBAC |	Role-based access control |
|Azure Blob Storage |	Remote Terraform state |
|Azure Monitor |	Infrastructure monitoring and alerting |
|Log Analytics |	Centralized log analytics foundation |
|Git |	Source control and change management |


## V. CI/CD Pipeline

The CI/CD pipeline automates infrastructure validation and deployment through seperate GitHub Actions workflows. This approach separates infrastructure validation from deployment and introduces additional controls for production environments.

### Continuous Integration

Pull requests targeting the `main` branch trigger automated checks:

1. Terraform formatting verification
2. Terraform configuration validation
3. Terraform plan generation
4. Checkov security scanning

Required checks must pass before changes can be merged.

### Continuous Deployment

The deployment process:

1. Authenticates to Azure using OIDC.
2. Initializes the Terraform remote backend.
3. Generates and reviews infrastructure changes.
4. Deploys infrastructure to development.
5. Requires approval before production deployment.
6. Applies approved infrastructure changes.

## VI. Security Implementation

Security controls are incorporated throughout the infrastructure delivery lifecycle.

### OpenID Connect Authentication

GitHub Actions authenticates to Azure through Microsoft Entra ID using OIDC federation.

This eliminates the need to store long-lived Azure client secrets in GitHub.

Separate identities are used for development and production deployments.

### Azure Role-Based Access Control

Deployment identities are assigned Contributor permissions at their respective resource-group scopes.

Terraform state access is managed through Storage Blob Data Contributor assignments.

This separates infrastructure management permissions from Blob Storage data access.

### Checkov Security Scanning

Checkov evaluates Terraform configurations against predefined security policies during CI.

The initial networking security scan completed with:
```text
Passed checks: 26
Failed checks: 0
Skipped checks: 0
```
The scan evaluated security policies related to:

- Network exposure
- Administrative access
- Database-related network ports
- Network Security Group configuration
- Subnet security associations

Security scanning provides preventive checks before infrastructure changes are deployed.

### Terraform State Security

Terraform state is stored in Azure Blob Storage with the following protections:

- Microsoft Entra ID authentication
- OIDC federation for GitHub Actions
- Secure transfer required
- Minimum TLS version 1.2
- Blob versioning
- Blob soft delete
- Shared Key authentication disabled
- Terraform state locking

Development and production maintain separate Terraform state files.

## VII. Infrastructure Drift Detection

The project implements automated Terraform drift detection using GitHub Actions.

A scheduled workflow executes a refresh-only Terraform plan to compare recorded state with deployed Azure resources.

### Drift Detection Process
1. Authenticate to Azure using OIDC.
2. Initialize the Terraform backend.
3. Refresh infrastructure resource information.
4. Compare actual resource attributes against recorded state.
5. Report detected differences.

Terraform's detailed exit codes distinguish between:

|Exit Code|Result|
|---------|------|
|0|No drift detected|
|1|Execution error|
|2|Drift detected|

### Validation

Drift detection was tested by manually adding a temporary tag to an Azure Virtual Network.

The workflow detected the configuration change and returned exit code 2.

After restoring the resource configuration, the workflow returned to a successful state.

The workflow detects drift without automatically modifying deployed resources.

## VIII. Azure Monitoring

Azure Monitor provides event-based visibility into infrastructure management operations.

Monitoring resources are provisioned using a reusable Terraform module.

### Monitoring Components:

Log Analytics Workspace
```text
Provides a foundation for centralized log collection and analysis.
```
Activity Log Alert
```text
Monitors Azure Virtual Network write operations.
```
Action Group
```text
Sends automated email notifications when matching activity events occur.
```
### Monitoring Validation

Monitoring functionality was tested by manually modifying a development Virtual Network.

The activity generated a matching Azure Monitor alert and email notification.

This demonstrates operational visibility into infrastructure changes outside the deployment pipeline.

For additional details, see docs/monitoring.md.

## IX. Validation & Testing

The project underwent functional validation across the infrastructure lifecycle.

| Test | Result |
|------|--------|
|Terraform formatting and validation|Passed|
|Terraform plan generation|Passed|
|Checkov security scanning|Passed|
|Development deployment|Passed|
|Production deployment|Passed|
|Production approval gate|Verified|
|Terraform remote-state access|Passed|
|Infrastructure drift detection|Passed|
|Azure Monitor alerting|Passed|
|Email notifications|Passed|

### Validation Evidence

Screenshots can be found in the project documentation.

- Successful GitHub Actions CI workflow
- Production approval gate
- Successful Terraform deployment
- Checkov security scan results
- Infrastructure drift detection
- Azure Monitor alert notification


## X. Challenges & Lessons Learned

**OIDC authentication:** Coordinated GitHub token permissions, Microsoft Entra federation, and Azure RBAC.

Lesson:
```text
Secure authentication requires coordination between GitHub workflow permissions, Microsoft Entra applications, and Azure RBAC.
```
<br>

**Storage authorization:** Resolved a local `403 AuthorizationPermissionMismatch` by granting the correct blob data permissions, distinct from Azure management roles.

Lesson:
```text
Azure management-plane permissions do not automatically grant data-plane access.
```
<br>

**Exit-code handling:** Disabled the Terraform setup wrapper in the drift workflow so Bash could interpret detailed exit codes correctly.

Lesson:
```text
CI/CD automation must correctly interpret command exit codes to identify failures and configuration changes.
```
<br>

**Shared Terraform inputs:** Resolved missing Terraform input variables; supplied the required `alert_email` variable consistently to CI, deployment, and drift workflows.

Lesson:
```text
Shared Terraform modules require consistent variable configuration across CI, deployment, and operational workflows.
```
<br>

**State synchronization:** Investigated optional empty Activity Log Alert properties and reconciled the remote state without changing deployed infrastructure.

Lesson:
```text
Infrastructure drift detection requires understanding the relationship between Terraform configuration, recorded state, and actual infrastructure.
```
<br>

<!---
## XI. Future Improvements

Potential enhancements include:

Separate Terraform state containers for development and production
Centralized diagnostic log ingestion
Azure Monitor dashboards and KQL queries
Automated notifications for drift detection failures
Additional infrastructure security policies
Expanded monitoring coverage for Azure resources

These improvements would further strengthen environment isolation, observability, and operational automation.
--->