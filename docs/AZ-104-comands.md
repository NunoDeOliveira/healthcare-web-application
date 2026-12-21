# AZ-104 — Commands

> Commands taken only from AZ-104-cheatsheets.pdf (67 pages).


## Table of Contents

- [0. Tools and Sign-in](#0-tools-and-sign-in)
  - [Tools, Sign-in and General Queries](#01-tools-sign-in-and-general-queries)
- [1. Identities and Governance](#1-identities-and-governance)
  - [Microsoft Entra ID](#11-microsoft-entra-id)
  - [RBAC](#12-rbac)
  - [Subscriptions, Policies, Locks, Tags and Costs](#13-subscriptions-policies-locks-tags-and-costs)
- [2. Storage](#2-storage)
  - [Storage Accounts](#21-storage-accounts)
  - [Storage Access, SAS and Permissions](#22-storage-access-sas-and-permissions)
  - [Blob Storage, Azure Files and File Sync](#23-blob-storage-azure-files-and-file-sync)
- [3. Compute Resources](#3-compute-resources)
  - [ARM, Bicep and Deployments](#31-arm-bicep-and-deployments)
  - [Virtual Machines](#32-virtual-machines)
  - [VM Scale Sets, Autoscale and Extensions](#33-vm-scale-sets-autoscale-and-extensions)
  - [ACR, ACI and Container Apps](#34-acr-aci-and-container-apps)
  - [App Service](#35-app-service)
- [4. Virtual Networks](#4-virtual-networks)
  - [VNet, IP, NIC, Peering and Routes](#41-vnet-ip-nic-peering-and-routes)
  - [NSG, ASG, Bastion and Private Endpoints](#42-nsg-asg-bastion-and-private-endpoints)
  - [DNS, Load Balancer and Traffic Manager](#43-dns-load-balancer-and-traffic-manager)
- [5. Monitoring and Backup](#5-monitoring-and-backup)
  - [Azure Monitor, Log Analytics and Network Watcher](#51-azure-monitor-log-analytics-and-network-watcher)
  - [Backup and Site Recovery](#52-backup-and-site-recovery)

## 0. Tools and Sign-in

### 0.1. Tools, Sign-in and General Queries

#### Queries and Pipelines

**Azure CLI**

**Purpose:** Call the Azure REST API from Azure CLI.

```bash
az rest
```

**Parameters:** None shown in the source.

**Purpose:** List Azure VMs in a table.

```bash
az vm list -o table
```

**Parameters:** `-o` — Output format, such as table, JSON or TSV.

**Purpose:** List running VMs with their names and resource groups.

```bash
az vm list -d --query "[?powerState=='VM running'].{Name:name, RG:resourceGroup}" -o table
```

**Parameters and arguments:**

- `-d` — Include additional runtime details, such as power state and IP addresses.
- `--query` — Select running VMs and return their names and resource groups.
- `-o` — Output format, such as table, JSON or TSV.

**Purpose:** List the names of VMs in West Europe.

```bash
az vm list --query "[?location=='westeurope'].name" -o tsv
```

**Parameters and arguments:**

- `--query` — Select VMs in West Europe and return their names.
- `-o` — Output format, such as table, JSON or TSV.

**Purpose:** Create an Azure virtual machine.

```bash
az vm create ... --no-wait
```

**Parameters:** `--no-wait` — Return before the long-running Azure operation finishes.

**Purpose:** Show the general structure of an Azure CLI command.

```bash
az <grupo> <subgrupo> <verbo> --opciones
```

**Parameters and arguments:**

- `--opciones` — Placeholder for options in the original syntax example.
- `<grupo> <subgrupo> <verbo>` — Placeholders for the command group, subgroup and action.

**PowerShell**

**Purpose:** Send an authenticated REST request to Azure Resource Manager.

```powershell
Invoke-AzRestMethod
```

**Parameters:** None shown in the source.

**Purpose:** List running VMs and show their names and resource groups.

```powershell
Get-AzVM -Status | Where-Object { $_.PowerState -eq "VM running" } | Select-Object Name, ResourceGroupName
```

**Parameters and arguments:**

- `-Status` — Return instance view and runtime status of the VM.
- `-eq` — PowerShell equality operator used to compare two values.
- `PowerShell pipeline` — Filter running VMs and select their names and resource groups.

**Purpose:** Stop the VMs in West Europe using background PowerShell jobs.

```powershell
Get-AzVM | Where-Object Location -eq "westeurope" |
    ForEach-Object { Stop-AzVM -Name $_.Name -ResourceGroupName $_.ResourceGroupName -Force -AsJob }
```

**Parameters and arguments:**

- `-eq` — PowerShell equality operator used to compare two values.
- `-Name` — VM name, taken from each object in the pipeline.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Force` — Proceed without the normal confirmation prompt when supported.
- `-AsJob` — Run the operation as a background PowerShell job.
- `PowerShell pipeline` — Filter VMs by region, then stop each matching VM.

**Purpose:** List resources tagged Env=Prod and show their names and types.

```powershell
Get-AzResource -Tag @{Env="Prod"} | Select-Object Name, ResourceType
```

**Parameters and arguments:**

- `-Tag` — Resource tag key-value pairs.
- `Name, ResourceType` — Properties returned by Select-Object.

**Purpose:** Show all available properties of the selected VM.

```powershell
Get-AzVM -ResourceGroupName RG1 -Name vm1 | Format-List *
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the VM.
- `*` — Show all properties of the VM object.

**Purpose:** List PowerShell background jobs.

```powershell
Get-Job
```

**Parameters:** None shown in the source.

**Purpose:** Read the output of a PowerShell background job.

```powershell
Receive-Job
```

**Parameters:** None shown in the source.

**Purpose:** Filter the objects passed through a PowerShell pipeline.

```powershell
Where-Object
```

**Parameters:** None shown in the source.

#### Sign-in, Modules and Subscription

**Azure CLI**

**Purpose:** List subscriptions available to the signed-in account.

```bash
az account list -o table
```

**Parameters:** `-o` — Output format, such as table, JSON or TSV.

**Purpose:** Select the default Azure subscription for later commands.

```bash
az account set -s "Prod"
```

**Parameters:** `-s` — Subscription name or ID to make active.

**Purpose:** Sign in to Azure.

```bash
az login
```

**Parameters:** None shown in the source.

**Purpose:** Show the active subscription and account details.

```bash
az account show
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** List Azure subscriptions visible to the account.

```powershell
Get-AzSubscription
```

**Parameters:** None shown in the source.

**Purpose:** Select the active Azure PowerShell subscription or context.

```powershell
Set-AzContext -Subscription "Prod"
```

**Parameters:** `-Subscription` — Name or ID of the Azure subscription.

**Purpose:** Install a PowerShell module.

```powershell
Install-Module Az -Scope CurrentUser
```

**Parameters and arguments:**

- `-Scope` — Install the module only for the current Windows or PowerShell user.
- `Az` — Name of the PowerShell module to install.

**Purpose:** Update a previously installed PowerShell module.

```powershell
Update-Module Az
```

**Parameters:** `Az` — Name of the PowerShell module to update.

**Purpose:** Sign in to Azure PowerShell.

```powershell
Connect-AzAccount
```

**Parameters:** None shown in the source.

**Purpose:** Show the active Azure PowerShell context.

```powershell
Get-AzContext
```

**Parameters:** None shown in the source.

**Purpose:** Authenticate to the Microsoft Graph PowerShell SDK.

```powershell
Connect-MgGraph
```

**Parameters:** None shown in the source.

#### Help and Tools

**Azure CLI**

**Purpose:** Configure Azure CLI defaults for later commands.

```bash
az configure --defaults group=RG1 location=westeurope
```

**Parameters:** `--defaults` — Set default CLI values such as resource group and location.

**Purpose:** Update Azure CLI to a newer version.

```bash
az upgrade
```

**Parameters:** None shown in the source.

**Purpose:** Find Azure CLI examples and syntax related to VM creation.

```bash
az find "vm create"
```

**Parameters:** `"vm create"` — Search phrase for the command examples.

**Purpose:** Start the Azure CLI interactive mode shown in the source.

```bash
az interactive
```

**Parameters:** None shown in the source.

**Purpose:** Display help for the selected Azure CLI command.

```bash
az <cmd> --help
```

**Parameters and arguments:**

- `--help` — Display help for the command.
- `<cmd>` — Placeholder for the Azure CLI command to look up.

**PowerShell**

**Purpose:** Find PowerShell commands in a module.

```powershell
Get-Command -Module Az.Compute -Verb Get
```

**Parameters and arguments:**

- `-Module` — PowerShell module to install or search for commands.
- `-Verb` — PowerShell command verb used to filter command discovery.

**Purpose:** Show examples from the help documentation for New-AzVM.

```powershell
Get-Help New-AzVM -Examples
```

**Parameters and arguments:**

- `-Examples` — Show command help examples.
- `New-AzVM` — Name of the command for which help is displayed.

**Other Tools**

**Purpose:** Open the editor available in the command environment.

```bash
code
```

**Parameters:** None shown in the source.

## 1. Identities and Governance

### 1.1. Microsoft Entra ID

#### B2B Guest Users

**Azure CLI**

**Purpose:** Send a Microsoft Graph REST request to invite an external user.

```bash
az rest --method post --url https://graph.microsoft.com/v1.0/invitations --body '{...}'
```

**Parameters and arguments:**

- `--method` — HTTP method used for the REST API request.
- `--url` — Microsoft Graph endpoint for creating B2B invitations.
- `--body` — HTTP request body sent to the REST API.

**PowerShell**

**Purpose:** Invite an external user to the tenant.

```powershell
New-MgInvitation
```

**Parameters:** None shown in the source.

**Purpose:** Invite an external user to the tenant.

```powershell
New-MgInvitation -InvitedUserEmailAddress -InviteRedirectUrl
```

**Parameters and arguments:**

- `-InvitedUserEmailAddress` — Email address of the external user to invite.
- `-InviteRedirectUrl` — URL the guest opens after accepting the invitation.

#### Licenses

**PowerShell**

**Purpose:** Update properties of a Microsoft Entra user.

```powershell
Update-MgUser -UserId u -UsageLocation ES
```

**Parameters and arguments:**

- `-UserId` — Microsoft Entra user ID or user principal name.
- `-UsageLocation` — Country or region where the user's license is used.

**Purpose:** Assign or remove licenses for a Microsoft Entra user.

```powershell
Set-MgUserLicense -UserId u -AddLicenses @{SkuId="..."} -RemoveLicenses @()
```

**Parameters and arguments:**

- `-UserId` — Microsoft Entra user ID or user principal name.
- `-AddLicenses` — Licenses to assign to the user or group.
- `-RemoveLicenses` — Licenses to remove from the user or group.

**Purpose:** Assign or remove licenses for members of a Microsoft Entra group.

```powershell
Set-MgGroupLicense
```

**Parameters:** None shown in the source.

**Purpose:** List license SKUs available in the tenant.

```powershell
Get-MgSubscribedSku
```

**Parameters:** None shown in the source.

**Purpose:** Update properties of a Microsoft Entra user.

```powershell
Update-MgUser -UsageLocation ES
```

**Parameters:** `-UsageLocation` — Country or region where the user's license is used.

**Purpose:** Assign or remove licenses for a Microsoft Entra user.

```powershell
Set-MgUserLicense -AddLicenses @{SkuId=...} -RemoveLicenses @()
```

**Parameters and arguments:**

- `-AddLicenses` — Licenses to assign to the user or group.
- `-RemoveLicenses` — Licenses to remove from the user or group.

**Purpose:** Assign or remove licenses for a Microsoft Entra user.

```powershell
Set-MgUserLicense
```

**Parameters:** None shown in the source.

#### Users

**Azure CLI**

**Purpose:** Create a user in Microsoft Entra ID.

```bash
az ad user create --display-name --user-principal-name --password
```

**Parameters and arguments:**

- `--display-name` — Friendly name displayed for the resource or directory object.
- `--user-principal-name` — User's sign-in name, normally in email address format.
- `--password` — Password for the user account.

**Purpose:** Create a user in Microsoft Entra ID.

```bash
az ad user create --display-name Ana --user-principal-name ana@contoso.com --password ...
```

**Parameters and arguments:**

- `--display-name` — Friendly name displayed for the resource or directory object.
- `--user-principal-name` — User's sign-in name, normally in email address format.
- `--password` — Password for the user account.

**Purpose:** List Microsoft Entra users that match a filter.

```bash
az ad user list --filter "startswith(displayName,'A')"
```

**Parameters:** `--filter` — Expression used to select matching objects or records.

**PowerShell**

**Purpose:** Create a Microsoft Entra user using Microsoft Graph.

```powershell
New-MgUser -DisplayName -UserPrincipalName -MailNickname -AccountEnabled -PasswordProfile @{Password="..."; ForceChangePasswordNextSignIn=$true}
```

**Parameters and arguments:**

- `-DisplayName` — Friendly name displayed for the resource or directory object.
- `-UserPrincipalName` — User's sign-in name, normally in email address format.
- `-MailNickname` — Mail alias for the user or group.
- `-AccountEnabled` — Enable the user account so it can sign in.
- `-PasswordProfile` — Initial user password and password change settings.

**Purpose:** Create a Microsoft Entra user using Azure PowerShell.

```powershell
New-AzADUser
```

**Parameters:** None shown in the source.

**Purpose:** Create a Microsoft Entra user using Microsoft Graph.

```powershell
New-MgUser
```

**Parameters:** None shown in the source.

#### Groups and Members

**Azure CLI**

**Purpose:** Create a group in Microsoft Entra ID.

```bash
az ad group create --display-name --mail-nickname
```

**Parameters and arguments:**

- `--display-name` — Friendly name displayed for the resource or directory object.
- `--mail-nickname` — Mail alias for the user or group.

**Purpose:** Add a member to a Microsoft Entra group.

```bash
az ad group member add --group --member-id
```

**Parameters and arguments:**

- `--group` — Name or object ID of the directory group.
- `--member-id` — Object ID of the user or service principal to add to the group.

**Purpose:** Create a group in Microsoft Entra ID.

```bash
az ad group create --display-name g1 --mail-nickname g1
```

**Parameters and arguments:**

- `--display-name` — Friendly name displayed for the resource or directory object.
- `--mail-nickname` — Mail alias for the user or group.

**Purpose:** Add a member to a Microsoft Entra group.

```bash
az ad group member add --group g1 --member-id <id>
```

**Parameters and arguments:**

- `--group` — Name or object ID of the directory group.
- `--member-id` — Object ID of the user or service principal to add to the group.

**PowerShell**

**Purpose:** Create a Microsoft Entra group using Microsoft Graph.

```powershell
New-MgGroup -DisplayName -MailNickname -SecurityEnabled -MailEnabled:$false
```

**Parameters and arguments:**

- `-DisplayName` — Friendly name displayed for the resource or directory object.
- `-MailNickname` — Mail alias for the user or group.
- `-SecurityEnabled` — Whether the group can be used as a security group.
- `-MailEnabled` — Whether the group supports email.

**Purpose:** Create a Microsoft Entra group using Azure PowerShell.

```powershell
New-AzADGroup
```

**Parameters:** None shown in the source.

**Purpose:** Add a directory object to a group using Microsoft Graph.

```powershell
New-MgGroupMember -GroupId -DirectoryObjectId
```

**Parameters and arguments:**

- `-GroupId` — ID of the Microsoft Entra group.
- `-DirectoryObjectId` — Directory object ID of the group member or deleted object.

**Purpose:** Add a directory object to a Microsoft Entra group.

```powershell
Add-AzADGroupMember
```

**Parameters:** None shown in the source.

**Purpose:** Create a Microsoft Entra group using Microsoft Graph.

```powershell
New-MgGroup -SecurityEnabled -MailEnabled:$false -MailNickname g1 -DisplayName g1
```

**Parameters and arguments:**

- `-SecurityEnabled` — Whether the group can be used as a security group.
- `-MailEnabled` — Whether the group supports email.
- `-MailNickname` — Mail alias for the user or group.
- `-DisplayName` — Friendly name displayed for the resource or directory object.

**Purpose:** Add a directory object to a group using Microsoft Graph.

```powershell
New-MgGroupMember -GroupId <id> -DirectoryObjectId <id>
```

**Parameters and arguments:**

- `-GroupId` — ID of the Microsoft Entra group.
- `-DirectoryObjectId` — Directory object ID of the group member or deleted object.

**Purpose:** Retrieve groups from Microsoft Entra ID.

```powershell
Get-MgGroup
```

**Parameters:** None shown in the source.

#### Bulk User Creation

**PowerShell**

**Purpose:** Read user details from the CSV file for bulk operations.

```powershell
Import-Csv .\users.csv
```

**Parameters:** `.\users.csv` — Path to the CSV file containing user data.

**Purpose:** Illustrate creating a Microsoft Entra user for each object in a pipeline.

```powershell
ForEach-Object { New-MgUser ... }
```

**Parameters:** `{ New-MgUser ... }` — Script block to run for each input object; user details are omitted in the source.

#### Restore Users and Groups

**PowerShell**

**Purpose:** Restore a directory object from the deleted items container.

```powershell
Restore-MgDirectoryDeletedItem -DirectoryObjectId
```

**Parameters:** `-DirectoryObjectId` — Directory object ID of the group member or deleted object.

#### Identity Synchronization

**PowerShell**

**Purpose:** Start a Microsoft Entra Connect synchronization cycle.

```powershell
Start-ADSyncSyncCycle -PolicyType Delta
```

**Parameters:** `-PolicyType` — Synchronization cycle type; Delta processes changes since the previous sync.

#### Legacy Cmdlets (Retired)

**PowerShell**

**Purpose:** Create a directory user with the legacy AzureAD module (retired).

```powershell
New-AzureADUser
```

**Parameters:** None shown in the source.

**Purpose:** Create a user with the legacy MSOnline module (retired).

```powershell
New-MsolUser
```

**Parameters:** None shown in the source.

#### Managed Identities

**Azure CLI**

**Purpose:** Create a user-assigned managed identity.

```bash
az identity create -g RG1 -n mi1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the managed identity.

**Purpose:** Assign a managed identity to a VM.

```bash
az vm identity assign -g RG1 -n vm1 [--identities mi1]
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.
- `--identities` — Managed identities to assign to the resource.

**PowerShell**

**Purpose:** Create a user-assigned managed identity.

```powershell
New-AzUserAssignedIdentity
```

**Parameters:** None shown in the source.

**Purpose:** Apply VM configuration changes.

```powershell
Update-AzVM -IdentityType SystemAssigned
```

**Parameters:** `-IdentityType` — Type of managed identity assigned to the resource.

### 1.2. RBAC

#### Role Assignments

**Azure CLI**

**Purpose:** List Azure RBAC role assignments.

```bash
az role assignment list --assignee ana@contoso.com --all --include-inherited
```

**Parameters and arguments:**

- `--assignee` — User, group or service principal that receives the role.
- `--all` — Include all matching assignments or results.
- `--include-inherited` — Include role assignments inherited from parent scopes.

**Purpose:** Assign an Azure RBAC role to a principal at a scope.

```bash
az role assignment create --assignee ana@contoso.com --role Contributor --resource-group RG1
```

**Parameters and arguments:**

- `--assignee` — User, group or service principal that receives the role.
- `--role` — Name or ID of the RBAC role to assign or retrieve.
- `--resource-group` — Name of the Azure resource group.

**Purpose:** List Azure RBAC role assignments.

```bash
az role assignment list --resource-group RG1 --include-inherited
```

**Parameters and arguments:**

- `--resource-group` — Name of the Azure resource group.
- `--include-inherited` — Include role assignments inherited from parent scopes.

**Purpose:** Remove an Azure RBAC role assignment.

```bash
az role assignment delete --assignee ... --role ... --resource-group RG1
```

**Parameters and arguments:**

- `--assignee` — User, group or service principal that receives the role.
- `--role` — Name or ID of the RBAC role to assign or retrieve.
- `--resource-group` — Name of the Azure resource group.

**Purpose:** List Azure RBAC role assignments.

```bash
az role assignment list --assignee --all
```

**Parameters and arguments:**

- `--assignee` — User, group or service principal that receives the role.
- `--all` — Include all matching assignments or results.

**Purpose:** List Azure RBAC role assignments.

```bash
az role assignment list --assignee ana@contoso.com --all
```

**Parameters and arguments:**

- `--assignee` — User, group or service principal that receives the role.
- `--all` — Include all matching assignments or results.

**Purpose:** Assign an Azure RBAC role to a principal at a scope.

```bash
az role assignment create
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** List Azure RBAC role assignments.

```powershell
Get-AzRoleAssignment -SignInName ana@contoso.com -ExpandPrincipalGroups
```

**Parameters and arguments:**

- `-SignInName` — Sign-in name of the user whose role assignment is managed.
- `-ExpandPrincipalGroups` — Include role assignments granted through group membership.

**Purpose:** List Azure RBAC role assignments.

```powershell
Get-AzRoleAssignment -ResourceGroupName RG1
```

**Parameters:** `-ResourceGroupName` — Name of the Azure resource group.

**Purpose:** List Azure RBAC role assignments.

```powershell
Get-AzRoleAssignment -SignInName ... -ExpandPrincipalGroups
```

**Parameters and arguments:**

- `-SignInName` — Sign-in name of the user whose role assignment is managed.
- `-ExpandPrincipalGroups` — Include role assignments granted through group membership.

**Purpose:** Assign an Azure RBAC role to a principal.

```powershell
New-AzRoleAssignment
```

**Parameters:** None shown in the source.

**Original Command Fragments**

**Purpose:** Original parameter fragment for role assignments.

```text
-ObjectId <id> -Scope /subscriptions/<id>
```

**Parameters and arguments:**

- `-ObjectId` — Directory object ID of the principal.
- `-Scope` — Resource or hierarchy level where the role, policy or alert applies.

**Purpose:** Original parameter fragment for role assignments.

```text
--scope /subscriptions/<id>
```

**Parameters:** `--scope` — Resource or hierarchy level where the role, policy or alert applies.

**Purpose:** Original parameter fragment for role assignments.

```text
-SignInName ana@contoso.com -ExpandPrincipalGroups
```

**Parameters and arguments:**

- `-SignInName` — Sign-in name of the user whose role assignment is managed.
- `-ExpandPrincipalGroups` — Include role assignments granted through group membership.

**Purpose:** Original parameter fragment for role assignments.

```text
--assignee ana@contoso.com --all
```

**Parameters and arguments:**

- `--assignee` — User, group or service principal that receives the role.
- `--all` — Include all matching assignments or results.

#### Role Definitions

**Azure CLI**

**Purpose:** Create a custom Azure RBAC role.

```bash
az role definition create --role-definition role.json
```

**Parameters:** `--role-definition` — JSON role definition file or role configuration.

**Purpose:** Update a custom Azure RBAC role.

```bash
az role definition update
```

**Parameters:** None shown in the source.

**Purpose:** List Azure RBAC role definitions.

```bash
az role definition list --name "Virtual Machine Contributor"
```

**Parameters:** `--name` — Name of the RBAC role definition to find.

**Purpose:** Update a custom Azure RBAC role.

```bash
az role definition update ...
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** Create a custom Azure RBAC role.

```powershell
New-AzRoleDefinition -InputFile role.json
```

**Parameters:** `-InputFile` — Path to the JSON definition file.

**Purpose:** Update an existing custom Azure RBAC role.

```powershell
Set-AzRoleDefinition
```

**Parameters:** None shown in the source.

**Purpose:** Get the permissions defined by an Azure RBAC role.

```powershell
Get-AzRoleDefinition "Virtual Machine Contributor"
```

**Parameters:** `"Virtual Machine Contributor"` — Name of the RBAC role definition.

**Purpose:** Assign an Azure RBAC role to a principal.

```powershell
New-AzRoleAssignment -SignInName ana@contoso.com -RoleDefinitionName Contributor -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-SignInName` — Sign-in name of the user whose role assignment is managed.
- `-RoleDefinitionName` — Name or ID of the RBAC role to assign or retrieve.
- `-ResourceGroupName` — Name of the Azure resource group.

**Purpose:** Remove an Azure RBAC role assignment.

```powershell
Remove-AzRoleAssignment -SignInName ... -RoleDefinitionName ... -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-SignInName` — Sign-in name of the user whose role assignment is managed.
- `-RoleDefinitionName` — Name or ID of the RBAC role to assign or retrieve.
- `-ResourceGroupName` — Name of the Azure resource group.

**Purpose:** Read the control-plane actions excluded by the Contributor role definition.

```powershell
(Get-AzRoleDefinition Contributor).NotActions
```

**Parameters and arguments:**

- `Contributor` — Name of the role to retrieve.
- `.NotActions` — Property containing excluded management actions.

**Purpose:** Update an existing custom Azure RBAC role.

```powershell
Set-AzRoleDefinition -InputFile role.json
```

**Parameters:** `-InputFile` — Path to the JSON definition file.

**Purpose:** Export the Contributor role definition as JSON text.

```powershell
Get-AzRoleDefinition Contributor | ConvertTo-Json -Depth 5
```

**Parameters and arguments:**

- `-Depth` — Maximum depth used when converting objects to JSON.
- `Contributor` — Name of the role definition converted to JSON.

#### Provider Operations

**Azure CLI**

**Purpose:** Show the operations supported by a resource provider namespace.

```bash
az provider operation show --namespace Microsoft.Compute
```

**Parameters:** `--namespace` — Resource provider namespace, such as Microsoft.Compute.

**Purpose:** Show the operations supported by a resource provider namespace.

```bash
az provider operation show --namespace Microsoft.Storage
```

**Parameters:** `--namespace` — Resource provider namespace, such as Microsoft.Compute.

**PowerShell**

**Purpose:** Get supported management operations for a resource provider.

```powershell
Get-AzProviderOperation "Microsoft.Compute/virtualMachines/*"
```

**Parameters:** `"Microsoft.Compute/virtualMachines/*"` — Operation pattern for virtual machine management actions.

**Purpose:** Get supported management operations for a resource provider.

```powershell
Get-AzProviderOperation "Microsoft.Storage/*"
```

**Parameters:** `"Microsoft.Storage/*"` — Operation pattern for storage management actions.

#### Elevate Access

**Azure CLI**

**Purpose:** Send a REST API request using Azure CLI authentication.

```bash
az rest --method post --url "/providers/Microsoft.Authorization/elevateAccess?api-version=2016-07-01"
```

**Parameters and arguments:**

- `--method` — HTTP method used for the REST API request.
- `--url` — URI of the Azure REST API endpoint.

**Purpose:** Remove an Azure RBAC role assignment.

```bash
az role assignment delete --assignee ga@contoso.com --role "User Access Administrator" --scope "/"
```

**Parameters and arguments:**

- `--assignee` — User, group or service principal that receives the role.
- `--role` — Name or ID of the RBAC role to assign or retrieve.
- `--scope` — Resource or hierarchy level where the role, policy or alert applies.

**PowerShell**

**Purpose:** Remove an Azure RBAC role assignment.

```powershell
Remove-AzRoleAssignment -SignInName ga@contoso.com -RoleDefinitionName "User Access Administrator" -Scope "/"
```

**Parameters and arguments:**

- `-SignInName` — Sign-in name of the user whose role assignment is managed.
- `-RoleDefinitionName` — Name or ID of the RBAC role to assign or retrieve.
- `-Scope` — Resource or hierarchy level where the role, policy or alert applies.

### 1.3. Subscriptions, Policies, Locks, Tags and Costs

#### Azure Policy

**Azure CLI**

**Purpose:** Trigger a policy compliance scan.

```bash
az policy state trigger-scan
```

**Parameters:** None shown in the source.

**Purpose:** Assign an Azure Policy definition to a scope.

```bash
az policy assignment create --name loc --scope <id> --policy <def> --params '{"listOfAllowedLocations": {"value":["westeurope"]}}'
```

**Parameters and arguments:**

- `--name` — Name of the policy assignment.
- `--scope` — Resource or hierarchy level where the role, policy or alert applies.
- `--policy` — Policy definition ID or name to assign.
- `--params` — Policy assignment parameter values in JSON format.

**Purpose:** List policy compliance results.

```bash
az policy state list --filter "complianceState eq 'NonCompliant'"
```

**Parameters:** `--filter` — Expression used to select matching objects or records.

**Purpose:** Start a remediation task for non-compliant resources.

```bash
az policy remediation create
```

**Parameters:** None shown in the source.

**Purpose:** Assign an Azure Policy definition to a scope.

```bash
az policy assignment create -n loc --policy <id o nombre> --scope <id> --params '{...}'
```

**Parameters and arguments:**

- `-n` — Name of the policy assignment.
- `--policy` — Policy definition ID or name to assign.
- `--scope` — Resource or hierarchy level where the role, policy or alert applies.
- `--params` — Policy assignment parameter values in JSON format.

**PowerShell**

**Purpose:** Start a policy compliance scan.

```powershell
Start-AzPolicyComplianceScan
```

**Parameters:** None shown in the source.

**Purpose:** Assign the built-in policy example with West Europe as an allowed location.

```powershell
New-AzPolicyAssignment -Name loc -Scope <id> -PolicyDefinition (Get-AzPolicyDefinition -BuiltIn ...) -PolicyParameterObject @{listOfAllowedLocations=@("westeurope")}
```

**Parameters and arguments:**

- `-Name` — Name of the policy assignment.
- `-Scope` — Resource or hierarchy level where the role, policy or alert applies.
- `-PolicyDefinition` — Policy definition to assign.
- `-BuiltIn` — Select a built-in policy definition.
- `-PolicyParameterObject` — Values passed to the parameters of the policy definition.

**Purpose:** Read Azure Policy compliance results.

```powershell
Get-AzPolicyState -Filter "ComplianceState eq 'NonCompliant'"
```

**Parameters:** `-Filter` — Expression used to select matching objects or records.

**Purpose:** Start an Azure Policy remediation task.

```powershell
Start-AzPolicyRemediation
```

**Parameters:** None shown in the source.

**Purpose:** Assign an Azure Policy definition to the selected scope.

```powershell
New-AzPolicyAssignment -Name loc -PolicyDefinition $def -Scope <id> -PolicyParameterObject @{...}
```

**Parameters and arguments:**

- `-Name` — Name of the policy assignment.
- `-PolicyDefinition` — Policy definition to assign.
- `-Scope` — Resource or hierarchy level where the role, policy or alert applies.
- `-PolicyParameterObject` — Values passed to the parameters of the policy definition.

#### Resource locks

**Azure CLI**

**Purpose:** Create a resource lock to restrict deletion or modification.

```bash
az lock create --name NoBorrar --lock-type ReadOnly --resource-group RG1 [--resource-name app1 --resource-type Microsoft.Web/sites]
```

**Parameters and arguments:**

- `--name` — Name of the resource lock to create.
- `--lock-type` — Lock type, such as CanNotDelete or ReadOnly.
- `--resource-group` — Name of the Azure resource group.
- `--resource-name` — Name of the resource targeted by the operation.
- `--resource-type` — Azure resource type used to identify the target.

**Purpose:** List resource locks.

```bash
az lock list
```

**Parameters:** None shown in the source.

**Purpose:** Remove a resource lock.

```bash
az lock delete --name NoBorrar --resource-group RG1
```

**Parameters and arguments:**

- `--name` — Name of the lock to remove.
- `--resource-group` — Name of the Azure resource group.

**Purpose:** Create a resource lock to restrict deletion or modification.

```bash
az lock create -n L1 --lock-type CanNotDelete -g RG1 [--resource-name vm1 --resource-type Microsoft.Compute/virtualMachines]
```

**Parameters and arguments:**

- `-n` — Name of the resource lock.
- `--lock-type` — Lock type, such as CanNotDelete or ReadOnly.
- `-g` — Name of the Azure resource group.
- `--resource-name` — Name of the resource targeted by the operation.
- `--resource-type` — Azure resource type used to identify the target.

**Purpose:** Remove a resource lock.

```bash
az lock delete
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** Create a resource lock.

```powershell
New-AzResourceLock -LockLevel CanNotDelete -LockName NoBorrar -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-LockLevel` — Lock type, such as CanNotDelete or ReadOnly.
- `-LockName` — Name of the resource lock.
- `-ResourceGroupName` — Name of the Azure resource group.

**Purpose:** List Azure resource locks.

```powershell
Get-AzResourceLock
```

**Parameters:** None shown in the source.

**Purpose:** Remove a resource lock.

```powershell
Remove-AzResourceLock -LockId <id>
```

**Parameters:** `-LockId` — Resource ID of the lock to remove.

**Purpose:** Create a resource lock.

```powershell
New-AzResourceLock -LockLevel CanNotDelete -LockName L1 -ResourceGroupName RG1 [-ResourceName vm1 -ResourceType ...]
```

**Parameters and arguments:**

- `-LockLevel` — Lock type, such as CanNotDelete or ReadOnly.
- `-LockName` — Name of the resource lock.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-ResourceName` — Name of the resource targeted by the operation.
- `-ResourceType` — Azure resource type used to identify the target.

#### Resource groups

**Azure CLI**

**Purpose:** Create an Azure resource group.

```bash
az group create -n RG1 -l westeurope
```

**Parameters and arguments:**

- `-n` — Name of the resource group.
- `-l` — Azure region of the resource or operation.

**Purpose:** Delete an Azure resource group and the resources inside it.

```bash
az group delete -n RG1 --yes --no-wait
```

**Parameters and arguments:**

- `-n` — Name of the resource group.
- `--yes` — Skip the confirmation prompt.
- `--no-wait` — Return before the long-running Azure operation finishes.

**Purpose:** List resource groups with their names and regions.

```bash
az group list --query "[].{name:name, loc:location}" --output table
```

**Parameters and arguments:**

- `--query` — Return resource group names and locations.
- `--output` — Output format, such as table, JSON or TSV.

**Purpose:** Check whether a resource group exists.

```bash
az group exists -n RG1
```

**Parameters:** `-n` — Name of the resource group.

**PowerShell**

**Purpose:** Create an Azure resource group.

```powershell
New-AzResourceGroup -Name RG1 -Location westeurope
```

**Parameters and arguments:**

- `-Name` — Name of the resource group.
- `-Location` — Azure region where the resource is managed or created.

**Original Command Fragments**

**Purpose:** Original parameter fragment for resource groups.

```text
-ResourceName vm1 -ResourceType Microsoft.Compute/virtualMachines
```

**Parameters and arguments:**

- `-ResourceName` — Name of the resource targeted by the operation.
- `-ResourceType` — Azure resource type used to identify the target.

#### Tags

**Azure CLI**

**Purpose:** Merge, replace or delete tags at an Azure resource or scope.

```bash
az tag update --resource-id <id> --operation Merge --tags Owner=Ana
```

**Parameters and arguments:**

- `--resource-id` — Full Azure resource ID of the target resource.
- `--operation` — Operation to perform, such as Merge or Replace.
- `--tags` — Resource tag key-value pairs.

**Purpose:** Create or replace the tag set at the selected Azure scope.

```bash
az tag create --resource-id <id> --tags Env=Prod
```

**Parameters and arguments:**

- `--resource-id` — Full Azure resource ID of the target resource.
- `--tags` — Resource tag key-value pairs.

**Purpose:** Update properties of a resource group.

```bash
az group update -n RG1 --set tags.Env=Prod
```

**Parameters and arguments:**

- `-n` — Name of the resource group.
- `--set` — Update resource properties using property paths and values.

**Purpose:** Set resource tags; the shown command can replace existing tags.

```bash
az resource tag --tags Env=Prod --ids <id>
```

**Parameters and arguments:**

- `--tags` — Resource tag key-value pairs.
- `--ids` — Full Azure resource ID(s) of the resources.

**Purpose:** List Azure resources, optionally filtered by tag.

```bash
az resource list --tag Env=Prod
```

**Parameters:** `--tag` — Resource tag key-value pairs.

**Purpose:** List resource groups with the specified tag.

```bash
az group list --tag Env=Prod
```

**Parameters:** `--tag` — Resource tag key-value pairs.

**Purpose:** Create an Azure resource group.

```bash
az group create -n RG1 -l westeurope --tags Env=Prod
```

**Parameters and arguments:**

- `-n` — Name of the resource group.
- `-l` — Azure region of the resource or operation.
- `--tags` — Resource tag key-value pairs.

**PowerShell**

**Purpose:** Merge, replace or delete resource tags.

```powershell
Update-AzTag -ResourceId <id> -Tag @{Owner="Ana"} -Operation Merge
```

**Parameters and arguments:**

- `-ResourceId` — Full Azure resource ID of the target resource.
- `-Tag` — Resource tag key-value pairs.
- `-Operation` — Operation to perform, such as Merge or Replace.

**Purpose:** Create or replace the tag set at the selected Azure scope.

```powershell
New-AzTag -ResourceId <id> -Tag @{Env="Prod"}
```

**Parameters and arguments:**

- `-ResourceId` — Full Azure resource ID of the target resource.
- `-Tag` — Resource tag key-value pairs.

**Purpose:** Replace the resource group tags with the specified tag set.

```powershell
Set-AzResourceGroup -Name RG1 -Tag @{Env="Prod"}
```

**Parameters and arguments:**

- `-Name` — Name of the resource group.
- `-Tag` — Resource tag key-value pairs.

**Purpose:** Show the tags on the named Azure resource.

```powershell
(Get-AzResource -Name vm1).Tags
```

**Parameters and arguments:**

- `-Name` — Name of the resource whose tags are retrieved.
- `.Tags` — Property that contains resource tags.

**Purpose:** List resource groups with the specified tag.

```powershell
Get-AzResourceGroup -Tag @{Env="Prod"}
```

**Parameters:** `-Tag` — Resource tag key-value pairs.

**Purpose:** Merge, replace or delete resource tags.

```powershell
Update-AzTag
```

**Parameters:** None shown in the source.

**Purpose:** Create an Azure resource group.

```powershell
New-AzResourceGroup -Name RG1 -Location westeurope -Tag @{Env="Prod"}
```

**Parameters and arguments:**

- `-Name` — Name of the resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-Tag` — Resource tag key-value pairs.

**Purpose:** Replace the resource group tags with the specified tag set.

```powershell
Set-AzResourceGroup -Name RG1 -Tag @{...}
```

**Parameters and arguments:**

- `-Name` — Name of the resource group.
- `-Tag` — Resource tag key-value pairs.

**Purpose:** List Azure resources with the specified tag.

```powershell
Get-AzResource -Tag @{Env="Prod"}
```

**Parameters:** `-Tag` — Resource tag key-value pairs.

#### Management groups

**Azure CLI**

**Purpose:** Create a management group to organize Azure subscriptions.

```bash
az account management-group create --name mg-prod --display-name Prod --parent <id>
```

**Parameters and arguments:**

- `--name` — ID of the management group.
- `--display-name` — Friendly name displayed for the resource or directory object.
- `--parent` — Parent management group ID.

**Purpose:** Add a subscription to a management group.

```bash
az account management-group subscription add --name mg-prod --subscription <id>
```

**Parameters and arguments:**

- `--name` — ID of the management group.
- `--subscription` — Name or ID of the Azure subscription.

**Purpose:** Create a management group to organize Azure subscriptions.

```bash
az account management-group create -n mg1 --display-name "MG 1"
```

**Parameters and arguments:**

- `-n` — ID of the management group.
- `--display-name` — Friendly name displayed for the resource or directory object.

**Purpose:** Add a subscription to a management group.

```bash
az account management-group subscription add -n mg1 --subscription <id>
```

**Parameters and arguments:**

- `-n` — ID of the management group.
- `--subscription` — Name or ID of the Azure subscription.

**PowerShell**

**Purpose:** Create a management group.

```powershell
New-AzManagementGroup -GroupName mg-prod -DisplayName "Prod" -ParentId <id>
```

**Parameters and arguments:**

- `-GroupName` — Name or ID of the management group.
- `-DisplayName` — Friendly name displayed for the resource or directory object.
- `-ParentId` — Parent management group ID.

#### Subscriptions and Providers

**Azure CLI**

**Purpose:** Register a resource provider in the subscription.

```bash
az provider register --namespace Microsoft.Compute
```

**Parameters:** `--namespace` — Resource provider namespace, such as Microsoft.Compute.

**Purpose:** List resource providers that are registered in the subscription.

```bash
az provider list --query "[?registrationState=='Registered']"
```

**Parameters:** `--query` — Return only registered resource providers.

**PowerShell**

**Purpose:** Add a subscription to a management group.

```powershell
New-AzManagementGroupSubscription -GroupName mg-prod -SubscriptionId <id>
```

**Parameters and arguments:**

- `-GroupName` — Name or ID of the management group.
- `-SubscriptionId` — Name or ID of the Azure subscription.

**Purpose:** Register an Azure resource provider in the subscription.

```powershell
Register-AzResourceProvider -ProviderNamespace Microsoft.Compute
```

**Parameters:** `-ProviderNamespace` — Resource provider namespace, such as Microsoft.Compute.

**Purpose:** Add a subscription to a management group.

```powershell
New-AzManagementGroupSubscription -GroupName mg1 -SubscriptionId <id>
```

**Parameters and arguments:**

- `-GroupName` — Name or ID of the management group.
- `-SubscriptionId` — Name or ID of the Azure subscription.

#### Move Resources

**Azure CLI**

**Purpose:** Move Azure resources to another resource group or subscription.

```bash
az resource move --destination-group RG2 --ids <id> [--destination-subscription-id <id>]
```

**Parameters and arguments:**

- `--destination-group` — Resource group that receives the moved resources.
- `--ids` — Full Azure resource ID(s) of the resources.
- `--destination-subscription-id` — Subscription that receives resources during a move.

**Purpose:** Call the management action used to validate a resource move.

```bash
az resource invoke-action --action validateMoveResources
```

**Parameters:** `--action` — Name of the resource management action to invoke.

**Purpose:** Move Azure resources to another resource group or subscription.

```bash
az resource move --destination-group RG2 --ids <id1> <id2> [--destination-subscription-id <id>]
```

**Parameters and arguments:**

- `--destination-group` — Resource group that receives the moved resources.
- `--ids` — Full Azure resource ID(s) of the resources.
- `--destination-subscription-id` — Subscription that receives resources during a move.

**PowerShell**

**Purpose:** Delete a resource group and the resources inside it.

```powershell
Remove-AzResourceGroup -Name RG1 -Force
```

**Parameters and arguments:**

- `-Name` — Name of the resource group to delete.
- `-Force` — Proceed without the normal confirmation prompt when supported.

**Purpose:** Move Azure resources to another resource group or subscription.

```powershell
Move-AzResource -DestinationResourceGroupName RG2 -ResourceId <id> [-DestinationSubscriptionId <id>]
```

**Parameters and arguments:**

- `-DestinationResourceGroupName` — Resource group that receives the moved resources.
- `-ResourceId` — Full Azure resource ID of the target resource.
- `-DestinationSubscriptionId` — Subscription that receives resources during a move.

**Purpose:** Invoke an Azure resource management action.

```powershell
Invoke-AzResourceAction -Action validateMoveResources
```

**Parameters:** `-Action` — Name of the management action to invoke.

**Purpose:** Delete a resource group and the resources inside it.

```powershell
Remove-AzResourceGroup -Name RG1 -Force -AsJob
```

**Parameters and arguments:**

- `-Name` — Name of the resource group to delete.
- `-Force` — Proceed without the normal confirmation prompt when supported.
- `-AsJob` — Run the operation as a background PowerShell job.

**Purpose:** Move Azure resources to another resource group or subscription.

```powershell
Move-AzResource -DestinationResourceGroupName RG2 -ResourceId <id1>,<id2>
```

**Parameters and arguments:**

- `-DestinationResourceGroupName` — Resource group that receives the moved resources.
- `-ResourceId` — Full Azure resource ID of the target resource.

#### Budgets

**Azure CLI**

**Purpose:** Create a cost budget to track Azure spending and trigger configured notifications.

```bash
az consumption budget create --amount 500 --budget-name b1 --category cost --time-grain monthly --start-date ... --end-date ...
```

**Parameters and arguments:**

- `--amount` — Budget limit in the billing currency.
- `--budget-name` — Name of the cost budget.
- `--category` — Category of the budget or event.
- `--time-grain` — Budget reset interval or metric sampling period.
- `--start-date` — Budget start date.
- `--end-date` — End date of the budget.

**PowerShell**

**Purpose:** Create a cost budget and notification settings.

```powershell
New-AzConsumptionBudget -Amount 500 -Name b1 -Category Cost -TimeGrain Monthly -StartDate ... -NotificationKey Key1 -NotificationEnabled -NotificationThreshold 80 -ContactEmail ...
```

**Parameters and arguments:**

- `-Amount` — Budget limit in the billing currency.
- `-Name` — Name of the cost budget.
- `-Category` — Category of the budget or event.
- `-TimeGrain` — Budget reset interval or metric sampling period.
- `-StartDate` — Budget start date.
- `-NotificationKey` — Name of the notification entry in the budget.
- `-NotificationEnabled` — Enable or disable budget notifications.
- `-NotificationThreshold` — Percentage of the budget that triggers the notification.
- `-ContactEmail` — Email address that receives budget notifications.

**Purpose:** Create a cost budget and notification settings.

```powershell
New-AzConsumptionBudget -Amount 500 -Name b1 -Category Cost -TimeGrain Monthly -StartDate ...
```

**Parameters and arguments:**

- `-Amount` — Budget limit in the billing currency.
- `-Name` — Name of the cost budget.
- `-Category` — Category of the budget or event.
- `-TimeGrain` — Budget reset interval or metric sampling period.
- `-StartDate` — Budget start date.

#### Subscriptions and Management Groups

**PowerShell**

**Purpose:** Create a management group.

```powershell
New-AzManagementGroup -GroupName mg1
```

**Parameters:** `-GroupName` — Name or ID of the management group.

## 2. Storage

### 2.1. Storage Accounts

#### Create a Storage Account

**Azure CLI**

**Purpose:** Create an Azure Storage account.

```bash
az storage account create -n st1 -g RG1 -l westeurope --sku Standard_GRS --kind StorageV2 --access-tier Hot --min-tls-version TLS1_2 --allow-blob-public-access false
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `-g` — Name of the Azure resource group.
- `-l` — Azure region of the resource or operation.
- `--sku` — Storage account redundancy and performance SKU, such as Standard_GRS.
- `--kind` — Type of storage account or resource.
- `--access-tier` — Default access tier for blob data (for example, Hot or Cool).
- `--min-tls-version` — Lowest TLS version accepted by the service.
- `--allow-blob-public-access` — Allow or block anonymous public access at storage account level.

**PowerShell**

**Purpose:** Create a storage account.

```powershell
New-AzStorageAccount -ResourceGroupName RG1 -Name st1 -Location westeurope -SkuName Standard_GRS -Kind StorageV2 -AccessTier Hot -MinimumTlsVersion TLS1_2 -AllowBlobPublicAccess $false
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the storage account.
- `-Location` — Azure region where the resource is managed or created.
- `-SkuName` — Storage account redundancy and performance SKU.
- `-Kind` — Type of storage account or resource.
- `-AccessTier` — Default access tier for blob data (for example, Hot or Cool).
- `-MinimumTlsVersion` — Lowest TLS version accepted by the service.
- `-AllowBlobPublicAccess` — Allow or block anonymous public access at storage account level.

**Purpose:** Create a storage account.

```powershell
New-AzStorageAccount -ResourceGroupName RG1 -Name st1 -Location westeurope -SkuName Standard_GRS -Kind StorageV2 -AccessTier Hot -MinimumTlsVersion TLS1_2
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the storage account.
- `-Location` — Azure region where the resource is managed or created.
- `-SkuName` — Storage account redundancy and performance SKU.
- `-Kind` — Type of storage account or resource.
- `-AccessTier` — Default access tier for blob data (for example, Hot or Cool).
- `-MinimumTlsVersion` — Lowest TLS version accepted by the service.

#### Redundancy, Access Tiers and Account Upgrades

**Azure CLI**

**Purpose:** Change storage account settings.

```bash
az storage account update -n st1 -g RG1 --sku Standard_RAGRS
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `-g` — Name of the Azure resource group.
- `--sku` — Storage account redundancy and performance SKU, such as Standard_GRS.

**Purpose:** Start a storage account redundancy migration.

```bash
az storage account migration start -n st1 -g RG1 --sku Standard_ZRS
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `-g` — Name of the Azure resource group.
- `--sku` — Target redundancy SKU for the storage account migration.

**Purpose:** Change storage account settings.

```bash
az storage account update -n st1 -g RG1 --set kind=StorageV2
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `-g` — Name of the Azure resource group.
- `--set` — Update resource properties using property paths and values.

**Purpose:** Count storage accounts using the Standard_LRS SKU.

```bash
az storage account list --query "[?sku.name=='Standard_LRS'] | length(@)"
```

**Parameters:** `--query` — Count storage accounts with the Standard_LRS SKU.

**Purpose:** Change storage account settings.

```bash
az storage account update --sku Standard_ZRS
```

**Parameters:** `--sku` — Storage account redundancy and performance SKU, such as Standard_GRS.

**PowerShell**

**Purpose:** Change configuration settings of a storage account.

```powershell
Set-AzStorageAccount -ResourceGroupName RG1 -Name st1 -SkuName Standard_GRS
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the storage account.
- `-SkuName` — Service SKU, which sets the supported features, capacity or redundancy.

**Purpose:** Start a storage account redundancy migration.

```powershell
Start-AzStorageAccountMigration -ResourceGroupName RG1 -AccountName st1 -TargetSku Standard_ZRS
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-AccountName` — Name of the storage account.
- `-TargetSku` — New storage redundancy SKU for the account migration.

**Purpose:** Change configuration settings of a storage account.

```powershell
Set-AzStorageAccount -ResourceGroupName RG1 -Name st1 -UpgradeToStorageV2
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the storage account.
- `-UpgradeToStorageV2` — Upgrade a legacy storage account to general-purpose v2.

**Purpose:** Change configuration settings of a storage account.

```powershell
Set-AzStorageAccount ... -SkuName Standard_ZRS
```

**Parameters:** `-SkuName` — Service SKU, which sets the supported features, capacity or redundancy.

**Original Command Fragments**

**Purpose:** Original parameter fragment for redundancy, access tiers and account upgrades.

```text
-AccessTier Cool
```

**Parameters:** `-AccessTier` — Default access tier for blob data (for example, Hot or Cool).

**Purpose:** Original parameter fragment for redundancy, access tiers and account upgrades.

```text
--access-tier Cool
```

**Parameters:** `--access-tier` — Default access tier for blob data (for example, Hot or Cool).

#### Firewall and Network Rules

**Azure CLI**

**Purpose:** Change storage account settings.

```bash
az storage account update -n st1 --default-action Deny --bypass AzureServices
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `--default-action` — Default Allow or Deny action when no storage network rule matches.
- `--bypass` — Trusted traffic or services excluded from storage firewall restrictions.

**Purpose:** Add an allowed IP address or virtual network to the storage firewall.

```bash
az storage account network-rule add -n st1 --ip-address 203.0.113.0/24
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `--ip-address` — IP address or IP range used by the rule or record.

**Purpose:** Change storage account settings.

```bash
az storage account update --default-action Deny --bypass AzureServices
```

**Parameters and arguments:**

- `--default-action` — Default Allow or Deny action when no storage network rule matches.
- `--bypass` — Trusted traffic or services excluded from storage firewall restrictions.

**Purpose:** Add an allowed IP address or virtual network to the storage firewall.

```bash
az storage account network-rule add --vnet-name vnet1 --subnet sub1
```

**Parameters and arguments:**

- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.

**PowerShell**

**Purpose:** Change the storage firewall rule set, default action or bypass settings.

```powershell
Update-AzStorageAccountNetworkRuleSet -ResourceGroupName RG1 -Name st1 -DefaultAction Deny -Bypass AzureServices
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the storage account.
- `-DefaultAction` — Default Allow or Deny action when no storage network rule matches.
- `-Bypass` — Trusted traffic or services excluded from storage firewall restrictions.

**Purpose:** Allow an IP range or subnet in a storage account firewall.

```powershell
Add-AzStorageAccountNetworkRule ... -IPAddressOrRange 203.0.113.0/24
```

**Parameters:** `-IPAddressOrRange` — IP address or IP range used by the rule or record.

**Purpose:** Change the storage firewall rule set, default action or bypass settings.

```powershell
Update-AzStorageAccountNetworkRuleSet -DefaultAction Deny -Bypass AzureServices
```

**Parameters and arguments:**

- `-DefaultAction` — Default Allow or Deny action when no storage network rule matches.
- `-Bypass` — Trusted traffic or services excluded from storage firewall restrictions.

**Purpose:** Allow an IP range or subnet in a storage account firewall.

```powershell
Add-AzStorageAccountNetworkRule -VirtualNetworkResourceId <id>
```

**Parameters:** `-VirtualNetworkResourceId` — Virtual network name, ID or object used by the operation.

**Original Command Fragments**

**Purpose:** Original parameter fragment for firewall and network rules.

```text
-VirtualNetworkResourceId <subnet id>
```

**Parameters:** `-VirtualNetworkResourceId` — Virtual network name, ID or object used by the operation.

**Purpose:** Original parameter fragment for firewall and network rules.

```text
--vnet-name vnet1 --subnet sub1
```

**Parameters and arguments:**

- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.

**Purpose:** Original parameter fragment for firewall and network rules.

```text
--ip-address 203.0.113.0/24
```

**Parameters:** `--ip-address` — IP address or IP range used by the rule or record.

**Purpose:** Original parameter fragment for firewall and network rules.

```text
-IPAddressOrRange ...
```

**Parameters:** `-IPAddressOrRange` — IP address or IP range used by the rule or record.

#### Failover

**Azure CLI**

**Purpose:** Start storage account failover to the secondary region.

```bash
az storage account failover -n st1 -g RG1
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `-g` — Name of the Azure resource group.

**PowerShell**

**Purpose:** Start geo-redundant storage failover.

```powershell
Invoke-AzStorageAccountFailover -ResourceGroupName RG1 -Name st1
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the storage account to fail over.

#### Endpoints and Keys

**Azure CLI**

**Purpose:** Show the primary endpoints of a storage account.

```bash
az storage account show -n st1 --query primaryEndpoints
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `--query` — JMESPath expression used to filter or format the returned JSON.
- `primaryEndpoints` — Select only the primary service endpoints from the response.

**Purpose:** List access keys for the storage account.

```bash
az storage account keys list -n st1
```

**Parameters:** `-n` — Name of the storage account.

**PowerShell**

**Purpose:** Read the primary endpoints from the storage account object.

```powershell
(Get-AzStorageAccount -ResourceGroupName RG1 -Name st1).PrimaryEndpoints
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the storage account.
- `.PrimaryEndpoints` — Read primary service endpoint properties.

**Purpose:** Retrieve access keys for a storage account.

```powershell
Get-AzStorageAccountKey
```

**Parameters:** None shown in the source.

**Purpose:** Read the primary Blob Storage endpoint from the storage account object.

```powershell
(Get-AzStorageAccount -ResourceGroupName RG1 -Name st1).PrimaryEndpoints.Blob
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the storage account.
- `.PrimaryEndpoints.Blob` — Read the primary blob service endpoint URL.

#### Object replication

**Azure CLI**

**Purpose:** Create a blob object replication policy between accounts.

```bash
az storage account or-policy create --account-name dst --source-account src --source-container c1 --destination-container c2
```

**Parameters and arguments:**

- `--account-name` — Name of the storage account.
- `--source-account` — Source storage account for blob replication.
- `--source-container` — Container containing blobs to replicate.
- `--destination-container` — Container that receives replicated blobs.

**PowerShell**

**Purpose:** Create a blob object replication policy.

```powershell
New-AzStorageObjectReplicationPolicy -ResourceGroupName RG1 -StorageAccountName dst -SourceAccount src -Rule <regla>
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-StorageAccountName` — Name of the storage account.
- `-SourceAccount` — Source storage account for blob replication.
- `-Rule` — Rule configuration object.

#### Storage Context and Authentication

**PowerShell**

**Purpose:** Create a storage context using the signed-in Microsoft Entra account.

```powershell
$ctx = New-AzStorageContext -StorageAccountName st1 -UseConnectedAccount
```

**Parameters and arguments:**

- `-StorageAccountName` — Name of the storage account.
- `-UseConnectedAccount` — Use the signed-in Microsoft Entra account for storage authentication.

**Original Command Fragments**

**Purpose:** Original parameter fragment for storage context and authentication.

```text
-StorageAccountKey <key>
```

**Parameters:** `-StorageAccountKey` — Access key for the storage account.

**Purpose:** Original parameter fragment for storage context and authentication.

```text
-SasToken <sas>
```

**Parameters:** `-SasToken` — Shared access signature used to authenticate storage requests.

**Purpose:** Original parameter fragment for storage context and authentication.

```text
--auth-mode login
```

**Parameters:** `--auth-mode` — Authentication method, such as Microsoft Entra sign-in or a storage key.

**Purpose:** Original parameter fragment for storage context and authentication.

```text
--account-key
```

**Parameters:** `--account-key` — Access key for the storage account.

**Purpose:** Original parameter fragment for storage context and authentication.

```text
--sas-token
```

**Parameters:** `--sas-token` — Shared access signature used to authenticate storage requests.

**Purpose:** Original parameter fragment for storage context and authentication.

```text
--connection-string
```

**Parameters:** `--connection-string` — Storage connection string containing endpoint and authentication details.

### 2.2. Storage Access, SAS and Permissions

#### Account Keys

**Azure CLI**

**Purpose:** Regenerate a storage account access key.

```bash
az storage account keys renew -n st1 -g RG1 --key primary
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `-g` — Name of the Azure resource group.
- `--key` — Select which storage account access key to renew.

**Purpose:** Change storage account settings.

```bash
az storage account update -n st1 --allow-shared-key-access false
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `--allow-shared-key-access` — Allow or block access using storage account keys, including SAS signed with those keys.

**Purpose:** Regenerate a storage account access key.

```bash
az storage account keys renew --key primary
```

**Parameters:** `--key` — Select which storage account access key to renew.

**PowerShell**

**Purpose:** Regenerate a storage account access key.

```powershell
New-AzStorageAccountKey -ResourceGroupName RG1 -Name st1 -KeyName key1
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the storage account whose key is regenerated.
- `-KeyName` — Select which storage account access key to renew.

**Purpose:** Change configuration settings of a storage account.

```powershell
Set-AzStorageAccount -ResourceGroupName RG1 -Name st1 -AllowSharedKeyAccess $false
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the storage account.
- `-AllowSharedKeyAccess` — Allow or block access using storage account keys, including SAS signed with those keys.

**Purpose:** Regenerate a storage account access key.

```powershell
New-AzStorageAccountKey -KeyName key1
```

**Parameters:** `-KeyName` — Select which storage account access key to renew.

#### SAS and Authentication

**Azure CLI**

**Purpose:** Generate a shared access signature for the storage account.

```bash
az storage account generate-sas --account-name st1 --services bf --resource-types sco --permissions rl --expiry 2026-12-31T00:00Z --https-only
```

**Parameters and arguments:**

- `--account-name` — Name of the storage account.
- `--services` — Storage services allowed by the SAS; b is Blob and f is Files.
- `--resource-types` — Resource types allowed by the account SAS: s (service), c (container), o (object).
- `--permissions` — Operations allowed by the SAS; r means read and l means list.
- `--expiry` — Date and time when the SAS becomes invalid.
- `--https-only` — Require HTTPS instead of plain HTTP.

**Purpose:** Generate a shared access signature for a blob container.

```bash
az storage container generate-sas -n c1 --permissions rl --expiry ... --account-name st1
```

**Parameters and arguments:**

- `-n` — Name of the blob container.
- `--permissions` — Operations allowed by the SAS; r means read and l means list.
- `--expiry` — Date and time when the SAS becomes invalid.
- `--account-name` — Name of the storage account.

**Purpose:** Generate a shared access signature for a blob.

```bash
az storage blob generate-sas
```

**Parameters:** None shown in the source.

**Purpose:** Generate a shared access signature for a blob container.

```bash
az storage container generate-sas -n c1 --permissions r --expiry ... --auth-mode login --as-user
```

**Parameters and arguments:**

- `-n` — Name of the blob container.
- `--permissions` — Operations allowed by the SAS; r means read and l means list.
- `--expiry` — Date and time when the SAS becomes invalid.
- `--auth-mode` — Authentication method, such as Microsoft Entra sign-in or a storage key.
- `--as-user` — Request a user delegation SAS using Microsoft Entra credentials.

**Purpose:** Generate a shared access signature for the storage account.

```bash
az storage account generate-sas --services b --resource-types sco --permissions rl --expiry ... --https-only
```

**Parameters and arguments:**

- `--services` — Storage services allowed by the SAS; b is Blob and f is Files.
- `--resource-types` — Resource types allowed by the account SAS: s (service), c (container), o (object).
- `--permissions` — Operations allowed by the SAS; r means read and l means list.
- `--expiry` — Date and time when the SAS becomes invalid.
- `--https-only` — Require HTTPS instead of plain HTTP.

**PowerShell**

**Purpose:** Generate an account SAS for Azure Storage.

```powershell
New-AzStorageAccountSASToken -Service Blob,File -ResourceType Service,Container,Object -Permission "rl" -ExpiryTime (Get-Date).AddDays(7) -Protocol HttpsOnly -Context $ctx
```

**Parameters and arguments:**

- `-Service` — Storage services to which the SAS grants access.
- `-ResourceType` — Storage resource types allowed by the SAS: Service, Container and Object.
- `-Permission` — Operations allowed by the SAS, such as read or list.
- `-ExpiryTime` — Date and time when the SAS becomes invalid.
- `-Protocol` — Transport or application protocol used by the rule or test.
- `-Context` — Storage context containing account and authentication information.

**Purpose:** Generate a SAS for a blob container.

```powershell
New-AzStorageContainerSASToken -Name c1 -Permission rl -ExpiryTime ... -Context $ctx
```

**Parameters and arguments:**

- `-Name` — Name of the blob container.
- `-Permission` — Operations allowed by the SAS, such as read or list.
- `-ExpiryTime` — Date and time when the SAS becomes invalid.
- `-Context` — Storage context containing account and authentication information.

**Purpose:** Generate a SAS for a blob.

```powershell
New-AzStorageBlobSASToken -Container c1 -Blob f.txt -Permission r ...
```

**Parameters and arguments:**

- `-Container` — Storage container name, or container instance object in a container group.
- `-Blob` — Name of the blob.
- `-Permission` — Operations allowed by the SAS, such as read or list.

**Purpose:** Generate a SAS for a blob container.

```powershell
New-AzStorageContainerSASToken ... -Context $ctx
```

**Parameters:** `-Context` — Storage context containing account and authentication information.

**Purpose:** Generate an account SAS for Azure Storage.

```powershell
New-AzStorageAccountSASToken -Service Blob -ResourceType Service,Container,Object -Permission rl -ExpiryTime ...
```

**Parameters and arguments:**

- `-Service` — Storage services to which the SAS grants access.
- `-ResourceType` — Storage resource types allowed by the SAS: Service, Container and Object.
- `-Permission` — Operations allowed by the SAS, such as read or list.
- `-ExpiryTime` — Date and time when the SAS becomes invalid.

**Purpose:** Generate a SAS for a blob container.

```powershell
New-AzStorageContainerSASToken
```

**Parameters:** None shown in the source.

**Purpose:** Create a storage authentication context for data operations.

```powershell
New-AzStorageContext -UseConnectedAccount
```

**Parameters:** `-UseConnectedAccount` — Use the signed-in Microsoft Entra account for storage authentication.

**Original Command Fragments**

**Purpose:** Original parameter fragment for sas and authentication.

```text
-Policy p1
```

**Parameters:** `-Policy` — Policy or policy file used by the operation.

**Purpose:** Original parameter fragment for sas and authentication.

```text
--policy-name p1
```

**Parameters:** `--policy-name` — Name of the backup policy or stored access policy.

#### Azure Files and AD DS

**Azure CLI**

**Purpose:** Change storage account settings.

```bash
az storage account update -n st1 --enable-files-aadkerb true --domain-name contoso.com --domain-guid <guid>
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `--enable-files-aadkerb` — Enable Microsoft Entra Kerberos authentication for Azure Files.
- `--domain-name` — DNS domain name.
- `--domain-guid` — GUID that identifies the Active Directory domain.

**PowerShell**

**Purpose:** Join the storage account to Active Directory for Azure Files authentication.

```powershell
Join-AzStorageAccount
```

**Parameters:** None shown in the source.

**Purpose:** Join the storage account to Active Directory for Azure Files authentication.

```powershell
Join-AzStorageAccount -ResourceGroupName RG1 -StorageAccountName st1 -DomainAccountType ComputerAccount
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-StorageAccountName` — Name of the storage account.
- `-DomainAccountType` — Type of Active Directory account used for the domain join.

**Other Tools**

**Purpose:** View or manage Windows file and folder permissions (NTFS ACLs).

```bat
icacls
```

**Parameters:** None shown in the source.

**Purpose:** Map an Azure file share to drive Z: on Windows.

```bat
net use Z: \\st1.file.core.windows.net\share1 /user:Azure\st1 <clave>
```

**Parameters and arguments:**

- `Z:` — Local drive letter assigned to the file share.
- `\\st1.file.core.windows.net\share1` — UNC path of the Azure file share.
- `/user:Azure\st1` — Account used to connect to the share.
- `<clave>` — Placeholder for the storage account key.

**Purpose:** Mount an Azure file share on Linux using CIFS/SMB.

```bash
mount -t cifs //st1.file.core.windows.net/share1 /mnt/share1 -o username=st1,password=<clave>,serverino
```

**Parameters and arguments:**

- `-t` — File system type (CIFS/SMB).
- `-o` — Mount options, including the username, password and SMB inode setting.
- `//st1.file.core.windows.net/share1` — SMB share to mount.
- `/mnt/share1` — Local directory used as the mount point.
- `username=st1` — Storage account name.
- `password=<clave>` — Storage account key placeholder.
- `serverino` — Use server-provided inode numbers.

**Purpose:** List or manage Windows network connections.

```bat
net use
```

**Parameters:** None shown in the source.

#### Stored access policy

**Azure CLI**

**Purpose:** Create a stored access policy for a blob container.

```bash
az storage container policy create -c c1 -n p1 --permissions rl --expiry ...
```

**Parameters and arguments:**

- `-c` — Name of the blob container.
- `-n` — Name of the stored access policy.
- `--permissions` — Allowed SAS operations or access level for the storage container.
- `--expiry` — Date and time when the SAS becomes invalid.

**PowerShell**

**Purpose:** Create a stored access policy for a container.

```powershell
New-AzStorageContainerStoredAccessPolicy -Container c1 -Policy p1 -Permission rl -ExpiryTime ...
```

**Parameters and arguments:**

- `-Container` — Storage container name, or container instance object in a container group.
- `-Policy` — Name of the stored access policy.
- `-Permission` — Operations allowed by the stored access policy.
- `-ExpiryTime` — Date and time when the SAS becomes invalid.

**Purpose:** Update a stored access policy for a blob container.

```powershell
Set-AzStorageContainerStoredAccessPolicy
```

**Parameters:** None shown in the source.

**Purpose:** Create a stored access policy for a container.

```powershell
New-AzStorageContainerStoredAccessPolicy
```

**Parameters:** None shown in the source.

**Original Command Fragments**

**Purpose:** Original shorthand for the removal command; the cmdlet name is incomplete.

```text
Remove-...
```

**Parameters:** None shown in the source.

**Purpose:** Original shorthand for updating the stored access policy.

```text
update
```

**Parameters:** None shown in the source.

**Purpose:** Original shorthand for deleting the stored access policy.

```text
delete
```

**Parameters:** None shown in the source.

#### Data Roles and Anonymous Access

**Azure CLI**

**Purpose:** Assign an Azure RBAC role to a principal at a scope.

```bash
az role assignment create --assignee ana@contoso.com --role "Storage Blob Data Reader" --scope <id>
```

**Parameters and arguments:**

- `--assignee` — User, group or service principal that receives the role.
- `--role` — Name or ID of the RBAC role to assign or retrieve.
- `--scope` — Resource or hierarchy level where the role, policy or alert applies.

**Purpose:** Change storage account settings.

```bash
az storage account update --allow-blob-public-access true
```

**Parameters:** `--allow-blob-public-access` — Allow or block anonymous public access at storage account level.

**Purpose:** Set the public access level on a blob container.

```bash
az storage container set-permission -n c1 --public-access blob
```

**Parameters and arguments:**

- `-n` — Name of the blob container.
- `--public-access` — Anonymous public access level for the blob container.

**PowerShell**

**Purpose:** Assign an Azure RBAC role to a principal.

```powershell
New-AzRoleAssignment -SignInName ana@contoso.com -RoleDefinitionName "Storage Blob Data Reader" -Scope <id cuenta o contenedor>
```

**Parameters and arguments:**

- `-SignInName` — Sign-in name of the user whose role assignment is managed.
- `-RoleDefinitionName` — Name or ID of the RBAC role to assign or retrieve.
- `-Scope` — Resource or hierarchy level where the role, policy or alert applies.

**Purpose:** Change configuration settings of a storage account.

```powershell
Set-AzStorageAccount ... -AllowBlobPublicAccess $true
```

**Parameters:** `-AllowBlobPublicAccess` — Allow or block anonymous public access at storage account level.

**Purpose:** Change the anonymous access level of a blob container.

```powershell
Set-AzStorageContainerAcl -Name c1 -Permission Blob
```

**Parameters and arguments:**

- `-Name` — Name of the storage container.
- `-Permission` — Public access level of the blob container.

### 2.3. Blob Storage, Azure Files and File Sync

#### AzCopy

**Other Tools**

**Purpose:** Authenticate AzCopy to Azure Storage with Microsoft Entra ID.

```bash
azcopy login
```

**Parameters:** None shown in the source.

**Purpose:** Copy files or blobs between supported source and destination locations.

```bash
azcopy copy "C:\datos" "https://st1.blob.core.windows.net/cont?<SAS>" --recursive
```

**Parameters and arguments:**

- `--recursive` — Include files and folders inside subdirectories.
- `Source and destination` — Local folder and destination blob container URL with its SAS.

**Purpose:** Copy files or blobs between supported source and destination locations.

```bash
azcopy copy "https://src.blob.core.windows.net/c1?<SAS>" "https://dst.blob.core.windows.net/c2?<SAS>" --recursive
```

**Parameters and arguments:**

- `--recursive` — Include files and folders inside subdirectories.
- `Source and destination` — Blob container URLs and SAS tokens for the source and destination.

**Purpose:** Synchronize files or blobs between a source and a destination.

```bash
azcopy sync "C:\datos" "https://st1.blob.core.windows.net/cont?<SAS>" --recursive --delete-destination=true
```

**Parameters and arguments:**

- `--recursive` — Include files and folders inside subdirectories.
- `--delete-destination` — Control whether files missing from the source are deleted at the destination.
- `Source and destination` — Local folder and blob container URL to synchronize.

**Purpose:** Copy files or blobs between supported source and destination locations.

```bash
azcopy copy ... --block-blob-tier Cool --include-pattern "*.pdf" --put-md5 --cap-mbps 100
```

**Parameters and arguments:**

- `--block-blob-tier` — Access tier to apply to the block blob.
- `--include-pattern` — File name pattern used to select items for transfer.
- `--put-md5` — Calculate and store the MD5 hash of uploaded data.
- `--cap-mbps` — Maximum transfer bandwidth in megabits per second.
- `...` — Source and destination arguments omitted in the original example.

**Purpose:** Create a storage container or file share at the specified URL.

```bash
azcopy make "https://st1.blob.core.windows.net/nuevo?<SAS>"
```

**Parameters:** `Storage URL` — URL of the new container, with the SAS for authentication.

**Purpose:** List items at a storage location.

```bash
azcopy list ...
```

**Parameters:** `...` — Storage location omitted in the original example.

**Purpose:** Delete items from a storage location.

```bash
azcopy remove ...
```

**Parameters:** `...` — Storage location to delete from is omitted in the original example.

**Purpose:** List AzCopy transfer jobs.

```bash
azcopy jobs list
```

**Parameters:** None shown in the source.

**Purpose:** Resume an existing AzCopy job.

```bash
azcopy jobs resume <jobId>
```

**Parameters:** `<jobId>` — ID of the existing transfer job to resume.

**Purpose:** Synchronize files or blobs between a source and a destination.

```bash
azcopy sync
```

**Parameters:** None shown in the source.

**Purpose:** Copy files or blobs between supported source and destination locations.

```bash
azcopy copy
```

**Parameters:** None shown in the source.

**Purpose:** Copy files or blobs between supported source and destination locations.

```bash
azcopy copy "C:\d" "https://st1.blob.core.windows.net/c1?<SAS>" --recursive
```

**Parameters and arguments:**

- `--recursive` — Include files and folders inside subdirectories.
- `Source and destination` — Local folder and destination storage URL with its SAS.

**Purpose:** Synchronize files or blobs between a source and a destination.

```bash
azcopy sync ... --delete-destination=true
```

**Parameters and arguments:**

- `--delete-destination` — Control whether files missing from the source are deleted at the destination.
- `...` — Source and destination omitted in the original example.

**Purpose:** Resume an existing AzCopy job.

```bash
azcopy jobs resume <id>
```

**Parameters:** `<id>` — ID of the existing AzCopy job.

#### Containers and Blobs

**Azure CLI**

**Purpose:** Create a blob container.

```bash
az storage container create -n c1 --account-name st1 --auth-mode login
```

**Parameters and arguments:**

- `-n` — Name of the blob container.
- `--account-name` — Name of the storage account.
- `--auth-mode` — Authentication method, such as Microsoft Entra sign-in or a storage key.

**Purpose:** Upload a local file as a blob.

```bash
az storage blob upload -f a.pdf -c c1 -n a.pdf --tier Cool --account-name st1 --auth-mode login
```

**Parameters and arguments:**

- `-f` — Path to the local file to upload.
- `-c` — Name of the blob container.
- `-n` — Name of the blob.
- `--tier` — Blob access tier, such as Hot, Cool or Archive.
- `--account-name` — Name of the storage account.
- `--auth-mode` — Authentication method, such as Microsoft Entra sign-in or a storage key.

**Purpose:** List blobs in a storage container.

```bash
az storage blob list -c c1
```

**Parameters:** `-c` — Name of the blob container.

**Purpose:** Create a blob container.

```bash
az storage container create -n c1 --account-name st1 --auth-mode login [--public-access blob]
```

**Parameters and arguments:**

- `-n` — Name of the blob container.
- `--account-name` — Name of the storage account.
- `--auth-mode` — Authentication method, such as Microsoft Entra sign-in or a storage key.
- `--public-access` — Anonymous public access level for the blob container.

**Purpose:** Upload a local file as a blob.

```bash
az storage blob upload -f a.pdf -c c1 -n a.pdf --tier Cool
```

**Parameters and arguments:**

- `-f` — Path to the local file to upload.
- `-c` — Name of the blob container.
- `-n` — Name of the blob.
- `--tier` — Blob access tier, such as Hot, Cool or Archive.

**Purpose:** List blobs in a storage container.

```bash
az storage blob list
```

**Parameters:** None shown in the source.

**Purpose:** Download a blob to a local destination.

```bash
az storage blob download
```

**Parameters:** None shown in the source.

**Purpose:** Start copying a blob to a destination blob.

```bash
az storage blob copy start
```

**Parameters:** None shown in the source.

**Purpose:** Upload a local file as a blob.

```bash
az storage blob upload --auth-mode login
```

**Parameters:** `--auth-mode` — Authentication method, such as Microsoft Entra sign-in or a storage key.

**PowerShell**

**Purpose:** Create a blob container.

```powershell
New-AzStorageContainer -Name c1 -Context $ctx
```

**Parameters and arguments:**

- `-Name` — Name of the blob container.
- `-Context` — Storage context containing account and authentication information.

**Purpose:** Upload a local file as a blob.

```powershell
Set-AzStorageBlobContent -File .\a.pdf -Container c1 -Blob a.pdf -StandardBlobTier Cool -Context $ctx
```

**Parameters and arguments:**

- `-File` — Local file to read, upload or process.
- `-Container` — Storage container name, or container instance object in a container group.
- `-Blob` — Name of the blob.
- `-StandardBlobTier` — Access tier to apply to the block blob.
- `-Context` — Storage context containing account and authentication information.

**Purpose:** Get blobs in a storage container.

```powershell
Get-AzStorageBlob -Container c1 -Context $ctx
```

**Parameters and arguments:**

- `-Container` — Storage container name, or container instance object in a container group.
- `-Context` — Storage context containing account and authentication information.

**Purpose:** Create a blob container.

```powershell
New-AzStorageContainer -Name c1 -Context $ctx -Permission Blob
```

**Parameters and arguments:**

- `-Name` — Name of the blob container.
- `-Context` — Storage context containing account and authentication information.
- `-Permission` — Allowed SAS operations or access level for the storage container.

**Purpose:** Upload a local file as a blob.

```powershell
Set-AzStorageBlobContent -File a.pdf -Container c1 -StandardBlobTier Cool -Context $ctx
```

**Parameters and arguments:**

- `-File` — Local file to read, upload or process.
- `-Container` — Storage container name, or container instance object in a container group.
- `-StandardBlobTier` — Access tier to apply to the block blob.
- `-Context` — Storage context containing account and authentication information.

**Purpose:** Get blobs in a storage container.

```powershell
Get-AzStorageBlob
```

**Parameters:** None shown in the source.

**Purpose:** Download a blob to the local file system.

```powershell
Get-AzStorageBlobContent
```

**Parameters:** None shown in the source.

**Purpose:** Start copying a blob to another blob.

```powershell
Start-AzStorageBlobCopy
```

**Parameters:** None shown in the source.

**Purpose:** Upload a local file as a blob.

```powershell
Set-AzStorageBlobContent
```

**Parameters:** None shown in the source.

#### Change Access Tier and Rehydrate

**Azure CLI**

**Purpose:** Change a blob's access tier.

```bash
az storage blob set-tier -c c1 -n a.pdf --tier Archive
```

**Parameters and arguments:**

- `-c` — Name of the blob container.
- `-n` — Name of the blob.
- `--tier` — Blob access tier, such as Hot, Cool or Archive.

**Purpose:** Change a blob's access tier.

```bash
az storage blob set-tier --tier Archive
```

**Parameters:** `--tier` — Blob access tier, such as Hot, Cool or Archive.

**PowerShell**

**Purpose:** Read a blob and move it to the Archive access tier.

```powershell
$b = Get-AzStorageBlob -Container c1 -Blob a.pdf -Context $ctx; $b.BlobClient.SetAccessTier("Archive")
```

**Parameters and arguments:**

- `-Container` — Storage container name, or container instance object in a container group.
- `-Blob` — Name of the blob.
- `-Context` — Storage context containing account and authentication information.
- `$b` — Variable holding the blob returned by the first command.
- `"Archive"` — New blob access tier.

**Purpose:** Illustrate rehydrating an archived blob to the Hot tier with high priority.

```powershell
SetAccessTier("Hot", $null, "High")
```

**Parameters and arguments:**

- `"Hot"` — New online access tier.
- `$null` — No optional request condition is supplied in the example.
- `"High"` — Rehydration priority.

**Original Command Fragments**

**Purpose:** Original parameter fragment for change access tier and rehydrate.

```text
--tier Hot --rehydrate-priority High
```

**Parameters and arguments:**

- `--tier` — Service pricing tier or blob access tier.
- `--rehydrate-priority` — Priority of restoring an archived blob to an online tier.

#### Protection and Restore

**Azure CLI**

**Purpose:** Update blob service settings, such as versioning or soft delete.

```bash
az storage account blob-service-properties update --account-name st1 --enable-delete-retention true --delete-retention-days 14 --enable-container-delete-retention true --container-delete-retention-days 14 --enable-versioning true
```

**Parameters and arguments:**

- `--account-name` — Name of the storage account.
- `--enable-delete-retention` — Enable or disable soft delete for the storage service.
- `--delete-retention-days` — Number of days that deleted data is kept before permanent removal.
- `--enable-container-delete-retention` — Enable or disable container soft delete.
- `--container-delete-retention-days` — Number of days to retain a deleted blob container.
- `--enable-versioning` — Enable or disable blob versioning.

**Purpose:** Recover a soft-deleted blob.

```bash
az storage blob undelete -c c1 -n a.pdf
```

**Parameters and arguments:**

- `-c` — Name of the blob container.
- `-n` — Name of the blob.

**Purpose:** Create a read-only point-in-time snapshot of a blob.

```bash
az storage blob snapshot -c c1 -n a.pdf
```

**Parameters and arguments:**

- `-c` — Name of the blob container.
- `-n` — Name of the blob.

**Purpose:** Restore a soft-deleted blob container.

```bash
az storage container restore -n c1 --deleted-version <v>
```

**Parameters and arguments:**

- `-n` — Name of the blob container.
- `--deleted-version` — Version identifier of the deleted container to restore.

**Purpose:** Recover a soft-deleted blob.

```bash
az storage blob undelete
```

**Parameters:** None shown in the source.

**Purpose:** Update blob service settings, such as versioning or soft delete.

```bash
az storage account blob-service-properties update --enable-delete-retention true --delete-retention-days 14 --enable-versioning true --enable-container-delete-retention true
```

**Parameters and arguments:**

- `--enable-delete-retention` — Enable or disable soft delete for the storage service.
- `--delete-retention-days` — Number of days that deleted data is kept before permanent removal.
- `--enable-versioning` — Enable or disable blob versioning.
- `--enable-container-delete-retention` — Enable or disable container soft delete.

**PowerShell**

**Purpose:** Enable soft delete for blobs.

```powershell
Enable-AzStorageBlobDeleteRetentionPolicy -ResourceGroupName RG1 -StorageAccountName st1 -RetentionDays 14
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-StorageAccountName` — Name of the storage account.
- `-RetentionDays` — Number of days that deleted data is kept before permanent removal.

**Purpose:** Enable soft delete for blob containers.

```powershell
Enable-AzStorageContainerDeleteRetentionPolicy ... -RetentionDays 14
```

**Parameters:** `-RetentionDays` — Number of days that deleted data is kept before permanent removal.

**Purpose:** Update the blob service properties, such as versioning.

```powershell
Update-AzStorageBlobServiceProperty ... -IsVersioningEnabled $true
```

**Parameters:** `-IsVersioningEnabled` — Enable or disable blob versioning.

**Purpose:** Get blobs in a storage container.

```powershell
Get-AzStorageBlob -Container c1 -IncludeDeleted -Context $ctx
```

**Parameters and arguments:**

- `-Container` — Storage container name, or container instance object in a container group.
- `-IncludeDeleted` — Include soft-deleted blobs in the results.
- `-Context` — Storage context containing account and authentication information.

**Purpose:** Recover a soft-deleted blob using the blob client object.

```powershell
$b.BlobBaseClient.Undelete()
```

**Parameters:** `$b` — Blob object whose client performs the undelete operation.

**Purpose:** Create a blob snapshot using the blob client object.

```powershell
$b.BlobClient.CreateSnapshot()
```

**Parameters:** `$b` — Blob object whose client creates the snapshot.

**Purpose:** Enable soft delete for blobs.

```powershell
Enable-AzStorageBlobDeleteRetentionPolicy -RetentionDays 14
```

**Parameters:** `-RetentionDays` — Number of days that deleted data is kept before permanent removal.

**Purpose:** Enable soft delete for blob containers.

```powershell
Enable-AzStorageContainerDeleteRetentionPolicy
```

**Parameters:** None shown in the source.

**Purpose:** Update the blob service properties, such as versioning.

```powershell
Update-AzStorageBlobServiceProperty -IsVersioningEnabled $true
```

**Parameters:** `-IsVersioningEnabled` — Enable or disable blob versioning.

#### Lifecycle management

**Azure CLI**

**Purpose:** Create a lifecycle management policy for blob data.

```bash
az storage account management-policy create --account-name st1 -g RG1 --policy @policy.json
```

**Parameters and arguments:**

- `--account-name` — Name of the storage account.
- `-g` — Name of the Azure resource group.
- `--policy` — JSON file containing the blob lifecycle management policy.

**Purpose:** Create a lifecycle management policy for blob data.

```bash
az storage account management-policy create --policy @policy.json
```

**Parameters:** `--policy` — JSON file containing the blob lifecycle management policy.

**PowerShell**

**Purpose:** Apply a blob lifecycle policy built from a management policy rule.

```powershell
Set-AzStorageAccountManagementPolicy -ResourceGroupName RG1 -StorageAccountName st1 -Policy (New-AzStorageAccountManagementPolicyRule ...)
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-StorageAccountName` — Name of the storage account.
- `-Policy` — Lifecycle policy rule object applied to the storage account.

**Purpose:** Apply a lifecycle management policy to a storage account.

```powershell
Set-AzStorageAccountManagementPolicy
```

**Parameters:** None shown in the source.

**Original Command Fragments**

**Purpose:** Original parameter fragment for lifecycle management.

```text
-Policy
```

**Parameters:** `-Policy` — Policy or policy file used by the operation.

#### Azure Files

**Azure CLI**

**Purpose:** Create an Azure file share through the management plane.

```bash
az storage share-rm create --storage-account st1 -g RG1 -n share1 --quota 1024 --enabled-protocols SMB
```

**Parameters and arguments:**

- `--storage-account` — Storage account name or ID used by the command.
- `-g` — Name of the Azure resource group.
- `-n` — Name of the file share.
- `--quota` — Maximum size of the file share in GiB.
- `--enabled-protocols` — Protocol(s) enabled for the Azure file share.

**Purpose:** Create a point-in-time snapshot of an Azure file share.

```bash
az storage share-rm snapshot
```

**Parameters:** None shown in the source.

**Purpose:** Update file service settings, such as share soft delete.

```bash
az storage account file-service-properties update --account-name st1 --enable-delete-retention true --delete-retention-days 14
```

**Parameters and arguments:**

- `--account-name` — Name of the storage account.
- `--enable-delete-retention` — Enable or disable soft delete for the storage service.
- `--delete-retention-days` — Number of days that deleted data is kept before permanent removal.

**Purpose:** Create an Azure file share through the management plane.

```bash
az storage share-rm create --storage-account st1 -n share1 --quota 1024 --enabled-protocols SMB
```

**Parameters and arguments:**

- `--storage-account` — Storage account name or ID used by the command.
- `-n` — Name of the file share.
- `--quota` — Maximum size of the file share in GiB.
- `--enabled-protocols` — Protocol(s) enabled for the Azure file share.

**Purpose:** Upload a file to an Azure file share.

```bash
az storage file upload -s share1 --source f.txt
```

**Parameters and arguments:**

- `-s` — Name of the Azure file share.
- `--source` — Path to the local file to upload.

**Purpose:** Update file service settings, such as share soft delete.

```bash
az storage account file-service-properties update --enable-delete-retention true --delete-retention-days 14
```

**Parameters and arguments:**

- `--enable-delete-retention` — Enable or disable soft delete for the storage service.
- `--delete-retention-days` — Number of days that deleted data is kept before permanent removal.

**PowerShell**

**Purpose:** Create an Azure file share or a share snapshot through the management plane.

```powershell
New-AzRmStorageShare -ResourceGroupName RG1 -StorageAccountName st1 -Name share1 -QuotaGiB 1024 -EnabledProtocol SMB
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-StorageAccountName` — Name of the storage account.
- `-Name` — Name of the Azure file share.
- `-QuotaGiB` — Maximum size of the file share in GiB.
- `-EnabledProtocol` — Protocol(s) enabled for the Azure file share.

**Purpose:** Create a file share snapshot using the displayed abbreviated example.

```powershell
New-AzRmStorageShare ... -Snapshot
```

**Parameters:** `-Snapshot` — Create a snapshot of the file share.

**Purpose:** Update the file service properties, such as share soft delete.

```powershell
Update-AzStorageFileServiceProperty ... -EnableShareDeleteRetentionPolicy $true -ShareRetentionDays 14
```

**Parameters and arguments:**

- `-EnableShareDeleteRetentionPolicy` — Enable soft delete for Azure file shares.
- `-ShareRetentionDays` — Number of days to retain a deleted file share.

**Purpose:** Create an Azure file share or a share snapshot through the management plane.

```powershell
New-AzRmStorageShare -ResourceGroupName RG1 -StorageAccountName st1 -Name share1 -QuotaGiB 1024
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-StorageAccountName` — Name of the storage account.
- `-Name` — Name of the Azure file share.
- `-QuotaGiB` — Maximum size of the file share in GiB.

**Purpose:** Upload a local file into an Azure file share.

```powershell
Set-AzStorageFileContent
```

**Parameters:** None shown in the source.

**Purpose:** Create a file share snapshot; the source does not show the share details.

```powershell
New-AzRmStorageShare -Snapshot
```

**Parameters:** `-Snapshot` — Create a snapshot of the file share.

**Purpose:** Update the file service properties, such as share soft delete.

```powershell
Update-AzStorageFileServiceProperty -EnableShareDeleteRetentionPolicy $true -ShareRetentionDays 14
```

**Parameters and arguments:**

- `-EnableShareDeleteRetentionPolicy` — Enable soft delete for Azure file shares.
- `-ShareRetentionDays` — Number of days to retain a deleted file share.

#### Azure File Sync

**Azure CLI**

**Purpose:** Original command group for managing Azure File Sync.

```bash
az storagesync
```

**Parameters:** None shown in the source.

**Purpose:** Create an Azure Storage Sync Service.

```bash
az storagesync create
```

**Parameters:** None shown in the source.

**Purpose:** Create a sync group for Azure File Sync.

```bash
az storagesync sync-group create
```

**Parameters:** None shown in the source.

**Purpose:** Create a cloud endpoint that connects a sync group to an Azure file share.

```bash
az storagesync sync-group cloud-endpoint create
```

**Parameters:** None shown in the source.

**Purpose:** Create a server endpoint for a synchronized local folder.

```bash
az storagesync sync-group server-endpoint create --cloud-tiering on --volume-free-space-percent 20 --tier-files-older-than-days 30
```

**Parameters and arguments:**

- `--cloud-tiering` — Enable or disable cloud tiering for Azure File Sync.
- `--volume-free-space-percent` — Percentage of local disk space to keep free with cloud tiering.
- `--tier-files-older-than-days` — Tier files that have not been accessed for this number of days.

**PowerShell**

**Purpose:** Create a Storage Sync Service.

```powershell
New-AzStorageSyncService
```

**Parameters:** None shown in the source.

**Purpose:** Register a Windows Server with Azure File Sync.

```powershell
Register-AzStorageSyncServer
```

**Parameters:** None shown in the source.

**Purpose:** Create an Azure File Sync group.

```powershell
New-AzStorageSyncGroup
```

**Parameters:** None shown in the source.

**Purpose:** Connect an Azure file share to an Azure File Sync group.

```powershell
New-AzStorageSyncCloudEndpoint
```

**Parameters:** None shown in the source.

**Purpose:** Connect a local folder on a registered server to a sync group.

```powershell
New-AzStorageSyncServerEndpoint -ServerLocalPath D:\datos -CloudTiering -VolumeFreeSpacePercent 20 -TierFilesOlderThanDays 30
```

**Parameters and arguments:**

- `-ServerLocalPath` — Local Windows Server folder synchronized by Azure File Sync.
- `-CloudTiering` — Enable or disable cloud tiering for Azure File Sync.
- `-VolumeFreeSpacePercent` — Percentage of local disk space to keep free with cloud tiering.
- `-TierFilesOlderThanDays` — Tier files that have not been accessed for this number of days.

**Purpose:** Trigger change detection on an Azure File Sync cloud endpoint.

```powershell
Invoke-AzStorageSyncChangeDetection
```

**Parameters:** None shown in the source.

## 3. Compute Resources

### 3.1. ARM, Bicep and Deployments

#### Deployments and Parameters

**Azure CLI**

**Purpose:** Deploy an ARM or Bicep template to an Azure resource group.

```bash
az deployment group create -g RG1 --template-file main.bicep --parameters main.bicepparam
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--template-file` — Path to the ARM JSON or Bicep template.
- `--parameters` — ARM or Bicep deployment parameter values or file.

**Purpose:** Deploy an ARM or Bicep template at subscription scope.

```bash
az deployment sub create -l westeurope --template-file main.bicep
```

**Parameters and arguments:**

- `-l` — Azure region of the resource or operation.
- `--template-file` — Path to the ARM JSON or Bicep template.

**Purpose:** Deploy an ARM or Bicep template at management group scope.

```bash
az deployment mg create -m mg-prod -l westeurope --template-file main.bicep
```

**Parameters and arguments:**

- `-m` — ID of the target management group.
- `-l` — Azure region of the resource or operation.
- `--template-file` — Path to the ARM JSON or Bicep template.

**Purpose:** Deploy an ARM or Bicep template at tenant scope.

```bash
az deployment tenant create -l westeurope ...
```

**Parameters:** `-l` — Azure region of the resource or operation.

**Purpose:** Deploy an ARM or Bicep template to an Azure resource group.

```bash
az deployment group create -g RG1 --template-file main.bicep --parameters main.bicepparam --mode Incremental
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--template-file` — Path to the ARM JSON or Bicep template.
- `--parameters` — ARM or Bicep deployment parameter values or file.
- `--mode` — Template deployment mode, such as Incremental or Complete; Complete may delete unlisted resources.

**Purpose:** Deploy an ARM or Bicep template to an Azure resource group.

```bash
az deployment group create --template-spec <id>
```

**Parameters:** `--template-spec` — Resource ID of the template spec version to deploy.

**Purpose:** Deploy an ARM or Bicep template at subscription scope.

```bash
az deployment sub create
```

**Parameters:** None shown in the source.

**Purpose:** Deploy an ARM or Bicep template at management group scope.

```bash
az deployment mg create -m mg1 -l westeurope ...
```

**Parameters and arguments:**

- `-m` — ID of the target management group.
- `-l` — Azure region of the resource or operation.

**Purpose:** Deploy an ARM or Bicep template to an Azure resource group.

```bash
az deployment group create
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** Deploy a template at subscription scope.

```powershell
New-AzDeployment
```

**Parameters:** None shown in the source.

**Purpose:** Deploy a template at management group scope.

```powershell
New-AzManagementGroupDeployment -ManagementGroupId mg-prod -Location westeurope ...
```

**Parameters and arguments:**

- `-ManagementGroupId` — ID of the management group.
- `-Location` — Azure region where the resource is managed or created.

**Purpose:** Deploy an ARM or Bicep template at tenant scope.

```powershell
New-AzTenantDeployment ...
```

**Parameters:** None shown in the source.

**Purpose:** Deploy an ARM or Bicep template at subscription scope.

```powershell
New-AzSubscriptionDeployment
```

**Parameters:** None shown in the source.

**Purpose:** Deploy a template at management group scope.

```powershell
New-AzManagementGroupDeployment
```

**Parameters:** None shown in the source.

**Purpose:** Deploy a template to a resource group, or preview changes with What-if.

```powershell
New-AzResourceGroupDeployment
```

**Parameters:** None shown in the source.

**Original Command Fragments**

**Purpose:** Original parameter fragment for deployments and parameters.

```text
--parameters @main.parameters.json
```

**Parameters:** `--parameters` — ARM or Bicep deployment parameter values or file.

**Purpose:** Original parameter fragment for deployments and parameters.

```text
--parameters prefijo=contoso
```

**Parameters:** `--parameters` — ARM or Bicep deployment parameter values or file.

**Purpose:** Original parameter fragment for deployments and parameters.

```text
-prefijo contoso
```

**Parameters:** `-prefijo` — User-defined template parameter for the resource name prefix.

**Purpose:** Original parameter fragment for deployments and parameters.

```text
-TemplateUri https://.../azuredeploy.json -TemplateParameterObject @{ prefijo = "contoso" }
```

**Parameters and arguments:**

- `-TemplateUri` — URI of the remote deployment template.
- `-TemplateParameterObject` — PowerShell object containing deployment parameter values.

**Purpose:** Original parameter fragment for deployments and parameters.

```text
--template-uri https://.../azuredeploy.json --parameters prefijo=contoso
```

**Parameters and arguments:**

- `--template-uri` — URI of the remote deployment template.
- `--parameters` — ARM or Bicep deployment parameter values or file.

#### Bicep

**Azure CLI**

**Purpose:** Install the Bicep CLI for use with Azure CLI.

```bash
az bicep install
```

**Parameters:** None shown in the source.

**Purpose:** Update the Bicep CLI.

```bash
az bicep upgrade
```

**Parameters:** None shown in the source.

**Purpose:** Show the installed Bicep CLI version.

```bash
az bicep version
```

**Parameters:** None shown in the source.

**Purpose:** Compile a Bicep file into an ARM JSON template.

```bash
az bicep build --file main.bicep
```

**Parameters:** `--file` — Path to the Bicep source file.

**Purpose:** Convert an ARM JSON template into Bicep.

```bash
az bicep decompile --file template.json
```

**Parameters:** `--file` — Path to the ARM JSON template.

**Purpose:** Compile a Bicep file into an ARM JSON template.

```bash
az bicep build
```

**Parameters:** None shown in the source.

**Purpose:** Original shorthand for compiling Bicep, converting an ARM template or upgrading Bicep.

```bash
az bicep build / decompile / upgrade
```

**Parameters:** None shown in the source.

**Purpose:** Convert an ARM JSON template into Bicep.

```bash
az bicep decompile
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** Deploy a template to a resource group, or preview changes with What-if.

```powershell
New-AzResourceGroupDeployment -ResourceGroupName RG1 -TemplateFile main.bicep -TemplateParameterFile main.parameters.json
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-TemplateFile` — Path to the ARM JSON or Bicep template.
- `-TemplateParameterFile` — Path to the deployment parameters file.

**Purpose:** Deploy an ARM or Bicep template at subscription scope.

```powershell
New-AzSubscriptionDeployment -Location westeurope -TemplateFile main.bicep
```

**Parameters and arguments:**

- `-Location` — Azure region where the resource is managed or created.
- `-TemplateFile` — Path to the ARM JSON or Bicep template.

**Purpose:** Deploy a template to a resource group, or preview changes with What-if.

```powershell
New-AzResourceGroupDeployment -ResourceGroupName RG1 -TemplateFile main.bicep -TemplateParameterFile main.parameters.json -Mode Incremental
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-TemplateFile` — Path to the ARM JSON or Bicep template.
- `-TemplateParameterFile` — Path to the deployment parameters file.
- `-Mode` — Template deployment mode, such as Incremental or Complete; Complete may delete unlisted resources.

**Purpose:** Deploy a template with the original optional Complete and What-if examples.

```powershell
New-AzResourceGroupDeployment -ResourceGroupName RG1 -TemplateFile main.bicep -TemplateParameterFile main.parameters.json [-Mode Complete] [-WhatIf]
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-TemplateFile` — Path to the ARM JSON or Bicep template.
- `-TemplateParameterFile` — Path to the deployment parameters file.
- `-Mode` — Template deployment mode, such as Incremental or Complete; Complete may delete unlisted resources.
- `-WhatIf` — Preview deployment changes without applying them.

**Other Tools**

**Purpose:** Compile Bicep into an ARM JSON template.

```bash
bicep build
```

**Parameters:** None shown in the source.

**Purpose:** Convert ARM JSON to Bicep.

```bash
bicep decompile
```

**Parameters:** None shown in the source.

**Purpose:** Compile Bicep into an ARM JSON template.

```bash
bicep build main.bicep
```

**Parameters:** `main.bicep` — Source Bicep file to compile.

**Purpose:** Convert ARM JSON to Bicep.

```bash
bicep decompile template.json
```

**Parameters:** `template.json` — ARM JSON template to decompile.

#### Validate and What-if

**Azure CLI**

**Purpose:** Preview the expected changes of a resource group deployment.

```bash
az deployment group what-if ...
```

**Parameters:** None shown in the source.

**Purpose:** Validate a resource group template deployment.

```bash
az deployment group validate ...
```

**Parameters:** None shown in the source.

**Purpose:** Deploy an ARM or Bicep template to an Azure resource group.

```bash
az deployment group create -g RG1 --template-file main.bicep --parameters main.bicepparam [--mode Complete] [--what-if]
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--template-file` — Path to the ARM JSON or Bicep template.
- `--parameters` — ARM or Bicep deployment parameter values or file.
- `--mode` — Template deployment mode, such as Incremental or Complete; Complete may delete unlisted resources.
- `--what-if` — Preview deployment changes without applying them.

**Purpose:** Validate a resource group template deployment.

```bash
az deployment group validate
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** Preview the changes of a resource group deployment.

```powershell
New-AzResourceGroupDeployment -WhatIf
```

**Parameters:** `-WhatIf` — Preview deployment changes without applying them.

**Purpose:** Validate a resource group template before deployment.

```powershell
Test-AzResourceGroupDeployment
```

**Parameters:** None shown in the source.

**Purpose:** Preview the changes of a resource group deployment.

```powershell
New-AzResourceGroupDeployment ... -WhatIf
```

**Parameters:** `-WhatIf` — Preview deployment changes without applying them.

**Purpose:** Validate a resource group template before deployment.

```powershell
Test-AzResourceGroupDeployment ...
```

**Parameters:** None shown in the source.

#### Deployment History and Export

**Azure CLI**

**Purpose:** List deployment records in a resource group.

```bash
az deployment group list -g RG1 -o table
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-o` — Output format, such as table, JSON or TSV.

**Purpose:** List the operations of a resource group deployment.

```bash
az deployment operation group list
```

**Parameters:** None shown in the source.

**Purpose:** Delete a resource group deployment record, not the resources it created.

```bash
az deployment group delete
```

**Parameters:** None shown in the source.

**Purpose:** Export the configuration of a resource group as an ARM template.

```bash
az group export -n RG1 > rg.json
```

**Parameters:** `-n` — Name of the resource group.

**Purpose:** Export the template from a resource group deployment.

```bash
az deployment group export -g RG1 -n d1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the ARM deployment.

**Purpose:** Export the configuration of a resource group as an ARM template.

```bash
az group export -n RG1
```

**Parameters:** `-n` — Name of the resource group.

**PowerShell**

**Purpose:** Get information about resource group deployments.

```powershell
Get-AzResourceGroupDeployment -ResourceGroupName RG1
```

**Parameters:** `-ResourceGroupName` — Name of the Azure resource group.

**Purpose:** Get the individual operations of a deployment.

```powershell
Get-AzResourceGroupDeploymentOperation
```

**Parameters:** None shown in the source.

**Purpose:** Delete a deployment record, not its deployed resources.

```powershell
Remove-AzResourceGroupDeployment
```

**Parameters:** None shown in the source.

**Purpose:** Export resource group configuration as an ARM template.

```powershell
Export-AzResourceGroup -ResourceGroupName RG1 -Path .
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Path` — Local path where the exported ARM template is saved.

**Purpose:** Save the template used in an ARM deployment.

```powershell
Save-AzResourceGroupDeploymentTemplate -ResourceGroupName RG1 -DeploymentName d1
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-DeploymentName` — Name of the ARM deployment.

**Purpose:** Get information about resource group deployments.

```powershell
Get-AzResourceGroupDeployment
```

**Parameters:** None shown in the source.

**Purpose:** Save the template used in an ARM deployment.

```powershell
Save-AzResourceGroupDeploymentTemplate
```

**Parameters:** None shown in the source.

#### Template specs

**Azure CLI**

**Purpose:** Create a versioned Azure Template Spec.

```bash
az ts create --name ts1 --version 1.0 -g RG1 -l westeurope --template-file main.bicep
```

**Parameters and arguments:**

- `--name` — Name of the template spec.
- `--version` — Version of the template spec or resource.
- `-g` — Name of the Azure resource group.
- `-l` — Azure region of the resource or operation.
- `--template-file` — Path to the ARM JSON or Bicep template.

**Purpose:** Create a versioned Azure Template Spec.

```bash
az ts create --name tsStorage --version 1.0 -g RG1 -l westeurope --template-file main.bicep
```

**Parameters and arguments:**

- `--name` — Name of the template spec.
- `--version` — Version of the template spec or resource.
- `-g` — Name of the Azure resource group.
- `-l` — Azure region of the resource or operation.
- `--template-file` — Path to the ARM JSON or Bicep template.

**Purpose:** Create a versioned Azure Template Spec.

```bash
az ts create -n ts1 --version 1.0 -g RG1 -l westeurope --template-file main.bicep
```

**Parameters and arguments:**

- `-n` — Name of the template spec.
- `--version` — Version of the template spec or resource.
- `-g` — Name of the Azure resource group.
- `-l` — Azure region of the resource or operation.
- `--template-file` — Path to the ARM JSON or Bicep template.

**PowerShell**

**Purpose:** Create an Azure Template Spec version.

```powershell
New-AzTemplateSpec -Name ts1 -Version 1.0 -ResourceGroupName RG1 -Location westeurope -TemplateFile main.bicep
```

**Parameters and arguments:**

- `-Name` — Name of the template spec.
- `-Version` — Version of the template spec or resource.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-TemplateFile` — Path to the ARM JSON or Bicep template.

**Purpose:** Create an Azure Template Spec version.

```powershell
New-AzTemplateSpec
```

**Parameters:** None shown in the source.

**Purpose:** Deploy a template to a resource group, or preview changes with What-if.

```powershell
New-AzResourceGroupDeployment -TemplateSpecId <id>
```

**Parameters:** `-TemplateSpecId` — Resource ID of the template spec version to deploy.

#### Deployment stacks

**Azure CLI**

**Purpose:** Create a deployment stack at resource group scope to manage resource life cycles.

```bash
az stack group create --name s1 -g RG1 --template-file main.bicep --action-on-unmanage deleteAll --deny-settings-mode denyDelete
```

**Parameters and arguments:**

- `--name` — Name of the deployment stack.
- `-g` — Name of the Azure resource group.
- `--template-file` — Path to the ARM JSON or Bicep template.
- `--action-on-unmanage` — Delete managed resources and resource groups when they are removed from stack management.
- `--deny-settings-mode` — Deny deletion of resources protected by the deployment stack.

#### Providers and API Versions

**Azure CLI**

**Purpose:** Register a resource provider in the subscription.

```bash
az provider register --namespace Microsoft.X
```

**Parameters:** `--namespace` — Resource provider namespace, such as Microsoft.Compute.

**Purpose:** Show supported API versions for the virtual machine resource type.

```bash
az provider show -n Microsoft.Compute --query "resourceTypes[?resourceType=='virtualMachines'].apiVersions"
```

**Parameters and arguments:**

- `-n` — Resource provider namespace.
- `--query` — Select API versions for virtual machine resources.

### 3.2. Virtual Machines

#### Images and Compute Gallery

**Azure CLI**

**Purpose:** Create an Azure Compute Gallery.

```bash
az sig create
```

**Parameters:** None shown in the source.

**Purpose:** Create an image definition in a Compute Gallery.

```bash
az sig image-definition create
```

**Parameters:** None shown in the source.

**Purpose:** Create a gallery image version, with optional regional replication.

```bash
az sig image-version create --target-regions westeurope northeurope
```

**Parameters:** `--target-regions` — Azure regions where the image version is replicated.

**Purpose:** Mark a prepared VM as generalized for image creation.

```bash
az vm generalize
```

**Parameters:** None shown in the source.

**Purpose:** Create a gallery image version, with optional regional replication.

```bash
az sig image-version create
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** Create an Azure Compute Gallery.

```powershell
New-AzGallery
```

**Parameters:** None shown in the source.

**Purpose:** Create a gallery image definition.

```powershell
New-AzGalleryImageDefinition
```

**Parameters:** None shown in the source.

**Purpose:** Create an image version in an Azure Compute Gallery.

```powershell
New-AzGalleryImageVersion -TargetRegion ...
```

**Parameters:** `-TargetRegion` — Azure regions where the image version is replicated.

**Purpose:** Mark a prepared VM as generalized for image creation.

```powershell
Set-AzVm -Generalized
```

**Parameters:** `-Generalized` — Mark the VM as generalized for image creation.

**Purpose:** Create an image version in an Azure Compute Gallery.

```powershell
New-AzGalleryImageVersion
```

**Parameters:** None shown in the source.

**Other Tools**

**Purpose:** Remove provisioning information using the Azure Linux Agent.

```bash
waagent -deprovision
```

**Parameters:** `-deprovision` — Remove machine-specific provisioning data before making a Linux VM image.

**Purpose:** Remove provisioning information using the Azure Linux Agent.

```bash
waagent -deprovision+user
```

**Parameters:** `-deprovision+user` — Remove provisioning data and the last provisioned user account.

**Purpose:** Prepare a Windows installation for deployment or image capture.

```bat
sysprep /generalize
```

**Parameters:** `/generalize` — Remove machine-specific Windows information before image capture.

**Purpose:** Prepare a Windows installation for deployment or image capture.

```bat
sysprep
```

**Parameters:** None shown in the source.

#### Move Resources

**Azure CLI**

**Purpose:** Move Azure resources to another resource group or subscription.

```bash
az resource move
```

**Parameters:** None shown in the source.

**Purpose:** Move Azure resources to another resource group or subscription.

```bash
az resource move --destination-group RG2 --ids <vm> <nic> <disco>
```

**Parameters and arguments:**

- `--destination-group` — Resource group that receives the moved resources.
- `--ids` — Full Azure resource ID(s) of the resources.

**PowerShell**

**Purpose:** Move Azure resources to another resource group or subscription.

```powershell
Move-AzResource
```

**Parameters:** None shown in the source.

**Purpose:** Move Azure resources to another resource group or subscription.

```powershell
Move-AzResource -DestinationResourceGroupName RG2 -ResourceId <vm>,<nic>,<disco>
```

**Parameters and arguments:**

- `-DestinationResourceGroupName` — Resource group that receives the moved resources.
- `-ResourceId` — Full Azure resource ID of the target resource.

#### Extensions, Access and Run Command

**Azure CLI**

**Purpose:** Run a script or command inside a VM using the Azure VM Agent.

```bash
az vm run-command invoke --command-id RunPowerShellScript --scripts "..."
```

**Parameters and arguments:**

- `--command-id` — Identifies the predefined Run Command script or shell type.
- `--scripts` — Script or commands to execute inside the VM.

**Purpose:** Run a script or command inside a VM using the Azure VM Agent.

```bash
az vm run-command invoke -g RG1 -n vm1 --command-id RunShellScript --scripts "sudo apt update"
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.
- `--command-id` — Identifies the predefined Run Command script or shell type.
- `--scripts` — Script or commands to execute inside the VM.

**Purpose:** Update a user account on the VM.

```bash
az vm user update -g RG1 -n vm1 -u azureuser -p <pwd>
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.
- `-u` — Name of the VM user to update.
- `-p` — Password for the specified VM user.

**Purpose:** Install or update a VM extension.

```bash
az vm extension set -g RG1 --vm-name vm1 --name CustomScriptExtension --publisher Microsoft.Compute --settings '{...}'
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--vm-name` — Target virtual machine name or object.
- `--name` — Name of the VM extension.
- `--publisher` — Publisher of the VM extension.
- `--settings` — JSON configuration sent to the VM extension.

**Purpose:** Update a user account on the VM.

```bash
az vm user update -u azureuser -p <pwd>
```

**Parameters and arguments:**

- `-u` — Name of the VM user to update.
- `-p` — Password for the specified VM user.

**Purpose:** Enable boot diagnostics to help troubleshoot VM startup.

```bash
az vm boot-diagnostics enable
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** Reset or update VM access credentials.

```powershell
Set-AzVMAccessExtension
```

**Parameters:** None shown in the source.

**Purpose:** Run a custom script on a VM using an extension.

```powershell
Set-AzVMCustomScriptExtension -FileUri ... -Run install.ps1 -Name cse ...
```

**Parameters and arguments:**

- `-FileUri` — URL of the script or file used by the VM extension.
- `-Run` — Script or command to execute after the extension downloads the files.
- `-Name` — Name of the VM extension.

#### Create a VM

**Azure CLI**

**Purpose:** Create an Azure virtual machine.

```bash
az vm create -g RG1 -n vm1 --image Ubuntu2204 --size Standard_D2s_v5 --admin-username azureuser --generate-ssh-keys --zone 1 --nsg-rule SSH
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.
- `--image` — Operating system image or container image to use.
- `--size` — VM size or compute SKU.
- `--admin-username` — Name of the administrator account on the VM.
- `--generate-ssh-keys` — Generate SSH keys if needed for Linux VM access.
- `--zone` — Availability zone number(s) for the resource.
- `--nsg-rule` — Initial NSG rule to allow when creating the VM.

**Purpose:** Create an Azure virtual machine.

```bash
az vm create -g RG1 -n vm1 --image Ubuntu2204 --size Standard_D2s_v5 --admin-username azureuser --generate-ssh-keys --zone 1 --vnet-name vnet1 --subnet sub1 --public-ip-address "" --nsg-rule NONE
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.
- `--image` — Operating system image or container image to use.
- `--size` — VM size or compute SKU.
- `--admin-username` — Name of the administrator account on the VM.
- `--generate-ssh-keys` — Generate SSH keys if needed for Linux VM access.
- `--zone` — Availability zone number(s) for the resource.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.
- `--public-ip-address` — An empty value creates the VM without a public IP address.
- `--nsg-rule` — Do not create a default NSG rule for VM access.

**PowerShell**

**Purpose:** Create an Azure virtual machine.

```powershell
New-AzVM -ResourceGroupName RG1 -Name vm1 -Location westeurope -Image Win2022Datacenter -Size Standard_D2s_v5 -Credential (Get-Credential) -Zone 1 -OpenPorts 3389
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the VM.
- `-Location` — Azure region where the resource is managed or created.
- `-Image` — Operating system image or container image to use.
- `-Size` — VM size or compute SKU.
- `-Credential` — Credential object used for the operating system administrator.
- `-Zone` — Availability zone number(s) for the resource.
- `-OpenPorts` — Inbound ports to open for VM access.

**Purpose:** Build a VM configuration object before deployment.

```powershell
New-AzVMConfig -VMName vm1 -VMSize ...
```

**Parameters and arguments:**

- `-VMName` — Target virtual machine name or object.
- `-VMSize` — VM size or compute SKU.

**Purpose:** Set operating system and administrator settings in a VM configuration.

```powershell
Set-AzVMOperatingSystem
```

**Parameters:** None shown in the source.

**Purpose:** Select the operating system image in a VM configuration.

```powershell
Set-AzVMSourceImage
```

**Parameters:** None shown in the source.

**Purpose:** Add a network interface to a VM configuration.

```powershell
Add-AzVMNetworkInterface
```

**Parameters:** None shown in the source.

**Purpose:** Create an Azure virtual machine.

```powershell
New-AzVM -VM $vm
```

**Parameters:** `-VM` — Target virtual machine name or object.

**Purpose:** Run a script on a VM using Azure Run Command.

```powershell
Invoke-AzVMRunCommand -ResourceGroupName RG1 -VMName vm1 -CommandId RunPowerShellScript -ScriptPath fix.ps1
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-VMName` — Target virtual machine name or object.
- `-CommandId` — Identifies the predefined Run Command script or shell type.
- `-ScriptPath` — Local path of the script to run on the VM.

**Purpose:** Create a VM with the legacy AzureRM module (retired).

```powershell
New-AzureRmVM
```

**Parameters:** None shown in the source.

**Purpose:** Apply VM configuration changes.

```powershell
Update-AzVM
```

**Parameters:** None shown in the source.

**Purpose:** Create an Azure virtual machine.

```powershell
New-AzVM -ResourceGroupName RG1 -Name vm1 -Location westeurope -Image Win2022Datacenter -Size Standard_D2s_v5 -Credential (Get-Credential) -Zone 1 -VirtualNetworkName vnet1 -SubnetName sub1
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the VM.
- `-Location` — Azure region where the resource is managed or created.
- `-Image` — Operating system image or container image to use.
- `-Size` — VM size or compute SKU.
- `-Credential` — Credential object used for the operating system administrator.
- `-Zone` — Availability zone number(s) for the resource.
- `-VirtualNetworkName` — Virtual network name, ID or object used by the operation.
- `-SubnetName` — Subnet name, ID or object where the resource is placed.

**Purpose:** Run a script on a VM using Azure Run Command.

```powershell
Invoke-AzVMRunCommand -CommandId RunPowerShellScript -ScriptPath fix.ps1
```

**Parameters and arguments:**

- `-CommandId` — Identifies the predefined Run Command script or shell type.
- `-ScriptPath` — Local path of the script to run on the VM.

**Purpose:** Configure VM boot diagnostics.

```powershell
Set-AzVMBootDiagnostic -Enable
```

**Parameters:** `-Enable` — Enable boot diagnostics.

**Purpose:** Create an Azure virtual machine.

```powershell
New-AzVM
```

**Parameters:** None shown in the source.

#### Disks and Snapshots

**Azure CLI**

**Purpose:** Attach a managed data disk to a VM.

```bash
az vm disk attach -g RG1 --vm-name vm1 --name d1 --new --size-gb 256 --sku Premium_LRS
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--vm-name` — Target virtual machine name or object.
- `--name` — Name of the virtual machine.
- `--new` — Create a new data disk instead of attaching an existing one.
- `--size-gb` — Size of the managed disk in GB.
- `--sku` — Service SKU, which sets the supported features, capacity or redundancy.

**Purpose:** Detach a data disk from a VM.

```bash
az vm disk detach
```

**Parameters:** None shown in the source.

**Purpose:** Create a snapshot of a managed disk.

```bash
az snapshot create --source d1
```

**Parameters:** `--source` — ID or name of the source disk or snapshot.

**Purpose:** Change the settings of a managed disk.

```bash
az disk update -n d1 --size-gb 512
```

**Parameters and arguments:**

- `-n` — Name of the managed disk.
- `--size-gb` — Size of the managed disk in GB.

**Purpose:** Change the settings of a managed disk.

```bash
az disk update --sku Premium_LRS
```

**Parameters:** `--sku` — Service SKU, which sets the supported features, capacity or redundancy.

**Purpose:** Create a snapshot of a managed disk.

```bash
az snapshot create -g RG1 -n snap1 --source d1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the disk snapshot.
- `--source` — ID or name of the source disk or snapshot.

**Purpose:** Create an Azure managed disk.

```bash
az disk create --source snap1
```

**Parameters:** `--source` — ID or name of the source disk or snapshot.

**PowerShell**

**Purpose:** Set operating system disk properties in a VM configuration.

```powershell
Set-AzVMOSDisk
```

**Parameters:** None shown in the source.

**Purpose:** Add an empty data disk to a VM configuration and apply the update.

```powershell
Add-AzVMDataDisk -VM $vm -Name d1 -Lun 0 -CreateOption Empty -DiskSizeInGB 256 -StorageAccountType Premium_LRS; Update-AzVM
```

**Parameters and arguments:**

- `-VM` — Target virtual machine name or object.
- `-Name` — Name of the data disk.
- `-Lun` — Logical unit number that identifies the data disk in the VM.
- `-CreateOption` — How to create or attach the disk, such as Empty or Attach.
- `-DiskSizeInGB` — Size of the disk in GB.
- `-StorageAccountType` — Disk storage SKU, such as Premium_LRS.

**Purpose:** Create a managed disk snapshot.

```powershell
New-AzSnapshot
```

**Parameters:** None shown in the source.

**Purpose:** Build an object containing changes to a managed disk.

```powershell
New-AzDiskUpdateConfig -DiskSizeGB 512
```

**Parameters:** `-DiskSizeGB` — Size of the disk in GB.

**Purpose:** Apply configuration changes to a managed disk.

```powershell
Update-AzDisk
```

**Parameters:** None shown in the source.

**Purpose:** Add a data disk to a VM configuration.

```powershell
Add-AzVMDataDisk
```

**Parameters:** None shown in the source.

**Purpose:** Detach a data disk from a VM configuration.

```powershell
Remove-AzVMDataDisk
```

**Parameters:** None shown in the source.

**Purpose:** Update the managed disk using a disk size configuration.

```powershell
Update-AzDisk -ResourceGroupName RG1 -DiskName d1 -DiskUpdate (New-AzDiskUpdateConfig -DiskSizeGB 512)
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-DiskName` — Name of the managed disk.
- `-DiskUpdate` — Disk configuration object containing the changes to apply.
- `-DiskSizeGB` — Size of the disk in GB.

**Purpose:** Create a managed disk.

```powershell
New-AzDisk
```

**Parameters:** None shown in the source.

#### Availability sets

**Azure CLI**

**Purpose:** Create an Azure virtual machine.

```bash
az vm create ... --vnet-name vnet1 --subnet sub1 --public-ip-address "" --availability-set as1 --os-disk-size-gb 256 --data-disk-sizes-gb 128 --license-type Windows_Server
```

**Parameters and arguments:**

- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.
- `--public-ip-address` — An empty value creates the VM without a public IP address.
- `--availability-set` — Availability set to place the VM in.
- `--os-disk-size-gb` — Size of the operating system disk in GB.
- `--data-disk-sizes-gb` — Sizes of the data disks in GB.
- `--license-type` — Operating system license type, such as Windows Server with Azure Hybrid Benefit.

**Purpose:** Create an availability set to distribute VMs across fault and update domains.

```bash
az vm availability-set create -g RG1 -n as1 --platform-fault-domain-count 2 --platform-update-domain-count 5
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the availability set.
- `--platform-fault-domain-count` — Number of fault domains used by the availability set.
- `--platform-update-domain-count` — Number of update domains used by the availability set.

**Purpose:** Create an availability set to distribute VMs across fault and update domains.

```bash
az vm availability-set create -n as1 -g RG1 --platform-fault-domain-count 2 --platform-update-domain-count 5
```

**Parameters and arguments:**

- `-n` — Name of the availability set.
- `-g` — Name of the Azure resource group.
- `--platform-fault-domain-count` — Number of fault domains used by the availability set.
- `--platform-update-domain-count` — Number of update domains used by the availability set.

**PowerShell**

**Purpose:** Create an availability set for VMs.

```powershell
New-AzAvailabilitySet -ResourceGroupName RG1 -Name as1 -Location westeurope -PlatformFaultDomainCount 2 -PlatformUpdateDomainCount 5 -Sku Aligned
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the availability set.
- `-Location` — Azure region where the resource is managed or created.
- `-PlatformFaultDomainCount` — Number of fault domains used by the availability set.
- `-PlatformUpdateDomainCount` — Number of update domains used by the availability set.
- `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.

**Purpose:** Create an availability set for VMs.

```powershell
New-AzAvailabilitySet -Sku Aligned -PlatformFaultDomainCount 2 -PlatformUpdateDomainCount 5
```

**Parameters and arguments:**

- `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `-PlatformFaultDomainCount` — Number of fault domains used by the availability set.
- `-PlatformUpdateDomainCount` — Number of update domains used by the availability set.

#### Status and Queries

**Azure CLI**

**Purpose:** List Azure virtual machines.

```bash
az vm list -d -o table
```

**Parameters and arguments:**

- `-d` — Include additional runtime details, such as power state and IP addresses.
- `-o` — Output format, such as table, JSON or TSV.

**Purpose:** List VM sizes available in a region.

```bash
az vm list-sizes -l westeurope
```

**Parameters:** `-l` — Azure region of the resource or operation.

**Purpose:** Show the public IP addresses of the selected VM.

```bash
az vm show -g RG1 -n vm1 -d --query publicIps
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.
- `-d` — Include additional runtime details, such as power state and IP addresses.
- `--query` — JMESPath expression used to filter or format the returned JSON.
- `publicIps` — Select the public IP addresses from the VM details.

**Purpose:** List virtual machines that are running.

```bash
az vm list -d --query "[?powerState=='VM running']"
```

**Parameters and arguments:**

- `-d` — Include additional runtime details, such as power state and IP addresses.
- `--query` — Return only running VMs.

**PowerShell**

**Purpose:** Retrieve virtual machine information.

```powershell
Get-AzVM -Status
```

**Parameters:** `-Status` — Return instance view and runtime status of the VM.

**Purpose:** Get public IP address resources.

```powershell
Get-AzPublicIpAddress
```

**Parameters:** None shown in the source.

#### Resize

**Azure CLI**

**Purpose:** List available resize options for the selected VM.

```bash
az vm list-vm-resize-options -g RG1 -n vm1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.

**Purpose:** Change the VM compute size.

```bash
az vm resize -g RG1 -n vm1 --size Standard_D4s_v5
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.
- `--size` — VM size or compute SKU.

**Purpose:** Change the VM compute size.

```bash
az vm resize --size Standard_D4s_v5
```

**Parameters:** `--size` — VM size or compute SKU.

**Purpose:** List available resize options for the selected VM.

```bash
az vm list-vm-resize-options
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** List VM sizes available for a region or VM.

```powershell
Get-AzVMSize -Location westeurope
```

**Parameters:** `-Location` — Azure region where the resource is managed or created.

**Purpose:** List VM sizes available for a region or VM.

```powershell
Get-AzVMSize -ResourceGroupName RG1 -VMName vm1
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-VMName` — Target virtual machine name or object.

**Purpose:** Set a new VM size in the VM object and apply the changes.

```powershell
$vm = Get-AzVM ...; $vm.HardwareProfile.VmSize = "Standard_D4s_v5"; Update-AzVM -VM $vm -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-VM` — Target virtual machine name or object.
- `-ResourceGroupName` — Name of the Azure resource group.
- `$vm` — VM object to modify.
- `.HardwareProfile.VmSize` — Property that stores the new VM size.

**Purpose:** Illustrate setting a different VM size and applying the update.

```powershell
$vm.HardwareProfile.VmSize = ...; Update-AzVM
```

**Parameters:** `.HardwareProfile.VmSize` — Property that stores the new VM size; the value is omitted.

#### Life Cycle

**Azure CLI**

**Purpose:** Start an Azure virtual machine.

```bash
az vm start
```

**Parameters:** None shown in the source.

**Purpose:** Stop the VM and release its allocated compute resources.

```bash
az vm deallocate
```

**Parameters:** None shown in the source.

**Purpose:** Stop the VM without deallocating its compute resources.

```bash
az vm stop
```

**Parameters:** None shown in the source.

**Purpose:** Restart an Azure virtual machine.

```bash
az vm restart
```

**Parameters:** None shown in the source.

**Purpose:** Redeploy a VM to a different Azure host to troubleshoot host issues.

```bash
az vm redeploy
```

**Parameters:** None shown in the source.

**Purpose:** Original shorthand for different VM life cycle operations.

```bash
az vm start / stop / deallocate / restart / redeploy / delete -g RG1 -n vm1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.

**Purpose:** Wait for a specified VM operation or state.

```bash
az vm wait --created
```

**Parameters:** `--created` — Wait until the VM creation operation is complete.

**PowerShell**

**Purpose:** Start an Azure virtual machine.

```powershell
Start-AzVM
```

**Parameters:** None shown in the source.

**Purpose:** Stop an Azure VM; by default the VM is deallocated.

```powershell
Stop-AzVM -Force
```

**Parameters:** `-Force` — Proceed without the normal confirmation prompt when supported.

**Purpose:** Stop the VM while keeping its compute resources allocated.

```powershell
Stop-AzVM -StayProvisioned
```

**Parameters:** `-StayProvisioned` — Stop the VM without releasing its allocated compute resources; compute charges may continue.

**Purpose:** Restart an Azure virtual machine.

```powershell
Restart-AzVM
```

**Parameters:** None shown in the source.

**Purpose:** Redeploy the VM to a different Azure host.

```powershell
Set-AzVM -Redeploy
```

**Parameters:** `-Redeploy` — Move the VM to a new Azure host and restart it.

#### Encryption

**Azure CLI**

**Purpose:** Enable Azure Disk Encryption using Key Vault.

```bash
az vm encryption enable -g RG1 -n vm1 --disk-encryption-keyvault kv1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.
- `--disk-encryption-keyvault` — Key vault to use for Azure Disk Encryption.

**Purpose:** Enable encryption at the VM host for supported disks and caches.

```bash
az vm update -g RG1 -n vm1 --set securityProfile.encryptionAtHost=true
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.
- `--set` — Update resource properties using property paths and values.

**PowerShell**

**Purpose:** Configure Azure Disk Encryption on the VM.

```powershell
Set-AzVMDiskEncryptionExtension -ResourceGroupName RG1 -VMName vm1 -DiskEncryptionKeyVaultUrl ... -DiskEncryptionKeyVaultId ...
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-VMName` — Target virtual machine name or object.
- `-DiskEncryptionKeyVaultUrl` — URL of the key vault used for disk encryption.
- `-DiskEncryptionKeyVaultId` — Resource ID of the disk encryption key vault.

**Purpose:** Apply VM configuration changes.

```powershell
Update-AzVM ... -EncryptionAtHost $true
```

**Parameters:** `-EncryptionAtHost` — Enable encryption at the VM host for supported disks and caches.

### 3.3. VM Scale Sets, Autoscale and Extensions

#### Scale

**Azure CLI**

**Purpose:** Change the desired number of instances in a VM Scale Set.

```bash
az vmss scale --new-capacity 5
```

**Parameters:** `--new-capacity` — New desired number of VM Scale Set instances.

**Purpose:** Change the desired number of instances in a VM Scale Set.

```bash
az vmss scale -g RG1 -n vmss1 --new-capacity 5
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the VM Scale Set.
- `--new-capacity` — New desired number of VM Scale Set instances.

**PowerShell**

**Purpose:** Apply changes to the VM Scale Set model.

```powershell
Update-AzVmss -ResourceGroupName RG1 -VMScaleSetName vmss1 -SkuCapacity 5
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-VMScaleSetName` — Name of the VM Scale Set.
- `-SkuCapacity` — Desired number of VM Scale Set instances.

**Purpose:** Apply changes to the VM Scale Set model.

```powershell
Update-AzVmss -SkuCapacity 5
```

**Parameters:** `-SkuCapacity` — Desired number of VM Scale Set instances.

#### Apply the Model

**Azure CLI**

**Purpose:** Apply the current scale set model to selected VM instances.

```bash
az vmss update-instances --instance-ids "*"
```

**Parameters:** `--instance-ids` — ID(s) of the VM Scale Set instances to update.

**Purpose:** Apply the current scale set model to selected VM instances.

```bash
az vmss update-instances -g RG1 -n vmss1 --instance-ids "*"
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the VM Scale Set.
- `--instance-ids` — ID(s) of the VM Scale Set instances to update.

**Purpose:** Change the VM Scale Set upgrade policy to rolling.

```bash
az vmss update -g RG1 -n vmss1 --set upgradePolicy.mode=Rolling
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the VM Scale Set.
- `--set` — Update resource properties using property paths and values.

**PowerShell**

**Purpose:** Create a Virtual Machine Scale Set.

```powershell
New-AzVmss -ResourceGroupName RG1 -VMScaleSetName vmss1 -Location westeurope -OrchestrationMode Flexible -ImageName Ubuntu2204 -InstanceCount 2 -Zone 1,2,3 -UpgradePolicyMode Rolling
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-VMScaleSetName` — Name of the VM Scale Set.
- `-Location` — Azure region where the resource is managed or created.
- `-OrchestrationMode` — VM Scale Set orchestration mode, such as Flexible or Uniform.
- `-ImageName` — Operating system image or container image to use.
- `-InstanceCount` — Number of VM instances to create.
- `-Zone` — Availability zone number(s) for the resource.
- `-UpgradePolicyMode` — How VM Scale Set instances receive updates, such as rolling upgrades.

**Purpose:** Update selected VM Scale Set instances.

```powershell
Update-AzVmssInstance -ResourceGroupName RG1 -VMScaleSetName vmss1 -InstanceId "*"
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-VMScaleSetName` — Name of the VM Scale Set.
- `-InstanceId` — ID(s) of the VM Scale Set instances to update.

**Purpose:** Update selected VM Scale Set instances.

```powershell
Update-AzVmssInstance -InstanceId "*"
```

**Parameters:** `-InstanceId` — ID(s) of the VM Scale Set instances to update.

#### Run Command and Access

**Azure CLI**

**Purpose:** Update a user account on the VM.

```bash
az vm user update
```

**Parameters:** None shown in the source.

**Purpose:** Run a script or command inside a VM using the Azure VM Agent.

```bash
az vm run-command invoke
```

**Parameters:** None shown in the source.

**Purpose:** Run a script or command inside a VM using the Azure VM Agent.

```bash
az vm run-command invoke -g RG1 -n vm1 --command-id RunPowerShellScript --scripts "Get-Service"
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.
- `--command-id` — Identifies the predefined Run Command script or shell type.
- `--scripts` — Script or commands to execute inside the VM.

**PowerShell**

**Purpose:** Run a script on a VM using Azure Run Command.

```powershell
Invoke-AzVMRunCommand -ResourceGroupName RG1 -VMName vm1 -CommandId RunPowerShellScript -ScriptString "Set-NetFirewallRule ..."
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-VMName` — Target virtual machine name or object.
- `-CommandId` — Identifies the predefined Run Command script or shell type.
- `-ScriptString` — Script or commands to execute inside the VM.

#### Create a VM Scale Set

**Azure CLI**

**Purpose:** Create a Virtual Machine Scale Set.

```bash
az vmss create -g RG1 -n vmss1 --image Ubuntu2204 --orchestration-mode Flexible --instance-count 2 --zones 1 2 3 --vm-sku Standard_D2s_v5 --upgrade-policy-mode Rolling --lb lb1 --admin-username azureuser --generate-ssh-keys
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the VM Scale Set.
- `--image` — Operating system image or container image to use.
- `--orchestration-mode` — VM Scale Set orchestration mode, such as Flexible or Uniform.
- `--instance-count` — Number of VM instances to create.
- `--zones` — Availability zone number(s) for the resource.
- `--vm-sku` — VM size or compute SKU.
- `--upgrade-policy-mode` — How VM Scale Set instances receive updates, such as rolling upgrades.
- `--lb` — Name of the load balancer.
- `--admin-username` — Name of the administrator account on the VM.
- `--generate-ssh-keys` — Generate SSH keys if needed for Linux VM access.

**Purpose:** Create a Virtual Machine Scale Set.

```bash
az vmss create -g RG1 -n vmss1 --image Ubuntu2204 --orchestration-mode Flexible --instance-count 2 --zones 1 2 3 --lb lb1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the VM Scale Set.
- `--image` — Operating system image or container image to use.
- `--orchestration-mode` — VM Scale Set orchestration mode, such as Flexible or Uniform.
- `--instance-count` — Number of VM instances to create.
- `--zones` — Availability zone number(s) for the resource.
- `--lb` — Name of the load balancer.

**PowerShell**

**Purpose:** Create a Virtual Machine Scale Set.

```powershell
New-AzVmss -OrchestrationMode Flexible -InstanceCount 2 -Zone 1,2,3 ...
```

**Parameters and arguments:**

- `-OrchestrationMode` — VM Scale Set orchestration mode, such as Flexible or Uniform.
- `-InstanceCount` — Number of VM instances to create.
- `-Zone` — Availability zone number(s) for the resource.

#### Autoscale

**Azure CLI**

**Purpose:** Create autoscale settings for a supported Azure resource.

```bash
az monitor autoscale create -g RG1 --resource vmss1 --resource-type Microsoft.Compute/virtualMachineScaleSets --min-count 2 --max-count 10 --count 2
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--resource` — Resource that Azure Monitor will scale.
- `--resource-type` — Azure resource type used to identify the target.
- `--min-count` — Minimum number of instances allowed by autoscale.
- `--max-count` — Maximum number of instances allowed by autoscale.
- `--count` — Initial or default number of instances.

**Purpose:** Add a rule that changes instance capacity based on a metric.

```bash
az monitor autoscale rule create -g RG1 --autoscale-name vmss1 --condition "Percentage CPU > 75 avg 10m" --scale out 2
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--autoscale-name` — Name of the autoscale setting.
- `--condition` — Metric, operator, threshold, aggregation and time window for scaling.
- `--scale` — Scale out by the specified number of instances.

**Purpose:** Create autoscale settings for a supported Azure resource.

```bash
az monitor autoscale create --resource vmss1 --resource-type Microsoft.Compute/virtualMachineScaleSets --min-count 2 --max-count 10 --count 2
```

**Parameters and arguments:**

- `--resource` — Resource that Azure Monitor will scale.
- `--resource-type` — Azure resource type used to identify the target.
- `--min-count` — Minimum number of instances allowed by autoscale.
- `--max-count` — Maximum number of instances allowed by autoscale.
- `--count` — Initial or default number of instances.

**Purpose:** Add a rule that changes instance capacity based on a metric.

```bash
az monitor autoscale rule create --condition "Percentage CPU > 75 avg 10m" --scale out 2
```

**Parameters and arguments:**

- `--condition` — Metric, operator, threshold, aggregation and time window for scaling.
- `--scale` — Scale out by the specified number of instances.

**PowerShell**

**Purpose:** Build an autoscale rule that adds one instance when average CPU exceeds 75 percent for ten minutes.

```powershell
$r = New-AzAutoscaleScaleRuleObject -MetricTriggerMetricName "Percentage CPU" -MetricTriggerMetricResourceUri <vmss id> -MetricTriggerOperator GreaterThan -MetricTriggerStatistic Average -MetricTriggerThreshold 75 -MetricTriggerTimeAggregation Average -MetricTriggerTimeGrain (New-TimeSpan -Minutes 1) -MetricTriggerTimeWindow (New-TimeSpan -Minutes 10) -ScaleActionDirection Increase -ScaleActionType ChangeCount -ScaleActionValue 1 -ScaleActionCooldown (New-TimeSpan -Minutes 5)
```

**Parameters and arguments:**

- `-MetricTriggerMetricName` — Name of the metric used to evaluate a rule.
- `-MetricTriggerMetricResourceUri` — Resource ID of the resource that provides the metric.
- `-MetricTriggerOperator` — Comparison operator for the alert or scaling rule.
- `-MetricTriggerStatistic` — Statistic used to combine metric values.
- `-MetricTriggerThreshold` — Limit that triggers the rule, alert or failed health probe.
- `-MetricTriggerTimeAggregation` — Method used to combine metric values over time.
- `-MetricTriggerTimeGrain` — Time interval of metric samples used by the rule.
- `-Minutes` — Number of minutes used to create a time span.
- `-MetricTriggerTimeWindow` — Period over which the rule evaluates the metric.
- `-ScaleActionDirection` — Whether to increase or decrease instance capacity.
- `-ScaleActionType` — How the instance count changes, for example ChangeCount.
- `-ScaleActionValue` — Number or value used to change capacity.
- `-ScaleActionCooldown` — Time to wait before another scaling action.

**Purpose:** Build an autoscale profile with instance limits and the prepared scaling rule.

```powershell
$p = New-AzAutoscaleProfileObject -Name p1 -CapacityDefault 2 -CapacityMinimum 2 -CapacityMaximum 10 -Rule $r
```

**Parameters and arguments:**

- `-Name` — Name of the autoscale profile.
- `-CapacityDefault` — Default number of instances in the autoscale profile.
- `-CapacityMinimum` — Minimum number of instances allowed by autoscale.
- `-CapacityMaximum` — Maximum number of instances allowed by autoscale.
- `-Rule` — Rule configuration object.

**Purpose:** Create autoscale settings for an Azure resource.

```powershell
New-AzAutoscaleSetting -Name as1 -ResourceGroupName RG1 -Location westeurope -TargetResourceId <vmss id> -Profile $p
```

**Parameters and arguments:**

- `-Name` — Name of the autoscale setting.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-TargetResourceId` — Resource ID of the target resource or VM.
- `-Profile` — Autoscale profile object containing limits and rules.

**Purpose:** Build a metric-based autoscale rule.

```powershell
New-AzAutoscaleScaleRuleObject
```

**Parameters:** None shown in the source.

**Purpose:** Build autoscale capacity limits and rule settings.

```powershell
New-AzAutoscaleProfileObject
```

**Parameters:** None shown in the source.

**Purpose:** Create autoscale settings for an Azure resource.

```powershell
New-AzAutoscaleSetting
```

**Parameters:** None shown in the source.

**Original Command Fragments**

**Purpose:** Original parameter fragment for autoscale.

```text
--condition "Percentage CPU < 25 avg 10m" --scale in 1
```

**Parameters and arguments:**

- `--condition` — CPU threshold and time window that trigger the scaling rule.
- `--scale` — Scale in by the specified number of instances.

#### Extensions

**Azure CLI**

**Purpose:** Install or update a VM extension.

```bash
az vm extension set -g RG1 --vm-name vm1 --name CustomScriptExtension --publisher Microsoft.Compute --settings '{"fileUris": ["https://.../install.ps1"],"commandToExecute":"powershell -ExecutionPolicy Unrestricted -File install.ps1"}'
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--vm-name` — Target virtual machine name or object.
- `--name` — Name of the VM extension.
- `--publisher` — Publisher of the VM extension.
- `--settings` — JSON configuration sent to the VM extension.

**Purpose:** Install or update an extension on a VM Scale Set.

```bash
az vmss extension set
```

**Parameters:** None shown in the source.

**Purpose:** List installed VM extensions.

```bash
az vm extension list -g RG1 --vm-name vm1 -o table
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--vm-name` — Target virtual machine name or object.
- `-o` — Output format, such as table, JSON or TSV.

**Purpose:** Show the VM runtime status and instance details.

```bash
az vm get-instance-view
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** Run a custom script on a VM using an extension.

```powershell
Set-AzVMCustomScriptExtension -ResourceGroupName RG1 -VMName vm1 -Location westeurope -FileUri https://.../install.ps1 -Run install.ps1 -Name cse
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-VMName` — Target virtual machine name or object.
- `-Location` — Azure region where the resource is managed or created.
- `-FileUri` — URL of the script or file used by the VM extension.
- `-Run` — Script or command to execute after the extension downloads the files.
- `-Name` — Name of the VM extension.

**Purpose:** Add an extension to a VM Scale Set configuration.

```powershell
Add-AzVmssExtension
```

**Parameters:** None shown in the source.

**Purpose:** Get details of a VM extension.

```powershell
Get-AzVMExtension -ResourceGroupName RG1 -VMName vm1
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-VMName` — Target virtual machine name or object.

**Original Command Fragments**

**Purpose:** Original parameter fragment for extensions.

```text
--name CustomScript --publisher Microsoft.Azure.Extensions
```

**Parameters and arguments:**

- `--name` — Name of the Linux custom script extension.
- `--publisher` — Publisher of the VM extension.

#### Sign in with Microsoft Entra ID

**Azure CLI**

**Purpose:** Install or update a VM extension.

```bash
az vm extension set --publisher Microsoft.Azure.ActiveDirectory --name AADSSHLoginForLinux ...
```

**Parameters and arguments:**

- `--publisher` — Publisher of the VM extension.
- `--name` — Name of the VM extension.

**Purpose:** Assign an Azure RBAC role to a principal at a scope.

```bash
az role assignment create --role "Virtual Machine User Login" --assignee ... --scope <vm id>
```

**Parameters and arguments:**

- `--role` — Name or ID of the RBAC role to assign or retrieve.
- `--assignee` — User, group or service principal that receives the role.
- `--scope` — Resource or hierarchy level where the role, policy or alert applies.

**PowerShell**

**Purpose:** Install or update an Azure VM extension.

```powershell
Set-AzVMExtension -Publisher Microsoft.Azure.ActiveDirectory -ExtensionType AADLoginForWindows -Name AADLogin ...
```

**Parameters and arguments:**

- `-Publisher` — Publisher of the VM extension.
- `-ExtensionType` — Type of VM extension to install.
- `-Name` — Name of the VM extension.

**Purpose:** Assign an Azure RBAC role to a principal.

```powershell
New-AzRoleAssignment -RoleDefinitionName "Virtual Machine Administrator Login"
```

**Parameters:** `-RoleDefinitionName` — Name or ID of the RBAC role to assign or retrieve.

#### Bastion

**Azure CLI**

**Purpose:** Create Azure Bastion for private VM access.

```bash
az network bastion create -g RG1 -n bas1 --public-ip-address pip-bas --vnet-name vnet1 --sku Standard -l westeurope
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the Bastion resource.
- `--public-ip-address` — Public IP address resource(s) to associate with the service or NIC.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `-l` — Azure region of the resource or operation.

**Purpose:** Open an RDP session to a VM through Azure Bastion.

```bash
az network bastion rdp --name bas1 -g RG1 --target-resource-id <vm id>
```

**Parameters and arguments:**

- `--name` — Name of the network resource being managed.
- `-g` — Name of the Azure resource group.
- `--target-resource-id` — Resource ID of the target resource or VM.

**PowerShell**

**Purpose:** Create an Azure Bastion resource.

```powershell
New-AzBastion -ResourceGroupName RG1 -Name bas1 -PublicIpAddressRgName RG1 -PublicIpAddressName pip-bas -VirtualNetworkRgName RG1 -VirtualNetworkName vnet1 -Sku Standard
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the Bastion resource.
- `-PublicIpAddressRgName` — Resource group that contains the public IP address.
- `-PublicIpAddressName` — Public IP address resource(s) to associate with the service or NIC.
- `-VirtualNetworkRgName` — Resource group containing the virtual network.
- `-VirtualNetworkName` — Virtual network name, ID or object used by the operation.
- `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.

### 3.4. ACR, ACI and Container Apps

#### ACR: Registry, Images and Builds

**Azure CLI**

**Purpose:** Build and push a container image using Azure Container Registry Tasks.

```bash
az acr build -r acr1 -t app:v1 .
```

**Parameters and arguments:**

- `-r` — Name of the Azure container registry.
- `-t` — Name and tag of the container image.

**Purpose:** Run a task in Azure Container Registry.

```bash
az acr run
```

**Parameters:** None shown in the source.

**Purpose:** Import an image from another registry into ACR.

```bash
az acr import -n acr1 --source docker.io/library/nginx:latest -t nginx:latest
```

**Parameters and arguments:**

- `-n` — Name of the container registry.
- `--source` — Registry and image reference to import.
- `-t` — Name and tag of the container image.

**Purpose:** Authenticate to Azure Container Registry.

```bash
az acr login -n acr1
```

**Parameters:** `-n` — Name of the container registry.

**Purpose:** Create an Azure Container Registry.

```bash
az acr create -n acr1 -g RG1 --sku Premium --admin-enabled false
```

**Parameters and arguments:**

- `-n` — Name of the container registry.
- `-g` — Name of the Azure resource group.
- `--sku` — Container registry service tier.
- `--admin-enabled` — Enable or disable the registry administrator account.

**Purpose:** Build and push a container image using Azure Container Registry Tasks.

```bash
az acr build
```

**Parameters:** None shown in the source.

**Purpose:** Create an Azure Container Registry.

```bash
az acr create -n acr1 -g RG1 --sku Premium
```

**Parameters and arguments:**

- `-n` — Name of the container registry.
- `-g` — Name of the Azure resource group.
- `--sku` — Container registry service tier.

**PowerShell**

**Purpose:** Create Azure Container Registry.

```powershell
New-AzContainerRegistry -ResourceGroupName RG1 -Name acr1 -Sku Premium
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the container registry.
- `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.

**Purpose:** Sign in to Azure Container Registry.

```powershell
Connect-AzContainerRegistry -Name acr1
```

**Parameters:** `-Name` — Name of the container registry.

**Purpose:** Create Azure Container Registry.

```powershell
New-AzContainerRegistry -Sku Premium
```

**Parameters:** `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.

**Purpose:** Sign in to Azure Container Registry.

```powershell
Connect-AzContainerRegistry
```

**Parameters:** None shown in the source.

**Other Tools**

**Purpose:** Upload a container image to a registry.

```bash
docker push acr1.azurecr.io/app:v1
```

**Parameters:** `acr1.azurecr.io/app:v1` — Registry and image tag to push.

#### ACR: Repositories and Replication

**Azure CLI**

**Purpose:** List repositories in the container registry.

```bash
az acr repository list -n acr1
```

**Parameters:** `-n` — Name of the container registry.

**Purpose:** List image tags in a repository.

```bash
az acr repository show-tags -n acr1 --repository app
```

**Parameters and arguments:**

- `-n` — Name of the container registry.
- `--repository` — Name of the image repository.

**Purpose:** Delete an image or repository from ACR.

```bash
az acr repository delete -n acr1 --image app:v1
```

**Parameters and arguments:**

- `-n` — Name of the container registry.
- `--image` — Operating system image or container image to use.

**Purpose:** Show registry storage usage and limits.

```bash
az acr show-usage
```

**Parameters:** None shown in the source.

**Purpose:** Change the settings of a registry image or repository.

```bash
az acr repository update --write-enabled false
```

**Parameters:** `--write-enabled` — Enable or disable writing to the registry image or tag.

**Purpose:** Create a geo-replica of a container registry.

```bash
az acr replication create -r acr1 -l northeurope
```

**Parameters and arguments:**

- `-r` — Name of the Azure container registry.
- `-l` — Azure region of the resource or operation.

**PowerShell**

**Purpose:** List or retrieve repositories in a container registry.

```powershell
Get-AzContainerRegistryRepository -RegistryName acr1
```

**Parameters:** `-RegistryName` — Name of the container registry.

**Purpose:** Retrieve image tags from an ACR repository.

```powershell
Get-AzContainerRegistryTag -RegistryName acr1 -RepositoryName app
```

**Parameters and arguments:**

- `-RegistryName` — Name of the container registry.
- `-RepositoryName` — Name of the image repository.

**Purpose:** Create a container registry geo-replica.

```powershell
New-AzContainerRegistryReplication -RegistryName acr1 -Location northeurope
```

**Parameters and arguments:**

- `-RegistryName` — Name of the container registry.
- `-Location` — Azure region where the resource is managed or created.

**Other Tools**

**Purpose:** Assign another tag or registry name to a local container image.

```bash
docker tag app acr1.azurecr.io/app:v1
```

**Parameters and arguments:**

- `app` — Existing local image.
- `acr1.azurecr.io/app:v1` — New image tag for the target registry.

#### ACI: Deployment

**Azure CLI**

**Purpose:** Deploy containers in an Azure Container Instances group.

```bash
az container create -f grupo.yaml
```

**Parameters:** `-f` — Path to the YAML container group definition.

**Purpose:** Deploy containers in an Azure Container Instances group.

```bash
az container create -g RG1 -n c1 --image acr1.azurecr.io/app:v1 --cpu 1 --memory 1.5 --dns-name-label app1 --ports 80 --os-type Linux --restart-policy Always --acr-identity <id> --assign-identity <id>
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the container group.
- `--image` — Operating system image or container image to use.
- `--cpu` — Number of CPU cores or vCPUs requested.
- `--memory` — Amount of memory requested for the container.
- `--dns-name-label` — DNS label used for the resource's public hostname.
- `--ports` — Port number(s) used by the service, container or health probe.
- `--os-type` — Operating system type, such as Windows or Linux.
- `--restart-policy` — When the container should restart after it exits.
- `--acr-identity` — Managed identity used to authenticate to Azure Container Registry.
- `--assign-identity` — Managed identities to assign to the resource.

**Purpose:** Deploy containers in an Azure Container Instances group.

```bash
az container create ... --vnet vnet1 --subnet sub-aci
```

**Parameters and arguments:**

- `--vnet` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.

**Purpose:** Deploy containers in an Azure Container Instances group.

```bash
az container create -g RG1 -n c1 --image acr1.azurecr.io/app:v1 --cpu 1 --memory 1.5 --dns-name-label app1 --ports 80 --restart-policy Never
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the container group.
- `--image` — Operating system image or container image to use.
- `--cpu` — Number of CPU cores or vCPUs requested.
- `--memory` — Amount of memory requested for the container.
- `--dns-name-label` — DNS label used for the resource's public hostname.
- `--ports` — Port number(s) used by the service, container or health probe.
- `--restart-policy` — When the container should restart after it exits.

**PowerShell**

**Purpose:** Build the port and container settings, then create a public Linux container group.

```powershell
$p = New-AzContainerInstancePortObject -Port 80 -Protocol TCP; $c = New-AzContainerInstanceObject -Name c1 -Image ... -RequestCpu 1 -RequestMemoryInGb 1.5 -Port $p; New-AzContainerGroup -ResourceGroupName RG1 -Name c1 -Location westeurope -Container $c -OsType Linux -IPAddressType Public -IPAddressDnsNameLabel app1 -RestartPolicy Always
```

**Parameters and arguments:**

- `-Port` — Port number(s) used by the service, container or health probe.
- `-Protocol` — Transport or application protocol used by the rule or test.
- `-Name` — Name of the container instance or container group, depending on the cmdlet.
- `-Image` — Operating system image or container image to use.
- `-RequestCpu` — Number of CPU cores or vCPUs requested.
- `-RequestMemoryInGb` — Amount of memory requested for the container.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-Container` — Storage container name, or container instance object in a container group.
- `-OsType` — Operating system type, such as Windows or Linux.
- `-IPAddressType` — Choose a public or private IP address for the container group.
- `-IPAddressDnsNameLabel` — DNS label used for the resource's public hostname.
- `-RestartPolicy` — When the container should restart after it exits.

**Purpose:** Create a public Linux container group with an HTTP port configuration.

```powershell
New-AzContainerGroup -Container (New-AzContainerInstanceObject -Name c1 -Image ... -Port (New-AzContainerInstancePortObject -Port 80 -Protocol TCP)) -OsType Linux -IPAddressType Public -IPAddressDnsNameLabel app1 -Location westeurope
```

**Parameters and arguments:**

- `-Container` — Storage container name, or container instance object in a container group.
- `-Name` — Name of the container instance inside the group.
- `-Image` — Operating system image or container image to use.
- `-Port` — Port number(s) used by the service, container or health probe.
- `-Protocol` — Transport or application protocol used by the rule or test.
- `-OsType` — Operating system type, such as Windows or Linux.
- `-IPAddressType` — Choose a public or private IP address for the container group.
- `-IPAddressDnsNameLabel` — DNS label used for the resource's public hostname.
- `-Location` — Azure region where the resource is managed or created.

**Original Command Fragments**

**Purpose:** Original parameter fragment for aci: deployment.

```text
--dns-name-label
```

**Parameters:** `--dns-name-label` — DNS label used for the resource's public hostname.

**Purpose:** Original parameter fragment for aci: deployment.

```text
-SubnetId <id>
```

**Parameters:** `-SubnetId` — Subnet name, ID or object where the resource is placed.

#### ACI: Operations

**Azure CLI**

**Purpose:** Read the output logs of a container in ACI.

```bash
az container logs -n g1 -g RG1
```

**Parameters and arguments:**

- `-n` — Name of the container group.
- `-g` — Name of the Azure resource group.

**Purpose:** Connect to a running container and stream its output.

```bash
az container attach
```

**Parameters:** None shown in the source.

**Purpose:** Run a command inside a running container in ACI.

```bash
az container exec -n g1 --exec-command "/bin/sh"
```

**Parameters and arguments:**

- `-n` — Name of the container group.
- `--exec-command` — Command to run inside the container.

**Purpose:** Show the DNS hostname of an ACI container group.

```bash
az container show --query ipAddress.fqdn
```

**Parameters and arguments:**

- `--query` — JMESPath expression used to filter or format the returned JSON.
- `ipAddress.fqdn` — Return the DNS hostname of the container group.

**Purpose:** Original shorthand for controlling the life cycle of an ACI container group.

```bash
az container restart / stop / start / delete
```

**Parameters:** None shown in the source.

**Purpose:** Original shorthand for viewing logs, connecting, running commands, inspecting, restarting or deleting containers.

```bash
az container logs / attach / exec / show / restart / delete -g RG1 -n c1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the container group.

**Purpose:** Read the output logs of a container in ACI.

```bash
az container logs
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** Read the logs of a container instance.

```powershell
Get-AzContainerInstanceLog
```

**Parameters:** None shown in the source.

**Purpose:** Get details of an Azure Container Instances group.

```powershell
Get-AzContainerGroup
```

**Parameters:** None shown in the source.

**Purpose:** Restart an Azure Container Instances group.

```powershell
Restart-AzContainerGroup
```

**Parameters:** None shown in the source.

**Purpose:** Delete an Azure Container Instances group.

```powershell
Remove-AzContainerGroup
```

**Parameters:** None shown in the source.

#### ACR: Permissions

**Azure CLI**

**Purpose:** Assign an Azure RBAC role to a principal at a scope.

```bash
az role assignment create --assignee <mi id> --role AcrPull --scope <acr id>
```

**Parameters and arguments:**

- `--assignee` — User, group or service principal that receives the role.
- `--role` — Name or ID of the RBAC role to assign or retrieve.
- `--scope` — Resource or hierarchy level where the role, policy or alert applies.

**PowerShell**

**Purpose:** Assign an Azure RBAC role to a principal.

```powershell
New-AzRoleAssignment -ObjectId <mi> -RoleDefinitionName AcrPull -Scope <acr id>
```

**Parameters and arguments:**

- `-ObjectId` — Directory object ID of the principal.
- `-RoleDefinitionName` — Name or ID of the RBAC role to assign or retrieve.
- `-Scope` — Resource or hierarchy level where the role, policy or alert applies.

#### ACI: Storage

**Azure CLI**

**Purpose:** Deploy containers in an Azure Container Instances group.

```bash
az container create ... --azure-file-volume-account-name st1 --azure-file-volume-account-key <key> --azure-file-volume-share-name share1 --azure-file-volume-mount-path /data
```

**Parameters and arguments:**

- `--azure-file-volume-account-name` — Name of the storage account.
- `--azure-file-volume-account-key` — Access key for the storage account.
- `--azure-file-volume-share-name` — Name of the Azure file share.
- `--azure-file-volume-mount-path` — Path inside the container where the Azure file share is mounted.

**PowerShell**

**Purpose:** Build a storage volume configuration for a container group.

```powershell
New-AzContainerGroupVolumeObject -Name v1 -AzureFileShareName share1 -AzureFileStorageAccountName st1 -AzureFileStorageAccountKey <key>
```

**Parameters and arguments:**

- `-Name` — Name of the storage volume.
- `-AzureFileShareName` — Name of the Azure file share.
- `-AzureFileStorageAccountName` — Name of the storage account.
- `-AzureFileStorageAccountKey` — Access key for the storage account.

#### Azure Container Apps

**Azure CLI**

**Purpose:** Deploy a container app using a simplified workflow.

```bash
az containerapp up
```

**Parameters:** None shown in the source.

**Purpose:** Show logs from a container app.

```bash
az containerapp logs show
```

**Parameters:** None shown in the source.

**Purpose:** Create an environment for Azure Container Apps.

```bash
az containerapp env create -n env1 -g RG1 -l westeurope [--infrastructure-subnet-resource-id <subnet>] [--internal-only true]
```

**Parameters and arguments:**

- `-n` — Name of the Container Apps environment.
- `-g` — Name of the Azure resource group.
- `-l` — Azure region of the resource or operation.
- `--infrastructure-subnet-resource-id` — Resource ID of the subnet used by the Container Apps environment.
- `--internal-only` — Make the Container Apps environment accessible only through its internal network.

**Purpose:** Create an Azure Container App and configure its image, ingress or scaling.

```bash
az containerapp create -n app1 -g RG1 --environment env1 --image acr1.azurecr.io/app:v1 \
   --registry-server acr1.azurecr.io --registry-identity system --target-port 80 --ingress external \
    --min-replicas 0 --max-replicas 10 --cpu 0.5 --memory 1.0Gi --scale-rule-name http --scale-rule-http-concurrency 50
```

**Parameters and arguments:**

- `-n` — Name of the container app.
- `-g` — Name of the Azure resource group.
- `--environment` — Container Apps environment that hosts the app or job.
- `--image` — Operating system image or container image to use.
- `--registry-server` — Container registry login server.
- `--registry-identity` — Managed identity used to pull the image from the container registry.
- `--target-port` — Port inside the container to which ingress traffic is forwarded.
- `--ingress` — Control whether the app accepts internal or external incoming traffic.
- `--min-replicas` — Minimum number of container app replicas.
- `--max-replicas` — Maximum number of container app replicas.
- `--cpu` — Number of CPU cores or vCPUs requested.
- `--memory` — Amount of memory requested for the container.
- `--scale-rule-name` — Name of the container app scaling rule.
- `--scale-rule-http-concurrency` — Target number of concurrent HTTP requests per replica.

**Purpose:** Update a container app, for example to use a new image.

```bash
az containerapp update -n app1 -g RG1 --image acr1.azurecr.io/app:v2
```

**Parameters and arguments:**

- `-n` — Name of the container app.
- `-g` — Name of the Azure resource group.
- `--image` — Operating system image or container image to use.

**Purpose:** List the revisions of a container app.

```bash
az containerapp revision list -n app1 -g RG1 -o table
```

**Parameters and arguments:**

- `-n` — Name of the container app.
- `-g` — Name of the Azure resource group.
- `-o` — Output format, such as table, JSON or TSV.

**Purpose:** Control how ingress traffic is shared between container app revisions.

```bash
az containerapp ingress traffic set -n app1 -g RG1 --revision-weight app1--v1=80 app1--v2=20
```

**Parameters and arguments:**

- `-n` — Name of the container app.
- `-g` — Name of the Azure resource group.
- `--revision-weight` — Percentage of incoming traffic sent to each container app revision.

**Purpose:** Create a Container Apps job that runs tasks to completion.

```bash
az containerapp job create -n job1 -g RG1 --environment env1 --trigger-type Schedule \
    --cron-expression "0 2 * * *" --image ... --replica-timeout 1800
```

**Parameters and arguments:**

- `-n` — Name of the Container Apps job.
- `-g` — Name of the Azure resource group.
- `--environment` — Container Apps environment that hosts the app or job.
- `--trigger-type` — How a Container Apps job starts, such as by schedule.
- `--cron-expression` — Cron schedule that controls when the job runs.
- `--image` — Operating system image or container image to use.
- `--replica-timeout` — Maximum allowed run time for a job replica, in seconds.

**Purpose:** Create an environment for Azure Container Apps.

```bash
az containerapp env create
```

**Parameters:** None shown in the source.

**Purpose:** Create an Azure Container App and configure its image, ingress or scaling.

```bash
az containerapp create --min-replicas 0 --max-replicas 10 --ingress external --target-port 80
```

**Parameters and arguments:**

- `--min-replicas` — Minimum number of container app replicas.
- `--max-replicas` — Maximum number of container app replicas.
- `--ingress` — Control whether the app accepts internal or external incoming traffic.
- `--target-port` — Port inside the container to which ingress traffic is forwarded.

**PowerShell**

**Purpose:** Create an Azure Container App.

```powershell
New-AzContainerApp
```

**Parameters:** None shown in the source.

### 3.5. App Service

#### Plans and Applications

**Azure CLI**

**Purpose:** Create an App Service plan that provides compute resources for web apps.

```bash
az appservice plan create -n plan1 -g RG1 --sku S1 --is-linux
```

**Parameters and arguments:**

- `-n` — Name of the App Service plan.
- `-g` — Name of the Azure resource group.
- `--sku` — Pricing tier and size of the App Service plan.
- `--is-linux` — Create an App Service plan for Linux.

**Purpose:** Create a web app in an App Service plan.

```bash
az webapp create -n app1 -g RG1 --plan plan1 --runtime "DOTNETCORE:8.0"
```

**Parameters and arguments:**

- `-n` — Name of the web app.
- `-g` — Name of the Azure resource group.
- `--plan` — App Service plan that hosts the web app.
- `--runtime` — Programming language runtime and version used by the web app.

**Purpose:** List supported App Service application runtimes.

```bash
az webapp list-runtimes
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** Create an App Service plan.

```powershell
New-AzAppServicePlan -Name plan1 -ResourceGroupName RG1 -Location westeurope -Tier Standard -NumberofWorkers 2 -WorkerSize Small
```

**Parameters and arguments:**

- `-Name` — Name of the App Service plan.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-Tier` — App Service plan pricing tier.
- `-NumberofWorkers` — Number of App Service worker instances.
- `-WorkerSize` — Size of the App Service worker instance.

**Purpose:** Create an App Service web app.

```powershell
New-AzWebApp -Name app1 -ResourceGroupName RG1 -AppServicePlan plan1
```

**Parameters and arguments:**

- `-Name` — Name of the web app.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-AppServicePlan` — App Service plan that hosts the web app.

**Purpose:** Add an access restriction rule to a web app.

```powershell
Add-AzWebAppAccessRestrictionRule -ResourceGroupName RG1 -WebAppName app1 -Name office -Priority 100 -Action Allow -IpAddress 203.0.113.0/24
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-WebAppName` — Name of the App Service web app.
- `-Name` — Name of the access restriction rule.
- `-Priority` — Order in which the rule is evaluated; lower numbers have higher priority.
- `-Action` — Action to perform, such as allowing traffic, calling an operation or sending a notification.
- `-IpAddress` — IP address or IP range used by the rule or record.

**Purpose:** Create an App Service plan.

```powershell
New-AzAppServicePlan -Tier Standard -NumberofWorkers 2 -WorkerSize Small ...
```

**Parameters and arguments:**

- `-Tier` — App Service plan pricing tier.
- `-NumberofWorkers` — Number of App Service worker instances.
- `-WorkerSize` — Size of the App Service worker instance.

**Purpose:** Create an App Service web app.

```powershell
New-AzWebApp
```

**Parameters:** None shown in the source.

#### Scale

**Azure CLI**

**Purpose:** Change the size or number of workers in an App Service plan.

```bash
az appservice plan update -n plan1 -g RG1 --sku P1V3 --number-of-workers 3
```

**Parameters and arguments:**

- `-n` — Name of the App Service plan.
- `-g` — Name of the Azure resource group.
- `--sku` — Pricing tier and size of the App Service plan.
- `--number-of-workers` — Number of App Service worker instances.

**Purpose:** Create autoscale settings for a supported Azure resource.

```bash
az monitor autoscale create --resource plan1 --resource-type Microsoft.Web/serverfarms --min-count 2 --max-count 10 --count 2
```

**Parameters and arguments:**

- `--resource` — Resource that Azure Monitor will scale.
- `--resource-type` — Azure resource type used to identify the target.
- `--min-count` — Minimum number of instances allowed by autoscale.
- `--max-count` — Maximum number of instances allowed by autoscale.
- `--count` — Initial or default number of instances.

**Purpose:** Add a rule that changes instance capacity based on a metric.

```bash
az monitor autoscale rule create --condition "CpuPercentage > 70 avg 10m" --scale out 1
```

**Parameters and arguments:**

- `--condition` — Metric, operator, threshold, aggregation and time window for scaling.
- `--scale` — Scale out by the specified number of instances.

**PowerShell**

**Purpose:** Change App Service plan capacity or tier.

```powershell
Set-AzAppServicePlan -Name plan1 -ResourceGroupName RG1 -Tier PremiumV3 -WorkerSize Medium -NumberofWorkers 3
```

**Parameters and arguments:**

- `-Name` — Name of the App Service plan.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Tier` — App Service plan pricing tier.
- `-WorkerSize` — Size of the App Service worker instance.
- `-NumberofWorkers` — Number of App Service worker instances.

#### Application Settings

**Azure CLI**

**Purpose:** Create or update application configuration settings.

```bash
az webapp config appsettings set -n app1 -g RG1 --settings KEY=valor --slot-settings STICKY=1
```

**Parameters and arguments:**

- `-n` — Name of the web app.
- `-g` — Name of the Azure resource group.
- `--settings` — Application setting names and values.
- `--slot-settings` — Application settings that stay with the deployment slot.

**Purpose:** Create or update an application connection string.

```bash
az webapp config connection-string set --connection-string-type SQLAzure --settings Db="..."
```

**Parameters and arguments:**

- `--connection-string-type` — Type of connection string stored in the application.
- `--settings` — Connection string names and values.

**Purpose:** Change App Service configuration settings.

```bash
az webapp config set --always-on true --min-tls-version 1.2 --ftps-state Disabled
```

**Parameters and arguments:**

- `--always-on` — Keep the web application loaded when it is idle.
- `--min-tls-version` — Lowest TLS version accepted by the service.
- `--ftps-state` — Allowed FTP or FTPS access mode for the web app.

**Purpose:** Update the web app resource.

```bash
az webapp update --https-only true
```

**Parameters:** `--https-only` — Require HTTPS instead of plain HTTP.

**Purpose:** Create or update application configuration settings.

```bash
az webapp config appsettings set --settings K=v --slot-settings K
```

**Parameters and arguments:**

- `--settings` — Application setting names and values.
- `--slot-settings` — Application settings that stay with the deployment slot.

**PowerShell**

**Purpose:** Change configuration settings of an App Service web app.

```powershell
Set-AzWebApp -Name app1 -ResourceGroupName RG1 -AppSettings @{KEY="valor"} -HttpsOnly $true -AlwaysOn $true
```

**Parameters and arguments:**

- `-Name` — Name of the web app.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-AppSettings` — Application settings as key-value pairs.
- `-HttpsOnly` — Require HTTPS instead of plain HTTP.
- `-AlwaysOn` — Keep the web application loaded when it is idle.

**Purpose:** Select settings that stay with the deployment slot.

```powershell
Set-AzWebAppSlotConfigName -AppSettingNames STICKY
```

**Parameters:** `-AppSettingNames` — Names of application settings that remain with a deployment slot.

**Purpose:** Change configuration settings of an App Service web app.

```powershell
Set-AzWebApp -AppSettings @{K="v"}
```

**Parameters:** `-AppSettings` — Application settings as key-value pairs.

**Purpose:** Select settings that stay with the deployment slot.

```powershell
Set-AzWebAppSlotConfigName -AppSettingNames K
```

**Parameters:** `-AppSettingNames` — Names of application settings that remain with a deployment slot.

#### Deploy and View Logs

**Azure CLI**

**Purpose:** Deploy an application package to App Service.

```bash
az webapp deploy --src-path app.zip
```

**Parameters:** `--src-path` — Path to the application package to deploy.

**Purpose:** Create or deploy a web app with a simplified workflow.

```bash
az webapp up
```

**Parameters:** None shown in the source.

**Purpose:** Deploy an application package to App Service.

```bash
az webapp deploy -n app1 -g RG1 --src-path app.zip --type zip
```

**Parameters and arguments:**

- `-n` — Name of the web app.
- `-g` — Name of the Azure resource group.
- `--src-path` — Path to the application package to deploy.
- `--type` — Deployment package type, here a ZIP archive.

**Purpose:** Configure deployment from a source code repository.

```bash
az webapp deployment source config --repo-url ... --branch main
```

**Parameters and arguments:**

- `--repo-url` — URL of the Git repository used for deployment.
- `--branch` — Git branch used for deployment.

**Purpose:** Configure application logging.

```bash
az webapp log config --application-logging filesystem --level information
```

**Parameters and arguments:**

- `--application-logging` — Destination or mode for application logs.
- `--level` — Minimum application log level to collect.

**Purpose:** Stream current web app logs.

```bash
az webapp log tail
```

**Parameters:** None shown in the source.

**Purpose:** Restart a web app.

```bash
az webapp restart
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** Deploy an application package to App Service.

```powershell
Publish-AzWebApp -ResourceGroupName RG1 -Name app1 -ArchivePath app.zip
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the web app.
- `-ArchivePath` — Path to the application archive to deploy.

**Purpose:** Restart an App Service web app.

```powershell
Restart-AzWebApp
```

**Parameters:** None shown in the source.

**Purpose:** Deploy an application package to App Service.

```powershell
Publish-AzWebApp -ArchivePath app.zip
```

**Parameters:** `-ArchivePath` — Path to the application archive to deploy.

#### Slots and Traffic Routing

**Azure CLI**

**Purpose:** Create a deployment slot for testing or staging.

```bash
az webapp deployment slot create -n app1 -g RG1 --slot staging --configuration-source app1
```

**Parameters and arguments:**

- `-n` — Name of the web app.
- `-g` — Name of the Azure resource group.
- `--slot` — Name of the deployment slot.
- `--configuration-source` — App or slot whose settings are copied to the new slot.

**Purpose:** Swap the application and applicable settings between deployment slots.

```bash
az webapp deployment slot swap -n app1 -g RG1 --slot staging --target-slot production [--action preview]
```

**Parameters and arguments:**

- `-n` — Name of the web app.
- `-g` — Name of the Azure resource group.
- `--slot` — Name of the deployment slot.
- `--target-slot` — Slot that receives the deployment during the swap.
- `--action` — Swap operation to perform, such as preview.

**Purpose:** Send selected percentages of web traffic to deployment slots.

```bash
az webapp traffic-routing set --distribution staging=10
```

**Parameters:** `--distribution` — Percentage of web traffic sent to each deployment slot.

**Purpose:** Create a deployment slot for testing or staging.

```bash
az webapp deployment slot create --slot staging
```

**Parameters:** `--slot` — Name of the deployment slot.

**Purpose:** Swap the application and applicable settings between deployment slots.

```bash
az webapp deployment slot swap --slot staging --target-slot production
```

**Parameters and arguments:**

- `--slot` — Name of the deployment slot.
- `--target-slot` — Slot that receives the deployment during the swap.

**Purpose:** Swap the application and applicable settings between deployment slots.

```bash
az webapp deployment slot swap
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** Create a web app deployment slot.

```powershell
New-AzWebAppSlot -Name app1 -ResourceGroupName RG1 -Slot staging
```

**Parameters and arguments:**

- `-Name` — Name of the parent web app.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Slot` — Name of the deployment slot.

**Purpose:** Swap the application and applicable settings between deployment slots.

```powershell
Switch-AzWebAppSlot -SourceSlotName staging -DestinationSlotName production -Name app1 -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-SourceSlotName` — Source deployment slot for the swap.
- `-DestinationSlotName` — Slot that receives the deployment during the swap.
- `-Name` — Name of the web app that owns the slots.
- `-ResourceGroupName` — Name of the Azure resource group.

**Purpose:** Configure traffic routing between deployment slots.

```powershell
Add-AzWebAppTrafficRouting
```

**Parameters:** None shown in the source.

**Purpose:** Create a web app deployment slot.

```powershell
New-AzWebAppSlot
```

**Parameters:** None shown in the source.

**Purpose:** Swap the application and applicable settings between deployment slots.

```powershell
Switch-AzWebAppSlot -SourceSlotName staging -DestinationSlotName production
```

**Parameters and arguments:**

- `-SourceSlotName` — Source deployment slot for the swap.
- `-DestinationSlotName` — Slot that receives the deployment during the swap.

**Purpose:** Swap the application and applicable settings between deployment slots.

```powershell
Switch-AzWebAppSlot
```

**Parameters:** None shown in the source.

#### Domains and TLS

**Azure CLI**

**Purpose:** Add a custom hostname to a web app.

```bash
az webapp config hostname add --webapp-name app1 -g RG1 --hostname www.contoso.com
```

**Parameters and arguments:**

- `--webapp-name` — Name of the App Service web app.
- `-g` — Name of the Azure resource group.
- `--hostname` — Custom hostname(s) assigned to the web app.

**Purpose:** Upload a TLS certificate to App Service.

```bash
az webapp config ssl upload --certificate-file c.pfx --certificate-password ...
```

**Parameters and arguments:**

- `--certificate-file` — Path to the TLS certificate file.
- `--certificate-password` — Password that protects the certificate file.

**Purpose:** Bind a TLS certificate to a web app hostname.

```bash
az webapp config ssl bind --certificate-thumbprint <t> --ssl-type SNI
```

**Parameters and arguments:**

- `--certificate-thumbprint` — Fingerprint used to select the TLS certificate.
- `--ssl-type` — TLS binding type, such as SNI or IP-based TLS.

**Purpose:** Create an App Service managed certificate for a custom hostname.

```bash
az webapp config ssl create
```

**Parameters:** None shown in the source.

**Purpose:** Import a TLS certificate from Azure Key Vault into App Service.

```bash
az webapp config ssl import --key-vault kv1 --key-vault-certificate-name cert1
```

**Parameters and arguments:**

- `--key-vault` — Key vault containing the certificate.
- `--key-vault-certificate-name` — Name of the certificate in Key Vault.

**Purpose:** Add a custom hostname to a web app.

```bash
az webapp config hostname add --hostname www.contoso.com
```

**Parameters:** `--hostname` — Custom hostname(s) assigned to the web app.

**PowerShell**

**Purpose:** Change configuration settings of an App Service web app.

```powershell
Set-AzWebApp -HostNames @("www.contoso.com","app1.azurewebsites.net")
```

**Parameters:** `-HostNames` — Custom hostname(s) assigned to the web app.

**Purpose:** Bind a TLS certificate to a web app hostname.

```powershell
New-AzWebAppSSLBinding -Name www.contoso.com -ResourceGroupName RG1 -Thumbprint <t> -SslState SniEnabled -WebAppName app1
```

**Parameters and arguments:**

- `-Name` — Custom hostname to bind to the TLS certificate.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Thumbprint` — Fingerprint used to select the TLS certificate.
- `-SslState` — TLS binding type, such as SNI or IP-based TLS.
- `-WebAppName` — Name of the App Service web app.

**Purpose:** Bind a TLS certificate to a web app hostname.

```powershell
New-AzWebAppSSLBinding
```

**Parameters:** None shown in the source.

#### Backup and Restore

**Azure CLI**

**Purpose:** Create a web app backup in a storage container.

```bash
az webapp config backup create -n app1 -g RG1 --container-url "<sas>" --backup-name b1
```

**Parameters and arguments:**

- `-n` — Name of the web app.
- `-g` — Name of the Azure resource group.
- `--container-url` — URL of the storage container used to store backups.
- `--backup-name` — Name of the web app backup.

**Purpose:** Change the schedule or retention of web app backups.

```bash
az webapp config backup update --frequency 1d --retain-one true --retention 30
```

**Parameters and arguments:**

- `--frequency` — How often to run scheduled backups.
- `--retain-one` — Keep at least one backup even after its normal retention period.
- `--retention` — Number of days to retain backups or logs.

**Purpose:** Restore a web app from a backup.

```bash
az webapp config backup restore
```

**Parameters:** None shown in the source.

**Purpose:** Original shorthand for listing or restoring web app snapshots.

```bash
az webapp config snapshot list / restore
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** Create a backup of an App Service web app.

```powershell
New-AzWebAppBackup -Name app1 -ResourceGroupName RG1 -StorageAccountUrl "<sas>"
```

**Parameters and arguments:**

- `-Name` — Name of the web app to back up.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-StorageAccountUrl` — Storage URL used for the backup.

**Purpose:** Change the schedule and retention of App Service backups.

```powershell
Edit-AzWebAppBackupConfiguration -FrequencyInterval 1 -FrequencyUnit Day -RetentionPeriodInDays 30
```

**Parameters and arguments:**

- `-FrequencyInterval` — Number of time units between scheduled backups.
- `-FrequencyUnit` — Time unit used by the backup schedule.
- `-RetentionPeriodInDays` — Number of days to retain backups or logs.

**Purpose:** Restore an App Service web app backup.

```powershell
Restore-AzWebAppBackup
```

**Parameters:** None shown in the source.

#### Networking and Access

**Azure CLI**

**Purpose:** Enable outbound VNet integration for the web app.

```bash
az webapp vnet-integration add -n app1 -g RG1 --vnet vnet1 --subnet sub-apps
```

**Parameters and arguments:**

- `-n` — Name of the web app.
- `-g` — Name of the Azure resource group.
- `--vnet` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.

**Purpose:** Add a network access restriction to a web app.

```bash
az webapp config access-restriction add -n app1 -g RG1 --rule-name office --action Allow --ip-address 203.0.113.0/24 --priority 100
```

**Parameters and arguments:**

- `-n` — Name of the web app.
- `-g` — Name of the Azure resource group.
- `--rule-name` — Name of the access restriction or other rule.
- `--action` — Allow or deny incoming requests that match the restriction.
- `--ip-address` — IP address or IP range used by the rule or record.
- `--priority` — Order in which the rule is evaluated; lower numbers have higher priority.

**Purpose:** Create a private endpoint to access a service through a private IP address.

```bash
az network private-endpoint create ... --group-id sites
```

**Parameters:** `--group-id` — Private Link subresource to connect to, such as blob or sites.

**Purpose:** Add a Hybrid Connection so the app can reach a remote TCP service.

```bash
az webapp hybrid-connection add
```

**Parameters:** None shown in the source.

## 4. Virtual Networks

### 4.1. VNet, IP, NIC, Peering and Routes

#### VNets and Subnets

**Azure CLI**

**Purpose:** Create an Azure virtual network.

```bash
az network vnet create -g RG1 -n vnet1 --address-prefixes 10.0.0.0/16 --subnet-name sub1 --subnet-prefixes 10.0.1.0/24
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual network.
- `--address-prefixes` — IP address range(s) in CIDR notation.
- `--subnet-name` — Subnet name, ID or object where the resource is placed.
- `--subnet-prefixes` — IP address ranges assigned to the new subnet.

**Purpose:** Create a subnet inside a virtual network.

```bash
az network vnet subnet create -g RG1 --vnet-name vnet1 -n sub2 --address-prefixes 10.0.2.0/24
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `-n` — Name of the subnet.
- `--address-prefixes` — IP address range(s) in CIDR notation.

**Purpose:** Original shorthand for creating or updating a subnet.

```bash
az network vnet subnet create / update
```

**Parameters:** None shown in the source.

**Purpose:** Update a virtual network, for example its DNS servers.

```bash
az network vnet update --dns-servers 10.0.0.4
```

**Parameters:** `--dns-servers` — IP addresses of the DNS servers used by the virtual network.

**PowerShell**

**Purpose:** Build a subnet configuration and create a virtual network containing it.

```powershell
$sub = New-AzVirtualNetworkSubnetConfig -Name sub1 -AddressPrefix 10.0.1.0/24; New-AzVirtualNetwork -Name vnet1 -ResourceGroupName RG1 -Location westeurope -AddressPrefix 10.0.0.0/16 -Subnet $sub
```

**Parameters and arguments:**

- `-Name` — Names of the subnet and virtual network in their respective cmdlets.
- `-AddressPrefix` — IP address range(s) in CIDR notation.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-Subnet` — Subnet name, ID or object where the resource is placed.

**Purpose:** Add a subnet to a VNet configuration and save the VNet changes.

```powershell
Add-AzVirtualNetworkSubnetConfig ... ; Set-AzVirtualNetwork
```

**Parameters:** None shown in the source.

**Purpose:** Create a public IP address resource.

```powershell
New-AzPublicIpAddress -Name pip1 -ResourceGroupName RG1 -Location westeurope -Sku Standard -AllocationMethod Static -Zone 1,2,3
```

**Parameters and arguments:**

- `-Name` — Name of the public IP address resource.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `-AllocationMethod` — Choose whether an IP address is static or dynamic.
- `-Zone` — Availability zone number(s) for the resource.

**Purpose:** Create a VNet and define a subnet as part of its configuration.

```powershell
New-AzVirtualNetwork -AddressPrefix 10.0.0.0/16 -Subnet (New-AzVirtualNetworkSubnetConfig -Name sub1 -AddressPrefix 10.0.1.0/24)
```

**Parameters and arguments:**

- `-AddressPrefix` — IP address range(s) in CIDR notation.
- `-Subnet` — Subnet name, ID or object where the resource is placed.
- `-Name` — Name of the subnet.

**Purpose:** Add a subnet to a VNet configuration.

```powershell
Add-AzVirtualNetworkSubnetConfig
```

**Parameters:** None shown in the source.

**Purpose:** Change settings of a subnet in a VNet configuration.

```powershell
Set-AzVirtualNetworkSubnetConfig
```

**Parameters:** None shown in the source.

**Purpose:** Save changes to a VNet configuration.

```powershell
Set-AzVirtualNetwork
```

**Parameters:** None shown in the source.

**Purpose:** Set the DNS server address in the VNet configuration object.

```powershell
$vnet.DhcpOptions.DnsServers = @("10.0.0.4")
```

**Parameters:** `$vnet.DhcpOptions.DnsServers` — DNS server list in the VNet configuration object.

**Purpose:** Create a public IP address resource.

```powershell
New-AzPublicIpAddress -Sku Standard -AllocationMethod Static -Zone 1,2,3
```

**Parameters and arguments:**

- `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `-AllocationMethod` — Choose whether an IP address is static or dynamic.
- `-Zone` — Availability zone number(s) for the resource.

**Original Command Fragments**

**Purpose:** Original parameter fragment for vnets and subnets.

```text
--network-security-group
```

**Parameters:** `--network-security-group` — Network security group to apply or manage.

**Purpose:** Original parameter fragment for vnets and subnets.

```text
--route-table
```

**Parameters:** `--route-table` — Route table to create, update or associate with a subnet.

**Purpose:** Original parameter fragment for vnets and subnets.

```text
--service-endpoints
```

**Parameters:** `--service-endpoints` — Azure service endpoint(s) enabled on the subnet.

**Purpose:** Original parameter fragment for vnets and subnets.

```text
--delegations
```

**Parameters:** `--delegations` — Azure service that is allowed to manage resources inside the subnet.

**Purpose:** Original parameter fragment for vnets and subnets.

```text
--nat-gateway
```

**Parameters:** `--nat-gateway` — NAT gateway to associate with the subnet.

**Purpose:** Original parameter fragment for vnets and subnets.

```text
--default-outbound false
```

**Parameters:** `--default-outbound` — Disable default outbound access; an explicit outbound method is needed for internet access.

#### Routes

**Azure CLI**

**Purpose:** Change subnet settings, such as route tables, NSGs or NAT gateways.

```bash
az network vnet subnet update -g RG1 --vnet-name vnet1 -n sub1 --network-security-group nsg1 --route-table rt1 --delegations Microsoft.Web/serverFarms --default-outbound false
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `-n` — Name of the subnet.
- `--network-security-group` — Network security group to apply or manage.
- `--route-table` — Route table to create, update or associate with a subnet.
- `--delegations` — Azure service that is allowed to manage resources inside the subnet.
- `--default-outbound` — Disable default outbound access; an explicit outbound method is needed for internet access.

**Purpose:** Create an Azure route table.

```bash
az network route-table create -g RG1 -n rt1 --disable-bgp-route-propagation true
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the route table.
- `--disable-bgp-route-propagation` — Prevent routes learned through BGP from being added to the route table.

**Purpose:** Create a user-defined route in a route table.

```bash
az network route-table route create -g RG1 --route-table-name rt1 -n toNVA --address-prefix 0.0.0.0/0 --next-hop-type VirtualAppliance --next-hop-ip-address 10.0.100.4
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--route-table-name` — Route table to create, update or associate with a subnet.
- `-n` — Name of the route.
- `--address-prefix` — IP address range(s) in CIDR notation.
- `--next-hop-type` — Type of destination to which the route forwards traffic.
- `--next-hop-ip-address` — IP address of the next hop, such as a virtual appliance.

**Purpose:** Change subnet settings, such as route tables, NSGs or NAT gateways.

```bash
az network vnet subnet update ... --route-table rt1
```

**Parameters:** `--route-table` — Route table to create, update or associate with a subnet.

**Purpose:** Create an Azure route table.

```bash
az network route-table create -n rt1 --disable-bgp-route-propagation true
```

**Parameters and arguments:**

- `-n` — Name of the route table.
- `--disable-bgp-route-propagation` — Prevent routes learned through BGP from being added to the route table.

**Purpose:** Create a user-defined route in a route table.

```bash
az network route-table route create --route-table-name rt1 -n toNVA --address-prefix 0.0.0.0/0 --next-hop-type VirtualAppliance --next-hop-ip-address 10.0.100.4
```

**Parameters and arguments:**

- `--route-table-name` — Route table to create, update or associate with a subnet.
- `-n` — Name of the route.
- `--address-prefix` — IP address range(s) in CIDR notation.
- `--next-hop-type` — Type of destination to which the route forwards traffic.
- `--next-hop-ip-address` — IP address of the next hop, such as a virtual appliance.

**PowerShell**

**Purpose:** Update subnet settings such as the NSG, route table and delegation, then save them.

```powershell
Set-AzVirtualNetworkSubnetConfig -VirtualNetwork $vnet -Name sub1 -AddressPrefix ... -NetworkSecurityGroup $nsg -RouteTable $rt -Delegation $d; Set-AzVirtualNetwork
```

**Parameters and arguments:**

- `-VirtualNetwork` — Virtual network name, ID or object used by the operation.
- `-Name` — Name of the subnet to update.
- `-AddressPrefix` — IP address range(s) in CIDR notation.
- `-NetworkSecurityGroup` — Network security group to apply or manage.
- `-RouteTable` — Route table to create, update or associate with a subnet.
- `-Delegation` — Azure service that is allowed to manage resources inside the subnet.

**Purpose:** Create an Azure route table.

```powershell
New-AzRouteTable -Name rt1 -ResourceGroupName RG1 -Location westeurope -DisableBgpRoutePropagation
```

**Parameters and arguments:**

- `-Name` — Name of the route table.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-DisableBgpRoutePropagation` — Prevent routes learned through BGP from being added to the route table.

**Purpose:** Add a default route through a virtual appliance and save the route table.

```powershell
Add-AzRouteConfig -RouteTable $rt -Name toNVA -AddressPrefix 0.0.0.0/0 -NextHopType VirtualAppliance -NextHopIpAddress 10.0.100.4; Set-AzRouteTable
```

**Parameters and arguments:**

- `-RouteTable` — Route table to create, update or associate with a subnet.
- `-Name` — Name of the user-defined route.
- `-AddressPrefix` — IP address range(s) in CIDR notation.
- `-NextHopType` — Type of destination to which the route forwards traffic.
- `-NextHopIpAddress` — IP address of the next hop, such as a virtual appliance.

**Purpose:** Create an Azure route table.

```powershell
New-AzRouteTable -DisableBgpRoutePropagation
```

**Parameters:** `-DisableBgpRoutePropagation` — Prevent routes learned through BGP from being added to the route table.

**Purpose:** Illustrate adding a default route through a virtual appliance and saving the table.

```powershell
Add-AzRouteConfig -Name toNVA -AddressPrefix 0.0.0.0/0 -NextHopType VirtualAppliance -NextHopIpAddress 10.0.100.4; Set-AzRouteTable
```

**Parameters and arguments:**

- `-Name` — Name of the user-defined route.
- `-AddressPrefix` — IP address range(s) in CIDR notation.
- `-NextHopType` — Type of destination to which the route forwards traffic.
- `-NextHopIpAddress` — IP address of the next hop, such as a virtual appliance.

#### Public IPs and NICs

**Azure CLI**

**Purpose:** Create a public IP address resource.

```bash
az network public-ip create -g RG1 -n pip1 --sku Standard --allocation-method Static --zone 1 2 3 --dns-name app1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the public IP address resource.
- `--sku` — Public IP address SKU, such as Standard.
- `--allocation-method` — Choose whether an IP address is static or dynamic.
- `--zone` — Availability zone number(s) for the resource.
- `--dns-name` — DNS label used to form the public DNS name.

**Purpose:** Create a network interface for a virtual machine.

```bash
az network nic create -g RG1 -n nic1 --vnet-name vnet1 --subnet sub1 --public-ip-address pip1 --ip-forwarding true
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the network interface.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.
- `--public-ip-address` — Public IP address resource(s) to associate with the service or NIC.
- `--ip-forwarding` — Allow the network interface to forward traffic for other addresses.

**Purpose:** Change the IP configuration of a network interface.

```bash
az network nic ip-config update -g RG1 --nic-name nic1 -n ipconfig1 --private-ip-address 10.0.1.10
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--nic-name` — Name of the network interface.
- `-n` — Name of the NIC IP configuration.
- `--private-ip-address` — Private IP address assigned to the IP configuration.

**Purpose:** Show the private IP address from the first NIC IP configuration.

```bash
az network nic show -g RG1 -n nic1 --query "ipConfigurations[0].privateIPAddress" -o tsv
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the network interface.
- `--query` — JMESPath expression used to filter or format the returned JSON.
- `-o` — Output format, such as table, JSON or TSV.
- `ipConfigurations[0].privateIPAddress` — Select the private IP from the first NIC IP configuration.

**Purpose:** Create a public IP address resource.

```bash
az network public-ip create -n pip1 --sku Standard --allocation-method Static --zone 1 2 3 --dns-name app1
```

**Parameters and arguments:**

- `-n` — Name of the public IP address resource.
- `--sku` — Public IP address SKU, such as Standard.
- `--allocation-method` — Choose whether an IP address is static or dynamic.
- `--zone` — Availability zone number(s) for the resource.
- `--dns-name` — DNS label used to form the public DNS name.

**Purpose:** Create a network interface for a virtual machine.

```bash
az network nic create --vnet-name vnet1 --subnet sub1 --public-ip-address pip1 --ip-forwarding true
```

**Parameters and arguments:**

- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.
- `--public-ip-address` — Public IP address resource(s) to associate with the service or NIC.
- `--ip-forwarding` — Allow the network interface to forward traffic for other addresses.

**Purpose:** Change the IP configuration of a network interface.

```bash
az network nic ip-config update --private-ip-address 10.0.1.10
```

**Parameters:** `--private-ip-address` — Private IP address assigned to the IP configuration.

**PowerShell**

**Purpose:** Create a network interface.

```powershell
New-AzNetworkInterface -Name nic1 ... -SubnetId <id> -PublicIpAddressId <id> -EnableIPForwarding
```

**Parameters and arguments:**

- `-Name` — Name of the network interface.
- `-SubnetId` — Subnet name, ID or object where the resource is placed.
- `-PublicIpAddressId` — Public IP address resource(s) to associate with the service or NIC.
- `-EnableIPForwarding` — Allow the network interface to forward traffic for other addresses.

**Purpose:** Set static private IP allocation on the NIC and save the changes.

```powershell
$nic.IpConfigurations[0].PrivateIpAllocationMethod = "Static"; Set-AzNetworkInterface
```

**Parameters:** `PrivateIpAllocationMethod` — NIC IP allocation setting changed to Static.

**Purpose:** Create a network interface.

```powershell
New-AzNetworkInterface -EnableIPForwarding
```

**Parameters:** `-EnableIPForwarding` — Allow the network interface to forward traffic for other addresses.

**Purpose:** Change the NIC private IP configuration and save it.

```powershell
Set-AzNetworkInterfaceIpConfig -PrivateIpAddress 10.0.1.10; Set-AzNetworkInterface
```

**Parameters:** `-PrivateIpAddress` — Private IP address assigned to the IP configuration.

**Purpose:** Read the private IP address from the first NIC IP configuration.

```powershell
(Get-AzNetworkInterface ...).IpConfigurations[0].PrivateIpAddress
```

**Parameters:** `.IpConfigurations[0].PrivateIpAddress` — Private IP address of the first NIC IP configuration.

#### Peering

**Azure CLI**

**Purpose:** Create a peering connection between virtual networks.

```bash
az network vnet peering create -g RG1 -n hub-to-spoke --vnet-name hub --remote-vnet spoke --allow-vnet-access --allow-gateway-transit
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the VNet peering.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--remote-vnet` — Remote virtual network to connect through peering.
- `--allow-vnet-access` — Allow communication between the peered VNets.
- `--allow-gateway-transit` — Allow the remote VNet to use this VNet's gateway.

**Purpose:** Create a peering connection between virtual networks.

```bash
az network vnet peering create -g RG1 -n spoke-to-hub --vnet-name spoke --remote-vnet hub --allow-vnet-access --allow-forwarded-traffic --use-remote-gateways
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the VNet peering.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--remote-vnet` — Remote virtual network to connect through peering.
- `--allow-vnet-access` — Allow communication between the peered VNets.
- `--allow-forwarded-traffic` — Allow traffic forwarded from another network through the peering.
- `--use-remote-gateways` — Allow this VNet to use a gateway in the peered VNet.

**Purpose:** List the peerings of a virtual network.

```bash
az network vnet peering list
```

**Parameters:** None shown in the source.

**Purpose:** Synchronize a peering after changes to remote VNet address spaces.

```bash
az network vnet peering sync
```

**Parameters:** None shown in the source.

**Purpose:** Create a peering connection between virtual networks.

```bash
az network vnet peering create -n hub-spoke --vnet-name hub --remote-vnet spoke --allow-vnet-access --allow-gateway-transit
```

**Parameters and arguments:**

- `-n` — Name of the VNet peering.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--remote-vnet` — Remote virtual network to connect through peering.
- `--allow-vnet-access` — Allow communication between the peered VNets.
- `--allow-gateway-transit` — Allow the remote VNet to use this VNet's gateway.

**PowerShell**

**Purpose:** Create a peering connection to another virtual network.

```powershell
Add-AzVirtualNetworkPeering -Name hub-to-spoke -VirtualNetwork $hub -RemoteVirtualNetworkId $spoke.Id -AllowGatewayTransit
```

**Parameters and arguments:**

- `-Name` — Name of the peering connection.
- `-VirtualNetwork` — Virtual network name, ID or object used by the operation.
- `-RemoteVirtualNetworkId` — Remote virtual network to connect through peering.
- `-AllowGatewayTransit` — Allow the remote VNet to use this VNet's gateway.

**Purpose:** Create a peering connection to another virtual network.

```powershell
Add-AzVirtualNetworkPeering -Name spoke-to-hub -VirtualNetwork $spoke -RemoteVirtualNetworkId $hub.Id -UseRemoteGateways -AllowForwardedTraffic
```

**Parameters and arguments:**

- `-Name` — Name of the peering connection.
- `-VirtualNetwork` — Virtual network name, ID or object used by the operation.
- `-RemoteVirtualNetworkId` — Remote virtual network to connect through peering.
- `-UseRemoteGateways` — Allow this VNet to use a gateway in the peered VNet.
- `-AllowForwardedTraffic` — Allow traffic forwarded from another network through the peering.

**Purpose:** Get VNet peering information.

```powershell
Get-AzVirtualNetworkPeering
```

**Parameters:** None shown in the source.

**Purpose:** Create a peering connection to another virtual network.

```powershell
Add-AzVirtualNetworkPeering -Name hub-spoke -VirtualNetwork $hub -RemoteVirtualNetworkId $spoke.Id -AllowGatewayTransit
```

**Parameters and arguments:**

- `-Name` — Name of the peering connection.
- `-VirtualNetwork` — Virtual network name, ID or object used by the operation.
- `-RemoteVirtualNetworkId` — Remote virtual network to connect through peering.
- `-AllowGatewayTransit` — Allow the remote VNet to use this VNet's gateway.

**Original Command Fragments**

**Purpose:** Original parameter fragment for peering.

```text
--use-remote-gateways --allow-forwarded-traffic
```

**Parameters and arguments:**

- `--use-remote-gateways` — Allow this VNet to use a gateway in the peered VNet.
- `--allow-forwarded-traffic` — Allow traffic forwarded from another network through the peering.

**Purpose:** Original parameter fragment for peering.

```text
-UseRemoteGateways -AllowForwardedTraffic
```

**Parameters and arguments:**

- `-UseRemoteGateways` — Allow this VNet to use a gateway in the peered VNet.
- `-AllowForwardedTraffic` — Allow traffic forwarded from another network through the peering.

#### Troubleshooting

**Azure CLI**

**Purpose:** Show the security rules that apply to a network interface.

```bash
az network nic list-effective-nsg
```

**Parameters:** None shown in the source.

**Purpose:** Show effective routes for a network interface.

```bash
az network nic show-effective-route-table
```

**Parameters:** None shown in the source.

**Purpose:** Show effective routes for a network interface.

```bash
az network nic show-effective-route-table -g RG1 -n nic1 -o table
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the network interface.
- `-o` — Output format, such as table, JSON or TSV.

**Purpose:** Show the security rules that apply to a network interface.

```bash
az network nic list-effective-nsg -g RG1 -n nic1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the network interface.

**Purpose:** Check whether NSG rules allow or deny a specific traffic flow.

```bash
az network watcher test-ip-flow --vm vm1 -g RG1 --direction Inbound --protocol TCP --local 10.0.1.4:3389 --remote 203.0.113.5:60000
```

**Parameters and arguments:**

- `--vm` — Target virtual machine name or object.
- `-g` — Name of the Azure resource group.
- `--direction` — Inbound or outbound direction of the traffic to test.
- `--protocol` — Transport or application protocol used by the rule or test.
- `--local` — Local IP address and port for the IP flow test.
- `--remote` — Remote IP address and port for the IP flow test.

**Purpose:** Identify the next hop used to reach a destination IP address.

```bash
az network watcher show-next-hop --vm vm1 -g RG1 --source-ip 10.0.1.4 --dest-ip 10.1.0.4
```

**Parameters and arguments:**

- `--vm` — Target virtual machine name or object.
- `-g` — Name of the Azure resource group.
- `--source-ip` — Source IP address used for the next-hop test.
- `--dest-ip` — Destination IP address or port for the network test.

**PowerShell**

**Purpose:** Show the effective routes applied to a network interface.

```powershell
Get-AzEffectiveRouteTable -NetworkInterfaceName nic1 -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-NetworkInterfaceName` — Name of the network interface.
- `-ResourceGroupName` — Name of the Azure resource group.

**Purpose:** Show effective NSG rules for a network interface.

```powershell
Get-AzEffectiveNetworkSecurityGroup
```

**Parameters:** None shown in the source.

**Purpose:** Check whether NSG rules allow or deny a specific traffic flow.

```powershell
Test-AzNetworkWatcherIPFlow -NetworkWatcher $nw -TargetVirtualMachineId <id> -Direction Inbound -Protocol TCP -LocalIPAddress 10.0.1.4 -LocalPort 3389 -RemoteIPAddress 203.0.113.5 -RemotePort 60000
```

**Parameters and arguments:**

- `-NetworkWatcher` — Network Watcher object used for the diagnostic operation.
- `-TargetVirtualMachineId` — Resource ID of the target resource or VM.
- `-Direction` — Direction of the operation, such as inbound or outbound traffic.
- `-Protocol` — Transport or application protocol used by the rule or test.
- `-LocalIPAddress` — Local NIC IP address in an IP flow test.
- `-LocalPort` — Local port in an IP flow test.
- `-RemoteIPAddress` — Remote IP address for the IP flow test.
- `-RemotePort` — Remote port used in the IP flow test.

**Purpose:** Determine the next hop for traffic from a VM to a destination.

```powershell
Get-AzNetworkWatcherNextHop
```

**Parameters:** None shown in the source.

**Purpose:** Show the effective routes applied to a network interface.

```powershell
Get-AzEffectiveRouteTable
```

**Parameters:** None shown in the source.

#### NAT Gateway

**Azure CLI**

**Purpose:** Create a NAT gateway for outbound connectivity from subnets.

```bash
az network nat gateway create -g RG1 -n nat1 --public-ip-addresses pip-nat --idle-timeout 10
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the NAT gateway.
- `--public-ip-addresses` — Public IP address resource(s) to associate with the service or NIC.
- `--idle-timeout` — Time in minutes before an idle connection closes.

**Purpose:** Change subnet settings, such as route tables, NSGs or NAT gateways.

```bash
az network vnet subnet update ... --nat-gateway nat1
```

**Parameters:** `--nat-gateway` — NAT gateway to associate with the subnet.

**PowerShell**

**Purpose:** Create a NAT gateway for subnet outbound connectivity.

```powershell
New-AzNatGateway -Name nat1 -ResourceGroupName RG1 -Location westeurope -Sku Standard -PublicIpAddress $pip
```

**Parameters and arguments:**

- `-Name` — Name of the NAT gateway.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `-PublicIpAddress` — Public IP address resource(s) to associate with the service or NIC.

**Original Command Fragments**

**Purpose:** Original parameter fragment for nat gateway.

```text
-NatGateway
```

**Parameters:** `-NatGateway` — NAT gateway to associate with the subnet.

### 4.2. NSG, ASG, Bastion and Private Endpoints

#### Bastion

**Azure CLI**

**Purpose:** Open an RDP session to a VM through Azure Bastion.

```bash
az network bastion rdp
```

**Parameters:** None shown in the source.

**Purpose:** Create a subnet inside a virtual network.

```bash
az network vnet subnet create -g RG1 --vnet-name vnet1 -n AzureBastionSubnet --address-prefixes 10.0.255.0/26
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `-n` — Name of the subnet.
- `--address-prefixes` — IP address range(s) in CIDR notation.

**Purpose:** Create Azure Bastion for private VM access.

```bash
az network bastion create -g RG1 -n bas1 --vnet-name vnet1 --public-ip-address pip-bas --sku Standard --scale-units 4 --enable-tunneling true
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the Bastion resource.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--public-ip-address` — Public IP address resource(s) to associate with the service or NIC.
- `--sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `--scale-units` — Number of Bastion scale units.
- `--enable-tunneling` — Enable native client tunneling through Azure Bastion.

**Purpose:** Create Azure Bastion for private VM access.

```bash
az network bastion create -n bas1 --vnet-name vnet1 --public-ip-address pip-bas --sku Standard
```

**Parameters and arguments:**

- `-n` — Name of the Bastion resource.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--public-ip-address` — Public IP address resource(s) to associate with the service or NIC.
- `--sku` — Service SKU, which sets the supported features, capacity or redundancy.

**PowerShell**

**Purpose:** Create an Azure Bastion resource.

```powershell
New-AzBastion -ResourceGroupName RG1 -Name bas1 -PublicIpAddressRgName RG1 -PublicIpAddressName pip-bas -VirtualNetworkRgName RG1 -VirtualNetworkName vnet1 -Sku Standard -ScaleUnit 4
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the Bastion resource.
- `-PublicIpAddressRgName` — Resource group that contains the public IP address.
- `-PublicIpAddressName` — Public IP address resource(s) to associate with the service or NIC.
- `-VirtualNetworkRgName` — Resource group containing the virtual network.
- `-VirtualNetworkName` — Virtual network name, ID or object used by the operation.
- `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `-ScaleUnit` — Number of Bastion scale units.

**Purpose:** Create an Azure Bastion resource.

```powershell
New-AzBastion -Sku Standard ...
```

**Parameters:** `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.

**Other Tools**

**Purpose:** Open the Windows Remote Desktop Connection client.

```bat
mstsc
```

**Parameters:** None shown in the source.

**Purpose:** Open the SSH client for secure remote access.

```bash
ssh
```

**Parameters:** None shown in the source.

#### NSGs and Rules

**Azure CLI**

**Purpose:** Create a network security group.

```bash
az network nsg create -g RG1 -n nsg1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the network security group.

**Purpose:** Create a network security rule to allow or deny traffic.

```bash
az network nsg rule create -g RG1 --nsg-name nsg1 -n AllowRDP --priority 100 --direction Inbound --access Allow --protocol Tcp --source-address-prefixes 203.0.113.0/24 --destination-port-ranges 3389
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--nsg-name` — Network security group to apply or manage.
- `-n` — Name of the network security rule.
- `--priority` — Order in which the rule is evaluated; lower numbers have higher priority.
- `--direction` — Direction of the operation, such as inbound or outbound traffic.
- `--access` — Allow or deny the network traffic.
- `--protocol` — Transport or application protocol used by the rule or test.
- `--source-address-prefixes` — Source IP range or service tag for the NSG rule.
- `--destination-port-ranges` — Destination port or range of ports for the NSG rule.

**Purpose:** Update an existing network security rule.

```bash
az network nsg rule update -g RG1 --nsg-name nsg1 -n AllowRDP --access Deny
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--nsg-name` — Network security group to apply or manage.
- `-n` — Name of the network security rule.
- `--access` — Allow or deny the network traffic.

**Purpose:** List network security rules.

```bash
az network nsg rule list -g RG1 --nsg-name nsg1 --include-default -o table
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--nsg-name` — Network security group to apply or manage.
- `--include-default` — Include built-in default NSG rules in the results.
- `-o` — Output format, such as table, JSON or TSV.

**Purpose:** Create a network security group.

```bash
az network nsg create -n nsg1
```

**Parameters:** `-n` — Name of the network security group.

**Purpose:** Create a network security rule to allow or deny traffic.

```bash
az network nsg rule create --nsg-name nsg1 -n AllowRDP --priority 100 --direction Inbound --access Allow --protocol Tcp --source-address-prefixes 203.0.113.0/24 --destination-port-ranges 3389
```

**Parameters and arguments:**

- `--nsg-name` — Network security group to apply or manage.
- `-n` — Name of the network security rule.
- `--priority` — Order in which the rule is evaluated; lower numbers have higher priority.
- `--direction` — Direction of the operation, such as inbound or outbound traffic.
- `--access` — Allow or deny the network traffic.
- `--protocol` — Transport or application protocol used by the rule or test.
- `--source-address-prefixes` — Source IP range or service tag for the NSG rule.
- `--destination-port-ranges` — Destination port or range of ports for the NSG rule.

**Purpose:** List network security rules.

```bash
az network nsg rule list --include-default
```

**Parameters:** `--include-default` — Include built-in default NSG rules in the results.

**Purpose:** Create a NAT gateway for outbound connectivity from subnets.

```bash
az network nat gateway create -n nat1 --public-ip-addresses pip-nat
```

**Parameters and arguments:**

- `-n` — Name of the NAT gateway.
- `--public-ip-addresses` — Public IP address resource(s) to associate with the service or NIC.

**PowerShell**

**Purpose:** Build an inbound RDP allow rule and create an NSG with that rule.

```powershell
$r = New-AzNetworkSecurityRuleConfig -Name AllowRDP -Priority 100 -Direction Inbound -Access Allow -Protocol Tcp -SourceAddressPrefix 203.0.113.0/24 -SourcePortRange * -DestinationAddressPrefix * -DestinationPortRange 3389; New-AzNetworkSecurityGroup -Name nsg1 -ResourceGroupName RG1 -Location westeurope -SecurityRules $r
```

**Parameters and arguments:**

- `-Name` — Names of the security rule and NSG in their respective cmdlets.
- `-Priority` — Order in which the rule is evaluated; lower numbers have higher priority.
- `-Direction` — Direction of the operation, such as inbound or outbound traffic.
- `-Access` — Allow or deny the network traffic.
- `-Protocol` — Transport or application protocol used by the rule or test.
- `-SourceAddressPrefix` — Source IP range or service tag for the NSG rule.
- `-SourcePortRange` — Source port or port range for the NSG rule.
- `-DestinationAddressPrefix` — Destination IP range or service tag for a network security rule.
- `-DestinationPortRange` — Destination port or range of ports for the NSG rule.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-SecurityRules` — NSG rule configuration objects to include in the NSG.

**Purpose:** Read an NSG, change the existing RDP rule to deny traffic and save the NSG.

```powershell
$nsg = Get-AzNetworkSecurityGroup -Name nsg1 -ResourceGroupName RG1; Set-AzNetworkSecurityRuleConfig -NetworkSecurityGroup $nsg -Name AllowRDP -Access Deny ...; Set-AzNetworkSecurityGroup -NetworkSecurityGroup $nsg
```

**Parameters and arguments:**

- `-Name` — Names of the existing NSG and security rule.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-NetworkSecurityGroup` — Network security group to apply or manage.
- `-Access` — Allow or deny the network traffic.

**Purpose:** Read security rules in an NSG configuration.

```powershell
Get-AzNetworkSecurityRuleConfig -DefaultRules
```

**Parameters:** `-DefaultRules` — Include the default network security group rules.

**Purpose:** Create an NSG with a configuration that allows inbound RDP from the specified source range.

```powershell
New-AzNetworkSecurityGroup -SecurityRules (New-AzNetworkSecurityRuleConfig -Name AllowRDP -Priority 100 -Direction Inbound -Access Allow -Protocol Tcp -SourceAddressPrefix 203.0.113.0/24 -SourcePortRange * -DestinationAddressPrefix * -DestinationPortRange 3389)
```

**Parameters and arguments:**

- `-SecurityRules` — NSG rule configuration objects to include in the NSG.
- `-Name` — Name of the security rule.
- `-Priority` — Order in which the rule is evaluated; lower numbers have higher priority.
- `-Direction` — Direction of the operation, such as inbound or outbound traffic.
- `-Access` — Allow or deny the network traffic.
- `-Protocol` — Transport or application protocol used by the rule or test.
- `-SourceAddressPrefix` — Source IP range or service tag for the NSG rule.
- `-SourcePortRange` — Source port or port range for the NSG rule.
- `-DestinationAddressPrefix` — Destination IP range or service tag for a network security rule.
- `-DestinationPortRange` — Destination port or range of ports for the NSG rule.

**Purpose:** Add a rule to the NSG configuration and save the updated NSG.

```powershell
Add-AzNetworkSecurityRuleConfig; Set-AzNetworkSecurityGroup
```

**Parameters:** None shown in the source.

**Purpose:** Create a NAT gateway for subnet outbound connectivity.

```powershell
New-AzNatGateway
```

**Parameters:** None shown in the source.

**Original Command Fragments**

**Purpose:** Original parameter fragment for nsgs and rules.

```text
-SourceAddressPrefix AzureLoadBalancer
```

**Parameters:** `-SourceAddressPrefix` — Source IP range or service tag for the NSG rule.

**Purpose:** Original parameter fragment for nsgs and rules.

```text
-SourceApplicationSecurityGroupId <asg-web> -DestinationApplicationSecurityGroupId <asg-db>
```

**Parameters and arguments:**

- `-SourceApplicationSecurityGroupId` — Source application security group(s) for the NSG rule.
- `-DestinationApplicationSecurityGroupId` — Destination application security group(s) for the NSG rule.

**Purpose:** Original parameter fragment for nsgs and rules.

```text
--source-address-prefixes AzureLoadBalancer
```

**Parameters:** `--source-address-prefixes` — Source IP range or service tag for the NSG rule.

**Purpose:** Original parameter fragment for nsgs and rules.

```text
--source-asgs asg-web --destination-asgs asg-db
```

**Parameters and arguments:**

- `--source-asgs` — Source application security group(s) for the NSG rule.
- `--destination-asgs` — Destination application security group(s) for the NSG rule.

#### Associate an NSG

**Azure CLI**

**Purpose:** Change subnet settings, such as route tables, NSGs or NAT gateways.

```bash
az network vnet subnet update -g RG1 --vnet-name vnet1 -n sub1 --network-security-group nsg1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `-n` — Name of the subnet.
- `--network-security-group` — Network security group to apply or manage.

**Purpose:** Update a network interface, for example its NSG.

```bash
az network nic update -g RG1 -n nic1 --network-security-group nsg1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the network interface.
- `--network-security-group` — Network security group to apply or manage.

**PowerShell**

**Purpose:** Associate an NSG with a subnet configuration and save the VNet.

```powershell
Set-AzVirtualNetworkSubnetConfig ... -NetworkSecurityGroup $nsg; Set-AzVirtualNetwork
```

**Parameters:** `-NetworkSecurityGroup` — Network security group to apply or manage.

**Purpose:** Associate an NSG with a NIC and save the NIC configuration.

```powershell
$nic.NetworkSecurityGroup = $nsg; Set-AzNetworkInterface
```

**Parameters:** `$nic.NetworkSecurityGroup` — NSG reference in the NIC object.

**Original Command Fragments**

**Purpose:** Original parameter fragment for associate an nsg.

```text
--network-security-group ""
```

**Parameters:** `--network-security-group` — An empty value removes the NSG association from this resource.

#### ASG

**Azure CLI**

**Purpose:** Create an application security group for grouping network interfaces in NSG rules.

```bash
az network asg create -g RG1 -n asg-web
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the application security group.

**Purpose:** Change the IP configuration of a network interface.

```bash
az network nic ip-config update -g RG1 --nic-name nic1 -n ipconfig1 --application-security-groups asg-web
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--nic-name` — Name of the network interface.
- `-n` — Name of the NIC IP configuration.
- `--application-security-groups` — Application security groups to associate with the network interface IP configuration.

**Purpose:** Create an application security group for grouping network interfaces in NSG rules.

```bash
az network asg create
```

**Parameters:** None shown in the source.

**Purpose:** Change the IP configuration of a network interface.

```bash
az network nic ip-config update --application-security-groups asg-web
```

**Parameters:** `--application-security-groups` — Application security groups to associate with the network interface IP configuration.

**PowerShell**

**Purpose:** Create an application security group.

```powershell
New-AzApplicationSecurityGroup -Name asg-web -ResourceGroupName RG1 -Location westeurope
```

**Parameters and arguments:**

- `-Name` — Name of the application security group.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.

**Purpose:** Associate an application security group with the NIC IP configuration and save it.

```powershell
$nic.IpConfigurations[0].ApplicationSecurityGroups = @($asg); Set-AzNetworkInterface
```

**Parameters:** `ApplicationSecurityGroups` — ASG list assigned to the first NIC IP configuration.

**Purpose:** Create an application security group.

```powershell
New-AzApplicationSecurityGroup
```

**Parameters:** None shown in the source.

#### Effective Security Rules

**PowerShell**

**Purpose:** Show effective NSG rules for a network interface.

```powershell
Get-AzEffectiveNetworkSecurityGroup -NetworkInterfaceName nic1 -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-NetworkInterfaceName` — Name of the network interface.
- `-ResourceGroupName` — Name of the Azure resource group.

#### Service Endpoints

**Azure CLI**

**Purpose:** Change subnet settings, such as route tables, NSGs or NAT gateways.

```bash
az network vnet subnet update -g RG1 --vnet-name vnet1 -n sub1 --service-endpoints Microsoft.Storage Microsoft.Sql
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `-n` — Name of the subnet.
- `--service-endpoints` — Azure service endpoint(s) enabled on the subnet.

**Purpose:** Add an allowed IP address or virtual network to the storage firewall.

```bash
az storage account network-rule add -n st1 --vnet-name vnet1 --subnet sub1
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.

**PowerShell**

**Purpose:** Enable Storage and SQL service endpoints on a subnet and save the VNet.

```powershell
Set-AzVirtualNetworkSubnetConfig ... -ServiceEndpoint Microsoft.Storage,Microsoft.Sql; Set-AzVirtualNetwork
```

**Parameters:** `-ServiceEndpoint` — Azure service endpoint(s) enabled on the subnet.

**Purpose:** Allow an IP range or subnet in a storage account firewall.

```powershell
Add-AzStorageAccountNetworkRule -VirtualNetworkResourceId <subnet id>
```

**Parameters:** `-VirtualNetworkResourceId` — Virtual network name, ID or object used by the operation.

#### Private Endpoints

**Azure CLI**

**Purpose:** Create a private endpoint to access a service through a private IP address.

```bash
az network private-endpoint create -g RG1 -n pe-st1 --vnet-name vnet1 --subnet sub1 --private-connection-resource-id <st id> --group-id blob --connection-name c1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the private endpoint.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.
- `--private-connection-resource-id` — Resource ID of the service that the private endpoint connects to.
- `--group-id` — Private Link subresource to connect to, such as blob or sites.
- `--connection-name` — Name of the private endpoint connection request.

**Purpose:** Create a private Azure DNS zone.

```bash
az network private-dns zone create -g RG1 -n privatelink.blob.core.windows.net
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the private DNS zone.

**Purpose:** Link a virtual network to a private DNS zone.

```bash
az network private-dns link vnet create -g RG1 -z privatelink.blob.core.windows.net -n link1 -v vnet1 -e false
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-z` — Name of the DNS zone.
- `-n` — Name of the private DNS VNet link.
- `-v` — Name or ID of the VNet to link.
- `-e` — Enable or disable automatic DNS record registration for the linked VNet.

**Purpose:** Link a private endpoint to private DNS zones for DNS record management.

```bash
az network private-endpoint dns-zone-group create -g RG1 --endpoint-name pe-st1 -n zg --private-dns-zone privatelink.blob.core.windows.net --zone-name blob
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--endpoint-name` — Name of the private endpoint.
- `-n` — Name of the DNS zone group.
- `--private-dns-zone` — Private DNS zone used by the endpoint or DNS record.
- `--zone-name` — DNS zone containing the record.

**Purpose:** Create a private endpoint to access a service through a private IP address.

```bash
az network private-endpoint create --private-connection-resource-id <id> --group-id blob --connection-name c1 --vnet-name vnet1 --subnet sub1
```

**Parameters and arguments:**

- `--private-connection-resource-id` — Resource ID of the service that the private endpoint connects to.
- `--group-id` — Private Link subresource to connect to, such as blob or sites.
- `--connection-name` — Name of the private endpoint connection request.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.

**Purpose:** Create a private Azure DNS zone.

```bash
az network private-dns zone create -n privatelink.blob.core.windows.net
```

**Parameters:** `-n` — Name of the private DNS zone.

**Purpose:** Link a virtual network to a private DNS zone.

```bash
az network private-dns link vnet create -z ... -n link1 -v vnet1 -e false
```

**Parameters and arguments:**

- `-z` — Name of the DNS zone.
- `-n` — Name of the private DNS VNet link.
- `-v` — Name or ID of the VNet to link.
- `-e` — Enable or disable automatic DNS record registration for the linked VNet.

**PowerShell**

**Purpose:** Create a private endpoint with a Private Link connection to Blob Storage.

```powershell
New-AzPrivateEndpoint -Name pe-st1 -ResourceGroupName RG1 -Location westeurope -Subnet $subnet -PrivateLinkServiceConnection (New-AzPrivateLinkServiceConnection -Name c1 -PrivateLinkServiceId <st id> -GroupId blob)
```

**Parameters and arguments:**

- `-Name` — Names of the private endpoint and Private Link connection.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-Subnet` — Subnet name, ID or object where the resource is placed.
- `-PrivateLinkServiceConnection` — Private Link connection configuration for the endpoint.
- `-PrivateLinkServiceId` — Resource ID of the service that the private endpoint connects to.
- `-GroupId` — Private Link subresource to connect to, such as blob or sites.

**Purpose:** Create an Azure private DNS zone.

```powershell
New-AzPrivateDnsZone -Name privatelink.blob.core.windows.net
```

**Parameters:** `-Name` — Name of the private DNS zone.

**Purpose:** Link a virtual network to a private DNS zone.

```powershell
New-AzPrivateDnsVirtualNetworkLink
```

**Parameters:** None shown in the source.

**Purpose:** Associate private DNS zones with a private endpoint.

```powershell
New-AzPrivateDnsZoneGroup
```

**Parameters:** None shown in the source.

**Purpose:** Illustrate creating a private endpoint with a Blob Storage connection.

```powershell
New-AzPrivateEndpoint -PrivateLinkServiceConnection (New-AzPrivateLinkServiceConnection -PrivateLinkServiceId <id> -GroupId blob ...)
```

**Parameters and arguments:**

- `-PrivateLinkServiceConnection` — Private Link connection configuration for the endpoint.
- `-PrivateLinkServiceId` — Resource ID of the service that the private endpoint connects to.
- `-GroupId` — Private Link subresource to connect to, such as blob or sites.

**Purpose:** Create an Azure private DNS zone.

```powershell
New-AzPrivateDnsZone
```

**Parameters:** None shown in the source.

### 4.3. DNS, Load Balancer and Traffic Manager

#### Public DNS

**Azure CLI**

**Purpose:** Original shorthand for importing or exporting DNS zone records.

```bash
az network dns zone import / export
```

**Parameters:** None shown in the source.

**Purpose:** Create a public Azure DNS zone.

```bash
az network dns zone create -g RG1 -n contoso.com
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the DNS zone.

**Purpose:** Add an IPv4 address to a public DNS A record set.

```bash
az network dns record-set a add-record -g RG1 -z contoso.com -n www -a 203.0.113.10
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-z` — Name of the DNS zone.
- `-n` — Name of the DNS record set.
- `-a` — IPv4 address to add to the DNS A record set.

**Purpose:** Create a public DNS A record set or Azure alias record.

```bash
az network dns record-set a create -g RG1 -z contoso.com -n @ --target-resource <pip id>
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-z` — Name of the DNS zone.
- `-n` — Name of the DNS record set.
- `--target-resource` — Resource targeted by the DNS alias record.

**Purpose:** Set the target hostname of a public DNS CNAME record.

```bash
az network dns record-set cname set-record -g RG1 -z contoso.com -n app -c app1.azurewebsites.net
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-z` — Name of the DNS zone.
- `-n` — Name of the DNS record set.
- `-c` — Target hostname of the CNAME record.

**Purpose:** Show the name servers assigned to the public DNS zone.

```bash
az network dns zone show -g RG1 -n contoso.com --query nameServers
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the DNS zone.
- `--query` — JMESPath expression used to filter or format the returned JSON.
- `nameServers` — Return the authoritative name servers of the DNS zone.

**Purpose:** Create a public Azure DNS zone.

```bash
az network dns zone create -n contoso.com
```

**Parameters:** `-n` — Name of the DNS zone.

**Purpose:** Add an IPv4 address to a public DNS A record set.

```bash
az network dns record-set a add-record -z contoso.com -n www -a 203.0.113.10
```

**Parameters and arguments:**

- `-z` — Name of the DNS zone.
- `-n` — Name of the DNS record set.
- `-a` — IPv4 address to add to the DNS A record set.

**Purpose:** Set the target hostname of a public DNS CNAME record.

```bash
az network dns record-set cname set-record -n app -c app1.azurewebsites.net
```

**Parameters and arguments:**

- `-n` — Name of the DNS record set.
- `-c` — Target hostname of the CNAME record.

**PowerShell**

**Purpose:** Create an Azure public DNS zone.

```powershell
New-AzDnsZone -Name contoso.com -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-Name` — Name of the public DNS zone.
- `-ResourceGroupName` — Name of the Azure resource group.

**Purpose:** Create a public IPv4 DNS record for the specified hostname.

```powershell
New-AzDnsRecordSet -Name www -RecordType A -ZoneName contoso.com -ResourceGroupName RG1 -Ttl 3600 -DnsRecords (New-AzDnsRecordConfig -IPv4Address 203.0.113.10)
```

**Parameters and arguments:**

- `-Name` — Name of the DNS record set.
- `-RecordType` — DNS record type, such as A or CNAME.
- `-ZoneName` — DNS zone containing the record.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Ttl` — Time in seconds for which DNS answers may remain cached.
- `-DnsRecords` — DNS record objects to add to the record set.
- `-IPv4Address` — IP address or IP range used by the rule or record.

**Purpose:** Retrieve DNS record sets in a public DNS zone.

```powershell
Get-AzDnsRecordSet
```

**Parameters:** None shown in the source.

**Purpose:** Create an Azure public DNS zone.

```powershell
New-AzDnsZone
```

**Parameters:** None shown in the source.

**Purpose:** Illustrate creating a public A record with the supplied IPv4 address.

```powershell
New-AzDnsRecordSet -Name www -RecordType A -Ttl 3600 -DnsRecords (New-AzDnsRecordConfig -IPv4Address 203.0.113.10)
```

**Parameters and arguments:**

- `-Name` — Name of the DNS record set.
- `-RecordType` — DNS record type, such as A or CNAME.
- `-Ttl` — Time in seconds for which DNS answers may remain cached.
- `-DnsRecords` — DNS record objects to add to the record set.
- `-IPv4Address` — IP address or IP range used by the rule or record.

**Original Command Fragments**

**Purpose:** Original parameter fragment for public dns.

```text
-TargetResourceId <pip id>
```

**Parameters:** `-TargetResourceId` — Resource ID of the target resource or VM.

#### DNS Troubleshooting

**Other Tools**

**Purpose:** Query a DNS server to resolve a name or inspect a DNS record.

```bash
nslookup -type=SOA contoso.com
```

**Parameters and arguments:**

- `-type` — DNS record type to query, here SOA.
- `contoso.com` — Domain whose SOA record is requested.

**Purpose:** Query a DNS server to resolve a name or inspect a DNS record.

```bash
nslookup www.contoso.com ns1-01.azure-dns.com
```

**Parameters and arguments:**

- `www.contoso.com` — Hostname to resolve.
- `ns1-01.azure-dns.com` — DNS server to query.

**Purpose:** Query DNS records and inspect DNS responses.

```bash
dig
```

**Parameters:** None shown in the source.

#### Private DNS

**Azure CLI**

**Purpose:** Create a private Azure DNS zone.

```bash
az network private-dns zone create -g RG1 -n contoso.internal
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the private DNS zone.

**Purpose:** Link a virtual network to a private DNS zone.

```bash
az network private-dns link vnet create -g RG1 -z contoso.internal -n link1 -v vnet1 --registration-enabled true
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-z` — Name of the DNS zone.
- `-n` — Name of the private DNS VNet link.
- `-v` — Name or ID of the VNet to link.
- `--registration-enabled` — Enable automatic DNS record registration for linked VNets.

**Purpose:** Add a private IPv4 address to a DNS A record set.

```bash
az network private-dns record-set a add-record -g RG1 -z contoso.internal -n db -a 10.0.1.4
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-z` — Name of the DNS zone.
- `-n` — Name of the private DNS record set.
- `-a` — IPv4 address to add to the DNS A record set.

**Purpose:** Add a private IPv4 address to a DNS A record set.

```bash
az network private-dns record-set a add-record
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** Create an Azure private DNS zone.

```powershell
New-AzPrivateDnsZone -Name contoso.internal -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-Name` — Name of the private DNS zone.
- `-ResourceGroupName` — Name of the Azure resource group.

**Purpose:** Link a virtual network to a private DNS zone.

```powershell
New-AzPrivateDnsVirtualNetworkLink -ZoneName contoso.internal -ResourceGroupName RG1 -Name link1 -VirtualNetworkId <id> -EnableRegistration
```

**Parameters and arguments:**

- `-ZoneName` — DNS zone containing the record.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the VNet link.
- `-VirtualNetworkId` — Virtual network name, ID or object used by the operation.
- `-EnableRegistration` — Enable automatic DNS record registration for linked VNets.

**Purpose:** Create a private A record for the database hostname.

```powershell
New-AzPrivateDnsRecordSet -Name db -RecordType A -ZoneName contoso.internal -ResourceGroupName RG1 -Ttl 300 -PrivateDnsRecords (New-AzPrivateDnsRecordConfig -IPv4Address 10.0.1.4)
```

**Parameters and arguments:**

- `-Name` — Name of the private DNS record set.
- `-RecordType` — DNS record type, such as A or CNAME.
- `-ZoneName` — DNS zone containing the record.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Ttl` — Time in seconds for which DNS answers may remain cached.
- `-PrivateDnsRecords` — DNS record objects to add to the record set.
- `-IPv4Address` — IP address or IP range used by the rule or record.

**Purpose:** Create a record set in a private DNS zone.

```powershell
New-AzPrivateDnsRecordSet
```

**Parameters:** None shown in the source.

#### VNet DNS

**Azure CLI**

**Purpose:** Update a virtual network, for example its DNS servers.

```bash
az network vnet update -g RG1 -n vnet1 --dns-servers 10.0.0.4 10.0.0.5
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual network.
- `--dns-servers` — IP addresses of the DNS servers used by the virtual network.

**PowerShell**

**Purpose:** Set the VNet DNS server and save the VNet configuration.

```powershell
$vnet.DhcpOptions.DnsServers = @("10.0.0.4"); Set-AzVirtualNetwork
```

**Parameters:** `$vnet.DhcpOptions.DnsServers` — DNS server list to assign before saving the VNet.

**Original Command Fragments**

**Purpose:** Original parameter fragment for vnet dns.

```text
--dns-servers null
```

**Parameters:** `--dns-servers` — Clear custom DNS server settings and return to Azure-provided DNS.

#### Private DNS Resolver

**Azure CLI**

**Purpose:** Create an Azure DNS Private Resolver.

```bash
az dns-resolver create
```

**Parameters:** None shown in the source.

**Purpose:** Create an inbound endpoint that receives DNS queries.

```bash
az dns-resolver inbound-endpoint create
```

**Parameters:** None shown in the source.

**Purpose:** Create an outbound endpoint that forwards DNS queries.

```bash
az dns-resolver outbound-endpoint create
```

**Parameters:** None shown in the source.

**Purpose:** Create a DNS forwarding ruleset.

```bash
az dns-resolver forwarding-ruleset create
```

**Parameters:** None shown in the source.

**Purpose:** Create a rule that forwards DNS queries to specific DNS servers.

```bash
az dns-resolver forwarding-rule create --domain-name contoso.local. --target-dns-servers '[{"ip-address":"192.168.1.10"}]'
```

**Parameters and arguments:**

- `--domain-name` — DNS domain name.
- `--target-dns-servers` — Destination DNS server IP addresses and ports.

**PowerShell**

**Purpose:** Create a DNS Private Resolver.

```powershell
New-AzDnsResolver
```

**Parameters:** None shown in the source.

**Purpose:** Create a resolver inbound endpoint for receiving DNS queries.

```powershell
New-AzDnsResolverInboundEndpoint
```

**Parameters:** None shown in the source.

**Purpose:** Create a resolver outbound endpoint for forwarding DNS queries.

```powershell
New-AzDnsResolverOutboundEndpoint
```

**Parameters:** None shown in the source.

**Purpose:** Create a DNS forwarding ruleset.

```powershell
New-AzDnsForwardingRuleset
```

**Parameters:** None shown in the source.

**Purpose:** Create a DNS forwarding rule within a ruleset.

```powershell
New-AzDnsForwardingRulesetForwardingRule
```

**Parameters:** None shown in the source.

#### Load Balancer

**Azure CLI**

**Purpose:** Create an Azure Load Balancer.

```bash
az network lb create -g RG1 -n lb1 --sku Standard --public-ip-address pip-lb --frontend-ip-name fe --backend-pool-name be
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the load balancer.
- `--sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `--public-ip-address` — Public IP address resource(s) to associate with the service or NIC.
- `--frontend-ip-name` — Name of the load balancer frontend IP configuration.
- `--backend-pool-name` — Name of the backend pool to use.

**Purpose:** Create a health probe to check backend availability.

```bash
az network lb probe create -g RG1 --lb-name lb1 -n p80 --protocol Http --port 80 --path / --interval 5 --threshold 2
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--lb-name` — Name of the load balancer.
- `-n` — Name of the health probe.
- `--protocol` — Transport or application protocol used by the rule or test.
- `--port` — Port number(s) used by the service, container or health probe.
- `--path` — HTTP URL path checked by the health probe.
- `--interval` — Time between health probe checks, in seconds.
- `--threshold` — Number of failed probes required to mark a backend as unhealthy.

**Purpose:** Create a rule that distributes frontend traffic to healthy backends.

```bash
az network lb rule create -g RG1 --lb-name lb1 -n r80 --protocol Tcp --frontend-port 80 --backend-port 80 --frontend-ip-name fe --backend-pool-name be --probe-name p80 --load-distribution SourceIP --floating-ip true --idle-timeout 15
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--lb-name` — Name of the load balancer.
- `-n` — Name of the load balancing rule.
- `--protocol` — Transport or application protocol used by the rule or test.
- `--frontend-port` — Port on which the load balancer accepts incoming connections.
- `--backend-port` — Port on backend servers that receives forwarded traffic.
- `--frontend-ip-name` — Name of the load balancer frontend IP configuration.
- `--backend-pool-name` — Name of the backend pool to use.
- `--probe-name` — Name of the health probe linked to the load balancing rule.
- `--load-distribution` — Load distribution method, such as default or source IP affinity.
- `--floating-ip` — Enable floating IP for a load balancing rule.
- `--idle-timeout` — Time in minutes before an idle connection closes.

**Purpose:** Create a rule that forwards incoming traffic to a specific backend instance and port.

```bash
az network lb inbound-nat-rule create -g RG1 --lb-name lb1 -n rdp1 --protocol Tcp --frontend-port 50001 --backend-port 3389 --frontend-ip-name fe
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--lb-name` — Name of the load balancer.
- `-n` — Name of the inbound NAT rule.
- `--protocol` — Transport or application protocol used by the rule or test.
- `--frontend-port` — Port on which the load balancer accepts incoming connections.
- `--backend-port` — Port on backend servers that receives forwarded traffic.
- `--frontend-ip-name` — Name of the load balancer frontend IP configuration.

**Purpose:** Add a NIC IP configuration to a load balancer backend pool.

```bash
az network nic ip-config address-pool add -g RG1 --nic-name nic1 -n ipconfig1 --lb-name lb1 --address-pool be
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--nic-name` — Name of the network interface.
- `-n` — Name of the NIC IP configuration.
- `--lb-name` — Name of the load balancer.
- `--address-pool` — Name of the load balancer backend pool.

**Purpose:** Create a rule that provides outbound SNAT for a load balancer backend pool.

```bash
az network lb outbound-rule create
```

**Parameters:** None shown in the source.

**Purpose:** Create an Azure Load Balancer.

```bash
az network lb create -n lb1 --sku Standard --public-ip-address pip-lb --frontend-ip-name fe --backend-pool-name be
```

**Parameters and arguments:**

- `-n` — Name of the load balancer.
- `--sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `--public-ip-address` — Public IP address resource(s) to associate with the service or NIC.
- `--frontend-ip-name` — Name of the load balancer frontend IP configuration.
- `--backend-pool-name` — Name of the backend pool to use.

**Purpose:** Create a health probe to check backend availability.

```bash
az network lb probe create --protocol Http --port 80 --path /
```

**Parameters and arguments:**

- `--protocol` — Transport or application protocol used by the rule or test.
- `--port` — Port number(s) used by the service, container or health probe.
- `--path` — HTTP URL path checked by the health probe.

**Purpose:** Create a rule that distributes frontend traffic to healthy backends.

```bash
az network lb rule create --protocol Tcp --frontend-port 80 --backend-port 80 --probe-name p80 --load-distribution SourceIP --floating-ip true
```

**Parameters and arguments:**

- `--protocol` — Transport or application protocol used by the rule or test.
- `--frontend-port` — Port on which the load balancer accepts incoming connections.
- `--backend-port` — Port on backend servers that receives forwarded traffic.
- `--probe-name` — Name of the health probe linked to the load balancing rule.
- `--load-distribution` — Load distribution method, such as default or source IP affinity.
- `--floating-ip` — Enable floating IP for a load balancing rule.

**Purpose:** Create a rule that forwards incoming traffic to a specific backend instance and port.

```bash
az network lb inbound-nat-rule create --frontend-port 50001 --backend-port 3389
```

**Parameters and arguments:**

- `--frontend-port` — Port on which the load balancer accepts incoming connections.
- `--backend-port` — Port on backend servers that receives forwarded traffic.

**Purpose:** Add a NIC IP configuration to a load balancer backend pool.

```bash
az network nic ip-config address-pool add --lb-name lb1 --address-pool be
```

**Parameters and arguments:**

- `--lb-name` — Name of the load balancer.
- `--address-pool` — Name of the load balancer backend pool.

**PowerShell**

**Purpose:** Create an Azure Load Balancer from its configuration.

```powershell
New-AzLoadBalancer -Name lb1 -ResourceGroupName RG1 -Location westeurope -Sku Standard -FrontendIpConfiguration $fe -BackendAddressPool $be -Probe $probe -LoadBalancingRule $rule
```

**Parameters and arguments:**

- `-Name` — Name of the load balancer.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `-FrontendIpConfiguration` — Frontend IP configuration attached to the load balancer.
- `-BackendAddressPool` — Backend pool configuration for the load balancer.
- `-Probe` — Health probe configuration for the load balancer.
- `-LoadBalancingRule` — Load balancing rule configuration object.

**Purpose:** Build a frontend IP configuration for a load balancer.

```powershell
New-AzLoadBalancerFrontendIpConfig
```

**Parameters:** None shown in the source.

**Purpose:** Build a backend pool configuration for a load balancer.

```powershell
New-AzLoadBalancerBackendAddressPoolConfig
```

**Parameters:** None shown in the source.

**Purpose:** Build the configuration of a load balancer health probe.

```powershell
New-AzLoadBalancerProbeConfig -Protocol Http -Port 80 -RequestPath / -IntervalInSeconds 5 -ProbeCount 2
```

**Parameters and arguments:**

- `-Protocol` — Transport or application protocol used by the rule or test.
- `-Port` — Port number(s) used by the service, container or health probe.
- `-RequestPath` — HTTP path checked by the health monitor or probe.
- `-IntervalInSeconds` — Time between health probe checks, in seconds.
- `-ProbeCount` — Number of failed probes before the backend is marked unhealthy.

**Purpose:** Build a load balancing rule configuration.

```powershell
New-AzLoadBalancerRuleConfig -Protocol Tcp -FrontendPort 80 -BackendPort 80 -EnableFloatingIP -LoadDistribution SourceIP
```

**Parameters and arguments:**

- `-Protocol` — Transport or application protocol used by the rule or test.
- `-FrontendPort` — Port on which the load balancer accepts incoming connections.
- `-BackendPort` — Port on backend servers that receives forwarded traffic.
- `-EnableFloatingIP` — Enable floating IP for a load balancing rule.
- `-LoadDistribution` — Load distribution method, such as default or source IP affinity.

**Purpose:** Add an inbound NAT rule to a load balancer configuration.

```powershell
Add-AzLoadBalancerInboundNatRuleConfig
```

**Parameters:** None shown in the source.

**Purpose:** Add a NIC IP configuration to a backend address pool and save the NIC.

```powershell
$nic.IpConfigurations[0].LoadBalancerBackendAddressPools.Add($pool); Set-AzNetworkInterface
```

**Parameters:** `$pool` — Backend pool object to add to the NIC configuration.

**Purpose:** Create a load balancer using a frontend, backend pool, health probe and forwarding rule.

```powershell
New-AzLoadBalancer -Sku Standard -FrontendIpConfiguration ... -BackendAddressPool ... -Probe (New-AzLoadBalancerProbeConfig -Protocol Http -Port 80 -RequestPath /) -LoadBalancingRule (New-AzLoadBalancerRuleConfig -Protocol Tcp -FrontendPort 80 -BackendPort 80 -LoadDistribution SourceIP -EnableFloatingIP)
```

**Parameters and arguments:**

- `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `-FrontendIpConfiguration` — Frontend IP configuration attached to the load balancer.
- `-BackendAddressPool` — Backend pool configuration for the load balancer.
- `-Probe` — Health probe configuration for the load balancer.
- `-Protocol` — Transport or application protocol used by the rule or test.
- `-Port` — Port number(s) used by the service, container or health probe.
- `-RequestPath` — HTTP path checked by the health monitor or probe.
- `-LoadBalancingRule` — Load balancing rule configuration object.
- `-FrontendPort` — Port on which the load balancer accepts incoming connections.
- `-BackendPort` — Port on backend servers that receives forwarded traffic.
- `-LoadDistribution` — Load distribution method, such as default or source IP affinity.
- `-EnableFloatingIP` — Enable floating IP for a load balancing rule.

**Original Command Fragments**

**Purpose:** Original parameter fragment for load balancer.

```text
--vnet-name vnet1 --subnet sub1 --private-ip-address 10.0.1.100
```

**Parameters and arguments:**

- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.
- `--private-ip-address` — Private IP address assigned to the IP configuration.

#### Application Gateway and Traffic Manager

**Azure CLI**

**Purpose:** Create an Azure Application Gateway for web traffic.

```bash
az network application-gateway create --sku WAF_v2 ...
```

**Parameters:** `--sku` — Service SKU, which sets the supported features, capacity or redundancy.

**Purpose:** Create a DNS-based Traffic Manager profile.

```bash
az network traffic-manager profile create -n tm1 -g RG1 --routing-method Performance --unique-dns-name contoso
```

**Parameters and arguments:**

- `-n` — Name of the Traffic Manager profile.
- `-g` — Name of the Azure resource group.
- `--routing-method` — Method used by Traffic Manager to select an endpoint.
- `--unique-dns-name` — Unique DNS name of the Traffic Manager profile.

**Purpose:** Add an endpoint to an Azure Traffic Manager profile.

```bash
az network traffic-manager endpoint create --type azureEndpoints --target-resource-id <pip id>
```

**Parameters and arguments:**

- `--type` — Traffic Manager endpoint type.
- `--target-resource-id` — Resource ID of the target resource or VM.

**PowerShell**

**Purpose:** Create an Azure Application Gateway.

```powershell
New-AzApplicationGateway
```

**Parameters:** None shown in the source.

**Purpose:** Create a DNS-based Traffic Manager profile.

```powershell
New-AzTrafficManagerProfile -TrafficRoutingMethod Priority -RelativeDnsName contoso -Ttl 30 -MonitorProtocol HTTPS -MonitorPort 443 -MonitorPath /
```

**Parameters and arguments:**

- `-TrafficRoutingMethod` — Method used by Traffic Manager to select an endpoint.
- `-RelativeDnsName` — Relative DNS name for the Traffic Manager profile.
- `-Ttl` — Time in seconds for which DNS answers may remain cached.
- `-MonitorProtocol` — Protocol used by the Traffic Manager health monitor.
- `-MonitorPort` — Port checked by the Traffic Manager health monitor.
- `-MonitorPath` — HTTP path checked by the health monitor or probe.

**Purpose:** Add an endpoint to a Traffic Manager profile.

```powershell
New-AzTrafficManagerEndpoint
```

**Parameters:** None shown in the source.

## 5. Monitoring and Backup

### 5.1. Azure Monitor, Log Analytics and Network Watcher

#### Log Analytics

**Azure CLI**

**Purpose:** Create a Log Analytics workspace.

```bash
az monitor log-analytics workspace create -g RG1 -n law1 --retention-time 90
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the Log Analytics workspace.
- `--retention-time` — Number of days to retain backups or logs.

**Purpose:** Change settings of a Log Analytics workspace.

```bash
az monitor log-analytics workspace update --retention-time 365
```

**Parameters:** `--retention-time` — Number of days to retain backups or logs.

**Purpose:** Update table settings such as the log retention period.

```bash
az monitor log-analytics workspace table update -n Event --retention-time 30 --total-retention-time 730
```

**Parameters and arguments:**

- `-n` — Name of the Log Analytics table.
- `--retention-time` — Number of days to retain backups or logs.
- `--total-retention-time` — Total time in days to retain log data, including long-term retention.

**Purpose:** Run a KQL query against a Log Analytics workspace.

```bash
az monitor log-analytics query -w <id> --analytics-query "<consulta KQL>"
```

**Parameters and arguments:**

- `-w` — Log Analytics workspace ID.
- `--analytics-query` — KQL query to run in Log Analytics.

**Purpose:** Create a Log Analytics workspace.

```bash
az monitor log-analytics workspace create -n law1 -g RG1 --retention-time 90
```

**Parameters and arguments:**

- `-n` — Name of the Log Analytics workspace.
- `-g` — Name of the Azure resource group.
- `--retention-time` — Number of days to retain backups or logs.

**Purpose:** Run a KQL query against a Log Analytics workspace.

```bash
az monitor log-analytics query -w <id> --analytics-query "..."
```

**Parameters and arguments:**

- `-w` — Log Analytics workspace ID.
- `--analytics-query` — KQL query to run in Log Analytics.

**PowerShell**

**Purpose:** Create a Log Analytics workspace.

```powershell
New-AzOperationalInsightsWorkspace -ResourceGroupName RG1 -Name law1 -Location westeurope -Sku PerGB2018 -RetentionInDays 90
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the Log Analytics workspace.
- `-Location` — Azure region where the resource is managed or created.
- `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `-RetentionInDays` — Number of days to retain backups or logs.

**Purpose:** Update a Log Analytics workspace.

```powershell
Set-AzOperationalInsightsWorkspace -RetentionInDays 365
```

**Parameters:** `-RetentionInDays` — Number of days to retain backups or logs.

**Purpose:** Update the retention or other settings of a Log Analytics table.

```powershell
Update-AzOperationalInsightsTable -TableName Event -RetentionInDays 30 -TotalRetentionInDays 730
```

**Parameters and arguments:**

- `-TableName` — Name of the Log Analytics table to manage.
- `-RetentionInDays` — Number of days to retain backups or logs.
- `-TotalRetentionInDays` — Total time in days to retain log data, including long-term retention.

**Purpose:** Run a KQL query against a Log Analytics workspace.

```powershell
Invoke-AzOperationalInsightsQuery -WorkspaceId <id> -Query "<consulta KQL>"
```

**Parameters and arguments:**

- `-WorkspaceId` — Log Analytics workspace name or resource ID.
- `-Query` — KQL query used to retrieve or evaluate log data.

**Purpose:** Create a Log Analytics workspace.

```powershell
New-AzOperationalInsightsWorkspace -RetentionInDays 90
```

**Parameters:** `-RetentionInDays` — Number of days to retain backups or logs.

**Purpose:** Run a KQL query against a Log Analytics workspace.

```powershell
Invoke-AzOperationalInsightsQuery -WorkspaceId <id> -Query "..."
```

**Parameters and arguments:**

- `-WorkspaceId` — Log Analytics workspace name or resource ID.
- `-Query` — KQL query used to retrieve or evaluate log data.

**Purpose:** Update the retention or other settings of a Log Analytics table.

```powershell
Update-AzOperationalInsightsTable
```

**Parameters:** None shown in the source.

#### Diagnostic settings

**Azure CLI**

**Purpose:** Create diagnostic settings to send resource logs or metrics to a destination.

```bash
az monitor diagnostic-settings create -n ds1 --resource <id> --workspace <law id> --logs '[{"categoryGroup":"allLogs","enabled":true}]' --metrics '[{"category":"AllMetrics","enabled":true}]'
```

**Parameters and arguments:**

- `-n` — Name of the diagnostic setting.
- `--resource` — Resource ID whose logs and metrics will be collected.
- `--workspace` — Log Analytics workspace name or resource ID.
- `--logs` — Diagnostic log categories and their enabled state.
- `--metrics` — Metric category or metric settings to collect.

**Purpose:** Create diagnostic settings to send resource logs or metrics to a destination.

```bash
az monitor diagnostic-settings create -n ds1 --resource <id> --workspace <id> --logs '[{"categoryGroup":"allLogs","enabled":true}]' --metrics '[{"category":"AllMetrics","enabled":true}]'
```

**Parameters and arguments:**

- `-n` — Name of the diagnostic setting.
- `--resource` — Resource ID whose logs and metrics will be collected.
- `--workspace` — Log Analytics workspace name or resource ID.
- `--logs` — Diagnostic log categories and their enabled state.
- `--metrics` — Metric category or metric settings to collect.

**PowerShell**

**Purpose:** Send selected resource logs and metrics to a Log Analytics workspace.

```powershell
New-AzDiagnosticSetting -Name ds1 -ResourceId <id> -WorkspaceId <law id> -Log (New-AzDiagnosticSettingLogSettingsObject -CategoryGroup allLogs -Enabled $true) -Metric (New-AzDiagnosticSettingMetricSettingsObject -Category AllMetrics -Enabled $true)
```

**Parameters and arguments:**

- `-Name` — Name of the diagnostic setting.
- `-ResourceId` — Full Azure resource ID of the target resource.
- `-WorkspaceId` — Log Analytics workspace name or resource ID.
- `-Log` — Diagnostic log categories and their enabled state.
- `-CategoryGroup` — Group of diagnostic log categories to collect.
- `-Enabled` — Turn the specified feature or configuration on or off.
- `-Metric` — Metric category or metric settings to collect.
- `-Category` — Category of the budget or event.

**Purpose:** Create diagnostic settings to export logs or metrics.

```powershell
New-AzDiagnosticSetting -ResourceId <id> -WorkspaceId <id> -Log ... -Metric ...
```

**Parameters and arguments:**

- `-ResourceId` — Full Azure resource ID of the target resource.
- `-WorkspaceId` — Log Analytics workspace name or resource ID.
- `-Log` — Diagnostic log categories and their enabled state.
- `-Metric` — Metric category or metric settings to collect.

**Original Command Fragments**

**Purpose:** Original parameter fragment for diagnostic settings.

```text
--storage-account st1
```

**Parameters:** `--storage-account` — Storage account name or ID used by the command.

**Purpose:** Original parameter fragment for diagnostic settings.

```text
--event-hub eh1 --event-hub-rule <auth rule id>
```

**Parameters and arguments:**

- `--event-hub` — Event Hub that receives diagnostic data.
- `--event-hub-rule` — Authorization rule used to send data to Event Hubs.

#### Activity log

**Azure CLI**

**Purpose:** List Activity Log operations and callers from the last day.

```bash
az monitor activity-log list -g RG1 --offset 1d --query "[].{op:operationName.value, who:caller}"
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--offset` — Time range before the current time to search.
- `--query` — Return each operation name and its caller.

**PowerShell**

**Purpose:** Read events recorded in the Azure Activity Log.

```powershell
Get-AzActivityLog -ResourceGroupName RG1 -StartTime (Get-Date).AddDays(-1)
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-StartTime` — Start of the time range to search.

**Purpose:** Read Activity Log events using the command shown in the source.

```powershell
Get-AzLog
```

**Parameters:** None shown in the source.

#### Alerts and Action Groups

**Azure CLI**

**Purpose:** Create an action group for alert notifications and actions.

```bash
az monitor action-group create -g RG1 -n ag1 --short-name ag1 --action email ops ops@contoso.com --action sms oncall 34 600000000
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the action group.
- `--short-name` — Short action group name used in notifications.
- `--action` — Action type and its details, such as email or SMS.

**Purpose:** Create an alert that evaluates a metric condition.

```bash
az monitor metrics alert create -n cpu80 -g RG1 --scopes <vm id> --condition "avg Percentage CPU > 80" --window-size 5m --evaluation-frequency 1m --severity 2 --action <ag id>
```

**Parameters and arguments:**

- `-n` — Name of the metric alert.
- `-g` — Name of the Azure resource group.
- `--scopes` — Resource or hierarchy level where the role, policy or alert applies.
- `--condition` — Metric and threshold that trigger the alert.
- `--window-size` — Time window of data used to evaluate the alert.
- `--evaluation-frequency` — How often the alert evaluates the condition.
- `--severity` — Alert severity level.
- `--action` — Action group ID to notify when the alert triggers.

**Purpose:** Create an alert that evaluates a log query on a schedule.

```bash
az monitor scheduled-query create -n errs -g RG1 --scopes <law id> --condition "count 'Placeholder_1' > 5" --condition-query Placeholder_1="<consulta KQL>" --window-size 15m --evaluation-frequency 5m --severity 2 --action-groups <ag id>
```

**Parameters and arguments:**

- `-n` — Name of the scheduled query alert.
- `-g` — Name of the Azure resource group.
- `--scopes` — Resource or hierarchy level where the role, policy or alert applies.
- `--condition` — Log query result rule that triggers the alert.
- `--condition-query` — Query associated with the scheduled alert condition.
- `--window-size` — Time window of data used to evaluate the alert.
- `--evaluation-frequency` — How often the alert evaluates the condition.
- `--severity` — Alert severity level.
- `--action-groups` — Action group resource ID or configuration used to send alert notifications.

**Purpose:** Create an alert based on Azure Activity Log events.

```bash
az monitor activity-log alert create -n vmdel -g RG1 --scope /subscriptions/<id> --condition category=Administrative and operationName=Microsoft.Compute/virtualMachines/delete --action-group <ag id>
```

**Parameters and arguments:**

- `-n` — Name of the Activity Log alert.
- `-g` — Name of the Azure resource group.
- `--scope` — Resource or hierarchy level where the role, policy or alert applies.
- `--condition` — Activity Log category and operation that trigger the alert.
- `--action-group` — Action group resource ID or configuration used to send alert notifications.

**Purpose:** Create an action group for alert notifications and actions.

```bash
az monitor action-group create -n ag1 --short-name ag1 --action email ops ops@contoso.com
```

**Parameters and arguments:**

- `-n` — Name of the action group.
- `--short-name` — Short action group name used in notifications.
- `--action` — Action type and its details, such as email or SMS.

**Purpose:** Create an alert that evaluates a metric condition.

```bash
az monitor metrics alert create -n cpu80 --scopes <id> --condition "avg Percentage CPU > 80" --window-size 5m --evaluation-frequency 1m --action <ag id>
```

**Parameters and arguments:**

- `-n` — Name of the metric alert.
- `--scopes` — Resource or hierarchy level where the role, policy or alert applies.
- `--condition` — Metric and threshold that trigger the alert.
- `--window-size` — Time window of data used to evaluate the alert.
- `--evaluation-frequency` — How often the alert evaluates the condition.
- `--action` — Action group ID to notify when the alert triggers.

**Purpose:** Create an alert that evaluates a log query on a schedule.

```bash
az monitor scheduled-query create
```

**Parameters:** None shown in the source.

**Purpose:** Create an alert based on Azure Activity Log events.

```bash
az monitor activity-log alert create --condition category=Administrative and operationName=Microsoft.Compute/virtualMachines/delete
```

**Parameters:** `--condition` — Activity Log category and operation that trigger the alert.

**Purpose:** Create an alert that evaluates a metric condition.

```bash
az monitor metrics alert create
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** Build an email receiver and create an action group.

```powershell
$email = New-AzActionGroupEmailReceiverObject -Name ops -EmailAddress ops@contoso.com; New-AzActionGroup -ResourceGroupName RG1 -Name ag1 -ShortName ag1 -Location global -EmailReceiver $email
```

**Parameters and arguments:**

- `-Name` — Names of the email receiver and action group.
- `-EmailAddress` — Email address of the alert receiver.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-ShortName` — Short action group name used in notifications.
- `-Location` — Azure region where the resource is managed or created.
- `-EmailReceiver` — Email receiver configuration for the action group.

**Purpose:** Build a CPU metric condition and create an alert for CPU use above 80 percent.

```powershell
$cond = New-AzMetricAlertRuleV2Criteria -MetricName "Percentage CPU" -TimeAggregation Average -Operator GreaterThan -Threshold 80; Add-AzMetricAlertRuleV2 -Name cpu80 -ResourceGroupName RG1 -TargetResourceId <vm id> -Condition $cond -WindowSize 00:05:00 -Frequency 00:01:00 -Severity 2 -ActionGroupId <ag id>
```

**Parameters and arguments:**

- `-MetricName` — Name of the metric used to evaluate a rule.
- `-TimeAggregation` — Method used to combine metric values over time.
- `-Operator` — Comparison operator for the alert or scaling rule.
- `-Threshold` — Limit that triggers the rule, alert or failed health probe.
- `-Name` — Name of the metric alert.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-TargetResourceId` — Resource ID of the target resource or VM.
- `-Condition` — Condition that must be met to trigger the rule or alert.
- `-WindowSize` — Time window of data used to evaluate the alert.
- `-Frequency` — Time between metric alert evaluations.
- `-Severity` — Alert severity level.
- `-ActionGroupId` — Action group resource ID or configuration used to send alert notifications.

**Purpose:** Create a scheduled alert that triggers when the log query returns more than five results.

```powershell
New-AzScheduledQueryRule -Name errs -ResourceGroupName RG1 -Location westeurope -Scope <law id> -CriterionAllOf (New-AzScheduledQueryRuleConditionObject -Query '<consulta KQL>' -TimeAggregation Count -Operator GreaterThan -Threshold 5) -WindowSize 00:15:00 -EvaluationFrequency 00:05:00 -Severity 2 -ActionGroupResourceId <ag id>
```

**Parameters and arguments:**

- `-Name` — Name of the scheduled query alert.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-Scope` — Resource or hierarchy level where the role, policy or alert applies.
- `-CriterionAllOf` — List of conditions that must all be met for the alert.
- `-Query` — KQL query used to retrieve or evaluate log data.
- `-TimeAggregation` — Method used to combine metric values over time.
- `-Operator` — Comparison operator for the alert or scaling rule.
- `-Threshold` — Limit that triggers the rule, alert or failed health probe.
- `-WindowSize` — Time window of data used to evaluate the alert.
- `-EvaluationFrequency` — How often the alert evaluates the condition.
- `-Severity` — Alert severity level.
- `-ActionGroupResourceId` — Action group resource ID or configuration used to send alert notifications.

**Purpose:** Create an Activity Log alert for VM deletion operations.

```powershell
New-AzActivityLogAlert -Name vmdel -ResourceGroupName RG1 -Scope /subscriptions/<id> -Condition (New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Administrative -Field category),(... -Equal Microsoft.Compute/virtualMachines/delete -Field operationName) -Action (New-AzActivityLogAlertActionGroupObject -Id <ag id>)
```

**Parameters and arguments:**

- `-Name` — Name of the Activity Log alert.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Scope` — Resource or hierarchy level where the role, policy or alert applies.
- `-Condition` — Condition that must be met to trigger the rule or alert.
- `-Equal` — Value that the alert condition must match.
- `-Field` — Event field tested by the alert condition.
- `-Action` — Action group configuration to execute when the alert triggers.
- `-Id` — Identifier of the object or resource.

**Purpose:** Illustrate creating an action group with an email receiver.

```powershell
New-AzActionGroup -EmailReceiver (New-AzActionGroupEmailReceiverObject ...)
```

**Parameters:** `-EmailReceiver` — Email receiver configuration for the action group.

**Purpose:** Illustrate creating a metric alert with a condition.

```powershell
Add-AzMetricAlertRuleV2 -Condition (New-AzMetricAlertRuleV2Criteria ...)
```

**Parameters:** `-Condition` — Condition that must be met to trigger the rule or alert.

**Purpose:** Create a scheduled log query alert.

```powershell
New-AzScheduledQueryRule
```

**Parameters:** None shown in the source.

**Purpose:** Create an alert for matching Activity Log events.

```powershell
New-AzActivityLogAlert
```

**Parameters:** None shown in the source.

**Purpose:** Create or update a metric alert rule.

```powershell
Add-AzMetricAlertRuleV2
```

**Parameters:** None shown in the source.

#### Azure Monitor Agent and DCR

**Azure CLI**

**Purpose:** Install or update a VM extension.

```bash
az vm extension set -n AzureMonitorWindowsAgent --publisher Microsoft.Azure.Monitor --vm-name vm1 -g RG1 --enable-auto-upgrade true
```

**Parameters and arguments:**

- `-n` — Name or type of the VM extension.
- `--publisher` — Publisher of the VM extension.
- `--vm-name` — Target virtual machine name or object.
- `-g` — Name of the Azure resource group.
- `--enable-auto-upgrade` — Allow automatic upgrades of the VM extension.

**Purpose:** Create a rule that defines which monitoring data to collect.

```bash
az monitor data-collection rule create ... --rule-file dcr.json
```

**Parameters:** `--rule-file` — Path to the file containing the data collection rule.

**Purpose:** Associate a data collection rule with a monitored resource.

```bash
az monitor data-collection rule association create -n a1 --rule-id <dcr id> --resource <vm id>
```

**Parameters and arguments:**

- `-n` — Name of the data collection rule association.
- `--rule-id` — Resource ID of the data collection rule.
- `--resource` — Resource ID associated with the data collection rule.

**Purpose:** Install or update a VM extension.

```bash
az vm extension set -n AzureMonitorWindowsAgent --publisher Microsoft.Azure.Monitor ...
```

**Parameters and arguments:**

- `-n` — Name or type of the VM extension.
- `--publisher` — Publisher of the VM extension.

**Purpose:** Associate a data collection rule with a monitored resource.

```bash
az monitor data-collection rule association create
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** Install or update an Azure VM extension.

```powershell
Set-AzVMExtension -Publisher Microsoft.Azure.Monitor -ExtensionType AzureMonitorWindowsAgent -Name AMA -EnableAutomaticUpgrade $true ...
```

**Parameters and arguments:**

- `-Publisher` — Publisher of the VM extension.
- `-ExtensionType` — Type of VM extension to install.
- `-Name` — Name of the VM extension.
- `-EnableAutomaticUpgrade` — Allow automatic upgrades of the VM extension.

**Purpose:** Create a data collection rule for Azure Monitor.

```powershell
New-AzDataCollectionRule
```

**Parameters:** None shown in the source.

**Purpose:** Associate a data collection rule with a monitored resource.

```powershell
New-AzDataCollectionRuleAssociation -TargetResourceId <vm id> -DataCollectionRuleId <dcr id> -AssociationName a1
```

**Parameters and arguments:**

- `-TargetResourceId` — Resource ID of the target resource or VM.
- `-DataCollectionRuleId` — Resource ID of the data collection rule.
- `-AssociationName` — Name of the data collection rule association.

**Purpose:** Install or update an Azure VM extension.

```powershell
Set-AzVMExtension -Publisher Microsoft.Azure.Monitor -ExtensionType AzureMonitorWindowsAgent ...
```

**Parameters and arguments:**

- `-Publisher` — Publisher of the VM extension.
- `-ExtensionType` — Type of VM extension to install.

**Purpose:** Associate a data collection rule with a monitored resource.

```powershell
New-AzDataCollectionRuleAssociation
```

**Parameters:** None shown in the source.

#### Network Watcher

**Azure CLI**

**Purpose:** Enable or configure Network Watcher in an Azure region.

```bash
az network watcher configure -l westeurope --enabled true
```

**Parameters and arguments:**

- `-l` — Azure region of the resource or operation.
- `--enabled` — Turn the specified feature or configuration on or off.

**Purpose:** Create a connection monitor to track network reachability and performance.

```bash
az network watcher connection-monitor create
```

**Parameters:** None shown in the source.

**Purpose:** Start a packet capture on a target VM.

```bash
az network watcher packet-capture create -g RG1 --vm vm1 -n pc1 --storage-account st1 --time-limit 300
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--vm` — Target virtual machine name or object.
- `-n` — Name of the packet capture.
- `--storage-account` — Storage account name or ID used by the command.
- `--time-limit` — Maximum duration of the packet capture in seconds.

**Purpose:** Test connectivity from an Azure source to a destination.

```bash
az network watcher test-connectivity --source-resource vm1 --dest-address www.contoso.com --dest-port 443
```

**Parameters and arguments:**

- `--source-resource` — Resource from which the connectivity test starts.
- `--dest-address` — Destination address or hostname for a connectivity test.
- `--dest-port` — Destination IP address or port for the network test.

**Purpose:** Create a VNet flow log to record network flow information.

```bash
az network watcher flow-log create --vnet vnet1 --storage-account st1 --workspace law1 --traffic-analytics true
```

**Parameters and arguments:**

- `--vnet` — Virtual network whose traffic is recorded.
- `--storage-account` — Storage account name or ID used by the command.
- `--workspace` — Log Analytics workspace name or resource ID.
- `--traffic-analytics` — Enable or disable analysis of VNet flow log data.

**Purpose:** Check whether NSG rules allow or deny a specific traffic flow.

```bash
az network watcher test-ip-flow --vm vm1 --direction Inbound --protocol TCP --local 10.0.1.4:3389 --remote 203.0.113.5:60000
```

**Parameters and arguments:**

- `--vm` — Target virtual machine name or object.
- `--direction` — Inbound or outbound direction of the traffic to test.
- `--protocol` — Transport or application protocol used by the rule or test.
- `--local` — Local IP address and port for the IP flow test.
- `--remote` — Remote IP address and port for the IP flow test.

**Purpose:** Identify the next hop used to reach a destination IP address.

```bash
az network watcher show-next-hop
```

**Parameters:** None shown in the source.

**Purpose:** Test connectivity from an Azure source to a destination.

```bash
az network watcher test-connectivity
```

**Parameters:** None shown in the source.

**Purpose:** Start a packet capture on a target VM.

```bash
az network watcher packet-capture create
```

**Parameters:** None shown in the source.

**Purpose:** Check whether NSG rules allow or deny a specific traffic flow.

```bash
az network watcher test-ip-flow
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** Get a Network Watcher resource.

```powershell
Get-AzNetworkWatcher
```

**Parameters:** None shown in the source.

**Purpose:** Create a connection monitor.

```powershell
New-AzNetworkWatcherConnectionMonitor
```

**Parameters:** None shown in the source.

**Purpose:** Create a packet capture session in Network Watcher.

```powershell
New-AzNetworkWatcherPacketCapture -NetworkWatcher $nw -TargetVirtualMachineId <id> -PacketCaptureName pc1 -StorageAccountId <id> -TimeLimitInSeconds 300
```

**Parameters and arguments:**

- `-NetworkWatcher` — Network Watcher object used for the diagnostic operation.
- `-TargetVirtualMachineId` — Resource ID of the target resource or VM.
- `-PacketCaptureName` — Name of the packet capture session.
- `-StorageAccountId` — Storage account name or ID used by the command.
- `-TimeLimitInSeconds` — Maximum duration of the packet capture in seconds.

**Purpose:** Check whether NSG rules allow or deny a specific traffic flow.

```powershell
Test-AzNetworkWatcherIPFlow
```

**Parameters:** None shown in the source.

**Purpose:** Test connectivity from an Azure source to a destination.

```powershell
Test-AzNetworkWatcherConnectivity
```

**Parameters:** None shown in the source.

**Purpose:** Create a packet capture session in Network Watcher.

```powershell
New-AzNetworkWatcherPacketCapture
```

**Parameters:** None shown in the source.

#### KQL Queries

**KQL**

**Purpose:** Show the latest heartbeat time reported by each computer in the last hour.

```kusto
Heartbeat | where TimeGenerated > ago(1h) | summarize LastBeat = max(TimeGenerated) by Computer
```

**Query elements:**

- `Heartbeat` — VM heartbeat table.
- `ago(1h)` — Look back one hour.
- `max(TimeGenerated) by Computer` — Return the latest heartbeat for each computer.

**Purpose:** Plot average processor use for each computer in five-minute intervals.

```kusto
Perf | where ObjectName == "Processor" and CounterName == "% Processor Time"
| summarize avg(CounterValue) by Computer, bin(TimeGenerated, 5m) | render timechart
```

**Query elements:**

- `Perf` — Performance log table.
- `ObjectName / CounterName` — Select the processor performance counter.
- `bin(TimeGenerated, 5m)` — Group samples into five-minute intervals.
- `avg(CounterValue)` — Calculate the average CPU value.
- `render timechart` — Display the results over time.

**Purpose:** Find the ten groups of computer and event source with the most errors in the last day.

```kusto
Event | where EventLevelName == "Error" and TimeGenerated > ago(24h) | summarize count() by Computer, Source | top 10 by count_
```

**Query elements:**

- `Event` — Windows event log table.
- `EventLevelName == "Error"` — Keep only error events.
- `ago(24h)` — Look back 24 hours.
- `count() by Computer, Source` — Count errors by computer and source.
- `top 10 by count_` — Return the ten groups with the highest counts.

**Purpose:** Find successful Azure management deletion operations and their callers.

```kusto
AzureActivity | where OperationNameValue has "delete" and ActivityStatusValue == "Success"
| project TimeGenerated, Caller, ResourceGroup, OperationNameValue
```

**Query elements:**

- `AzureActivity` — Azure Activity Log table.
- `OperationNameValue has "delete"` — Find deletion operations.
- `ActivityStatusValue == "Success"` — Keep successful operations.
- `project` — Return the selected columns.

**Purpose:** Show the minimum available memory recorded for each computer.

```kusto
InsightsMetrics | where Name == "AvailableMB" | summarize min(Val) by Computer
```

**Query elements:**

- `InsightsMetrics` — VM insights metric table.
- `Name == "AvailableMB"` — Select available memory.
- `min(Val) by Computer` — Return the minimum value for each computer.

**Purpose:** Count storage blob requests with HTTP status codes of 400 or higher.

```kusto
StorageBlobLogs | where StatusCode >= 400 | summarize count() by StatusText, bin(TimeGenerated, 1h)
```

**Query elements:**

- `StorageBlobLogs` — Blob Storage resource log table.
- `StatusCode >= 400` — Keep requests with HTTP errors.
- `count()` — Count matching requests.
- `bin(TimeGenerated, 1h)` — Group records into one-hour intervals.

**Purpose:** Search the available tables for vm-sql01 over the last day.

```kusto
search "vm-sql01" | where TimeGenerated > ago(1d) | distinct $table
```

**Query elements:**

- `search "vm-sql01"` — Search across accessible tables for the specified value.
- `ago(1d)` — Look back one day.
- `distinct $table` — List the different tables containing matches.

### 5.2. Backup and Site Recovery

#### Recovery Services vault

**Azure CLI**

**Purpose:** Create a Recovery Services vault.

```bash
az backup vault create -n rsv1 -g RG1 -l westeurope
```

**Parameters and arguments:**

- `-n` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.
- `-l` — Azure region of the resource or operation.

**Purpose:** Change backup properties such as redundancy and cross-region restore.

```bash
az backup vault backup-properties set -n rsv1 -g RG1 --backup-storage-redundancy GeoRedundant --cross-region-restore-flag true
```

**Parameters and arguments:**

- `-n` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.
- `--backup-storage-redundancy` — Redundancy option for backup storage, such as geo-redundant storage.
- `--cross-region-restore-flag` — Enable or disable restore in the paired secondary region when supported.

**Purpose:** Change backup properties such as redundancy and cross-region restore.

```bash
az backup vault backup-properties set --soft-delete-feature-state Enable
```

**Parameters:** `--soft-delete-feature-state` — Enable or disable soft delete for backup data.

**Purpose:** Change backup properties such as redundancy and cross-region restore.

```bash
az backup vault backup-properties set --backup-storage-redundancy GeoRedundant --cross-region-restore-flag true
```

**Parameters and arguments:**

- `--backup-storage-redundancy` — Redundancy option for backup storage, such as geo-redundant storage.
- `--cross-region-restore-flag` — Enable or disable restore in the paired secondary region when supported.

**PowerShell**

**Purpose:** Create a Recovery Services vault.

```powershell
New-AzRecoveryServicesVault -Name rsv1 -ResourceGroupName RG1 -Location westeurope
```

**Parameters and arguments:**

- `-Name` — Name of the Recovery Services vault.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.

**Purpose:** Select a Recovery Services vault for later backup commands.

```powershell
Set-AzRecoveryServicesVaultContext -Vault $v
```

**Parameters:** `-Vault` — Recovery Services vault object or resource ID.

**Purpose:** Change properties of a Recovery Services vault.

```powershell
Set-AzRecoveryServicesBackupProperty -Vault $v -BackupStorageRedundancy GeoRedundant
```

**Parameters and arguments:**

- `-Vault` — Recovery Services vault object or resource ID.
- `-BackupStorageRedundancy` — Redundancy option for backup storage, such as geo-redundant storage.

**Purpose:** Download a vault credentials file for registration or backup.

```powershell
Get-AzRecoveryServicesVaultSettingsFile -Backup
```

**Parameters:** `-Backup` — Request a vault credentials file for backup operations.

**Purpose:** Create a Recovery Services vault.

```powershell
New-AzRecoveryServicesVault
```

**Parameters:** None shown in the source.

**Purpose:** Select a Recovery Services vault for later backup commands.

```powershell
Set-AzRecoveryServicesVaultContext
```

**Parameters:** None shown in the source.

**Original Command Fragments**

**Purpose:** Original parameter fragment for recovery services vault.

```text
-VaultId
```

**Parameters:** `-VaultId` — Recovery Services vault object or resource ID.

#### Restore

**Azure CLI**

**Purpose:** List available backup recovery points.

```bash
az backup recoverypoint list -v rsv1 -g RG1 -c vm1 -i vm1 --backup-management-type AzureIaasVM
```

**Parameters and arguments:**

- `-v` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.
- `-c` — Name of the backup container that holds the protected item.
- `-i` — Name of the protected backup item.
- `--backup-management-type` — Type of backup workload.

**Purpose:** Restore VM disks from a selected backup recovery point.

```bash
az backup restore restore-disks -v rsv1 -g RG1 -c vm1 -i vm1 --rp-name <rp> --storage-account st1 --target-resource-group RG-restore
```

**Parameters and arguments:**

- `-v` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.
- `-c` — Name of the backup container that holds the protected item.
- `-i` — Name of the protected backup item.
- `--rp-name` — Name of the backup recovery point to restore.
- `--storage-account` — Storage account name or ID used by the command.
- `--target-resource-group` — Resource group where the restored or target resources are placed.

**Purpose:** List available backup recovery points.

```bash
az backup recoverypoint list
```

**Parameters:** None shown in the source.

**Purpose:** Restore VM disks from a selected backup recovery point.

```bash
az backup restore restore-disks --rp-name <rp> --storage-account st1 --target-resource-group RG2
```

**Parameters and arguments:**

- `--rp-name` — Name of the backup recovery point to restore.
- `--storage-account` — Storage account name or ID used by the command.
- `--target-resource-group` — Resource group where the restored or target resources are placed.

**PowerShell**

**Purpose:** Change properties of a Recovery Services vault.

```powershell
Set-AzRecoveryServicesBackupProperty -EnableCrossRegionRestore
```

**Parameters:** `-EnableCrossRegionRestore` — Enable or disable restore in the paired secondary region when supported.

**Purpose:** Get recovery points for the backup item and restore the selected point.

```powershell
$rp = Get-AzRecoveryServicesBackupRecoveryPoint -Item $item; Restore-AzRecoveryServicesBackupItem -RecoveryPoint $rp[0] -StorageAccountName st1 -StorageAccountResourceGroupName RG1 -TargetResourceGroupName RG-restore
```

**Parameters and arguments:**

- `-Item` — Backup item object to protect, restore or manage.
- `-RecoveryPoint` — Backup recovery point object to use for restore.
- `-StorageAccountName` — Name of the storage account.
- `-StorageAccountResourceGroupName` — Resource group containing the target storage account.
- `-TargetResourceGroupName` — Resource group where the restored or target resources are placed.
- `$rp[0]` — First recovery point in the retrieved collection.

**Purpose:** Stop backup protection for an item.

```powershell
Disable-AzRecoveryServicesBackupProtection -Item $item [-RemoveRecoveryPoints -Force]
```

**Parameters and arguments:**

- `-Item` — Backup item object to protect, restore or manage.
- `-RemoveRecoveryPoints` — Delete existing backup recovery points when disabling protection.
- `-Force` — Proceed without the normal confirmation prompt when supported.

**Purpose:** List available backup recovery points for an item.

```powershell
Get-AzRecoveryServicesBackupRecoveryPoint
```

**Parameters:** None shown in the source.

**Purpose:** Restore a protected backup item from a recovery point.

```powershell
Restore-AzRecoveryServicesBackupItem
```

**Parameters:** None shown in the source.

**Purpose:** Stop backup protection for an item.

```powershell
Disable-AzRecoveryServicesBackupProtection [-RemoveRecoveryPoints]
```

**Parameters:** `-RemoveRecoveryPoints` — Delete existing backup recovery points when disabling protection.

**Original Command Fragments**

**Purpose:** Original parameter fragment for restore.

```text
-RestoreAsUnmanagedDisks
```

**Parameters:** `-RestoreAsUnmanagedDisks` — Request restoration as unmanaged disks where supported.

**Purpose:** Original parameter fragment for restore.

```text
-RestoreToSecondaryRegion
```

**Parameters:** `-RestoreToSecondaryRegion` — Restore backup data in the secondary region.

**Purpose:** Original parameter fragment for restore.

```text
--restore-mode OriginalLocation
```

**Parameters:** `--restore-mode` — Where the backup is restored, such as the original location.

#### Policies

**Azure CLI**

**Purpose:** List backup policies in a Recovery Services vault.

```bash
az backup policy list -v rsv1 -g RG1
```

**Parameters and arguments:**

- `-v` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.

**Purpose:** Create a backup policy in a Recovery Services vault.

```bash
az backup policy create -n p1 -v rsv1 -g RG1 --backup-management-type AzureIaasVM --policy @policy.json
```

**Parameters and arguments:**

- `-n` — Name of the backup policy.
- `-v` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.
- `--backup-management-type` — Type of backup workload.
- `--policy` — JSON backup policy definition file.

**Purpose:** Update a backup policy.

```bash
az backup policy set
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** Get a backup protection policy.

```powershell
Get-AzRecoveryServicesBackupProtectionPolicy -Name DefaultPolicy
```

**Parameters:** `-Name` — Name of the backup policy to retrieve.

**Purpose:** Build the backup schedule and retention settings, then create a backup policy.

```powershell
$sched = Get-AzRecoveryServicesBackupSchedulePolicyObject -WorkloadType AzureVM -PolicySubType Enhanced; $ret = Get-AzRecoveryServicesBackupRetentionPolicyObject -WorkloadType AzureVM; New-AzRecoveryServicesBackupProtectionPolicy -Name p1 -WorkloadType AzureVM -SchedulePolicy $sched -RetentionPolicy $ret
```

**Parameters and arguments:**

- `-WorkloadType` — Type of protected workload, such as Azure VM or Azure Files.
- `-PolicySubType` — Backup policy subtype, such as Enhanced.
- `-Name` — Name of the backup protection policy.
- `-SchedulePolicy` — Backup schedule configuration object.
- `-RetentionPolicy` — Backup retention policy object.

#### Protect VMs and Run On-demand Backups

**Azure CLI**

**Purpose:** Enable Azure Backup for a virtual machine.

```bash
az backup protection enable-for-vm -v rsv1 -g RG1 --vm vm1 --policy-name DefaultPolicy
```

**Parameters and arguments:**

- `-v` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.
- `--vm` — Target virtual machine name or object.
- `--policy-name` — Name of the backup policy or stored access policy.

**Purpose:** Start an on-demand backup of a protected item.

```bash
az backup protection backup-now -v rsv1 -g RG1 -c vm1 -i vm1 --backup-management-type AzureIaasVM --retain-until 31-12-2026
```

**Parameters and arguments:**

- `-v` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.
- `-c` — Name of the backup container that holds the protected item.
- `-i` — Name of the protected backup item.
- `--backup-management-type` — Type of backup workload.
- `--retain-until` — Date until which the on-demand backup is kept.

**Purpose:** Start an on-demand backup of a protected item.

```bash
az backup protection backup-now
```

**Parameters:** None shown in the source.

**Purpose:** Enable Azure Backup for a virtual machine.

```bash
az backup protection enable-for-vm
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** Enable backup protection for a selected workload.

```powershell
Enable-AzRecoveryServicesBackupProtection -Policy $pol -Name vm1 -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-Policy` — Backup protection policy assigned to the workload.
- `-Name` — Name of the virtual machine to protect.
- `-ResourceGroupName` — Name of the Azure resource group.

**Purpose:** Start an on-demand backup of a protected item.

```powershell
Backup-AzRecoveryServicesBackupItem -Item $item
```

**Parameters:** `-Item` — Backup item object to protect, restore or manage.

**Purpose:** Change properties of a Recovery Services vault.

```powershell
Set-AzRecoveryServicesBackupProperty -BackupStorageRedundancy GeoRedundant
```

**Parameters:** `-BackupStorageRedundancy` — Redundancy option for backup storage, such as geo-redundant storage.

**Purpose:** Start an on-demand backup of a protected item.

```powershell
Backup-AzRecoveryServicesBackupItem
```

**Parameters:** None shown in the source.

**Purpose:** Enable backup protection for a selected workload.

```powershell
Enable-AzRecoveryServicesBackupProtection
```

**Parameters:** None shown in the source.

#### Azure Files and MARS

**Azure CLI**

**Purpose:** Prepare access to files from a VM backup recovery point for file recovery.

```bash
az backup restore files mount-rp
```

**Parameters:** None shown in the source.

**Purpose:** Enable Azure Backup for an Azure file share.

```bash
az backup protection enable-for-azurefileshare -v rsv1 -g RG1 --storage-account st1 --azure-file-share share1 --policy-name p1
```

**Parameters and arguments:**

- `-v` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.
- `--storage-account` — Storage account name or ID used by the command.
- `--azure-file-share` — Name of the Azure file share.
- `--policy-name` — Name of the backup policy or stored access policy.

**PowerShell**

**Purpose:** Enable backup protection for a selected workload.

```powershell
Enable-AzRecoveryServicesBackupProtection -WorkloadType AzureFiles -Name share1 -StorageAccountName st1 -Policy $pol
```

**Parameters and arguments:**

- `-WorkloadType` — Type of protected workload, such as Azure VM or Azure Files.
- `-Name` — Name of the Azure file share to protect.
- `-StorageAccountName` — Name of the storage account.
- `-Policy` — Backup protection policy assigned to the workload.

#### Stop Protection and Manage Jobs

**Azure CLI**

**Purpose:** Stop backup protection for an item.

```bash
az backup protection disable -v rsv1 -g RG1 -c vm1 -i vm1 [--delete-backup-data true]
```

**Parameters and arguments:**

- `-v` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.
- `-c` — Name of the backup container that holds the protected item.
- `-i` — Name of the protected backup item.
- `--delete-backup-data` — Control whether backup data is deleted when protection stops.

**Purpose:** List backup and restore jobs.

```bash
az backup job list -v rsv1 -g RG1 -o table
```

**Parameters and arguments:**

- `-v` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.
- `-o` — Output format, such as table, JSON or TSV.

**Purpose:** Recover a soft-deleted backup item.

```bash
az backup protection undelete
```

**Parameters:** None shown in the source.

**Purpose:** Stop backup protection for an item.

```bash
az backup protection disable [--delete-backup-data true]
```

**Parameters:** `--delete-backup-data` — Control whether backup data is deleted when protection stops.

**Purpose:** List backup and restore jobs.

```bash
az backup job list
```

**Parameters:** None shown in the source.

**PowerShell**

**Purpose:** List or retrieve backup and restore jobs.

```powershell
Get-AzRecoveryServicesBackupJob -Status InProgress
```

**Parameters:** `-Status` — Filter backup jobs by their current status, or return VM runtime status.

**Purpose:** Restore a soft-deleted backup item.

```powershell
Undo-AzRecoveryServicesBackupItemDeletion
```

**Parameters:** None shown in the source.

**Purpose:** List or retrieve backup and restore jobs.

```powershell
Get-AzRecoveryServicesBackupJob
```

**Parameters:** None shown in the source.

#### Site Recovery

**PowerShell**

**Purpose:** Create a Site Recovery fabric that represents the recovery infrastructure.

```powershell
New-AzRecoveryServicesAsrFabric
```

**Parameters:** None shown in the source.

**Purpose:** Map Site Recovery protection containers using a replication policy.

```powershell
New-AzRecoveryServicesAsrProtectionContainerMapping
```

**Parameters:** None shown in the source.

**Purpose:** Create a replication policy for Azure Site Recovery.

```powershell
New-AzRecoveryServicesAsrPolicy -AzureToAzure -RecoveryPointRetentionInHours 24 -ApplicationConsistentSnapshotFrequencyInHours 4
```

**Parameters and arguments:**

- `-AzureToAzure` — Use Azure-to-Azure disaster recovery.
- `-RecoveryPointRetentionInHours` — Number of hours to keep Site Recovery recovery points.
- `-ApplicationConsistentSnapshotFrequencyInHours` — Time between application-consistent recovery snapshots, in hours.

**Purpose:** Enable replication for a protected workload in Site Recovery.

```powershell
New-AzRecoveryServicesAsrReplicationProtectedItem
```

**Parameters:** None shown in the source.

**Purpose:** Test Site Recovery failover without switching the production workload.

```powershell
Start-AzRecoveryServicesAsrTestFailoverJob
```

**Parameters:** None shown in the source.

**Purpose:** Start an unplanned failover using Azure Site Recovery.

```powershell
Start-AzRecoveryServicesAsrUnplannedFailoverJob -Direction PrimaryToRecovery
```

**Parameters:** `-Direction` — Direction in which Site Recovery failover will run.

**Purpose:** Commit a successful Site Recovery failover.

```powershell
Start-AzRecoveryServicesAsrCommitFailoverJob
```

**Parameters:** None shown in the source.

**Purpose:** Change the replication direction of a protected workload.

```powershell
Update-AzRecoveryServicesAsrProtectionDirection
```

**Parameters:** None shown in the source.

**Purpose:** Create a replication policy for Azure Site Recovery.

```powershell
New-AzRecoveryServicesAsrPolicy -AzureToAzure -RecoveryPointRetentionInHours 24
```

**Parameters and arguments:**

- `-AzureToAzure` — Use Azure-to-Azure disaster recovery.
- `-RecoveryPointRetentionInHours` — Number of hours to keep Site Recovery recovery points.

**Purpose:** Start an unplanned failover using Azure Site Recovery.

```powershell
Start-AzRecoveryServicesAsrUnplannedFailoverJob
```

**Parameters:** None shown in the source.
