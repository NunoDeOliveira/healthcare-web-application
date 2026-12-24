## Infrastructure Deployment Automation

This document describes the procedure developed to automate infrastructure provisioning, application deployment, service validation and resource deletion using Bicep, Python, Bash and Azure CLI.

### Objectives

- Reduce manual configuration and deployment time.
- Ensure infrastructure reproducibility across different Azure subscriptions.
- Reduce cloud costs by deploying resources only when required.
- Automate identity and access configuration.
- Preserve permanent security resources during workload deletion.
- Validate service availability automatically after deployment.

---

### 1. Prerequisites

- Azure subscription with the required RBAC permissions.
- Azure CLI and Bicep.
- Python 3 and Bash.
- OpenSSH client and SSH key pair.
- ZIP, OpenSSL and curl.
- Valid TLS certificate and private key.
- DuckDNS account and authentication token.

---

### 2. Environment configuration

Environment variables allow the infrastructure to be deployed across different Azure subscriptions without modifying the source code.

- `SUSCRIP`: Azure subscription identifier.
- `APP_SERV`: App Service Plan SKU.
- `FRONTEND_NAME`: App Service name.
- `SQL_SERVER_NAME`: Azure SQL logical server name.
- `KV_NAME`: Azure Key Vault name.

#### 2.1 Azure subscription selection

To display the available Azure subscriptions, the following command is used:

```bash
az account list -o table
```

- `-o`: specifies the output format.

To select the subscription where the infrastructure will be deployed:

```bash
az account set --subscription <subscription-id>
```

- `--subscription`: identifies the target Azure subscription.

To store the selected subscription identifier in an environment variable:

```bash
export SUSCRIP=$(az account show --query id -o tsv)
```

- `--query`: extracts the subscription identifier.
- `-o tsv`: returns the identifier as plain text.
- `export`: makes the variable available to child processes.

---

#### 2.2 App Service Plan selection

To select the App Service Plan SKU interactively:

```bash
read -rp "App Service SKU (F1/B1): " APP_SERV
export APP_SERV
```

- `-r`: prevents backslash interpretation.
- `-p`: displays a prompt requesting the SKU.
- `F1`: Free App Service Plan.
- `B1`: Basic App Service Plan.

This configuration allows the deployment to adapt to subscription restrictions and available resources.

---

#### 2.3 Resource names

To configure the resource names for the existing environment:

```bash
export FRONTEND_NAME="medicore-frontend"
export SQL_SERVER_NAME="sql-medicore-bf4d3048"
export KV_NAME="kv-medicarecore"
```

These names must be adapted when deploying to another subscription where the original names are already in use.

---

### 3. Permanent Foundation infrastructure

The Foundation infrastructure contains security resources that must remain available independently of the workload lifecycle.

- Security resource group.
- Azure Key Vault.
- User-assigned Managed Identity for Application Gateway.
- RBAC assignment allowing Application Gateway to retrieve the TLS certificate from Key Vault.

Keeping these resources independent avoids unnecessary certificate imports and identity recreation during workload deployment.

#### 3.1 Foundation deployment preview

To preview the Foundation deployment:

```bash
python3 infrastructure/scripts/deploy.py --prepare-foundation
```

- `--prepare-foundation`: selects the permanent security infrastructure.

---

#### 3.2 Foundation deployment

To deploy the permanent security resources:

```bash
python3 infrastructure/scripts/deploy.py --prepare-foundation --execute
```

- `--prepare-foundation`: selects the Foundation infrastructure.
- `--execute`: authorises deployment after explicit user confirmation.

If the security resource group already exists, the script skips its creation. Existing resources must be verified before continuing.

---

### 4. TLS certificate management

Application Gateway retrieves its TLS certificate from Azure Key Vault using a user-assigned Managed Identity.

The certificate import procedure is automated to avoid permanently exposing Key Vault or granting unnecessary permissions.

#### 4.1 Certificate import

To import the existing Let's Encrypt certificate into Key Vault:

```bash
bash infrastructure/scripts/import-certificate.sh
```

The script performs the following operations:

