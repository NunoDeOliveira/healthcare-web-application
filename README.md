# Azure Healthcare Web Application

Application Gateway · App Service · Private Endpoints · Private DNS · TLS end-to-end · Monitoring · Network traffic analysis


## 1. Project Context

MediCore Health is a private clinic with a web portal hosted on a local server, where patients can explore medical specialties and book appointments. To simplify updates, scale resources based on demand, and improve service monitoring, the clinic has decided to move its infrastructure to Microsoft Azure.

Booking an appointment involves multiple network connections, protocols, and services. Connectivity issues, security problems, or database access failures can interrupt this process. The IT team needs to analyze end-to-end communications, identify the root cause of incidents, and verify that the issues have been resolved.


## 2. Project Objectives

- Design an infrastructure that allows logs, metrics and traces to be correlated to diagnose end-to-end incidents.
- Detect, diagnose and resolve connectivity, security and availability incidents, verifying service recovery.
- Implement identity, access and governance controls based on the principle of least privilege to protect the confidentiality, integrity and availability of resources and data.


## 3. Design Requirements

- **Hosting:** Azure App Service for the frontend and backend, and Azure SQL Database for data storage.
- **Networking:** Application Gateway, Virtual Network, network segmentation, Private Endpoints, Private DNS and end-to-end TLS encryption.
- **Observability:** Azure Monitor, Application Insights, OpenTelemetry and Log Analytics for centralised monitoring and alerting.
- **Security and Governance:** Microsoft Entra ID, RBAC, Managed Identities, Azure Policy, Resource Locks, WAF and administrative auditing.

> **Note:** The infrastructure will be managed using the Azure portal and Azure CLI.
> Azure configurations will be exported to Bicep templates, allowing resources to be deployed when needed and removed when not in use to reduce costs.
> Application updates will be deployed using CI/CD pipelines.


## 4. Architecture of MediCore Health

![MediCore Health - Azure Architecture](./docs/medicore-web.png)

> MediCore Health architecture on Microsoft Azure.

The architecture uses a Virtual Network (VNet) with four separate subnets:

- **appgw-subnet:** Hosts Application Gateway and Web Application Firewall (WAF).
- **app-int-subnet:** Enables outbound connections from App Service to private resources.
- **pe-subnet:** Provides private access to App Services, Azure SQL Database and Key Vault through Private Endpoints.
- **diag-subnet:** Hosts a Linux VM for network traffic analysis and troubleshooting.

This architecture is adapted from Microsoft's [Baseline highly available zone-redundant web application](https://learn.microsoft.com/en-us/azure/architecture/web-apps/app-service/architectures/baseline-zone-redundant) [8].


## 5. End-to-End Communication Analysis

Validate network connectivity and security controls while analyzing an appointment booking transaction from the client to the database.

- Validate network connectivity and security controls while analyzing an appointment booking transaction from the client to the database.
- Verify DNS resolution, TCP connections, TLS encryption, and HTTP communication.
- Validate network segmentation, NSG rules, and private connectivity.
- Test authorized and unauthorized access to protected resources.
- Verify RBAC permissions, managed identities, and secure access to secrets.
- Capture network traffic with Wireshark and correlate it with application logs and traces.
- Reconstruct an end-to-end appointment booking transaction and identify communication dependencies.

Expected results: 


## 6. Automated Deployment & Application Updates

Automate infrastructure provisioning and application deployments using Bicep, Python scripts, and GitHub Actions.

- Provision and configure Azure resources using Infrastructure as Code (IaC).
- Build, test, and deploy application updates through CI/CD pipelines.
- Deploy a new application version using deployment slots.
- Validate the update and perform a rollback if necessary.

**Expected results:** Verify that infrastructure deployments are reproducible and application updates do not interrupt the service.


## 7. Performance & Availability Testing

Evaluate application performance, scalability, and service availability under controlled workloads and failure scenarios.

- Simulate concurrent appointment bookings.
- Measure p95 response times, error rates, throughput, and resource utilization.
- Analyze application and database response times to identify bottlenecks.
- Evaluate infrastructure scaling and compare performance results.
- Verify service availability and recovery from controlled interruptions.
- Validate database restoration and data integrity.

**Expected results:** Verify whether the application meets predefined performance thresholds and demonstrate its ability to recover from service interruptions.


## 8. Infrastructure Deployment 

### Prerequisites

- Azure subscription
- Azure CLI installed
- Python 3 installed
- Git installed
- Azure CLI authentication (`az login`)
- Required Azure RBAC permissions

### Deployment

```
python deploy.py
```
### Destroy infrastructure

```
python destroy.py
```


## 9. References

- [1] Dignitae. AZ-104T00-A Microsoft Knowledge and Skills with Challenge Labs. Training material<br>

- [2] Microsoft. Course AZ-104T00-A: Microsoft Azure Administrator. Microsoft Learn<br>
https://learn.microsoft.com/en-us/training/courses/az-104t00

- [3] Microsoft. Training for Administrators. Microsoft Learn<br> 
https://learn.microsoft.com/en-us/plans/50nrtozg28d354

- [4] Microsoft. Basic web application. Architecture Center<br>
https://learn.microsoft.com/en-us/azure/architecture/web-apps/app-service/architectures/basic-web-app

- [5] Microsoft. Architecture best practices for Azure Application Gateway v2.<br>
https://learn.microsoft.com/en-us/azure/well-architected/service-guides/azure-application-gateway

- [6] Microsoft. Tutorial: Configure an Application Gateway with TLS termination using the Azure portal.<br>
https://learn.microsoft.com/en-us/azure/application-gateway/create-ssl-portal

- [7] Microsoft. Overview of TLS termination and end to end TLS with Application Gateway.<br>
https://learn.microsoft.com/en-us/azure/application-gateway/ssl-overview

- [8] Microsoft. Baseline highly available zone-redundant web application. Architecture Center<br>
https://learn.microsoft.com/en-us/azure/architecture/web-apps/app-service/architectures/baseline-zone-redundant

- [9] Microsoft. Configuración de una aplicación de App Service Microsoft Learn<br>
https://learn.microsoft.com/en-us/azure/app-service/configure-common

- [10] Microsoft. Secure your Azure App Service deployment Microsoft Learn<br>
https://learn.microsoft.com/en-us/azure/app-service/overview-security

- [11] GitHub. azure-quickstart-templates<br>
https://github.com/Azure/azure-quickstart-templates

- [12] Microsoft. Bicep documentation.<br>
https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/install

- [13] Microsoft. What is Azure Application Gateway integration with Azure App Service?<br>
https://learn.microsoft.com/en-us/azure/app-service/overview-app-gateway-integration

- [14] Microsoft. Delete Azure resources at scale using a script. Azure CLI<br>
https://learn.microsoft.com/en-us/cli/azure/get-started-tutorial-4-delete-resources?view=azure-cli-latest&tabs=bash

- [15] venv — Creation of virtual environments:<br>
https://docs.python.org/3/library/venv.html









