# Azure Healthcare Web Application

Application Gateway · App Service · Private Endpoints · Private DNS · TLS end-to-end · Monitoring · Network traffic analysis

## 1. Project Overview


### 1.1 Project Context

MediCore Health is a private clinic with a web portal hosted on a local server, where patients can explore medical specialties and book appointments. To simplify updates, scale resources based on demand, and improve service monitoring, the clinic has decided to move its infrastructure to Microsoft Azure.

Booking an appointment involves multiple network connections, protocols, and services. Connectivity issues, security problems, or database access failures can interrupt this process. The IT team needs to analyze end-to-end communications, identify the root cause of incidents, and verify that the issues have been resolved.



### 1.2 Project Objectives

- Design an infrastructure that enables end-to-end incident diagnosis by correlating logs, metrics and traces.
- Detect and resolve connectivity, security and availability incidents, verifying service recovery.
- Implement identity, access and governance controls based on the principle of least privilege to protect the confidentiality, integrity and availability of resources and data.



### 1.3 Design Requirements

- **Hosting:** Azure App Service for the frontend, an Virtual Machine running the backend, and Azure SQL Database for data storage.
- **Networking:** Provide DNS resolution, private connectivity, network segmentation and TLS encryption to protect communications and limit public exposure.
- **Observability:** Centralise logs, metrics and distributed traces using Azure Monitor, Application Insights, OpenTelemetry and Log Analytics to support incident detection and diagnosis.
- **Security and Governance:** Control access and administrative operations using Microsoft Entra ID, RBAC, Managed Identities, Azure Policy and Resource Locks.

> **Note:** The infrastructure will be managed using the Azure portal and Azure CLI.
> Infrastructure provisioning, application deployment and resource deletion are automated using Bicep, Python, Bash and Azure CLI to reduce operational effort and cloud costs.
> Application updates will be deployed using CI/CD pipelines.

---


## 2. Architecture of MediCore Health

![MediCore Health - Azure Architecture](./docs/medicore-web.png)

       *MediCore Health architecture on Microsoft Azure.*

The architecture uses a Virtual Network (VNet) with four separate subnets:

- **appgw-subnet:** Hosts Application Gateway and Web Application Firewall (WAF).
- **app-int-subnet:** Enables outbound connections from App Service to private resources.
- **pe-subnet:** Provides private access to App Services, Azure SQL Database and Key Vault through Private Endpoints.
- **diag-subnet:** Hosts a Linux VM for network traffic analysis and troubleshooting.

> This architecture is adapted from Microsoft's [Baseline web application](https://learn.microsoft.com/en-us/azure/architecture/web-apps/app-service/architectures/baseline-zone-redundant) [8].
> For more details about how subnets segmentation, check [Healthcare Web Networking](./docs/healthcare-web-networking.md) 
> For further details, see [Deployment Automation](./docs/how-automate-deployment.md).


---


## 3. Experimental Validation

### 3.1. Functional & End-to-End Communication Testing

Perform a test appointment booking and analyse the protocols and communications involved (DNS, HTTPS,), from the client to the database. Use network diagnostic tools, packet captures and application telemetry to verify and explain how the web application operates.

- Validate network connectivity and security controls while analyzing an appointment booking transaction from the client to the database.
- Verify DNS resolution, TCP connections, TLS encryption, and HTTP communication.
- Validate network segmentation, NSG rules, and private connectivity.
- Capture network traffic with Wireshark and correlate it with application logs and traces.
- Reconstruct an end-to-end appointment booking transaction and identify communication dependencies.


### 3.2. Fault Injection & Troubleshooting

Inject controlled faults using Chaosd, Chaos Toolkit and load tests with K6. Investigate alerts, identify root causes, apply corrective actions and measure diagnosis and recovery times.


### 3.3. Governance Testing & Data protection

Apply additional security and governance controls and repeat selected fault injection scenarios. Compare the results before and after applying these controls to evaluate their effectiveness in preventing unauthorised operations and limiting service disruption.

- Test authorized and unauthorized access to protected resources.
- Verify RBAC permissions, managed identities, and secure access to secrets.

---


## 4. Infrastructure Deployment 

### Prerequisites

- Azure subscription
- Azure CLI installed
- Python 3 installed
- Git installed
- Azure CLI authentication (`az login`)
- Required Azure RBAC permissions

### Deployment of MediCore infrastructure

From root directory of project execute: 

```bash
python3 infrastructure/scripts/deploy.py
```
If there are not errors. Deploy the infrastructure.

```bash
python3 infrastructure/scripts/deploy.py --execute
```

### Destroy MediCore infrastructure

```bash
python3 infrastructure/scripts/destroy.py --execute
```


## 5. References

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

- [9] Microsoft. Azure virtual networks and subnets. Azure Networking documentation.<br>
https://learn.microsoft.com/en-us/azure/networking/design-guide/vnets-subnets

- [10] Microsoft. Configuración de una aplicación de App Service Microsoft Learn<br>
https://learn.microsoft.com/en-us/azure/app-service/configure-common

- [11] Microsoft. Secure your Azure App Service deployment Microsoft Learn<br>
https://learn.microsoft.com/en-us/azure/app-service/overview-security

- [12] GitHub. azure-quickstart-templates<br>
https://github.com/Azure/azure-quickstart-templates

- [13] Microsoft. Bicep documentation.<br>
https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/install

- [14] Microsoft. What is Azure Application Gateway integration with Azure App Service?<br>
https://learn.microsoft.com/en-us/azure/app-service/overview-app-gateway-integration

- [15] Microsoft. Delete Azure resources at scale using a script. Azure CLI<br>
https://learn.microsoft.com/en-us/cli/azure/get-started-tutorial-4-delete-resources?view=azure-cli-latest&tabs=bash

- [16] venv — Creation of virtual environments:<br>
https://docs.python.org/3/library/venv.html