1. Validates the selected Azure subscription.
2. Generates a temporary PFX file containing the certificate and private key.
3. Assigns the Key Vault Certificates Officer role if required.
4. Temporarily authorises the administrator's public IP address.
5. Imports the certificate into Key Vault.
6. Attempts to remove temporary permissions, firewall rules and local certificate files.

Certificate renewal is managed independently from infrastructure deployment.

---

### 5. Workload deployment

The workload contains the resources required to operate the MediCore web application.

- Virtual network, subnets and Network Security Groups.
- Application Gateway and public IP address.
- Private DNS zones and Private Endpoints.
- Linux Virtual Machine and network interface.
- Azure App Service Plan and frontend.
- Azure SQL Database.

#### 5.1 Deployment preview

To evaluate the infrastructure changes before deployment:

```bash
python3 infrastructure/scripts/deploy.py
```

The script uses the Azure Resource Manager What-if operation to identify resources that would be created, modified or deleted.

No infrastructure changes are applied in this mode.

---

#### 5.2 Automated deployment

To deploy the MediCore infrastructure and applications:

```bash
python3 infrastructure/scripts/deploy.py --execute
```

- `--execute`: enables deployment after explicit user confirmation.

The deployment workflow performs the following operations:

1. Validates the Azure subscription and configuration.
2. Retrieves the permanent Managed Identity and certificate references.
3. Deploys the workload using Bicep.
4. Monitors the deployment status and detects failed operations.
5. Installs Docker and network diagnostic tools through Cloud-init.
6. Verifies the SSH host identity through Azure Run Command.
7. Transfers the backend source code and builds the Docker image.
8. Configures Azure SQL permissions for the VM Managed Identity.
9. Initialises the database and removes temporary schema modification permissions.
10. Starts the FastAPI backend.
11. Packages and deploys the frontend to Azure App Service.
12. Updates the DuckDNS record with the Application Gateway public IP address.
13. Validates DNS resolution, TLS and application availability.

---

### 6. Automated validation

To independently validate the public web application:

```bash
python3 infrastructure/scripts/test-deployment.py
```

The automated tests verify:

- DNS resolution.
- TLS certificate validity.
- Frontend HTTP availability.
- Backend API availability through Application Gateway.

Backend health and database connectivity are also verified directly from the Virtual Machine during backend deployment.

These tests provide an initial functional validation before carrying out more detailed experimental tests.

---

### 7. Automated workload deletion

The deletion procedure removes workload resources while preserving the permanent Foundation infrastructure.

#### 7.1 Deletion preview

To identify the resources that would be deleted:

```bash
python3 infrastructure/scripts/destroy.py
```

The script validates the subscription and project tags before displaying the resources.

---

#### 7.2 Workload deletion

To delete the workload:

```bash
python3 infrastructure/scripts/destroy.py --execute
```

- `--execute`: enables resource deletion after explicit user confirmation.

The script deletes the following resource groups:

- `rg-medicore-app`
- `rg-medicore-net`
- `rg-medicore-monitor`

The `rg-medicore-sec` resource group is preserved, including Key Vault, the TLS certificate and the permanent Managed Identity.

Database contents are deleted with the workload. Automatic restoration of previously stored appointments is not currently implemented.

---

### 8. Security considerations

- Credentials and private keys are excluded from Git.
- SQL administrator credentials are requested interactively.
- SSH host identity is verified before establishing connections.
- Temporary database permissions follow the principle of least privilege.
- Key Vault access is restricted through RBAC and firewall rules.
- Deployment and deletion require subscription validation and explicit confirmation.

---

### 9. Known limitations

- App Service F1 has resource quotas that may affect frontend availability.
- Resource availability depends on subscription restrictions and regional capacity.
- Partially deployed Foundation resources require manual verification.
- The shared DuckDNS domain points to one Application Gateway at a time.
- TLS certificate renewal is managed separately.

---

### 10. Validation status

Bicep templates and Python and Bash scripts have passed syntax validation.

Individual infrastructure components and backend communications have been tested. Complete automated workload reconstruction and deployment across different Azure subscriptions remain pending functional validation.
