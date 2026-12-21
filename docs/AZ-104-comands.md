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

**Azure CLI — Send an Azure REST API request using the Azure CLI**

```shell
az rest
```

**Parameters:** None shown in the source.

---

**Azure CLI — List Azure VMs in a table**

```shell
az vm list -o table
```

**Parameters:** `-o` — Output format, such as table, JSON or TSV.

---

**Azure CLI — List running VMs with their names and resource groups**

```shell
az vm list -d --query "[?powerState=='VM running'].{Name:name, RG:resourceGroup}" -o table
```

**Parameters and arguments:**

- `-d` — Include additional runtime details, such as power state and IP addresses.
- `--query` — Select running VMs and return their names and resource groups.
- `-o` — Output format, such as table, JSON or TSV.

---

**Azure CLI — List the names of VMs in West Europe**

```shell
az vm list --query "[?location=='westeurope'].name" -o tsv
```

**Parameters and arguments:**

- `--query` — Select VMs in West Europe and return their names.
- `-o` — Output format, such as table, JSON or TSV.

---

**Azure CLI — Create a VM without waiting for the operation to finish**

```shell
az vm create ... --no-wait
```

**Parameters:** `--no-wait` — Return before the long-running Azure operation finishes.

---

**Azure CLI — Show the general structure of an Azure CLI command**

```shell
az <grupo> <subgrupo> <verbo> --opciones
```

**Parameters and arguments:**

- `--opciones` — Placeholder for options in the original syntax example.
- `<grupo> <subgrupo> <verbo>` — Placeholders for the command group, subgroup and action.

---

**PowerShell**

**PowerShell — Send an authenticated REST request to Azure Resource Manager**

```pwsh
Invoke-AzRestMethod
```

**Parameters:** None shown in the source.

---

**PowerShell — List running VMs and show their names and resource groups**

```pwsh
Get-AzVM -Status | Where-Object { $_.PowerState -eq "VM running" } | Select-Object Name, ResourceGroupName
```

**Parameters and arguments:**

- `-Status` — Return instance view and runtime status of the VM.
- `-eq` — PowerShell equality operator used to compare two values.
- `PowerShell pipeline` — Filter running VMs and select their names and resource groups.

---

**PowerShell — Stop the VMs in West Europe using background PowerShell jobs**

```pwsh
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

---

**PowerShell — List resources tagged Env=Prod and show their names and types**

```pwsh
Get-AzResource -Tag @{Env="Prod"} | Select-Object Name, ResourceType
```

**Parameters and arguments:**

- `-Tag` — Resource tag key-value pairs.
- `Name, ResourceType` — Properties returned by Select-Object.

---

**PowerShell — Show all available properties of the selected VM**

```pwsh
Get-AzVM -ResourceGroupName RG1 -Name vm1 | Format-List *
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the VM.
- `*` — Show all properties of the VM object.

---

**PowerShell — List PowerShell background jobs**

```pwsh
Get-Job
```

**Parameters:** None shown in the source.

---

**PowerShell — Read the output of a PowerShell background job**

```pwsh
Receive-Job
```

**Parameters:** None shown in the source.

---

**PowerShell — Filter the objects passed through a PowerShell pipeline**

```pwsh
Where-Object
```

**Parameters:** None shown in the source.

---

#### Sign-in, Modules and Subscription

**Azure CLI**

**Azure CLI — List subscriptions available to the signed-in account**

```shell
az account list -o table
```

**Parameters:** `-o` — Output format, such as table, JSON or TSV.

---

**Azure CLI — Select the Prod subscription for subsequent Azure CLI commands**

```shell
az account set -s "Prod"
```

**Parameters:** `-s` — Subscription name or ID to make active.

---

**Azure CLI — Sign in to Azure**

```shell
az login
```

**Parameters:** None shown in the source.

---

**Azure CLI — Show the active subscription and account details**

```shell
az account show
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — List Azure subscriptions visible to the account**

```pwsh
Get-AzSubscription
```

**Parameters:** None shown in the source.

---

**PowerShell — Set the active PowerShell subscription to Prod**

```pwsh
Set-AzContext -Subscription "Prod"
```

**Parameters:** `-Subscription` — Name or ID of the Azure subscription.

---

**PowerShell — Install a PowerShell module**

```pwsh
Install-Module Az -Scope CurrentUser
```

**Parameters and arguments:**

- `-Scope` — Install the module only for the current Windows or PowerShell user.
- `Az` — Name of the PowerShell module to install.

---

**PowerShell — Update a previously installed PowerShell module**

```pwsh
Update-Module Az
```

**Parameters:** `Az` — Name of the PowerShell module to update.

---

**PowerShell — Sign in to Azure PowerShell**

```pwsh
Connect-AzAccount
```

**Parameters:** None shown in the source.

---

**PowerShell — Show the active Azure PowerShell context**

```pwsh
Get-AzContext
```

**Parameters:** None shown in the source.

---

**PowerShell — Authenticate to the Microsoft Graph PowerShell SDK**

```pwsh
Connect-MgGraph
```

**Parameters:** None shown in the source.

---

#### Help and Tools

**Azure CLI**

**Azure CLI — Set RG1 and West Europe as the default resource group and region**

```shell
az configure --defaults group=RG1 location=westeurope
```

**Parameters:** `--defaults` — Set default CLI values such as resource group and location.

---

**Azure CLI — Update Azure CLI to a newer version**

```shell
az upgrade
```

**Parameters:** None shown in the source.

---

**Azure CLI — Find Azure CLI examples and syntax related to VM creation**

```shell
az find "vm create"
```

**Parameters:** `"vm create"` — Search phrase for the command examples.

---

**Azure CLI — Open Azure CLI interactive mode**

```shell
az interactive
```

**Parameters:** None shown in the source.

---

**Azure CLI — Display help for the selected Azure CLI command**

```shell
az <cmd> --help
```

**Parameters and arguments:**

- `--help` — Display help for the command.
- `<cmd>` — Placeholder for the Azure CLI command to look up.

---

**PowerShell**

**PowerShell — Find PowerShell commands in a module**

```pwsh
Get-Command -Module Az.Compute -Verb Get
```

**Parameters and arguments:**

- `-Module` — PowerShell module to install or search for commands.
- `-Verb` — PowerShell command verb used to filter command discovery.

---

**PowerShell — Show examples from the help documentation for New-AzVM**

```pwsh
Get-Help New-AzVM -Examples
```

**Parameters and arguments:**

- `-Examples` — Show command help examples.
- `New-AzVM` — Name of the command for which help is displayed.

---

**Other Tools**

**Command line — Open Visual Studio Code**

```shell
code
```

**Parameters:** None shown in the source.

---

## 1. Identities and Governance

### 1.1. Microsoft Entra ID

#### B2B Guest Users

**Azure CLI**

**Azure CLI — Send a Microsoft Graph REST request to invite an external user**

```shell
az rest --method post --url https://graph.microsoft.com/v1.0/invitations --body '{...}'
```

**Parameters and arguments:**

- `--method` — HTTP method used for the REST API request.
- `--url` — Microsoft Graph endpoint for creating B2B invitations.
- `--body` — HTTP request body sent to the REST API.

---

**PowerShell**

**PowerShell — Invite an external user to the tenant**

```pwsh
New-MgInvitation
```

**Parameters:** None shown in the source.

---

**PowerShell — Invite an external user to the tenant**

```pwsh
New-MgInvitation -InvitedUserEmailAddress -InviteRedirectUrl
```

**Parameters and arguments:**

- `-InvitedUserEmailAddress` — Email address of the external user to invite.
- `-InviteRedirectUrl` — URL the guest opens after accepting the invitation.

---

#### Licenses

**PowerShell**

**PowerShell — Update properties of a Microsoft Entra user**

```pwsh
Update-MgUser -UserId u -UsageLocation ES
```

**Parameters and arguments:**

- `-UserId` — Microsoft Entra user ID or user principal name.
- `-UsageLocation` — Country or region where the user's license is used.

---

**PowerShell — Assign a license to a Microsoft Entra user using its SKU ID**

```pwsh
Set-MgUserLicense -UserId u -AddLicenses @{SkuId="..."} -RemoveLicenses @()
```

**Parameters and arguments:**

- `-UserId` — Microsoft Entra user ID or user principal name.
- `-AddLicenses` — Licenses to assign to the user or group.
- `-RemoveLicenses` — Licenses to remove from the user or group.

---

**PowerShell — Assign or remove licenses for members of a Microsoft Entra group**

```pwsh
Set-MgGroupLicense
```

**Parameters:** None shown in the source.

---

**PowerShell — List license SKUs available in the tenant**

```pwsh
Get-MgSubscribedSku
```

**Parameters:** None shown in the source.

---

**PowerShell — Update properties of a Microsoft Entra user**

```pwsh
Update-MgUser -UsageLocation ES
```

**Parameters:** `-UsageLocation` — Country or region where the user's license is used.

---

**PowerShell — Assign a license using its SKU ID**

```pwsh
Set-MgUserLicense -AddLicenses @{SkuId=...} -RemoveLicenses @()
```

**Parameters and arguments:**

- `-AddLicenses` — Licenses to assign to the user or group.
- `-RemoveLicenses` — Licenses to remove from the user or group.

---

**PowerShell — Assign or remove licenses for a Microsoft Entra user**

```pwsh
Set-MgUserLicense
```

**Parameters:** None shown in the source.

---

#### Users

**Azure CLI**

**Azure CLI — Create a user in Microsoft Entra ID**

```shell
az ad user create --display-name --user-principal-name --password
```

**Parameters and arguments:**

- `--display-name` — Friendly name displayed for the resource or directory object.
- `--user-principal-name` — User's sign-in name, normally in email address format.
- `--password` — Password for the user account.

---

**Azure CLI — Create a user in Microsoft Entra ID**

```shell
az ad user create --display-name Ana --user-principal-name ana@contoso.com --password ...
```

**Parameters and arguments:**

- `--display-name` — Friendly name displayed for the resource or directory object.
- `--user-principal-name` — User's sign-in name, normally in email address format.
- `--password` — Password for the user account.

---

**Azure CLI — List Microsoft Entra users that match a filter**

```shell
az ad user list --filter "startswith(displayName,'A')"
```

**Parameters:** `--filter` — Expression used to select matching objects or records.

---

**PowerShell**

**PowerShell — Create a Microsoft Entra user using Microsoft Graph**

```pwsh
New-MgUser -DisplayName -UserPrincipalName -MailNickname -AccountEnabled -PasswordProfile @{Password="..."; ForceChangePasswordNextSignIn=$true}
```

**Parameters and arguments:**

- `-DisplayName` — Friendly name displayed for the resource or directory object.
- `-UserPrincipalName` — User's sign-in name, normally in email address format.
- `-MailNickname` — Mail alias for the user or group.
- `-AccountEnabled` — Enable the user account so it can sign in.
- `-PasswordProfile` — Initial user password and password change settings.

---

**PowerShell — Create a Microsoft Entra user using Azure PowerShell**

```pwsh
New-AzADUser
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a Microsoft Entra user using Microsoft Graph**

```pwsh
New-MgUser
```

**Parameters:** None shown in the source.

---

#### Groups and Members

**Azure CLI**

**Azure CLI — Create a group in Microsoft Entra ID**

```shell
az ad group create --display-name --mail-nickname
```

**Parameters and arguments:**

- `--display-name` — Friendly name displayed for the resource or directory object.
- `--mail-nickname` — Mail alias for the user or group.

---

**Azure CLI — Add a member to a Microsoft Entra group**

```shell
az ad group member add --group --member-id
```

**Parameters and arguments:**

- `--group` — Name or object ID of the directory group.
- `--member-id` — Object ID of the user or service principal to add to the group.

---

**Azure CLI — Create a group in Microsoft Entra ID**

```shell
az ad group create --display-name g1 --mail-nickname g1
```

**Parameters and arguments:**

- `--display-name` — Friendly name displayed for the resource or directory object.
- `--mail-nickname` — Mail alias for the user or group.

---

**Azure CLI — Add a member to a Microsoft Entra group**

```shell
az ad group member add --group g1 --member-id <id>
```

**Parameters and arguments:**

- `--group` — Name or object ID of the directory group.
- `--member-id` — Object ID of the user or service principal to add to the group.

---

**PowerShell**

**PowerShell — Create a Microsoft Entra group using Microsoft Graph**

```pwsh
New-MgGroup -DisplayName -MailNickname -SecurityEnabled -MailEnabled:$false
```

**Parameters and arguments:**

- `-DisplayName` — Friendly name displayed for the resource or directory object.
- `-MailNickname` — Mail alias for the user or group.
- `-SecurityEnabled` — Whether the group can be used as a security group.
- `-MailEnabled` — Whether the group supports email.

---

**PowerShell — Create a Microsoft Entra group using Azure PowerShell**

```pwsh
New-AzADGroup
```

**Parameters:** None shown in the source.

---

**PowerShell — Add a directory object to a group using Microsoft Graph**

```pwsh
New-MgGroupMember -GroupId -DirectoryObjectId
```

**Parameters and arguments:**

- `-GroupId` — ID of the Microsoft Entra group.
- `-DirectoryObjectId` — Directory object ID of the group member or deleted object.

---

**PowerShell — Add a directory object to a Microsoft Entra group**

```pwsh
Add-AzADGroupMember
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a Microsoft Entra group using Microsoft Graph**

```pwsh
New-MgGroup -SecurityEnabled -MailEnabled:$false -MailNickname g1 -DisplayName g1
```

**Parameters and arguments:**

- `-SecurityEnabled` — Whether the group can be used as a security group.
- `-MailEnabled` — Whether the group supports email.
- `-MailNickname` — Mail alias for the user or group.
- `-DisplayName` — Friendly name displayed for the resource or directory object.

---

**PowerShell — Add a directory object to a group using Microsoft Graph**

```pwsh
New-MgGroupMember -GroupId <id> -DirectoryObjectId <id>
```

**Parameters and arguments:**

- `-GroupId` — ID of the Microsoft Entra group.
- `-DirectoryObjectId` — Directory object ID of the group member or deleted object.

---

**PowerShell — Retrieve groups from Microsoft Entra ID**

```pwsh
Get-MgGroup
```

**Parameters:** None shown in the source.

---

#### Bulk User Creation

**PowerShell**

**PowerShell — Import user records from users.csv for bulk processing**

```pwsh
Import-Csv .\users.csv
```

**Parameters:** `.\users.csv` — Path to the CSV file containing user data.

---

**PowerShell — Illustrate creating a Microsoft Entra user for each object in a pipeline**

```pwsh
ForEach-Object { New-MgUser ... }
```

**Parameters:** `{ New-MgUser ... }` — Script block to run for each input object; user details are omitted in the source.

---

#### Restore Users and Groups

**PowerShell**

**PowerShell — Restore a directory object from the deleted items container**

```pwsh
Restore-MgDirectoryDeletedItem -DirectoryObjectId
```

**Parameters:** `-DirectoryObjectId` — Directory object ID of the group member or deleted object.

---

#### Identity Synchronization

**PowerShell**

**PowerShell — Start a Microsoft Entra Connect synchronization cycle**

```pwsh
Start-ADSyncSyncCycle -PolicyType Delta
```

**Parameters:** `-PolicyType` — Synchronization cycle type; Delta processes changes since the previous sync.

---

#### Legacy Cmdlets (Retired)

**PowerShell**

**PowerShell — Create a directory user with the legacy AzureAD module (retired)**

```pwsh
New-AzureADUser
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a user with the legacy MSOnline module (retired)**

```pwsh
New-MsolUser
```

**Parameters:** None shown in the source.

---

#### Managed Identities

**Azure CLI**

**Azure CLI — Create a user-assigned managed identity**

```shell
az identity create -g RG1 -n mi1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the managed identity.

---

**Azure CLI — Assign a managed identity to a VM**

```shell
az vm identity assign -g RG1 -n vm1 [--identities mi1]
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.
- `--identities` — Managed identities to assign to the resource.

---

**PowerShell**

**PowerShell — Create a user-assigned managed identity**

```pwsh
New-AzUserAssignedIdentity
```

**Parameters:** None shown in the source.

---

**PowerShell — Enable a system-assigned managed identity on a VM**

```pwsh
Update-AzVM -IdentityType SystemAssigned
```

**Parameters:** `-IdentityType` — Type of managed identity assigned to the resource.

---

### 1.2. RBAC

#### Role Assignments

**Azure CLI**

**Azure CLI — List Azure RBAC role assignments**

```shell
az role assignment list --assignee ana@contoso.com --all --include-inherited
```

**Parameters and arguments:**

- `--assignee` — User, group or service principal that receives the role.
- `--all` — Include all matching assignments or results.
- `--include-inherited` — Include role assignments inherited from parent scopes.

---

**Azure CLI — Assign an Azure RBAC role to a principal at a scope**

```shell
az role assignment create --assignee ana@contoso.com --role Contributor --resource-group RG1
```

**Parameters and arguments:**

- `--assignee` — User, group or service principal that receives the role.
- `--role` — Name or ID of the RBAC role to assign or retrieve.
- `--resource-group` — Name of the Azure resource group.

---

**Azure CLI — List Azure RBAC role assignments**

```shell
az role assignment list --resource-group RG1 --include-inherited
```

**Parameters and arguments:**

- `--resource-group` — Name of the Azure resource group.
- `--include-inherited` — Include role assignments inherited from parent scopes.

---

**Azure CLI — Remove an Azure RBAC role assignment**

```shell
az role assignment delete --assignee ... --role ... --resource-group RG1
```

**Parameters and arguments:**

- `--assignee` — User, group or service principal that receives the role.
- `--role` — Name or ID of the RBAC role to assign or retrieve.
- `--resource-group` — Name of the Azure resource group.

---

**Azure CLI — List Azure RBAC role assignments**

```shell
az role assignment list --assignee --all
```

**Parameters and arguments:**

- `--assignee` — User, group or service principal that receives the role.
- `--all` — Include all matching assignments or results.

---

**Azure CLI — List Azure RBAC role assignments**

```shell
az role assignment list --assignee ana@contoso.com --all
```

**Parameters and arguments:**

- `--assignee` — User, group or service principal that receives the role.
- `--all` — Include all matching assignments or results.

---

**Azure CLI — Assign an Azure RBAC role to a principal at a scope**

```shell
az role assignment create
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — List Azure RBAC role assignments**

```pwsh
Get-AzRoleAssignment -SignInName ana@contoso.com -ExpandPrincipalGroups
```

**Parameters and arguments:**

- `-SignInName` — Sign-in name of the user whose role assignment is managed.
- `-ExpandPrincipalGroups` — Include role assignments granted through group membership.

---

**PowerShell — List Azure RBAC role assignments**

```pwsh
Get-AzRoleAssignment -ResourceGroupName RG1
```

**Parameters:** `-ResourceGroupName` — Name of the Azure resource group.

---

**PowerShell — List Azure RBAC role assignments**

```pwsh
Get-AzRoleAssignment -SignInName ... -ExpandPrincipalGroups
```

**Parameters and arguments:**

- `-SignInName` — Sign-in name of the user whose role assignment is managed.
- `-ExpandPrincipalGroups` — Include role assignments granted through group membership.

---

**PowerShell — Assign an Azure RBAC role to a principal**

```pwsh
New-AzRoleAssignment
```

**Parameters:** None shown in the source.

---

**Original Command Fragments**

**Parameter or command fragment — Specify a principal object ID and subscription scope for a role assignment filter**

```text
-ObjectId <id> -Scope /subscriptions/<id>
```

**Parameters and arguments:**

- `-ObjectId` — Directory object ID of the principal.
- `-Scope` — Resource or hierarchy level where the role, policy or alert applies.

---

**Parameter or command fragment — Limit the role assignment operation to a subscription scope**

```text
--scope /subscriptions/<id>
```

**Parameters:** `--scope` — Resource or hierarchy level where the role, policy or alert applies.

---

**Parameter or command fragment — Filter assignments by sign-in name and include group assignments**

```text
-SignInName ana@contoso.com -ExpandPrincipalGroups
```

**Parameters and arguments:**

- `-SignInName` — Sign-in name of the user whose role assignment is managed.
- `-ExpandPrincipalGroups` — Include role assignments granted through group membership.

---

**Parameter or command fragment — Filter role assignments by user and include assignments at all scopes**

```text
--assignee ana@contoso.com --all
```

**Parameters and arguments:**

- `--assignee` — User, group or service principal that receives the role.
- `--all` — Include all matching assignments or results.

---

#### Role Definitions

**Azure CLI**

**Azure CLI — Create a custom Azure RBAC role**

```shell
az role definition create --role-definition role.json
```

**Parameters:** `--role-definition` — JSON role definition file or role configuration.

---

**Azure CLI — Update a custom Azure RBAC role**

```shell
az role definition update
```

**Parameters:** None shown in the source.

---

**Azure CLI — List Azure RBAC role definitions**

```shell
az role definition list --name "Virtual Machine Contributor"
```

**Parameters:** `--name` — Name of the RBAC role definition to find.

---

**Azure CLI — Update a custom Azure RBAC role**

```shell
az role definition update ...
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — Create a custom Azure RBAC role**

```pwsh
New-AzRoleDefinition -InputFile role.json
```

**Parameters:** `-InputFile` — Path to the JSON definition file.

---

**PowerShell — Update an existing custom Azure RBAC role**

```pwsh
Set-AzRoleDefinition
```

**Parameters:** None shown in the source.

---

**PowerShell — Get the permissions defined by an Azure RBAC role**

```pwsh
Get-AzRoleDefinition "Virtual Machine Contributor"
```

**Parameters:** `"Virtual Machine Contributor"` — Name of the RBAC role definition.

---

**PowerShell — Assign an Azure RBAC role to a principal**

```pwsh
New-AzRoleAssignment -SignInName ana@contoso.com -RoleDefinitionName Contributor -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-SignInName` — Sign-in name of the user whose role assignment is managed.
- `-RoleDefinitionName` — Name or ID of the RBAC role to assign or retrieve.
- `-ResourceGroupName` — Name of the Azure resource group.

---

**PowerShell — Remove an Azure RBAC role assignment**

```pwsh
Remove-AzRoleAssignment -SignInName ... -RoleDefinitionName ... -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-SignInName` — Sign-in name of the user whose role assignment is managed.
- `-RoleDefinitionName` — Name or ID of the RBAC role to assign or retrieve.
- `-ResourceGroupName` — Name of the Azure resource group.

---

**PowerShell — Read the control-plane actions excluded by the Contributor role definition**

```pwsh
(Get-AzRoleDefinition Contributor).NotActions
```

**Parameters and arguments:**

- `Contributor` — Name of the role to retrieve.
- `.NotActions` — Property containing excluded management actions.

---

**PowerShell — Update an existing custom Azure RBAC role**

```pwsh
Set-AzRoleDefinition -InputFile role.json
```

**Parameters:** `-InputFile` — Path to the JSON definition file.

---

**PowerShell — Export the Contributor role definition as JSON text**

```pwsh
Get-AzRoleDefinition Contributor | ConvertTo-Json -Depth 5
```

**Parameters and arguments:**

- `-Depth` — Maximum depth used when converting objects to JSON.
- `Contributor` — Name of the role definition converted to JSON.

---

#### Provider Operations

**Azure CLI**

**Azure CLI — Show the operations supported by a resource provider namespace**

```shell
az provider operation show --namespace Microsoft.Compute
```

**Parameters:** `--namespace` — Resource provider namespace, such as Microsoft.Compute.

---

**Azure CLI — Show the operations supported by a resource provider namespace**

```shell
az provider operation show --namespace Microsoft.Storage
```

**Parameters:** `--namespace` — Resource provider namespace, such as Microsoft.Compute.

---

**PowerShell**

**PowerShell — List supported VM management operations**

```pwsh
Get-AzProviderOperation "Microsoft.Compute/virtualMachines/*"
```

**Parameters:** `"Microsoft.Compute/virtualMachines/*"` — Operation pattern for virtual machine management actions.

---

**PowerShell — List supported Azure Storage management operations**

```pwsh
Get-AzProviderOperation "Microsoft.Storage/*"
```

**Parameters:** `"Microsoft.Storage/*"` — Operation pattern for storage management actions.

---

#### Elevate Access

**Azure CLI**

**Azure CLI — Send a REST API request using Azure CLI authentication**

```shell
az rest --method post --url "/providers/Microsoft.Authorization/elevateAccess?api-version=2016-07-01"
```

**Parameters and arguments:**

- `--method` — HTTP method used for the REST API request.
- `--url` — URI of the Azure REST API endpoint.

---

**Azure CLI — Remove an Azure RBAC role assignment**

```shell
az role assignment delete --assignee ga@contoso.com --role "User Access Administrator" --scope "/"
```

**Parameters and arguments:**

- `--assignee` — User, group or service principal that receives the role.
- `--role` — Name or ID of the RBAC role to assign or retrieve.
- `--scope` — Resource or hierarchy level where the role, policy or alert applies.

---

**PowerShell**

**PowerShell — Remove an Azure RBAC role assignment**

```pwsh
Remove-AzRoleAssignment -SignInName ga@contoso.com -RoleDefinitionName "User Access Administrator" -Scope "/"
```

**Parameters and arguments:**

- `-SignInName` — Sign-in name of the user whose role assignment is managed.
- `-RoleDefinitionName` — Name or ID of the RBAC role to assign or retrieve.
- `-Scope` — Resource or hierarchy level where the role, policy or alert applies.

---

### 1.3. Subscriptions, Policies, Locks, Tags and Costs

#### Azure Policy

**Azure CLI**

**Azure CLI — Trigger a policy compliance scan**

```shell
az policy state trigger-scan
```

**Parameters:** None shown in the source.

---

**Azure CLI — Assign an Azure Policy definition to a scope**

```shell
az policy assignment create --name loc --scope <id> --policy <def> --params '{"listOfAllowedLocations": {"value":["westeurope"]}}'
```

**Parameters and arguments:**

- `--name` — Name of the policy assignment.
- `--scope` — Resource or hierarchy level where the role, policy or alert applies.
- `--policy` — Policy definition ID or name to assign.
- `--params` — Policy assignment parameter values in JSON format.

---

**Azure CLI — List policy compliance results**

```shell
az policy state list --filter "complianceState eq 'NonCompliant'"
```

**Parameters:** `--filter` — Expression used to select matching objects or records.

---

**Azure CLI — Start a remediation task for non-compliant resources**

```shell
az policy remediation create
```

**Parameters:** None shown in the source.

---

**Azure CLI — Assign an Azure Policy definition to a scope**

```shell
az policy assignment create -n loc --policy <id o nombre> --scope <id> --params '{...}'
```

**Parameters and arguments:**

- `-n` — Name of the policy assignment.
- `--policy` — Policy definition ID or name to assign.
- `--scope` — Resource or hierarchy level where the role, policy or alert applies.
- `--params` — Policy assignment parameter values in JSON format.

---

**PowerShell**

**PowerShell — Start a policy compliance scan**

```pwsh
Start-AzPolicyComplianceScan
```

**Parameters:** None shown in the source.

---

**PowerShell — Assign the built-in policy example with West Europe as an allowed location**

```pwsh
New-AzPolicyAssignment -Name loc -Scope <id> -PolicyDefinition (Get-AzPolicyDefinition -BuiltIn ...) -PolicyParameterObject @{listOfAllowedLocations=@("westeurope")}
```

**Parameters and arguments:**

- `-Name` — Name of the policy assignment.
- `-Scope` — Resource or hierarchy level where the role, policy or alert applies.
- `-PolicyDefinition` — Policy definition to assign.
- `-BuiltIn` — Select a built-in policy definition.
- `-PolicyParameterObject` — Values passed to the parameters of the policy definition.

---

**PowerShell — Read Azure Policy compliance results**

```pwsh
Get-AzPolicyState -Filter "ComplianceState eq 'NonCompliant'"
```

**Parameters:** `-Filter` — Expression used to select matching objects or records.

---

**PowerShell — Start an Azure Policy remediation task**

```pwsh
Start-AzPolicyRemediation
```

**Parameters:** None shown in the source.

---

**PowerShell — Assign an Azure Policy definition to the selected scope**

```pwsh
New-AzPolicyAssignment -Name loc -PolicyDefinition $def -Scope <id> -PolicyParameterObject @{...}
```

**Parameters and arguments:**

- `-Name` — Name of the policy assignment.
- `-PolicyDefinition` — Policy definition to assign.
- `-Scope` — Resource or hierarchy level where the role, policy or alert applies.
- `-PolicyParameterObject` — Values passed to the parameters of the policy definition.

---

#### Resource locks

**Azure CLI**

**Azure CLI — Create a ReadOnly resource lock to prevent Azure management changes**

```shell
az lock create --name NoBorrar --lock-type ReadOnly --resource-group RG1 [--resource-name app1 --resource-type Microsoft.Web/sites]
```

**Parameters and arguments:**

- `--name` — Name of the resource lock to create.
- `--lock-type` — Lock type, such as CanNotDelete or ReadOnly.
- `--resource-group` — Name of the Azure resource group.
- `--resource-name` — Name of the resource targeted by the operation.
- `--resource-type` — Azure resource type used to identify the target.

---

**Azure CLI — List resource locks**

```shell
az lock list
```

**Parameters:** None shown in the source.

---

**Azure CLI — Remove a resource lock**

```shell
az lock delete --name NoBorrar --resource-group RG1
```

**Parameters and arguments:**

- `--name` — Name of the lock to remove.
- `--resource-group` — Name of the Azure resource group.

---

**Azure CLI — Create a CanNotDelete lock to prevent resource deletion**

```shell
az lock create -n L1 --lock-type CanNotDelete -g RG1 [--resource-name vm1 --resource-type Microsoft.Compute/virtualMachines]
```

**Parameters and arguments:**

- `-n` — Name of the resource lock.
- `--lock-type` — Lock type, such as CanNotDelete or ReadOnly.
- `-g` — Name of the Azure resource group.
- `--resource-name` — Name of the resource targeted by the operation.
- `--resource-type` — Azure resource type used to identify the target.

---

**Azure CLI — Remove a resource lock**

```shell
az lock delete
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — Create a resource lock**

```pwsh
New-AzResourceLock -LockLevel CanNotDelete -LockName NoBorrar -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-LockLevel` — Lock type, such as CanNotDelete or ReadOnly.
- `-LockName` — Name of the resource lock.
- `-ResourceGroupName` — Name of the Azure resource group.

---

**PowerShell — List Azure resource locks**

```pwsh
Get-AzResourceLock
```

**Parameters:** None shown in the source.

---

**PowerShell — Remove a resource lock**

```pwsh
Remove-AzResourceLock -LockId <id>
```

**Parameters:** `-LockId` — Resource ID of the lock to remove.

---

**PowerShell — Create a resource lock**

```pwsh
New-AzResourceLock -LockLevel CanNotDelete -LockName L1 -ResourceGroupName RG1 [-ResourceName vm1 -ResourceType ...]
```

**Parameters and arguments:**

- `-LockLevel` — Lock type, such as CanNotDelete or ReadOnly.
- `-LockName` — Name of the resource lock.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-ResourceName` — Name of the resource targeted by the operation.
- `-ResourceType` — Azure resource type used to identify the target.

---

#### Resource groups

**Azure CLI**

**Azure CLI — Create an Azure resource group**

```shell
az group create -n RG1 -l westeurope
```

**Parameters and arguments:**

- `-n` — Name of the resource group.
- `-l` — Azure region of the resource or operation.

---

**Azure CLI — Delete an Azure resource group and the resources inside it**

```shell
az group delete -n RG1 --yes --no-wait
```

**Parameters and arguments:**

- `-n` — Name of the resource group.
- `--yes` — Skip the confirmation prompt.
- `--no-wait` — Return before the long-running Azure operation finishes.

---

**Azure CLI — List resource groups with their names and regions**

```shell
az group list --query "[].{name:name, loc:location}" --output table
```

**Parameters and arguments:**

- `--query` — Return resource group names and locations.
- `--output` — Output format, such as table, JSON or TSV.

---

**Azure CLI — Check whether a resource group exists**

```shell
az group exists -n RG1
```

**Parameters:** `-n` — Name of the resource group.

---

**PowerShell**

**PowerShell — Create an Azure resource group**

```pwsh
New-AzResourceGroup -Name RG1 -Location westeurope
```

**Parameters and arguments:**

- `-Name` — Name of the resource group.
- `-Location` — Azure region where the resource is managed or created.

---

**Original Command Fragments**

**Parameter or command fragment — Identify a virtual machine by its name and resource type**

```text
-ResourceName vm1 -ResourceType Microsoft.Compute/virtualMachines
```

**Parameters and arguments:**

- `-ResourceName` — Name of the resource targeted by the operation.
- `-ResourceType` — Azure resource type used to identify the target.

---

#### Tags

**Azure CLI**

**Azure CLI — Add or update the Owner tag without replacing the other tags**

```shell
az tag update --resource-id <id> --operation Merge --tags Owner=Ana
```

**Parameters and arguments:**

- `--resource-id` — Full Azure resource ID of the target resource.
- `--operation` — Operation to perform, such as Merge or Replace.
- `--tags` — Resource tag key-value pairs.

---

**Azure CLI — Create or replace the tag set at the selected Azure scope**

```shell
az tag create --resource-id <id> --tags Env=Prod
```

**Parameters and arguments:**

- `--resource-id` — Full Azure resource ID of the target resource.
- `--tags` — Resource tag key-value pairs.

---

**Azure CLI — Update properties of a resource group**

```shell
az group update -n RG1 --set tags.Env=Prod
```

**Parameters and arguments:**

- `-n` — Name of the resource group.
- `--set` — Update resource properties using property paths and values.

---

**Azure CLI — Set resource tags; the shown command can replace existing tags**

```shell
az resource tag --tags Env=Prod --ids <id>
```

**Parameters and arguments:**

- `--tags` — Resource tag key-value pairs.
- `--ids` — Full Azure resource ID(s) of the resources.

---

**Azure CLI — List Azure resources, optionally filtered by tag**

```shell
az resource list --tag Env=Prod
```

**Parameters:** `--tag` — Resource tag key-value pairs.

---

**Azure CLI — List resource groups with the specified tag**

```shell
az group list --tag Env=Prod
```

**Parameters:** `--tag` — Resource tag key-value pairs.

---

**Azure CLI — Create an Azure resource group**

```shell
az group create -n RG1 -l westeurope --tags Env=Prod
```

**Parameters and arguments:**

- `-n` — Name of the resource group.
- `-l` — Azure region of the resource or operation.
- `--tags` — Resource tag key-value pairs.

---

**PowerShell**

**PowerShell — Merge the Owner tag into the existing tags**

```pwsh
Update-AzTag -ResourceId <id> -Tag @{Owner="Ana"} -Operation Merge
```

**Parameters and arguments:**

- `-ResourceId` — Full Azure resource ID of the target resource.
- `-Tag` — Resource tag key-value pairs.
- `-Operation` — Operation to perform, such as Merge or Replace.

---

**PowerShell — Create or replace the tag set at the selected Azure scope**

```pwsh
New-AzTag -ResourceId <id> -Tag @{Env="Prod"}
```

**Parameters and arguments:**

- `-ResourceId` — Full Azure resource ID of the target resource.
- `-Tag` — Resource tag key-value pairs.

---

**PowerShell — Replace the resource group tags with the specified tag set**

```pwsh
Set-AzResourceGroup -Name RG1 -Tag @{Env="Prod"}
```

**Parameters and arguments:**

- `-Name` — Name of the resource group.
- `-Tag` — Resource tag key-value pairs.

---

**PowerShell — Show the tags on the named Azure resource**

```pwsh
(Get-AzResource -Name vm1).Tags
```

**Parameters and arguments:**

- `-Name` — Name of the resource whose tags are retrieved.
- `.Tags` — Property that contains resource tags.

---

**PowerShell — List resource groups with the specified tag**

```pwsh
Get-AzResourceGroup -Tag @{Env="Prod"}
```

**Parameters:** `-Tag` — Resource tag key-value pairs.

---

**PowerShell — Merge, replace or delete resource tags**

```pwsh
Update-AzTag
```

**Parameters:** None shown in the source.

---

**PowerShell — Create an Azure resource group**

```pwsh
New-AzResourceGroup -Name RG1 -Location westeurope -Tag @{Env="Prod"}
```

**Parameters and arguments:**

- `-Name` — Name of the resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-Tag` — Resource tag key-value pairs.

---

**PowerShell — Replace the resource group tags with the specified tag set**

```pwsh
Set-AzResourceGroup -Name RG1 -Tag @{...}
```

**Parameters and arguments:**

- `-Name` — Name of the resource group.
- `-Tag` — Resource tag key-value pairs.

---

**PowerShell — List Azure resources with the specified tag**

```pwsh
Get-AzResource -Tag @{Env="Prod"}
```

**Parameters:** `-Tag` — Resource tag key-value pairs.

---

#### Management groups

**Azure CLI**

**Azure CLI — Create a management group to organize Azure subscriptions**

```shell
az account management-group create --name mg-prod --display-name Prod --parent <id>
```

**Parameters and arguments:**

- `--name` — ID of the management group.
- `--display-name` — Friendly name displayed for the resource or directory object.
- `--parent` — Parent management group ID.

---

**Azure CLI — Add a subscription to a management group**

```shell
az account management-group subscription add --name mg-prod --subscription <id>
```

**Parameters and arguments:**

- `--name` — ID of the management group.
- `--subscription` — Name or ID of the Azure subscription.

---

**Azure CLI — Create a management group to organize Azure subscriptions**

```shell
az account management-group create -n mg1 --display-name "MG 1"
```

**Parameters and arguments:**

- `-n` — ID of the management group.
- `--display-name` — Friendly name displayed for the resource or directory object.

---

**Azure CLI — Add a subscription to a management group**

```shell
az account management-group subscription add -n mg1 --subscription <id>
```

**Parameters and arguments:**

- `-n` — ID of the management group.
- `--subscription` — Name or ID of the Azure subscription.

---

**PowerShell**

**PowerShell — Create a management group**

```pwsh
New-AzManagementGroup -GroupName mg-prod -DisplayName "Prod" -ParentId <id>
```

**Parameters and arguments:**

- `-GroupName` — Name or ID of the management group.
- `-DisplayName` — Friendly name displayed for the resource or directory object.
- `-ParentId` — Parent management group ID.

---

#### Subscriptions and Providers

**Azure CLI**

**Azure CLI — Register a resource provider in the subscription**

```shell
az provider register --namespace Microsoft.Compute
```

**Parameters:** `--namespace` — Resource provider namespace, such as Microsoft.Compute.

---

**Azure CLI — List resource providers that are registered in the subscription**

```shell
az provider list --query "[?registrationState=='Registered']"
```

**Parameters:** `--query` — Return only registered resource providers.

---

**PowerShell**

**PowerShell — Add a subscription to a management group**

```pwsh
New-AzManagementGroupSubscription -GroupName mg-prod -SubscriptionId <id>
```

**Parameters and arguments:**

- `-GroupName` — Name or ID of the management group.
- `-SubscriptionId` — Name or ID of the Azure subscription.

---

**PowerShell — Register an Azure resource provider in the subscription**

```pwsh
Register-AzResourceProvider -ProviderNamespace Microsoft.Compute
```

**Parameters:** `-ProviderNamespace` — Resource provider namespace, such as Microsoft.Compute.

---

**PowerShell — Add a subscription to a management group**

```pwsh
New-AzManagementGroupSubscription -GroupName mg1 -SubscriptionId <id>
```

**Parameters and arguments:**

- `-GroupName` — Name or ID of the management group.
- `-SubscriptionId` — Name or ID of the Azure subscription.

---

#### Move Resources

**Azure CLI**

**Azure CLI — Move a resource to RG2, optionally in another subscription**

```shell
az resource move --destination-group RG2 --ids <id> [--destination-subscription-id <id>]
```

**Parameters and arguments:**

- `--destination-group` — Resource group that receives the moved resources.
- `--ids` — Full Azure resource ID(s) of the resources.
- `--destination-subscription-id` — Subscription that receives resources during a move.

---

**Azure CLI — Call the management action used to validate a resource move**

```shell
az resource invoke-action --action validateMoveResources
```

**Parameters:** `--action` — Name of the resource management action to invoke.

---

**Azure CLI — Move two resources to RG2, optionally in another subscription**

```shell
az resource move --destination-group RG2 --ids <id1> <id2> [--destination-subscription-id <id>]
```

**Parameters and arguments:**

- `--destination-group` — Resource group that receives the moved resources.
- `--ids` — Full Azure resource ID(s) of the resources.
- `--destination-subscription-id` — Subscription that receives resources during a move.

---

**PowerShell**

**PowerShell — Delete a resource group and the resources inside it**

```pwsh
Remove-AzResourceGroup -Name RG1 -Force
```

**Parameters and arguments:**

- `-Name` — Name of the resource group to delete.
- `-Force` — Proceed without the normal confirmation prompt when supported.

---

**PowerShell — Move a resource to RG2, optionally in another subscription**

```pwsh
Move-AzResource -DestinationResourceGroupName RG2 -ResourceId <id> [-DestinationSubscriptionId <id>]
```

**Parameters and arguments:**

- `-DestinationResourceGroupName` — Resource group that receives the moved resources.
- `-ResourceId` — Full Azure resource ID of the target resource.
- `-DestinationSubscriptionId` — Subscription that receives resources during a move.

---

**PowerShell — Invoke an Azure resource management action**

```pwsh
Invoke-AzResourceAction -Action validateMoveResources
```

**Parameters:** `-Action` — Name of the management action to invoke.

---

**PowerShell — Delete a resource group and the resources inside it**

```pwsh
Remove-AzResourceGroup -Name RG1 -Force -AsJob
```

**Parameters and arguments:**

- `-Name` — Name of the resource group to delete.
- `-Force` — Proceed without the normal confirmation prompt when supported.
- `-AsJob` — Run the operation as a background PowerShell job.

---

**PowerShell — Move two resources to RG2**

```pwsh
Move-AzResource -DestinationResourceGroupName RG2 -ResourceId <id1>,<id2>
```

**Parameters and arguments:**

- `-DestinationResourceGroupName` — Resource group that receives the moved resources.
- `-ResourceId` — Full Azure resource ID of the target resource.

---

#### Budgets

**Azure CLI**

**Azure CLI — Create a cost budget to track Azure spending and trigger configured notifications**

```shell
az consumption budget create --amount 500 --budget-name b1 --category cost --time-grain monthly --start-date ... --end-date ...
```

**Parameters and arguments:**

- `--amount` — Budget limit in the billing currency.
- `--budget-name` — Name of the cost budget.
- `--category` — Category of the budget or event.
- `--time-grain` — Budget reset interval or metric sampling period.
- `--start-date` — Budget start date.
- `--end-date` — End date of the budget.

---

**PowerShell**

**PowerShell — Create a monthly cost budget of 500 with notifications**

```pwsh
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

---

**PowerShell — Create a monthly cost budget of 500**

```pwsh
New-AzConsumptionBudget -Amount 500 -Name b1 -Category Cost -TimeGrain Monthly -StartDate ...
```

**Parameters and arguments:**

- `-Amount` — Budget limit in the billing currency.
- `-Name` — Name of the cost budget.
- `-Category` — Category of the budget or event.
- `-TimeGrain` — Budget reset interval or metric sampling period.
- `-StartDate` — Budget start date.

---

#### Subscriptions and Management Groups

**PowerShell**

**PowerShell — Create a management group**

```pwsh
New-AzManagementGroup -GroupName mg1
```

**Parameters:** `-GroupName` — Name or ID of the management group.

---

## 2. Storage

### 2.1. Storage Accounts

#### Create a Storage Account

**Azure CLI**

**Azure CLI — Create an Azure Storage account**

```shell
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

---

**PowerShell**

**PowerShell — Create a storage account**

```pwsh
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

---

**PowerShell — Create a storage account**

```pwsh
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

---

#### Redundancy, Access Tiers and Account Upgrades

**Azure CLI**

**Azure CLI — Change storage redundancy to read-access geo-redundant storage (RA-GRS)**

```shell
az storage account update -n st1 -g RG1 --sku Standard_RAGRS
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `-g` — Name of the Azure resource group.
- `--sku` — Storage account redundancy and performance SKU, such as Standard_GRS.

---

**Azure CLI — Start a storage account redundancy migration**

```shell
az storage account migration start -n st1 -g RG1 --sku Standard_ZRS
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `-g` — Name of the Azure resource group.
- `--sku` — Target redundancy SKU for the storage account migration.

---

**Azure CLI — Change the storage account kind to StorageV2**

```shell
az storage account update -n st1 -g RG1 --set kind=StorageV2
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `-g` — Name of the Azure resource group.
- `--set` — Update resource properties using property paths and values.

---

**Azure CLI — Count storage accounts using the Standard_LRS SKU**

```shell
az storage account list --query "[?sku.name=='Standard_LRS'] | length(@)"
```

**Parameters:** `--query` — Count storage accounts with the Standard_LRS SKU.

---

**Azure CLI — Change storage redundancy to zone-redundant storage (ZRS)**

```shell
az storage account update --sku Standard_ZRS
```

**Parameters:** `--sku` — Storage account redundancy and performance SKU, such as Standard_GRS.

---

**PowerShell**

**PowerShell — Change storage redundancy to geo-redundant storage (GRS)**

```pwsh
Set-AzStorageAccount -ResourceGroupName RG1 -Name st1 -SkuName Standard_GRS
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the storage account.
- `-SkuName` — Service SKU, which sets the supported features, capacity or redundancy.

---

**PowerShell — Start a storage account redundancy migration**

```pwsh
Start-AzStorageAccountMigration -ResourceGroupName RG1 -AccountName st1 -TargetSku Standard_ZRS
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-AccountName` — Name of the storage account.
- `-TargetSku` — New storage redundancy SKU for the account migration.

---

**PowerShell — Upgrade the storage account to general-purpose v2**

```pwsh
Set-AzStorageAccount -ResourceGroupName RG1 -Name st1 -UpgradeToStorageV2
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the storage account.
- `-UpgradeToStorageV2` — Upgrade a legacy storage account to general-purpose v2.

---

**PowerShell — Change storage redundancy to ZRS**

```pwsh
Set-AzStorageAccount ... -SkuName Standard_ZRS
```

**Parameters:** `-SkuName` — Service SKU, which sets the supported features, capacity or redundancy.

---

**Original Command Fragments**

**Parameter or command fragment — Set the storage access tier to Cool**

```text
-AccessTier Cool
```

**Parameters:** `-AccessTier` — Default access tier for blob data (for example, Hot or Cool).

---

**Parameter or command fragment — Set the storage access tier to Cool**

```text
--access-tier Cool
```

**Parameters:** `--access-tier` — Default access tier for blob data (for example, Hot or Cool).

---

#### Firewall and Network Rules

**Azure CLI**

**Azure CLI — Deny unmatched storage network traffic and allow trusted Azure services to bypass the firewall**

```shell
az storage account update -n st1 --default-action Deny --bypass AzureServices
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `--default-action` — Default Allow or Deny action when no storage network rule matches.
- `--bypass` — Trusted traffic or services excluded from storage firewall restrictions.

---

**Azure CLI — Allow a specific public IP range through the storage firewall**

```shell
az storage account network-rule add -n st1 --ip-address 203.0.113.0/24
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `--ip-address` — IP address or IP range used by the rule or record.

---

**Azure CLI — Set the storage firewall default action to Deny, with an Azure services bypass**

```shell
az storage account update --default-action Deny --bypass AzureServices
```

**Parameters and arguments:**

- `--default-action` — Default Allow or Deny action when no storage network rule matches.
- `--bypass` — Trusted traffic or services excluded from storage firewall restrictions.

---

**Azure CLI — Allow a specific virtual network subnet through the storage firewall**

```shell
az storage account network-rule add --vnet-name vnet1 --subnet sub1
```

**Parameters and arguments:**

- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.

---

**PowerShell**

**PowerShell — Configure the storage firewall to deny unmatched traffic and allow trusted Azure services**

```pwsh
Update-AzStorageAccountNetworkRuleSet -ResourceGroupName RG1 -Name st1 -DefaultAction Deny -Bypass AzureServices
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the storage account.
- `-DefaultAction` — Default Allow or Deny action when no storage network rule matches.
- `-Bypass` — Trusted traffic or services excluded from storage firewall restrictions.

---

**PowerShell — Allow an IP range through the storage firewall**

```pwsh
Add-AzStorageAccountNetworkRule ... -IPAddressOrRange 203.0.113.0/24
```

**Parameters:** `-IPAddressOrRange` — IP address or IP range used by the rule or record.

---

**PowerShell — Configure the storage firewall default action and trusted-services bypass**

```pwsh
Update-AzStorageAccountNetworkRuleSet -DefaultAction Deny -Bypass AzureServices
```

**Parameters and arguments:**

- `-DefaultAction` — Default Allow or Deny action when no storage network rule matches.
- `-Bypass` — Trusted traffic or services excluded from storage firewall restrictions.

---

**PowerShell — Allow a subnet through the storage firewall by its resource ID**

```pwsh
Add-AzStorageAccountNetworkRule -VirtualNetworkResourceId <id>
```

**Parameters:** `-VirtualNetworkResourceId` — Virtual network name, ID or object used by the operation.

---

**Original Command Fragments**

**Parameter or command fragment — Identify an allowed subnet by its resource ID**

```text
-VirtualNetworkResourceId <subnet id>
```

**Parameters:** `-VirtualNetworkResourceId` — Virtual network name, ID or object used by the operation.

---

**Parameter or command fragment — Identify an allowed subnet by VNet and subnet name**

```text
--vnet-name vnet1 --subnet sub1
```

**Parameters and arguments:**

- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.

---

**Parameter or command fragment — Specify the IP range for a storage firewall rule**

```text
--ip-address 203.0.113.0/24
```

**Parameters:** `--ip-address` — IP address or IP range used by the rule or record.

---

**Parameter or command fragment — Specify the IP address or range for a storage firewall rule**

```text
-IPAddressOrRange ...
```

**Parameters:** `-IPAddressOrRange` — IP address or IP range used by the rule or record.

---

#### Failover

**Azure CLI**

**Azure CLI — Start storage account failover to the secondary region**

```shell
az storage account failover -n st1 -g RG1
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `-g` — Name of the Azure resource group.

---

**PowerShell**

**PowerShell — Start geo-redundant storage failover**

```pwsh
Invoke-AzStorageAccountFailover -ResourceGroupName RG1 -Name st1
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the storage account to fail over.

---

#### Endpoints and Keys

**Azure CLI**

**Azure CLI — Show the primary endpoints of a storage account**

```shell
az storage account show -n st1 --query primaryEndpoints
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `--query` — JMESPath expression used to filter or format the returned JSON.
- `primaryEndpoints` — Select only the primary service endpoints from the response.

---

**Azure CLI — List access keys for the storage account**

```shell
az storage account keys list -n st1
```

**Parameters:** `-n` — Name of the storage account.

---

**PowerShell**

**PowerShell — Read the primary endpoints from the storage account object**

```pwsh
(Get-AzStorageAccount -ResourceGroupName RG1 -Name st1).PrimaryEndpoints
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the storage account.
- `.PrimaryEndpoints` — Read primary service endpoint properties.

---

**PowerShell — Retrieve access keys for a storage account**

```pwsh
Get-AzStorageAccountKey
```

**Parameters:** None shown in the source.

---

**PowerShell — Read the primary Blob Storage endpoint from the storage account object**

```pwsh
(Get-AzStorageAccount -ResourceGroupName RG1 -Name st1).PrimaryEndpoints.Blob
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the storage account.
- `.PrimaryEndpoints.Blob` — Read the primary blob service endpoint URL.

---

#### Object replication

**Azure CLI**

**Azure CLI — Create a blob object replication policy between accounts**

```shell
az storage account or-policy create --account-name dst --source-account src --source-container c1 --destination-container c2
```

**Parameters and arguments:**

- `--account-name` — Name of the storage account.
- `--source-account` — Source storage account for blob replication.
- `--source-container` — Container containing blobs to replicate.
- `--destination-container` — Container that receives replicated blobs.

---

**PowerShell**

**PowerShell — Create a blob object replication policy**

```pwsh
New-AzStorageObjectReplicationPolicy -ResourceGroupName RG1 -StorageAccountName dst -SourceAccount src -Rule <regla>
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-StorageAccountName` — Name of the storage account.
- `-SourceAccount` — Source storage account for blob replication.
- `-Rule` — Rule configuration object.

---

#### Storage Context and Authentication

**PowerShell**

**PowerShell — Create a storage context using the signed-in Microsoft Entra account**

```pwsh
$ctx = New-AzStorageContext -StorageAccountName st1 -UseConnectedAccount
```

**Parameters and arguments:**

- `-StorageAccountName` — Name of the storage account.
- `-UseConnectedAccount` — Use the signed-in Microsoft Entra account for storage authentication.

---

**Original Command Fragments**

**Parameter or command fragment — Authenticate to storage with an account key**

```text
-StorageAccountKey <key>
```

**Parameters:** `-StorageAccountKey` — Access key for the storage account.

---

**Parameter or command fragment — Authenticate to storage using a SAS token**

```text
-SasToken <sas>
```

**Parameters:** `-SasToken` — Shared access signature used to authenticate storage requests.

---

**Parameter or command fragment — Use Microsoft Entra authentication for a storage operation**

```text
--auth-mode login
```

**Parameters:** `--auth-mode` — Authentication method, such as Microsoft Entra sign-in or a storage key.

---

**Parameter or command fragment — Specify the storage account key**

```text
--account-key
```

**Parameters:** `--account-key` — Access key for the storage account.

---

**Parameter or command fragment — Specify a SAS token**

```text
--sas-token
```

**Parameters:** `--sas-token` — Shared access signature used to authenticate storage requests.

---

**Parameter or command fragment — Specify the storage connection string**

```text
--connection-string
```

**Parameters:** `--connection-string` — Storage connection string containing endpoint and authentication details.

---

### 2.2. Storage Access, SAS and Permissions

#### Account Keys

**Azure CLI**

**Azure CLI — Regenerate a storage account access key**

```shell
az storage account keys renew -n st1 -g RG1 --key primary
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `-g` — Name of the Azure resource group.
- `--key` — Select which storage account access key to renew.

---

**Azure CLI — Disable Shared Key authorization on a storage account**

```shell
az storage account update -n st1 --allow-shared-key-access false
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `--allow-shared-key-access` — Allow or block access using storage account keys, including SAS signed with those keys.

---

**Azure CLI — Regenerate a storage account access key**

```shell
az storage account keys renew --key primary
```

**Parameters:** `--key` — Select which storage account access key to renew.

---

**PowerShell**

**PowerShell — Regenerate a storage account access key**

```pwsh
New-AzStorageAccountKey -ResourceGroupName RG1 -Name st1 -KeyName key1
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the storage account whose key is regenerated.
- `-KeyName` — Select which storage account access key to renew.

---

**PowerShell — Disable Shared Key authorization on a storage account**

```pwsh
Set-AzStorageAccount -ResourceGroupName RG1 -Name st1 -AllowSharedKeyAccess $false
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the storage account.
- `-AllowSharedKeyAccess` — Allow or block access using storage account keys, including SAS signed with those keys.

---

**PowerShell — Regenerate a storage account access key**

```pwsh
New-AzStorageAccountKey -KeyName key1
```

**Parameters:** `-KeyName` — Select which storage account access key to renew.

---

#### SAS and Authentication

**Azure CLI**

**Azure CLI — Generate an HTTPS-only account SAS with read and list permissions for blobs and files**

```shell
az storage account generate-sas --account-name st1 --services bf --resource-types sco --permissions rl --expiry 2026-12-31T00:00Z --https-only
```

**Parameters and arguments:**

- `--account-name` — Name of the storage account.
- `--services` — Storage services allowed by the SAS; b is Blob and f is Files.
- `--resource-types` — Resource types allowed by the account SAS: s (service), c (container), o (object).
- `--permissions` — Operations allowed by the SAS; r means read and l means list.
- `--expiry` — Date and time when the SAS becomes invalid.
- `--https-only` — Require HTTPS instead of plain HTTP.

---

**Azure CLI — Generate a container SAS with read and list permissions**

```shell
az storage container generate-sas -n c1 --permissions rl --expiry ... --account-name st1
```

**Parameters and arguments:**

- `-n` — Name of the blob container.
- `--permissions` — Operations allowed by the SAS; r means read and l means list.
- `--expiry` — Date and time when the SAS becomes invalid.
- `--account-name` — Name of the storage account.

---

**Azure CLI — Generate a shared access signature for a blob**

```shell
az storage blob generate-sas
```

**Parameters:** None shown in the source.

---

**Azure CLI — Generate a user delegation SAS with read permission**

```shell
az storage container generate-sas -n c1 --permissions r --expiry ... --auth-mode login --as-user
```

**Parameters and arguments:**

- `-n` — Name of the blob container.
- `--permissions` — Operations allowed by the SAS; r means read and l means list.
- `--expiry` — Date and time when the SAS becomes invalid.
- `--auth-mode` — Authentication method, such as Microsoft Entra sign-in or a storage key.
- `--as-user` — Request a user delegation SAS using Microsoft Entra credentials.

---

**Azure CLI — Generate an HTTPS-only account SAS for Blob Storage**

```shell
az storage account generate-sas --services b --resource-types sco --permissions rl --expiry ... --https-only
```

**Parameters and arguments:**

- `--services` — Storage services allowed by the SAS; b is Blob and f is Files.
- `--resource-types` — Resource types allowed by the account SAS: s (service), c (container), o (object).
- `--permissions` — Operations allowed by the SAS; r means read and l means list.
- `--expiry` — Date and time when the SAS becomes invalid.
- `--https-only` — Require HTTPS instead of plain HTTP.

---

**PowerShell**

**PowerShell — Generate an HTTPS-only account SAS for Blob and File services with seven-day expiry**

```pwsh
New-AzStorageAccountSASToken -Service Blob,File -ResourceType Service,Container,Object -Permission "rl" -ExpiryTime (Get-Date).AddDays(7) -Protocol HttpsOnly -Context $ctx
```

**Parameters and arguments:**

- `-Service` — Storage services to which the SAS grants access.
- `-ResourceType` — Storage resource types allowed by the SAS: Service, Container and Object.
- `-Permission` — Operations allowed by the SAS, such as read or list.
- `-ExpiryTime` — Date and time when the SAS becomes invalid.
- `-Protocol` — Transport or application protocol used by the rule or test.
- `-Context` — Storage context containing account and authentication information.

---

**PowerShell — Generate a SAS with read and list permissions for a blob container**

```pwsh
New-AzStorageContainerSASToken -Name c1 -Permission rl -ExpiryTime ... -Context $ctx
```

**Parameters and arguments:**

- `-Name` — Name of the blob container.
- `-Permission` — Operations allowed by the SAS, such as read or list.
- `-ExpiryTime` — Date and time when the SAS becomes invalid.
- `-Context` — Storage context containing account and authentication information.

---

**PowerShell — Generate a read-only SAS for a blob**

```pwsh
New-AzStorageBlobSASToken -Container c1 -Blob f.txt -Permission r ...
```

**Parameters and arguments:**

- `-Container` — Storage container name, or container instance object in a container group.
- `-Blob` — Name of the blob.
- `-Permission` — Operations allowed by the SAS, such as read or list.

---

**PowerShell — Generate a SAS for a blob container**

```pwsh
New-AzStorageContainerSASToken ... -Context $ctx
```

**Parameters:** `-Context` — Storage context containing account and authentication information.

---

**PowerShell — Generate an account SAS for Blob Storage with read and list permissions**

```pwsh
New-AzStorageAccountSASToken -Service Blob -ResourceType Service,Container,Object -Permission rl -ExpiryTime ...
```

**Parameters and arguments:**

- `-Service` — Storage services to which the SAS grants access.
- `-ResourceType` — Storage resource types allowed by the SAS: Service, Container and Object.
- `-Permission` — Operations allowed by the SAS, such as read or list.
- `-ExpiryTime` — Date and time when the SAS becomes invalid.

---

**PowerShell — Generate a SAS for a blob container**

```pwsh
New-AzStorageContainerSASToken
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a storage authentication context for data operations**

```pwsh
New-AzStorageContext -UseConnectedAccount
```

**Parameters:** `-UseConnectedAccount` — Use the signed-in Microsoft Entra account for storage authentication.

---

**Original Command Fragments**

**Parameter or command fragment — Use an existing stored access policy when generating a SAS**

```text
-Policy p1
```

**Parameters:** `-Policy` — Policy or policy file used by the operation.

---

**Parameter or command fragment — Use a named stored access policy when generating a SAS**

```text
--policy-name p1
```

**Parameters:** `--policy-name` — Name of the backup policy or stored access policy.

---

#### Azure Files and AD DS

**Azure CLI**

**Azure CLI — Configure Microsoft Entra Kerberos authentication for Azure Files**

```shell
az storage account update -n st1 --enable-files-aadkerb true --domain-name contoso.com --domain-guid <guid>
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `--enable-files-aadkerb` — Enable Microsoft Entra Kerberos authentication for Azure Files.
- `--domain-name` — DNS domain name.
- `--domain-guid` — GUID that identifies the Active Directory domain.

---

**PowerShell**

**PowerShell — Join the storage account to Active Directory for Azure Files authentication**

```pwsh
Join-AzStorageAccount
```

**Parameters:** None shown in the source.

---

**PowerShell — Join the storage account to Active Directory for Azure Files authentication**

```pwsh
Join-AzStorageAccount -ResourceGroupName RG1 -StorageAccountName st1 -DomainAccountType ComputerAccount
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-StorageAccountName` — Name of the storage account.
- `-DomainAccountType` — Type of Active Directory account used for the domain join.

---

**Other Tools**

**Windows CMD — View or manage Windows file and folder permissions (NTFS ACLs)**

```bat
icacls
```

**Parameters:** None shown in the source.

---

**Windows CMD — Map an Azure file share to drive Z: on Windows**

```bat
net use Z: \\st1.file.core.windows.net\share1 /user:Azure\st1 <clave>
```

**Parameters and arguments:**

- `Z:` — Local drive letter assigned to the file share.
- `\\st1.file.core.windows.net\share1` — UNC path of the Azure file share.
- `/user:Azure\st1` — Account used to connect to the share.
- `<clave>` — Placeholder for the storage account key.

---

**Command line — Mount an Azure file share on Linux using CIFS/SMB**

```shell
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

---

**Windows CMD — List or manage Windows network connections**

```bat
net use
```

**Parameters:** None shown in the source.

---

#### Stored access policy

**Azure CLI**

**Azure CLI — Create a stored access policy for a blob container**

```shell
az storage container policy create -c c1 -n p1 --permissions rl --expiry ...
```

**Parameters and arguments:**

- `-c` — Name of the blob container.
- `-n` — Name of the stored access policy.
- `--permissions` — Allowed SAS operations or access level for the storage container.
- `--expiry` — Date and time when the SAS becomes invalid.

---

**PowerShell**

**PowerShell — Create a stored access policy for a container**

```pwsh
New-AzStorageContainerStoredAccessPolicy -Container c1 -Policy p1 -Permission rl -ExpiryTime ...
```

**Parameters and arguments:**

- `-Container` — Storage container name, or container instance object in a container group.
- `-Policy` — Name of the stored access policy.
- `-Permission` — Operations allowed by the stored access policy.
- `-ExpiryTime` — Date and time when the SAS becomes invalid.

---

**PowerShell — Update a stored access policy for a blob container**

```pwsh
Set-AzStorageContainerStoredAccessPolicy
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a stored access policy for a container**

```pwsh
New-AzStorageContainerStoredAccessPolicy
```

**Parameters:** None shown in the source.

---

**Original Command Fragments**

**Parameter or command fragment — Incomplete cmdlet name for removing a stored access policy**

```text
Remove-...
```

**Parameters:** None shown in the source.

---

**Parameter or command fragment — Subcommand fragment for updating a stored access policy**

```text
update
```

**Parameters:** None shown in the source.

---

**Parameter or command fragment — Subcommand fragment for deleting a stored access policy**

```text
delete
```

**Parameters:** None shown in the source.

---

#### Data Roles and Anonymous Access

**Azure CLI**

**Azure CLI — Assign an Azure RBAC role to a principal at a scope**

```shell
az role assignment create --assignee ana@contoso.com --role "Storage Blob Data Reader" --scope <id>
```

**Parameters and arguments:**

- `--assignee` — User, group or service principal that receives the role.
- `--role` — Name or ID of the RBAC role to assign or retrieve.
- `--scope` — Resource or hierarchy level where the role, policy or alert applies.

---

**Azure CLI — Allow blob public access to be configured at the storage account level**

```shell
az storage account update --allow-blob-public-access true
```

**Parameters:** `--allow-blob-public-access` — Allow or block anonymous public access at storage account level.

---

**Azure CLI — Set the public access level on a blob container**

```shell
az storage container set-permission -n c1 --public-access blob
```

**Parameters and arguments:**

- `-n` — Name of the blob container.
- `--public-access` — Anonymous public access level for the blob container.

---

**PowerShell**

**PowerShell — Assign an Azure RBAC role to a principal**

```pwsh
New-AzRoleAssignment -SignInName ana@contoso.com -RoleDefinitionName "Storage Blob Data Reader" -Scope <id cuenta o contenedor>
```

**Parameters and arguments:**

- `-SignInName` — Sign-in name of the user whose role assignment is managed.
- `-RoleDefinitionName` — Name or ID of the RBAC role to assign or retrieve.
- `-Scope` — Resource or hierarchy level where the role, policy or alert applies.

---

**PowerShell — Allow blob public access to be configured at the storage account level**

```pwsh
Set-AzStorageAccount ... -AllowBlobPublicAccess $true
```

**Parameters:** `-AllowBlobPublicAccess` — Allow or block anonymous public access at storage account level.

---

**PowerShell — Change the anonymous access level of a blob container**

```pwsh
Set-AzStorageContainerAcl -Name c1 -Permission Blob
```

**Parameters and arguments:**

- `-Name` — Name of the storage container.
- `-Permission` — Public access level of the blob container.

---

### 2.3. Blob Storage, Azure Files and File Sync

#### AzCopy

**Other Tools**

**AzCopy — Authenticate AzCopy to Azure Storage with Microsoft Entra ID**

```shell
azcopy login
```

**Parameters:** None shown in the source.

---

**AzCopy — Recursively copy local files to an Azure blob container**

```shell
azcopy copy "C:\datos" "https://st1.blob.core.windows.net/cont?<SAS>" --recursive
```

**Parameters and arguments:**

- `--recursive` — Include files and folders inside subdirectories.
- `Source and destination` — Local folder and destination blob container URL with its SAS.

---

**AzCopy — Recursively copy blobs from one storage container to another**

```shell
azcopy copy "https://src.blob.core.windows.net/c1?<SAS>" "https://dst.blob.core.windows.net/c2?<SAS>" --recursive
```

**Parameters and arguments:**

- `--recursive` — Include files and folders inside subdirectories.
- `Source and destination` — Blob container URLs and SAS tokens for the source and destination.

---

**AzCopy — Synchronize local files to Blob Storage and delete extra destination items**

```shell
azcopy sync "C:\datos" "https://st1.blob.core.windows.net/cont?<SAS>" --recursive --delete-destination=true
```

**Parameters and arguments:**

- `--recursive` — Include files and folders inside subdirectories.
- `--delete-destination` — Control whether files missing from the source are deleted at the destination.
- `Source and destination` — Local folder and blob container URL to synchronize.

---

**AzCopy — Copy PDF files to the Cool tier, add MD5 hashes and limit transfer speed**

```shell
azcopy copy ... --block-blob-tier Cool --include-pattern "*.pdf" --put-md5 --cap-mbps 100
```

**Parameters and arguments:**

- `--block-blob-tier` — Access tier to apply to the block blob.
- `--include-pattern` — File name pattern used to select items for transfer.
- `--put-md5` — Calculate and store the MD5 hash of uploaded data.
- `--cap-mbps` — Maximum transfer bandwidth in megabits per second.
- `...` — Source and destination arguments omitted in the original example.

---

**AzCopy — Create a storage container or file share at the specified URL**

```shell
azcopy make "https://st1.blob.core.windows.net/nuevo?<SAS>"
```

**Parameters:** `Storage URL` — URL of the new container, with the SAS for authentication.

---

**AzCopy — List items at a storage location**

```shell
azcopy list ...
```

**Parameters:** `...` — Storage location omitted in the original example.

---

**AzCopy — Delete items from a storage location**

```shell
azcopy remove ...
```

**Parameters:** `...` — Storage location to delete from is omitted in the original example.

---

**AzCopy — List AzCopy transfer jobs**

```shell
azcopy jobs list
```

**Parameters:** None shown in the source.

---

**AzCopy — Resume an existing AzCopy job**

```shell
azcopy jobs resume <jobId>
```

**Parameters:** `<jobId>` — ID of the existing transfer job to resume.

---

**AzCopy — Synchronize files or blobs between a source and a destination**

```shell
azcopy sync
```

**Parameters:** None shown in the source.

---

**AzCopy — Copy files or blobs between supported source and destination locations**

```shell
azcopy copy
```

**Parameters:** None shown in the source.

---

**AzCopy — Recursively copy a local directory to Blob Storage**

```shell
azcopy copy "C:\d" "https://st1.blob.core.windows.net/c1?<SAS>" --recursive
```

**Parameters and arguments:**

- `--recursive` — Include files and folders inside subdirectories.
- `Source and destination` — Local folder and destination storage URL with its SAS.

---

**AzCopy — Synchronize storage data and delete extra items at the destination**

```shell
azcopy sync ... --delete-destination=true
```

**Parameters and arguments:**

- `--delete-destination` — Control whether files missing from the source are deleted at the destination.
- `...` — Source and destination omitted in the original example.

---

**AzCopy — Resume an existing AzCopy job**

```shell
azcopy jobs resume <id>
```

**Parameters:** `<id>` — ID of the existing AzCopy job.

---

#### Containers and Blobs

**Azure CLI**

**Azure CLI — Create a blob container**

```shell
az storage container create -n c1 --account-name st1 --auth-mode login
```

**Parameters and arguments:**

- `-n` — Name of the blob container.
- `--account-name` — Name of the storage account.
- `--auth-mode` — Authentication method, such as Microsoft Entra sign-in or a storage key.

---

**Azure CLI — Upload a local file as a blob**

```shell
az storage blob upload -f a.pdf -c c1 -n a.pdf --tier Cool --account-name st1 --auth-mode login
```

**Parameters and arguments:**

- `-f` — Path to the local file to upload.
- `-c` — Name of the blob container.
- `-n` — Name of the blob.
- `--tier` — Blob access tier, such as Hot, Cool or Archive.
- `--account-name` — Name of the storage account.
- `--auth-mode` — Authentication method, such as Microsoft Entra sign-in or a storage key.

---

**Azure CLI — List blobs in a storage container**

```shell
az storage blob list -c c1
```

**Parameters:** `-c` — Name of the blob container.

---

**Azure CLI — Create a blob container**

```shell
az storage container create -n c1 --account-name st1 --auth-mode login [--public-access blob]
```

**Parameters and arguments:**

- `-n` — Name of the blob container.
- `--account-name` — Name of the storage account.
- `--auth-mode` — Authentication method, such as Microsoft Entra sign-in or a storage key.
- `--public-access` — Anonymous public access level for the blob container.

---

**Azure CLI — Upload a local file as a blob**

```shell
az storage blob upload -f a.pdf -c c1 -n a.pdf --tier Cool
```

**Parameters and arguments:**

- `-f` — Path to the local file to upload.
- `-c` — Name of the blob container.
- `-n` — Name of the blob.
- `--tier` — Blob access tier, such as Hot, Cool or Archive.

---

**Azure CLI — List blobs in a storage container**

```shell
az storage blob list
```

**Parameters:** None shown in the source.

---

**Azure CLI — Download a blob to a local destination**

```shell
az storage blob download
```

**Parameters:** None shown in the source.

---

**Azure CLI — Start copying a blob to a destination blob**

```shell
az storage blob copy start
```

**Parameters:** None shown in the source.

---

**Azure CLI — Upload a local file as a blob**

```shell
az storage blob upload --auth-mode login
```

**Parameters:** `--auth-mode` — Authentication method, such as Microsoft Entra sign-in or a storage key.

---

**PowerShell**

**PowerShell — Create a blob container**

```pwsh
New-AzStorageContainer -Name c1 -Context $ctx
```

**Parameters and arguments:**

- `-Name` — Name of the blob container.
- `-Context` — Storage context containing account and authentication information.

---

**PowerShell — Upload a local file as a blob**

```pwsh
Set-AzStorageBlobContent -File .\a.pdf -Container c1 -Blob a.pdf -StandardBlobTier Cool -Context $ctx
```

**Parameters and arguments:**

- `-File` — Local file to read, upload or process.
- `-Container` — Storage container name, or container instance object in a container group.
- `-Blob` — Name of the blob.
- `-StandardBlobTier` — Access tier to apply to the block blob.
- `-Context` — Storage context containing account and authentication information.

---

**PowerShell — Get blobs in a storage container**

```pwsh
Get-AzStorageBlob -Container c1 -Context $ctx
```

**Parameters and arguments:**

- `-Container` — Storage container name, or container instance object in a container group.
- `-Context` — Storage context containing account and authentication information.

---

**PowerShell — Create a blob container**

```pwsh
New-AzStorageContainer -Name c1 -Context $ctx -Permission Blob
```

**Parameters and arguments:**

- `-Name` — Name of the blob container.
- `-Context` — Storage context containing account and authentication information.
- `-Permission` — Allowed SAS operations or access level for the storage container.

---

**PowerShell — Upload a local file as a blob**

```pwsh
Set-AzStorageBlobContent -File a.pdf -Container c1 -StandardBlobTier Cool -Context $ctx
```

**Parameters and arguments:**

- `-File` — Local file to read, upload or process.
- `-Container` — Storage container name, or container instance object in a container group.
- `-StandardBlobTier` — Access tier to apply to the block blob.
- `-Context` — Storage context containing account and authentication information.

---

**PowerShell — Get blobs in a storage container**

```pwsh
Get-AzStorageBlob
```

**Parameters:** None shown in the source.

---

**PowerShell — Download a blob to the local file system**

```pwsh
Get-AzStorageBlobContent
```

**Parameters:** None shown in the source.

---

**PowerShell — Start copying a blob to another blob**

```pwsh
Start-AzStorageBlobCopy
```

**Parameters:** None shown in the source.

---

**PowerShell — Upload a local file as a blob**

```pwsh
Set-AzStorageBlobContent
```

**Parameters:** None shown in the source.

---

#### Change Access Tier and Rehydrate

**Azure CLI**

**Azure CLI — Change a blob's access tier**

```shell
az storage blob set-tier -c c1 -n a.pdf --tier Archive
```

**Parameters and arguments:**

- `-c` — Name of the blob container.
- `-n` — Name of the blob.
- `--tier` — Blob access tier, such as Hot, Cool or Archive.

---

**Azure CLI — Change a blob's access tier**

```shell
az storage blob set-tier --tier Archive
```

**Parameters:** `--tier` — Blob access tier, such as Hot, Cool or Archive.

---

**PowerShell**

**PowerShell — Read a blob and move it to the Archive access tier**

```pwsh
$b = Get-AzStorageBlob -Container c1 -Blob a.pdf -Context $ctx; $b.BlobClient.SetAccessTier("Archive")
```

**Parameters and arguments:**

- `-Container` — Storage container name, or container instance object in a container group.
- `-Blob` — Name of the blob.
- `-Context` — Storage context containing account and authentication information.
- `$b` — Variable holding the blob returned by the first command.
- `"Archive"` — New blob access tier.

---

**PowerShell — Illustrate rehydrating an archived blob to the Hot tier with high priority**

```pwsh
SetAccessTier("Hot", $null, "High")
```

**Parameters and arguments:**

- `"Hot"` — New online access tier.
- `$null` — No optional request condition is supplied in the example.
- `"High"` — Rehydration priority.

---

**Original Command Fragments**

**Parameter or command fragment — Rehydrate an archived blob to the Hot tier with high priority**

```text
--tier Hot --rehydrate-priority High
```

**Parameters and arguments:**

- `--tier` — Service pricing tier or blob access tier.
- `--rehydrate-priority` — Priority of restoring an archived blob to an online tier.

---

#### Protection and Restore

**Azure CLI**

**Azure CLI — Enable blob and container soft delete and blob versioning**

```shell
az storage account blob-service-properties update --account-name st1 --enable-delete-retention true --delete-retention-days 14 --enable-container-delete-retention true --container-delete-retention-days 14 --enable-versioning true
```

**Parameters and arguments:**

- `--account-name` — Name of the storage account.
- `--enable-delete-retention` — Enable or disable soft delete for the storage service.
- `--delete-retention-days` — Number of days that deleted data is kept before permanent removal.
- `--enable-container-delete-retention` — Enable or disable container soft delete.
- `--container-delete-retention-days` — Number of days to retain a deleted blob container.
- `--enable-versioning` — Enable or disable blob versioning.

---

**Azure CLI — Recover a soft-deleted blob**

```shell
az storage blob undelete -c c1 -n a.pdf
```

**Parameters and arguments:**

- `-c` — Name of the blob container.
- `-n` — Name of the blob.

---

**Azure CLI — Create a read-only point-in-time snapshot of a blob**

```shell
az storage blob snapshot -c c1 -n a.pdf
```

**Parameters and arguments:**

- `-c` — Name of the blob container.
- `-n` — Name of the blob.

---

**Azure CLI — Restore a soft-deleted blob container**

```shell
az storage container restore -n c1 --deleted-version <v>
```

**Parameters and arguments:**

- `-n` — Name of the blob container.
- `--deleted-version` — Version identifier of the deleted container to restore.

---

**Azure CLI — Recover a soft-deleted blob**

```shell
az storage blob undelete
```

**Parameters:** None shown in the source.

---

**Azure CLI — Enable blob and container soft delete and blob versioning**

```shell
az storage account blob-service-properties update --enable-delete-retention true --delete-retention-days 14 --enable-versioning true --enable-container-delete-retention true
```

**Parameters and arguments:**

- `--enable-delete-retention` — Enable or disable soft delete for the storage service.
- `--delete-retention-days` — Number of days that deleted data is kept before permanent removal.
- `--enable-versioning` — Enable or disable blob versioning.
- `--enable-container-delete-retention` — Enable or disable container soft delete.

---

**PowerShell**

**PowerShell — Enable soft delete for blobs**

```pwsh
Enable-AzStorageBlobDeleteRetentionPolicy -ResourceGroupName RG1 -StorageAccountName st1 -RetentionDays 14
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-StorageAccountName` — Name of the storage account.
- `-RetentionDays` — Number of days that deleted data is kept before permanent removal.

---

**PowerShell — Enable soft delete for blob containers**

```pwsh
Enable-AzStorageContainerDeleteRetentionPolicy ... -RetentionDays 14
```

**Parameters:** `-RetentionDays` — Number of days that deleted data is kept before permanent removal.

---

**PowerShell — Enable blob versioning**

```pwsh
Update-AzStorageBlobServiceProperty ... -IsVersioningEnabled $true
```

**Parameters:** `-IsVersioningEnabled` — Enable or disable blob versioning.

---

**PowerShell — Get blobs in a storage container**

```pwsh
Get-AzStorageBlob -Container c1 -IncludeDeleted -Context $ctx
```

**Parameters and arguments:**

- `-Container` — Storage container name, or container instance object in a container group.
- `-IncludeDeleted` — Include soft-deleted blobs in the results.
- `-Context` — Storage context containing account and authentication information.

---

**PowerShell — Recover a soft-deleted blob using the blob client object**

```pwsh
$b.BlobBaseClient.Undelete()
```

**Parameters:** `$b` — Blob object whose client performs the undelete operation.

---

**PowerShell — Create a blob snapshot using the blob client object**

```pwsh
$b.BlobClient.CreateSnapshot()
```

**Parameters:** `$b` — Blob object whose client creates the snapshot.

---

**PowerShell — Enable soft delete for blobs**

```pwsh
Enable-AzStorageBlobDeleteRetentionPolicy -RetentionDays 14
```

**Parameters:** `-RetentionDays` — Number of days that deleted data is kept before permanent removal.

---

**PowerShell — Enable soft delete for blob containers**

```pwsh
Enable-AzStorageContainerDeleteRetentionPolicy
```

**Parameters:** None shown in the source.

---

**PowerShell — Enable blob versioning**

```pwsh
Update-AzStorageBlobServiceProperty -IsVersioningEnabled $true
```

**Parameters:** `-IsVersioningEnabled` — Enable or disable blob versioning.

---

#### Lifecycle management

**Azure CLI**

**Azure CLI — Create a lifecycle management policy for blob data**

```shell
az storage account management-policy create --account-name st1 -g RG1 --policy @policy.json
```

**Parameters and arguments:**

- `--account-name` — Name of the storage account.
- `-g` — Name of the Azure resource group.
- `--policy` — JSON file containing the blob lifecycle management policy.

---

**Azure CLI — Create a lifecycle management policy for blob data**

```shell
az storage account management-policy create --policy @policy.json
```

**Parameters:** `--policy` — JSON file containing the blob lifecycle management policy.

---

**PowerShell**

**PowerShell — Apply a blob lifecycle policy built from a management policy rule**

```pwsh
Set-AzStorageAccountManagementPolicy -ResourceGroupName RG1 -StorageAccountName st1 -Policy (New-AzStorageAccountManagementPolicyRule ...)
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-StorageAccountName` — Name of the storage account.
- `-Policy` — Lifecycle policy rule object applied to the storage account.

---

**PowerShell — Apply a lifecycle management policy to a storage account**

```pwsh
Set-AzStorageAccountManagementPolicy
```

**Parameters:** None shown in the source.

---

**Original Command Fragments**

**Parameter or command fragment — Specify a lifecycle management policy**

```text
-Policy
```

**Parameters:** `-Policy` — Policy or policy file used by the operation.

---

#### Azure Files

**Azure CLI**

**Azure CLI — Create an Azure file share through the management plane**

```shell
az storage share-rm create --storage-account st1 -g RG1 -n share1 --quota 1024 --enabled-protocols SMB
```

**Parameters and arguments:**

- `--storage-account` — Storage account name or ID used by the command.
- `-g` — Name of the Azure resource group.
- `-n` — Name of the file share.
- `--quota` — Maximum size of the file share in GiB.
- `--enabled-protocols` — Protocol(s) enabled for the Azure file share.

---

**Azure CLI — Create a point-in-time snapshot of an Azure file share**

```shell
az storage share-rm snapshot
```

**Parameters:** None shown in the source.

---

**Azure CLI — Enable Azure file share soft delete with 14-day retention**

```shell
az storage account file-service-properties update --account-name st1 --enable-delete-retention true --delete-retention-days 14
```

**Parameters and arguments:**

- `--account-name` — Name of the storage account.
- `--enable-delete-retention` — Enable or disable soft delete for the storage service.
- `--delete-retention-days` — Number of days that deleted data is kept before permanent removal.

---

**Azure CLI — Create an Azure file share through the management plane**

```shell
az storage share-rm create --storage-account st1 -n share1 --quota 1024 --enabled-protocols SMB
```

**Parameters and arguments:**

- `--storage-account` — Storage account name or ID used by the command.
- `-n` — Name of the file share.
- `--quota` — Maximum size of the file share in GiB.
- `--enabled-protocols` — Protocol(s) enabled for the Azure file share.

---

**Azure CLI — Upload a file to an Azure file share**

```shell
az storage file upload -s share1 --source f.txt
```

**Parameters and arguments:**

- `-s` — Name of the Azure file share.
- `--source` — Path to the local file to upload.

---

**Azure CLI — Enable Azure file share soft delete with 14-day retention**

```shell
az storage account file-service-properties update --enable-delete-retention true --delete-retention-days 14
```

**Parameters and arguments:**

- `--enable-delete-retention` — Enable or disable soft delete for the storage service.
- `--delete-retention-days` — Number of days that deleted data is kept before permanent removal.

---

**PowerShell**

**PowerShell — Create an Azure file share or a share snapshot through the management plane**

```pwsh
New-AzRmStorageShare -ResourceGroupName RG1 -StorageAccountName st1 -Name share1 -QuotaGiB 1024 -EnabledProtocol SMB
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-StorageAccountName` — Name of the storage account.
- `-Name` — Name of the Azure file share.
- `-QuotaGiB` — Maximum size of the file share in GiB.
- `-EnabledProtocol` — Protocol(s) enabled for the Azure file share.

---

**PowerShell — Create a file share snapshot using the displayed abbreviated example**

```pwsh
New-AzRmStorageShare ... -Snapshot
```

**Parameters:** `-Snapshot` — Create a snapshot of the file share.

---

**PowerShell — Enable Azure file share soft delete with 14-day retention**

```pwsh
Update-AzStorageFileServiceProperty ... -EnableShareDeleteRetentionPolicy $true -ShareRetentionDays 14
```

**Parameters and arguments:**

- `-EnableShareDeleteRetentionPolicy` — Enable soft delete for Azure file shares.
- `-ShareRetentionDays` — Number of days to retain a deleted file share.

---

**PowerShell — Create an Azure file share or a share snapshot through the management plane**

```pwsh
New-AzRmStorageShare -ResourceGroupName RG1 -StorageAccountName st1 -Name share1 -QuotaGiB 1024
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-StorageAccountName` — Name of the storage account.
- `-Name` — Name of the Azure file share.
- `-QuotaGiB` — Maximum size of the file share in GiB.

---

**PowerShell — Upload a local file into an Azure file share**

```pwsh
Set-AzStorageFileContent
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a file share snapshot; the source does not show the share details**

```pwsh
New-AzRmStorageShare -Snapshot
```

**Parameters:** `-Snapshot` — Create a snapshot of the file share.

---

**PowerShell — Enable Azure file share soft delete with 14-day retention**

```pwsh
Update-AzStorageFileServiceProperty -EnableShareDeleteRetentionPolicy $true -ShareRetentionDays 14
```

**Parameters and arguments:**

- `-EnableShareDeleteRetentionPolicy` — Enable soft delete for Azure file shares.
- `-ShareRetentionDays` — Number of days to retain a deleted file share.

---

#### Azure File Sync

**Azure CLI**

**Azure CLI — Access the Azure CLI commands for managing Azure File Sync**

```shell
az storagesync
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create an Azure Storage Sync Service**

```shell
az storagesync create
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create a sync group for Azure File Sync**

```shell
az storagesync sync-group create
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create a cloud endpoint that connects a sync group to an Azure file share**

```shell
az storagesync sync-group cloud-endpoint create
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create a server endpoint for a synchronized local folder**

```shell
az storagesync sync-group server-endpoint create --cloud-tiering on --volume-free-space-percent 20 --tier-files-older-than-days 30
```

**Parameters and arguments:**

- `--cloud-tiering` — Enable or disable cloud tiering for Azure File Sync.
- `--volume-free-space-percent` — Percentage of local disk space to keep free with cloud tiering.
- `--tier-files-older-than-days` — Tier files that have not been accessed for this number of days.

---

**PowerShell**

**PowerShell — Create a Storage Sync Service**

```pwsh
New-AzStorageSyncService
```

**Parameters:** None shown in the source.

---

**PowerShell — Register a Windows Server with Azure File Sync**

```pwsh
Register-AzStorageSyncServer
```

**Parameters:** None shown in the source.

---

**PowerShell — Create an Azure File Sync group**

```pwsh
New-AzStorageSyncGroup
```

**Parameters:** None shown in the source.

---

**PowerShell — Connect an Azure file share to an Azure File Sync group**

```pwsh
New-AzStorageSyncCloudEndpoint
```

**Parameters:** None shown in the source.

---

**PowerShell — Connect a local folder on a registered server to a sync group**

```pwsh
New-AzStorageSyncServerEndpoint -ServerLocalPath D:\datos -CloudTiering -VolumeFreeSpacePercent 20 -TierFilesOlderThanDays 30
```

**Parameters and arguments:**

- `-ServerLocalPath` — Local Windows Server folder synchronized by Azure File Sync.
- `-CloudTiering` — Enable or disable cloud tiering for Azure File Sync.
- `-VolumeFreeSpacePercent` — Percentage of local disk space to keep free with cloud tiering.
- `-TierFilesOlderThanDays` — Tier files that have not been accessed for this number of days.

---

**PowerShell — Trigger change detection on an Azure File Sync cloud endpoint**

```pwsh
Invoke-AzStorageSyncChangeDetection
```

**Parameters:** None shown in the source.

---

## 3. Compute Resources

### 3.1. ARM, Bicep and Deployments

#### Deployments and Parameters

**Azure CLI**

**Azure CLI — Deploy main.bicep to RG1 using a Bicep parameter file**

```shell
az deployment group create -g RG1 --template-file main.bicep --parameters main.bicepparam
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--template-file` — Path to the ARM JSON or Bicep template.
- `--parameters` — ARM or Bicep deployment parameter values or file.

---

**Azure CLI — Deploy an ARM or Bicep template at subscription scope**

```shell
az deployment sub create -l westeurope --template-file main.bicep
```

**Parameters and arguments:**

- `-l` — Azure region of the resource or operation.
- `--template-file` — Path to the ARM JSON or Bicep template.

---

**Azure CLI — Deploy an ARM or Bicep template at management group scope**

```shell
az deployment mg create -m mg-prod -l westeurope --template-file main.bicep
```

**Parameters and arguments:**

- `-m` — ID of the target management group.
- `-l` — Azure region of the resource or operation.
- `--template-file` — Path to the ARM JSON or Bicep template.

---

**Azure CLI — Deploy an ARM or Bicep template at tenant scope**

```shell
az deployment tenant create -l westeurope ...
```

**Parameters:** `-l` — Azure region of the resource or operation.

---

**Azure CLI — Deploy a Bicep template to RG1 in Incremental mode**

```shell
az deployment group create -g RG1 --template-file main.bicep --parameters main.bicepparam --mode Incremental
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--template-file` — Path to the ARM JSON or Bicep template.
- `--parameters` — ARM or Bicep deployment parameter values or file.
- `--mode` — Template deployment mode, such as Incremental or Complete; Complete may delete unlisted resources.

---

**Azure CLI — Deploy a resource group template using a Template Spec ID**

```shell
az deployment group create --template-spec <id>
```

**Parameters:** `--template-spec` — Resource ID of the template spec version to deploy.

---

**Azure CLI — Deploy an ARM or Bicep template at subscription scope**

```shell
az deployment sub create
```

**Parameters:** None shown in the source.

---

**Azure CLI — Deploy an ARM or Bicep template at management group scope**

```shell
az deployment mg create -m mg1 -l westeurope ...
```

**Parameters and arguments:**

- `-m` — ID of the target management group.
- `-l` — Azure region of the resource or operation.

---

**Azure CLI — Deploy an ARM or Bicep template to an Azure resource group**

```shell
az deployment group create
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — Deploy a template at subscription scope**

```pwsh
New-AzDeployment
```

**Parameters:** None shown in the source.

---

**PowerShell — Deploy a template at management group scope**

```pwsh
New-AzManagementGroupDeployment -ManagementGroupId mg-prod -Location westeurope ...
```

**Parameters and arguments:**

- `-ManagementGroupId` — ID of the management group.
- `-Location` — Azure region where the resource is managed or created.

---

**PowerShell — Deploy an ARM or Bicep template at tenant scope**

```pwsh
New-AzTenantDeployment ...
```

**Parameters:** None shown in the source.

---

**PowerShell — Deploy an ARM or Bicep template at subscription scope**

```pwsh
New-AzSubscriptionDeployment
```

**Parameters:** None shown in the source.

---

**PowerShell — Deploy a template at management group scope**

```pwsh
New-AzManagementGroupDeployment
```

**Parameters:** None shown in the source.

---

**PowerShell — Deploy a template to a resource group, or preview changes with What-if**

```pwsh
New-AzResourceGroupDeployment
```

**Parameters:** None shown in the source.

---

**Original Command Fragments**

**Parameter or command fragment — Load deployment parameters from a JSON file**

```text
--parameters @main.parameters.json
```

**Parameters:** `--parameters` — ARM or Bicep deployment parameter values or file.

---

**Parameter or command fragment — Pass a deployment parameter value directly in the CLI**

```text
--parameters prefijo=contoso
```

**Parameters:** `--parameters` — ARM or Bicep deployment parameter values or file.

---

**Parameter or command fragment — Pass the prefijo deployment parameter directly in PowerShell**

```text
-prefijo contoso
```

**Parameters:** `-prefijo` — User-defined template parameter for the resource name prefix.

---

**Parameter or command fragment — Use a remote ARM template and pass a parameter object**

```text
-TemplateUri https://.../azuredeploy.json -TemplateParameterObject @{ prefijo = "contoso" }
```

**Parameters and arguments:**

- `-TemplateUri` — URI of the remote deployment template.
- `-TemplateParameterObject` — PowerShell object containing deployment parameter values.

---

**Parameter or command fragment — Use a remote ARM template and pass an inline parameter**

```text
--template-uri https://.../azuredeploy.json --parameters prefijo=contoso
```

**Parameters and arguments:**

- `--template-uri` — URI of the remote deployment template.
- `--parameters` — ARM or Bicep deployment parameter values or file.

---

#### Bicep

**Azure CLI**

**Azure CLI — Install the Bicep CLI for use with Azure CLI**

```shell
az bicep install
```

**Parameters:** None shown in the source.

---

**Azure CLI — Update the Bicep CLI**

```shell
az bicep upgrade
```

**Parameters:** None shown in the source.

---

**Azure CLI — Show the installed Bicep CLI version**

```shell
az bicep version
```

**Parameters:** None shown in the source.

---

**Azure CLI — Compile a Bicep file into an ARM JSON template**

```shell
az bicep build --file main.bicep
```

**Parameters:** `--file` — Path to the Bicep source file.

---

**Azure CLI — Convert an ARM JSON template into Bicep**

```shell
az bicep decompile --file template.json
```

**Parameters:** `--file` — Path to the ARM JSON template.

---

**Azure CLI — Compile a Bicep file into an ARM JSON template**

```shell
az bicep build
```

**Parameters:** None shown in the source.

---

**Azure CLI — Bicep CLI shorthand for build, decompile and upgrade operations**

```shell
az bicep build / decompile / upgrade
```

**Parameters:** None shown in the source.

---

**Azure CLI — Convert an ARM JSON template into Bicep**

```shell
az bicep decompile
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — Deploy main.bicep with a JSON parameter file to RG1**

```pwsh
New-AzResourceGroupDeployment -ResourceGroupName RG1 -TemplateFile main.bicep -TemplateParameterFile main.parameters.json
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-TemplateFile` — Path to the ARM JSON or Bicep template.
- `-TemplateParameterFile` — Path to the deployment parameters file.

---

**PowerShell — Deploy an ARM or Bicep template at subscription scope**

```pwsh
New-AzSubscriptionDeployment -Location westeurope -TemplateFile main.bicep
```

**Parameters and arguments:**

- `-Location` — Azure region where the resource is managed or created.
- `-TemplateFile` — Path to the ARM JSON or Bicep template.

---

**PowerShell — Deploy a Bicep template in Incremental mode with a JSON parameter file**

```pwsh
New-AzResourceGroupDeployment -ResourceGroupName RG1 -TemplateFile main.bicep -TemplateParameterFile main.parameters.json -Mode Incremental
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-TemplateFile` — Path to the ARM JSON or Bicep template.
- `-TemplateParameterFile` — Path to the deployment parameters file.
- `-Mode` — Template deployment mode, such as Incremental or Complete; Complete may delete unlisted resources.

---

**PowerShell — Show deployment syntax with optional Complete and What-if flags**

```pwsh
New-AzResourceGroupDeployment -ResourceGroupName RG1 -TemplateFile main.bicep -TemplateParameterFile main.parameters.json [-Mode Complete] [-WhatIf]
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-TemplateFile` — Path to the ARM JSON or Bicep template.
- `-TemplateParameterFile` — Path to the deployment parameters file.
- `-Mode` — Template deployment mode, such as Incremental or Complete; Complete may delete unlisted resources.
- `-WhatIf` — Preview deployment changes without applying them.

---

**Other Tools**

**Bicep CLI — Compile Bicep into an ARM JSON template**

```shell
bicep build
```

**Parameters:** None shown in the source.

---

**Bicep CLI — Convert ARM JSON to Bicep**

```shell
bicep decompile
```

**Parameters:** None shown in the source.

---

**Bicep CLI — Compile Bicep into an ARM JSON template**

```shell
bicep build main.bicep
```

**Parameters:** `main.bicep` — Source Bicep file to compile.

---

**Bicep CLI — Convert ARM JSON to Bicep**

```shell
bicep decompile template.json
```

**Parameters:** `template.json` — ARM JSON template to decompile.

---

#### Validate and What-if

**Azure CLI**

**Azure CLI — Preview the expected changes of a resource group deployment**

```shell
az deployment group what-if ...
```

**Parameters:** None shown in the source.

---

**Azure CLI — Validate a resource group template deployment**

```shell
az deployment group validate ...
```

**Parameters:** None shown in the source.

---

**Azure CLI — Show deployment syntax with optional Complete and What-if flags**

```shell
az deployment group create -g RG1 --template-file main.bicep --parameters main.bicepparam [--mode Complete] [--what-if]
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--template-file` — Path to the ARM JSON or Bicep template.
- `--parameters` — ARM or Bicep deployment parameter values or file.
- `--mode` — Template deployment mode, such as Incremental or Complete; Complete may delete unlisted resources.
- `--what-if` — Preview deployment changes without applying them.

---

**Azure CLI — Validate a resource group template deployment**

```shell
az deployment group validate
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — Preview the changes of a resource group deployment**

```pwsh
New-AzResourceGroupDeployment -WhatIf
```

**Parameters:** `-WhatIf` — Preview deployment changes without applying them.

---

**PowerShell — Validate a resource group template before deployment**

```pwsh
Test-AzResourceGroupDeployment
```

**Parameters:** None shown in the source.

---

**PowerShell — Preview the changes of a resource group deployment**

```pwsh
New-AzResourceGroupDeployment ... -WhatIf
```

**Parameters:** `-WhatIf` — Preview deployment changes without applying them.

---

**PowerShell — Validate a resource group template before deployment**

```pwsh
Test-AzResourceGroupDeployment ...
```

**Parameters:** None shown in the source.

---

#### Deployment History and Export

**Azure CLI**

**Azure CLI — List deployment records in a resource group**

```shell
az deployment group list -g RG1 -o table
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-o` — Output format, such as table, JSON or TSV.

---

**Azure CLI — List the operations of a resource group deployment**

```shell
az deployment operation group list
```

**Parameters:** None shown in the source.

---

**Azure CLI — Delete a resource group deployment record, not the resources it created**

```shell
az deployment group delete
```

**Parameters:** None shown in the source.

---

**Azure CLI — Export the configuration of a resource group as an ARM template**

```shell
az group export -n RG1 > rg.json
```

**Parameters:** `-n` — Name of the resource group.

---

**Azure CLI — Export the template from a resource group deployment**

```shell
az deployment group export -g RG1 -n d1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the ARM deployment.

---

**Azure CLI — Export the configuration of a resource group as an ARM template**

```shell
az group export -n RG1
```

**Parameters:** `-n` — Name of the resource group.

---

**PowerShell**

**PowerShell — Get information about resource group deployments**

```pwsh
Get-AzResourceGroupDeployment -ResourceGroupName RG1
```

**Parameters:** `-ResourceGroupName` — Name of the Azure resource group.

---

**PowerShell — Get the individual operations of a deployment**

```pwsh
Get-AzResourceGroupDeploymentOperation
```

**Parameters:** None shown in the source.

---

**PowerShell — Delete a deployment record, not its deployed resources**

```pwsh
Remove-AzResourceGroupDeployment
```

**Parameters:** None shown in the source.

---

**PowerShell — Export resource group configuration as an ARM template**

```pwsh
Export-AzResourceGroup -ResourceGroupName RG1 -Path .
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Path` — Local path where the exported ARM template is saved.

---

**PowerShell — Save the template used in an ARM deployment**

```pwsh
Save-AzResourceGroupDeploymentTemplate -ResourceGroupName RG1 -DeploymentName d1
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-DeploymentName` — Name of the ARM deployment.

---

**PowerShell — Get information about resource group deployments**

```pwsh
Get-AzResourceGroupDeployment
```

**Parameters:** None shown in the source.

---

**PowerShell — Save the template used in an ARM deployment**

```pwsh
Save-AzResourceGroupDeploymentTemplate
```

**Parameters:** None shown in the source.

---

#### Template specs

**Azure CLI**

**Azure CLI — Create a versioned Azure Template Spec**

```shell
az ts create --name ts1 --version 1.0 -g RG1 -l westeurope --template-file main.bicep
```

**Parameters and arguments:**

- `--name` — Name of the template spec.
- `--version` — Version of the template spec or resource.
- `-g` — Name of the Azure resource group.
- `-l` — Azure region of the resource or operation.
- `--template-file` — Path to the ARM JSON or Bicep template.

---

**Azure CLI — Create a versioned Azure Template Spec**

```shell
az ts create --name tsStorage --version 1.0 -g RG1 -l westeurope --template-file main.bicep
```

**Parameters and arguments:**

- `--name` — Name of the template spec.
- `--version` — Version of the template spec or resource.
- `-g` — Name of the Azure resource group.
- `-l` — Azure region of the resource or operation.
- `--template-file` — Path to the ARM JSON or Bicep template.

---

**Azure CLI — Create a versioned Azure Template Spec**

```shell
az ts create -n ts1 --version 1.0 -g RG1 -l westeurope --template-file main.bicep
```

**Parameters and arguments:**

- `-n` — Name of the template spec.
- `--version` — Version of the template spec or resource.
- `-g` — Name of the Azure resource group.
- `-l` — Azure region of the resource or operation.
- `--template-file` — Path to the ARM JSON or Bicep template.

---

**PowerShell**

**PowerShell — Create an Azure Template Spec version**

```pwsh
New-AzTemplateSpec -Name ts1 -Version 1.0 -ResourceGroupName RG1 -Location westeurope -TemplateFile main.bicep
```

**Parameters and arguments:**

- `-Name` — Name of the template spec.
- `-Version` — Version of the template spec or resource.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-TemplateFile` — Path to the ARM JSON or Bicep template.

---

**PowerShell — Create an Azure Template Spec version**

```pwsh
New-AzTemplateSpec
```

**Parameters:** None shown in the source.

---

**PowerShell — Deploy a resource group template using a Template Spec ID**

```pwsh
New-AzResourceGroupDeployment -TemplateSpecId <id>
```

**Parameters:** `-TemplateSpecId` — Resource ID of the template spec version to deploy.

---

#### Deployment stacks

**Azure CLI**

**Azure CLI — Create a deployment stack at resource group scope to manage resource life cycles**

```shell
az stack group create --name s1 -g RG1 --template-file main.bicep --action-on-unmanage deleteAll --deny-settings-mode denyDelete
```

**Parameters and arguments:**

- `--name` — Name of the deployment stack.
- `-g` — Name of the Azure resource group.
- `--template-file` — Path to the ARM JSON or Bicep template.
- `--action-on-unmanage` — Delete managed resources and resource groups when they are removed from stack management.
- `--deny-settings-mode` — Deny deletion of resources protected by the deployment stack.

---

#### Providers and API Versions

**Azure CLI**

**Azure CLI — Register a resource provider in the subscription**

```shell
az provider register --namespace Microsoft.X
```

**Parameters:** `--namespace` — Resource provider namespace, such as Microsoft.Compute.

---

**Azure CLI — Show supported API versions for the virtual machine resource type**

```shell
az provider show -n Microsoft.Compute --query "resourceTypes[?resourceType=='virtualMachines'].apiVersions"
```

**Parameters and arguments:**

- `-n` — Resource provider namespace.
- `--query` — Select API versions for virtual machine resources.

---

### 3.2. Virtual Machines

#### Images and Compute Gallery

**Azure CLI**

**Azure CLI — Create an Azure Compute Gallery**

```shell
az sig create
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create an image definition in a Compute Gallery**

```shell
az sig image-definition create
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create a gallery image version, with optional regional replication**

```shell
az sig image-version create --target-regions westeurope northeurope
```

**Parameters:** `--target-regions` — Azure regions where the image version is replicated.

---

**Azure CLI — Mark a prepared VM as generalized for image creation**

```shell
az vm generalize
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create a gallery image version, with optional regional replication**

```shell
az sig image-version create
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — Create an Azure Compute Gallery**

```pwsh
New-AzGallery
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a gallery image definition**

```pwsh
New-AzGalleryImageDefinition
```

**Parameters:** None shown in the source.

---

**PowerShell — Create an image version in an Azure Compute Gallery**

```pwsh
New-AzGalleryImageVersion -TargetRegion ...
```

**Parameters:** `-TargetRegion` — Azure regions where the image version is replicated.

---

**PowerShell — Mark a prepared VM as generalized for image creation**

```pwsh
Set-AzVm -Generalized
```

**Parameters:** `-Generalized` — Mark the VM as generalized for image creation.

---

**PowerShell — Create an image version in an Azure Compute Gallery**

```pwsh
New-AzGalleryImageVersion
```

**Parameters:** None shown in the source.

---

**Other Tools**

**Linux — Remove Azure Linux Agent provisioning information**

```shell
waagent -deprovision
```

**Parameters:** `-deprovision` — Remove machine-specific provisioning data before making a Linux VM image.

---

**Linux — Remove provisioning information and the last provisioned user account**

```shell
waagent -deprovision+user
```

**Parameters:** `-deprovision+user` — Remove provisioning data and the last provisioned user account.

---

**Windows CMD — Prepare a Windows installation for deployment or image capture**

```bat
sysprep /generalize
```

**Parameters:** `/generalize` — Remove machine-specific Windows information before image capture.

---

**Windows CMD — Prepare a Windows installation for deployment or image capture**

```bat
sysprep
```

**Parameters:** None shown in the source.

---

#### Move Resources

**Azure CLI**

**Azure CLI — Move Azure resources to another resource group or subscription**

```shell
az resource move
```

**Parameters:** None shown in the source.

---

**Azure CLI — Move a VM, network interface and disk to RG2**

```shell
az resource move --destination-group RG2 --ids <vm> <nic> <disco>
```

**Parameters and arguments:**

- `--destination-group` — Resource group that receives the moved resources.
- `--ids` — Full Azure resource ID(s) of the resources.

---

**PowerShell**

**PowerShell — Move Azure resources to another resource group or subscription**

```pwsh
Move-AzResource
```

**Parameters:** None shown in the source.

---

**PowerShell — Move a VM, network interface and disk to RG2**

```pwsh
Move-AzResource -DestinationResourceGroupName RG2 -ResourceId <vm>,<nic>,<disco>
```

**Parameters and arguments:**

- `-DestinationResourceGroupName` — Resource group that receives the moved resources.
- `-ResourceId` — Full Azure resource ID of the target resource.

---

#### Extensions, Access and Run Command

**Azure CLI**

**Azure CLI — Run a PowerShell script inside a VM using Azure Run Command**

```shell
az vm run-command invoke --command-id RunPowerShellScript --scripts "..."
```

**Parameters and arguments:**

- `--command-id` — Identifies the predefined Run Command script or shell type.
- `--scripts` — Script or commands to execute inside the VM.

---

**Azure CLI — Run sudo apt update inside a Linux VM using Azure Run Command**

```shell
az vm run-command invoke -g RG1 -n vm1 --command-id RunShellScript --scripts "sudo apt update"
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.
- `--command-id` — Identifies the predefined Run Command script or shell type.
- `--scripts` — Script or commands to execute inside the VM.

---

**Azure CLI — Update the azureuser account password through Azure VM access management**

```shell
az vm user update -g RG1 -n vm1 -u azureuser -p <pwd>
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.
- `-u` — Name of the VM user to update.
- `-p` — Password for the specified VM user.

---

**Azure CLI — Install or update the Custom Script Extension on a VM**

```shell
az vm extension set -g RG1 --vm-name vm1 --name CustomScriptExtension --publisher Microsoft.Compute --settings '{...}'
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--vm-name` — Target virtual machine name or object.
- `--name` — Name of the VM extension.
- `--publisher` — Publisher of the VM extension.
- `--settings` — JSON configuration sent to the VM extension.

---

**Azure CLI — Update the azureuser VM account password**

```shell
az vm user update -u azureuser -p <pwd>
```

**Parameters and arguments:**

- `-u` — Name of the VM user to update.
- `-p` — Password for the specified VM user.

---

**Azure CLI — Enable boot diagnostics to help troubleshoot VM startup**

```shell
az vm boot-diagnostics enable
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — Reset or update VM access credentials**

```pwsh
Set-AzVMAccessExtension
```

**Parameters:** None shown in the source.

---

**PowerShell — Run a custom script on a VM using an extension**

```pwsh
Set-AzVMCustomScriptExtension -FileUri ... -Run install.ps1 -Name cse ...
```

**Parameters and arguments:**

- `-FileUri` — URL of the script or file used by the VM extension.
- `-Run` — Script or command to execute after the extension downloads the files.
- `-Name` — Name of the VM extension.

---

#### Create a VM

**Azure CLI**

**Azure CLI — Create an Ubuntu VM in zone 1 with SSH enabled and generated SSH keys**

```shell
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

---

**Azure CLI — Create an Ubuntu VM in zone 1 in an existing virtual network and subnet**

```shell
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

---

**PowerShell**

**PowerShell — Create a Windows Server 2022 VM in zone 1 using the specified credentials and settings**

```pwsh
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

---

**PowerShell — Build a VM configuration object before deployment**

```pwsh
New-AzVMConfig -VMName vm1 -VMSize ...
```

**Parameters and arguments:**

- `-VMName` — Target virtual machine name or object.
- `-VMSize` — VM size or compute SKU.

---

**PowerShell — Set operating system and administrator settings in a VM configuration**

```pwsh
Set-AzVMOperatingSystem
```

**Parameters:** None shown in the source.

---

**PowerShell — Select the operating system image in a VM configuration**

```pwsh
Set-AzVMSourceImage
```

**Parameters:** None shown in the source.

---

**PowerShell — Add a network interface to a VM configuration**

```pwsh
Add-AzVMNetworkInterface
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a VM from an existing PowerShell configuration object**

```pwsh
New-AzVM -VM $vm
```

**Parameters:** `-VM` — Target virtual machine name or object.

---

**PowerShell — Run fix.ps1 inside a VM using Azure Run Command**

```pwsh
Invoke-AzVMRunCommand -ResourceGroupName RG1 -VMName vm1 -CommandId RunPowerShellScript -ScriptPath fix.ps1
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-VMName` — Target virtual machine name or object.
- `-CommandId` — Identifies the predefined Run Command script or shell type.
- `-ScriptPath` — Local path of the script to run on the VM.

---

**PowerShell — Create a VM with the legacy AzureRM module (retired)**

```pwsh
New-AzureRmVM
```

**Parameters:** None shown in the source.

---

**PowerShell — Apply VM configuration changes**

```pwsh
Update-AzVM
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a Windows Server 2022 VM in zone 1 with the specified network settings**

```pwsh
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

---

**PowerShell — Run fix.ps1 inside a VM using Azure Run Command**

```pwsh
Invoke-AzVMRunCommand -CommandId RunPowerShellScript -ScriptPath fix.ps1
```

**Parameters and arguments:**

- `-CommandId` — Identifies the predefined Run Command script or shell type.
- `-ScriptPath` — Local path of the script to run on the VM.

---

**PowerShell — Configure VM boot diagnostics**

```pwsh
Set-AzVMBootDiagnostic -Enable
```

**Parameters:** `-Enable` — Enable boot diagnostics.

---

**PowerShell — Create an Azure virtual machine**

```pwsh
New-AzVM
```

**Parameters:** None shown in the source.

---

#### Disks and Snapshots

**Azure CLI**

**Azure CLI — Attach a managed data disk to a VM**

```shell
az vm disk attach -g RG1 --vm-name vm1 --name d1 --new --size-gb 256 --sku Premium_LRS
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--vm-name` — Target virtual machine name or object.
- `--name` — Name of the virtual machine.
- `--new` — Create a new data disk instead of attaching an existing one.
- `--size-gb` — Size of the managed disk in GB.
- `--sku` — Service SKU, which sets the supported features, capacity or redundancy.

---

**Azure CLI — Detach a data disk from a VM**

```shell
az vm disk detach
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create a snapshot of a managed disk**

```shell
az snapshot create --source d1
```

**Parameters:** `--source` — ID or name of the source disk or snapshot.

---

**Azure CLI — Increase the managed disk size to 512 GB**

```shell
az disk update -n d1 --size-gb 512
```

**Parameters and arguments:**

- `-n` — Name of the managed disk.
- `--size-gb` — Size of the managed disk in GB.

---

**Azure CLI — Change a managed disk to Premium LRS**

```shell
az disk update --sku Premium_LRS
```

**Parameters:** `--sku` — Service SKU, which sets the supported features, capacity or redundancy.

---

**Azure CLI — Create a snapshot of a managed disk**

```shell
az snapshot create -g RG1 -n snap1 --source d1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the disk snapshot.
- `--source` — ID or name of the source disk or snapshot.

---

**Azure CLI — Create an Azure managed disk**

```shell
az disk create --source snap1
```

**Parameters:** `--source` — ID or name of the source disk or snapshot.

---

**PowerShell**

**PowerShell — Set operating system disk properties in a VM configuration**

```pwsh
Set-AzVMOSDisk
```

**Parameters:** None shown in the source.

---

**PowerShell — Add an empty data disk to a VM configuration and apply the update**

```pwsh
Add-AzVMDataDisk -VM $vm -Name d1 -Lun 0 -CreateOption Empty -DiskSizeInGB 256 -StorageAccountType Premium_LRS; Update-AzVM
```

**Parameters and arguments:**

- `-VM` — Target virtual machine name or object.
- `-Name` — Name of the data disk.
- `-Lun` — Logical unit number that identifies the data disk in the VM.
- `-CreateOption` — How to create or attach the disk, such as Empty or Attach.
- `-DiskSizeInGB` — Size of the disk in GB.
- `-StorageAccountType` — Disk storage SKU, such as Premium_LRS.

---

**PowerShell — Create a managed disk snapshot**

```pwsh
New-AzSnapshot
```

**Parameters:** None shown in the source.

---

**PowerShell — Build an object containing changes to a managed disk**

```pwsh
New-AzDiskUpdateConfig -DiskSizeGB 512
```

**Parameters:** `-DiskSizeGB` — Size of the disk in GB.

---

**PowerShell — Apply configuration changes to a managed disk**

```pwsh
Update-AzDisk
```

**Parameters:** None shown in the source.

---

**PowerShell — Add a data disk to a VM configuration**

```pwsh
Add-AzVMDataDisk
```

**Parameters:** None shown in the source.

---

**PowerShell — Detach a data disk from a VM configuration**

```pwsh
Remove-AzVMDataDisk
```

**Parameters:** None shown in the source.

---

**PowerShell — Update the managed disk using a disk size configuration**

```pwsh
Update-AzDisk -ResourceGroupName RG1 -DiskName d1 -DiskUpdate (New-AzDiskUpdateConfig -DiskSizeGB 512)
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-DiskName` — Name of the managed disk.
- `-DiskUpdate` — Disk configuration object containing the changes to apply.
- `-DiskSizeGB` — Size of the disk in GB.

---

**PowerShell — Create a managed disk**

```pwsh
New-AzDisk
```

**Parameters:** None shown in the source.

---

#### Availability sets

**Azure CLI**

**Azure CLI — Create a VM with a private network connection, no public IP, an availability set and specified disk sizes**

```shell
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

---

**Azure CLI — Create an availability set to distribute VMs across fault and update domains**

```shell
az vm availability-set create -g RG1 -n as1 --platform-fault-domain-count 2 --platform-update-domain-count 5
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the availability set.
- `--platform-fault-domain-count` — Number of fault domains used by the availability set.
- `--platform-update-domain-count` — Number of update domains used by the availability set.

---

**Azure CLI — Create an availability set to distribute VMs across fault and update domains**

```shell
az vm availability-set create -n as1 -g RG1 --platform-fault-domain-count 2 --platform-update-domain-count 5
```

**Parameters and arguments:**

- `-n` — Name of the availability set.
- `-g` — Name of the Azure resource group.
- `--platform-fault-domain-count` — Number of fault domains used by the availability set.
- `--platform-update-domain-count` — Number of update domains used by the availability set.

---

**PowerShell**

**PowerShell — Create an availability set for VMs**

```pwsh
New-AzAvailabilitySet -ResourceGroupName RG1 -Name as1 -Location westeurope -PlatformFaultDomainCount 2 -PlatformUpdateDomainCount 5 -Sku Aligned
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the availability set.
- `-Location` — Azure region where the resource is managed or created.
- `-PlatformFaultDomainCount` — Number of fault domains used by the availability set.
- `-PlatformUpdateDomainCount` — Number of update domains used by the availability set.
- `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.

---

**PowerShell — Create an availability set for VMs**

```pwsh
New-AzAvailabilitySet -Sku Aligned -PlatformFaultDomainCount 2 -PlatformUpdateDomainCount 5
```

**Parameters and arguments:**

- `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `-PlatformFaultDomainCount` — Number of fault domains used by the availability set.
- `-PlatformUpdateDomainCount` — Number of update domains used by the availability set.

---

#### Status and Queries

**Azure CLI**

**Azure CLI — List Azure virtual machines**

```shell
az vm list -d -o table
```

**Parameters and arguments:**

- `-d` — Include additional runtime details, such as power state and IP addresses.
- `-o` — Output format, such as table, JSON or TSV.

---

**Azure CLI — List VM sizes available in a region**

```shell
az vm list-sizes -l westeurope
```

**Parameters:** `-l` — Azure region of the resource or operation.

---

**Azure CLI — Show the public IP addresses of the selected VM**

```shell
az vm show -g RG1 -n vm1 -d --query publicIps
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.
- `-d` — Include additional runtime details, such as power state and IP addresses.
- `--query` — JMESPath expression used to filter or format the returned JSON.
- `publicIps` — Select the public IP addresses from the VM details.

---

**Azure CLI — List virtual machines that are running**

```shell
az vm list -d --query "[?powerState=='VM running']"
```

**Parameters and arguments:**

- `-d` — Include additional runtime details, such as power state and IP addresses.
- `--query` — Return only running VMs.

---

**PowerShell**

**PowerShell — Retrieve virtual machine information**

```pwsh
Get-AzVM -Status
```

**Parameters:** `-Status` — Return instance view and runtime status of the VM.

---

**PowerShell — Get public IP address resources**

```pwsh
Get-AzPublicIpAddress
```

**Parameters:** None shown in the source.

---

#### Resize

**Azure CLI**

**Azure CLI — List available resize options for the selected VM**

```shell
az vm list-vm-resize-options -g RG1 -n vm1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.

---

**Azure CLI — Resize the VM to Standard_D4s_v5**

```shell
az vm resize -g RG1 -n vm1 --size Standard_D4s_v5
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.
- `--size` — VM size or compute SKU.

---

**Azure CLI — Resize the VM to Standard_D4s_v5**

```shell
az vm resize --size Standard_D4s_v5
```

**Parameters:** `--size` — VM size or compute SKU.

---

**Azure CLI — List available resize options for the selected VM**

```shell
az vm list-vm-resize-options
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — List VM sizes available for a region or VM**

```pwsh
Get-AzVMSize -Location westeurope
```

**Parameters:** `-Location` — Azure region where the resource is managed or created.

---

**PowerShell — List VM sizes available for a region or VM**

```pwsh
Get-AzVMSize -ResourceGroupName RG1 -VMName vm1
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-VMName` — Target virtual machine name or object.

---

**PowerShell — Set a new VM size in the VM object and apply the changes**

```pwsh
$vm = Get-AzVM ...; $vm.HardwareProfile.VmSize = "Standard_D4s_v5"; Update-AzVM -VM $vm -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-VM` — Target virtual machine name or object.
- `-ResourceGroupName` — Name of the Azure resource group.
- `$vm` — VM object to modify.
- `.HardwareProfile.VmSize` — Property that stores the new VM size.

---

**PowerShell — Illustrate setting a different VM size and applying the update**

```pwsh
$vm.HardwareProfile.VmSize = ...; Update-AzVM
```

**Parameters:** `.HardwareProfile.VmSize` — Property that stores the new VM size; the value is omitted.

---

#### Life Cycle

**Azure CLI**

**Azure CLI — Start an Azure virtual machine**

```shell
az vm start
```

**Parameters:** None shown in the source.

---

**Azure CLI — Stop the VM and release its allocated compute resources**

```shell
az vm deallocate
```

**Parameters:** None shown in the source.

---

**Azure CLI — Stop the VM without deallocating its compute resources**

```shell
az vm stop
```

**Parameters:** None shown in the source.

---

**Azure CLI — Restart an Azure virtual machine**

```shell
az vm restart
```

**Parameters:** None shown in the source.

---

**Azure CLI — Redeploy a VM to a different Azure host to troubleshoot host issues**

```shell
az vm redeploy
```

**Parameters:** None shown in the source.

---

**Azure CLI — VM lifecycle command examples for start, stop, deallocate, restart, redeploy and delete**

```shell
az vm start / stop / deallocate / restart / redeploy / delete -g RG1 -n vm1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.

---

**Azure CLI — Wait for a specified VM operation or state**

```shell
az vm wait --created
```

**Parameters:** `--created` — Wait until the VM creation operation is complete.

---

**PowerShell**

**PowerShell — Start an Azure virtual machine**

```pwsh
Start-AzVM
```

**Parameters:** None shown in the source.

---

**PowerShell — Stop an Azure VM; by default the VM is deallocated**

```pwsh
Stop-AzVM -Force
```

**Parameters:** `-Force` — Proceed without the normal confirmation prompt when supported.

---

**PowerShell — Stop the VM while keeping its compute resources allocated**

```pwsh
Stop-AzVM -StayProvisioned
```

**Parameters:** `-StayProvisioned` — Stop the VM without releasing its allocated compute resources; compute charges may continue.

---

**PowerShell — Restart an Azure virtual machine**

```pwsh
Restart-AzVM
```

**Parameters:** None shown in the source.

---

**PowerShell — Redeploy the VM to a different Azure host**

```pwsh
Set-AzVM -Redeploy
```

**Parameters:** `-Redeploy` — Move the VM to a new Azure host and restart it.

---

#### Encryption

**Azure CLI**

**Azure CLI — Enable Azure Disk Encryption using Key Vault**

```shell
az vm encryption enable -g RG1 -n vm1 --disk-encryption-keyvault kv1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.
- `--disk-encryption-keyvault` — Key vault to use for Azure Disk Encryption.

---

**Azure CLI — Enable encryption at the VM host for supported disks and caches**

```shell
az vm update -g RG1 -n vm1 --set securityProfile.encryptionAtHost=true
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.
- `--set` — Update resource properties using property paths and values.

---

**PowerShell**

**PowerShell — Configure Azure Disk Encryption on the VM**

```pwsh
Set-AzVMDiskEncryptionExtension -ResourceGroupName RG1 -VMName vm1 -DiskEncryptionKeyVaultUrl ... -DiskEncryptionKeyVaultId ...
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-VMName` — Target virtual machine name or object.
- `-DiskEncryptionKeyVaultUrl` — URL of the key vault used for disk encryption.
- `-DiskEncryptionKeyVaultId` — Resource ID of the disk encryption key vault.

---

**PowerShell — Enable encryption at the host on a VM**

```pwsh
Update-AzVM ... -EncryptionAtHost $true
```

**Parameters:** `-EncryptionAtHost` — Enable encryption at the VM host for supported disks and caches.

---

### 3.3. VM Scale Sets, Autoscale and Extensions

#### Scale

**Azure CLI**

**Azure CLI — Change the desired number of instances in a VM Scale Set**

```shell
az vmss scale --new-capacity 5
```

**Parameters:** `--new-capacity` — New desired number of VM Scale Set instances.

---

**Azure CLI — Change the desired number of instances in a VM Scale Set**

```shell
az vmss scale -g RG1 -n vmss1 --new-capacity 5
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the VM Scale Set.
- `--new-capacity` — New desired number of VM Scale Set instances.

---

**PowerShell**

**PowerShell — Apply changes to the VM Scale Set model**

```pwsh
Update-AzVmss -ResourceGroupName RG1 -VMScaleSetName vmss1 -SkuCapacity 5
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-VMScaleSetName` — Name of the VM Scale Set.
- `-SkuCapacity` — Desired number of VM Scale Set instances.

---

**PowerShell — Apply changes to the VM Scale Set model**

```pwsh
Update-AzVmss -SkuCapacity 5
```

**Parameters:** `-SkuCapacity` — Desired number of VM Scale Set instances.

---

#### Apply the Model

**Azure CLI**

**Azure CLI — Apply the current scale set model to selected VM instances**

```shell
az vmss update-instances --instance-ids "*"
```

**Parameters:** `--instance-ids` — ID(s) of the VM Scale Set instances to update.

---

**Azure CLI — Apply the current scale set model to selected VM instances**

```shell
az vmss update-instances -g RG1 -n vmss1 --instance-ids "*"
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the VM Scale Set.
- `--instance-ids` — ID(s) of the VM Scale Set instances to update.

---

**Azure CLI — Change the VM Scale Set upgrade policy to rolling**

```shell
az vmss update -g RG1 -n vmss1 --set upgradePolicy.mode=Rolling
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the VM Scale Set.
- `--set` — Update resource properties using property paths and values.

---

**PowerShell**

**PowerShell — Create a Virtual Machine Scale Set**

```pwsh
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

---

**PowerShell — Update selected VM Scale Set instances**

```pwsh
Update-AzVmssInstance -ResourceGroupName RG1 -VMScaleSetName vmss1 -InstanceId "*"
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-VMScaleSetName` — Name of the VM Scale Set.
- `-InstanceId` — ID(s) of the VM Scale Set instances to update.

---

**PowerShell — Update selected VM Scale Set instances**

```pwsh
Update-AzVmssInstance -InstanceId "*"
```

**Parameters:** `-InstanceId` — ID(s) of the VM Scale Set instances to update.

---

#### Run Command and Access

**Azure CLI**

**Azure CLI — Update a user account on the VM**

```shell
az vm user update
```

**Parameters:** None shown in the source.

---

**Azure CLI — Run a script or command inside a VM using the Azure VM Agent**

```shell
az vm run-command invoke
```

**Parameters:** None shown in the source.

---

**Azure CLI — Run a script or command inside a VM using the Azure VM Agent**

```shell
az vm run-command invoke -g RG1 -n vm1 --command-id RunPowerShellScript --scripts "Get-Service"
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual machine.
- `--command-id` — Identifies the predefined Run Command script or shell type.
- `--scripts` — Script or commands to execute inside the VM.

---

**PowerShell**

**PowerShell — Run a script on a VM using Azure Run Command**

```pwsh
Invoke-AzVMRunCommand -ResourceGroupName RG1 -VMName vm1 -CommandId RunPowerShellScript -ScriptString "Set-NetFirewallRule ..."
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-VMName` — Target virtual machine name or object.
- `-CommandId` — Identifies the predefined Run Command script or shell type.
- `-ScriptString` — Script or commands to execute inside the VM.

---

#### Create a VM Scale Set

**Azure CLI**

**Azure CLI — Create a Virtual Machine Scale Set**

```shell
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

---

**Azure CLI — Create a Virtual Machine Scale Set**

```shell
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

---

**PowerShell**

**PowerShell — Create a Virtual Machine Scale Set**

```pwsh
New-AzVmss -OrchestrationMode Flexible -InstanceCount 2 -Zone 1,2,3 ...
```

**Parameters and arguments:**

- `-OrchestrationMode` — VM Scale Set orchestration mode, such as Flexible or Uniform.
- `-InstanceCount` — Number of VM instances to create.
- `-Zone` — Availability zone number(s) for the resource.

---

#### Autoscale

**Azure CLI**

**Azure CLI — Create autoscale settings for a supported Azure resource**

```shell
az monitor autoscale create -g RG1 --resource vmss1 --resource-type Microsoft.Compute/virtualMachineScaleSets --min-count 2 --max-count 10 --count 2
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--resource` — Resource that Azure Monitor will scale.
- `--resource-type` — Azure resource type used to identify the target.
- `--min-count` — Minimum number of instances allowed by autoscale.
- `--max-count` — Maximum number of instances allowed by autoscale.
- `--count` — Initial or default number of instances.

---

**Azure CLI — Add a rule that changes instance capacity based on a metric**

```shell
az monitor autoscale rule create -g RG1 --autoscale-name vmss1 --condition "Percentage CPU > 75 avg 10m" --scale out 2
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--autoscale-name` — Name of the autoscale setting.
- `--condition` — Metric, operator, threshold, aggregation and time window for scaling.
- `--scale` — Scale out by the specified number of instances.

---

**Azure CLI — Create autoscale settings for a supported Azure resource**

```shell
az monitor autoscale create --resource vmss1 --resource-type Microsoft.Compute/virtualMachineScaleSets --min-count 2 --max-count 10 --count 2
```

**Parameters and arguments:**

- `--resource` — Resource that Azure Monitor will scale.
- `--resource-type` — Azure resource type used to identify the target.
- `--min-count` — Minimum number of instances allowed by autoscale.
- `--max-count` — Maximum number of instances allowed by autoscale.
- `--count` — Initial or default number of instances.

---

**Azure CLI — Add a rule that changes instance capacity based on a metric**

```shell
az monitor autoscale rule create --condition "Percentage CPU > 75 avg 10m" --scale out 2
```

**Parameters and arguments:**

- `--condition` — Metric, operator, threshold, aggregation and time window for scaling.
- `--scale` — Scale out by the specified number of instances.

---

**PowerShell**

**PowerShell — Build an autoscale rule that adds one instance when average CPU exceeds 75 percent for ten minutes**

```pwsh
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

---

**PowerShell — Build an autoscale profile with instance limits and the prepared scaling rule**

```pwsh
$p = New-AzAutoscaleProfileObject -Name p1 -CapacityDefault 2 -CapacityMinimum 2 -CapacityMaximum 10 -Rule $r
```

**Parameters and arguments:**

- `-Name` — Name of the autoscale profile.
- `-CapacityDefault` — Default number of instances in the autoscale profile.
- `-CapacityMinimum` — Minimum number of instances allowed by autoscale.
- `-CapacityMaximum` — Maximum number of instances allowed by autoscale.
- `-Rule` — Rule configuration object.

---

**PowerShell — Create autoscale settings for an Azure resource**

```pwsh
New-AzAutoscaleSetting -Name as1 -ResourceGroupName RG1 -Location westeurope -TargetResourceId <vmss id> -Profile $p
```

**Parameters and arguments:**

- `-Name` — Name of the autoscale setting.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-TargetResourceId` — Resource ID of the target resource or VM.
- `-Profile` — Autoscale profile object containing limits and rules.

---

**PowerShell — Build a metric-based autoscale rule**

```pwsh
New-AzAutoscaleScaleRuleObject
```

**Parameters:** None shown in the source.

---

**PowerShell — Build autoscale capacity limits and rule settings**

```pwsh
New-AzAutoscaleProfileObject
```

**Parameters:** None shown in the source.

---

**PowerShell — Create autoscale settings for an Azure resource**

```pwsh
New-AzAutoscaleSetting
```

**Parameters:** None shown in the source.

---

**Original Command Fragments**

**Parameter or command fragment — Configure a scale-in rule when average CPU usage falls below 25% over 10 minutes**

```text
--condition "Percentage CPU < 25 avg 10m" --scale in 1
```

**Parameters and arguments:**

- `--condition` — CPU threshold and time window that trigger the scaling rule.
- `--scale` — Scale in by the specified number of instances.

---

#### Extensions

**Azure CLI**

**Azure CLI — Install or update a VM extension**

```shell
az vm extension set -g RG1 --vm-name vm1 --name CustomScriptExtension --publisher Microsoft.Compute --settings '{"fileUris": ["https://.../install.ps1"],"commandToExecute":"powershell -ExecutionPolicy Unrestricted -File install.ps1"}'
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--vm-name` — Target virtual machine name or object.
- `--name` — Name of the VM extension.
- `--publisher` — Publisher of the VM extension.
- `--settings` — JSON configuration sent to the VM extension.

---

**Azure CLI — Install or update an extension on a VM Scale Set**

```shell
az vmss extension set
```

**Parameters:** None shown in the source.

---

**Azure CLI — List installed VM extensions**

```shell
az vm extension list -g RG1 --vm-name vm1 -o table
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--vm-name` — Target virtual machine name or object.
- `-o` — Output format, such as table, JSON or TSV.

---

**Azure CLI — Show the VM runtime status and instance details**

```shell
az vm get-instance-view
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — Run a custom script on a VM using an extension**

```pwsh
Set-AzVMCustomScriptExtension -ResourceGroupName RG1 -VMName vm1 -Location westeurope -FileUri https://.../install.ps1 -Run install.ps1 -Name cse
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-VMName` — Target virtual machine name or object.
- `-Location` — Azure region where the resource is managed or created.
- `-FileUri` — URL of the script or file used by the VM extension.
- `-Run` — Script or command to execute after the extension downloads the files.
- `-Name` — Name of the VM extension.

---

**PowerShell — Add an extension to a VM Scale Set configuration**

```pwsh
Add-AzVmssExtension
```

**Parameters:** None shown in the source.

---

**PowerShell — Get details of a VM extension**

```pwsh
Get-AzVMExtension -ResourceGroupName RG1 -VMName vm1
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-VMName` — Target virtual machine name or object.

---

**Original Command Fragments**

**Parameter or command fragment — Identify the Linux Custom Script VM extension and its publisher**

```text
--name CustomScript --publisher Microsoft.Azure.Extensions
```

**Parameters and arguments:**

- `--name` — Name of the Linux custom script extension.
- `--publisher` — Publisher of the VM extension.

---

#### Sign in with Microsoft Entra ID

**Azure CLI**

**Azure CLI — Install or update a VM extension**

```shell
az vm extension set --publisher Microsoft.Azure.ActiveDirectory --name AADSSHLoginForLinux ...
```

**Parameters and arguments:**

- `--publisher` — Publisher of the VM extension.
- `--name` — Name of the VM extension.

---

**Azure CLI — Assign an Azure RBAC role to a principal at a scope**

```shell
az role assignment create --role "Virtual Machine User Login" --assignee ... --scope <vm id>
```

**Parameters and arguments:**

- `--role` — Name or ID of the RBAC role to assign or retrieve.
- `--assignee` — User, group or service principal that receives the role.
- `--scope` — Resource or hierarchy level where the role, policy or alert applies.

---

**PowerShell**

**PowerShell — Install or update an Azure VM extension**

```pwsh
Set-AzVMExtension -Publisher Microsoft.Azure.ActiveDirectory -ExtensionType AADLoginForWindows -Name AADLogin ...
```

**Parameters and arguments:**

- `-Publisher` — Publisher of the VM extension.
- `-ExtensionType` — Type of VM extension to install.
- `-Name` — Name of the VM extension.

---

**PowerShell — Assign an Azure RBAC role to a principal**

```pwsh
New-AzRoleAssignment -RoleDefinitionName "Virtual Machine Administrator Login"
```

**Parameters:** `-RoleDefinitionName` — Name or ID of the RBAC role to assign or retrieve.

---

#### Bastion

**Azure CLI**

**Azure CLI — Create Azure Bastion for private VM access**

```shell
az network bastion create -g RG1 -n bas1 --public-ip-address pip-bas --vnet-name vnet1 --sku Standard -l westeurope
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the Bastion resource.
- `--public-ip-address` — Public IP address resource(s) to associate with the service or NIC.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `-l` — Azure region of the resource or operation.

---

**Azure CLI — Open an RDP session to a VM through Azure Bastion**

```shell
az network bastion rdp --name bas1 -g RG1 --target-resource-id <vm id>
```

**Parameters and arguments:**

- `--name` — Name of the network resource being managed.
- `-g` — Name of the Azure resource group.
- `--target-resource-id` — Resource ID of the target resource or VM.

---

**PowerShell**

**PowerShell — Create an Azure Bastion resource**

```pwsh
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

---

### 3.4. ACR, ACI and Container Apps

#### ACR: Registry, Images and Builds

**Azure CLI**

**Azure CLI — Build and push a container image using Azure Container Registry Tasks**

```shell
az acr build -r acr1 -t app:v1 .
```

**Parameters and arguments:**

- `-r` — Name of the Azure container registry.
- `-t` — Name and tag of the container image.

---

**Azure CLI — Run a task in Azure Container Registry**

```shell
az acr run
```

**Parameters:** None shown in the source.

---

**Azure CLI — Import an image from another registry into ACR**

```shell
az acr import -n acr1 --source docker.io/library/nginx:latest -t nginx:latest
```

**Parameters and arguments:**

- `-n` — Name of the container registry.
- `--source` — Registry and image reference to import.
- `-t` — Name and tag of the container image.

---

**Azure CLI — Authenticate to Azure Container Registry**

```shell
az acr login -n acr1
```

**Parameters:** `-n` — Name of the container registry.

---

**Azure CLI — Create an Azure Container Registry**

```shell
az acr create -n acr1 -g RG1 --sku Premium --admin-enabled false
```

**Parameters and arguments:**

- `-n` — Name of the container registry.
- `-g` — Name of the Azure resource group.
- `--sku` — Container registry service tier.
- `--admin-enabled` — Enable or disable the registry administrator account.

---

**Azure CLI — Build and push a container image using Azure Container Registry Tasks**

```shell
az acr build
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create an Azure Container Registry**

```shell
az acr create -n acr1 -g RG1 --sku Premium
```

**Parameters and arguments:**

- `-n` — Name of the container registry.
- `-g` — Name of the Azure resource group.
- `--sku` — Container registry service tier.

---

**PowerShell**

**PowerShell — Create Azure Container Registry**

```pwsh
New-AzContainerRegistry -ResourceGroupName RG1 -Name acr1 -Sku Premium
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the container registry.
- `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.

---

**PowerShell — Sign in to Azure Container Registry**

```pwsh
Connect-AzContainerRegistry -Name acr1
```

**Parameters:** `-Name` — Name of the container registry.

---

**PowerShell — Create Azure Container Registry**

```pwsh
New-AzContainerRegistry -Sku Premium
```

**Parameters:** `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.

---

**PowerShell — Sign in to Azure Container Registry**

```pwsh
Connect-AzContainerRegistry
```

**Parameters:** None shown in the source.

---

**Other Tools**

**Docker — Upload a container image to a registry**

```shell
docker push acr1.azurecr.io/app:v1
```

**Parameters:** `acr1.azurecr.io/app:v1` — Registry and image tag to push.

---

#### ACR: Repositories and Replication

**Azure CLI**

**Azure CLI — List repositories in the container registry**

```shell
az acr repository list -n acr1
```

**Parameters:** `-n` — Name of the container registry.

---

**Azure CLI — List image tags in a repository**

```shell
az acr repository show-tags -n acr1 --repository app
```

**Parameters and arguments:**

- `-n` — Name of the container registry.
- `--repository` — Name of the image repository.

---

**Azure CLI — Delete an image or repository from ACR**

```shell
az acr repository delete -n acr1 --image app:v1
```

**Parameters and arguments:**

- `-n` — Name of the container registry.
- `--image` — Operating system image or container image to use.

---

**Azure CLI — Show registry storage usage and limits**

```shell
az acr show-usage
```

**Parameters:** None shown in the source.

---

**Azure CLI — Disable writes to a container registry repository or artifact**

```shell
az acr repository update --write-enabled false
```

**Parameters:** `--write-enabled` — Enable or disable writing to the registry image or tag.

---

**Azure CLI — Create a geo-replica of a container registry**

```shell
az acr replication create -r acr1 -l northeurope
```

**Parameters and arguments:**

- `-r` — Name of the Azure container registry.
- `-l` — Azure region of the resource or operation.

---

**PowerShell**

**PowerShell — List or retrieve repositories in a container registry**

```pwsh
Get-AzContainerRegistryRepository -RegistryName acr1
```

**Parameters:** `-RegistryName` — Name of the container registry.

---

**PowerShell — Retrieve image tags from an ACR repository**

```pwsh
Get-AzContainerRegistryTag -RegistryName acr1 -RepositoryName app
```

**Parameters and arguments:**

- `-RegistryName` — Name of the container registry.
- `-RepositoryName` — Name of the image repository.

---

**PowerShell — Create a container registry geo-replica**

```pwsh
New-AzContainerRegistryReplication -RegistryName acr1 -Location northeurope
```

**Parameters and arguments:**

- `-RegistryName` — Name of the container registry.
- `-Location` — Azure region where the resource is managed or created.

---

**Other Tools**

**Docker — Assign another tag or registry name to a local container image**

```shell
docker tag app acr1.azurecr.io/app:v1
```

**Parameters and arguments:**

- `app` — Existing local image.
- `acr1.azurecr.io/app:v1` — New image tag for the target registry.

---

#### ACI: Deployment

**Azure CLI**

**Azure CLI — Deploy an ACI container group from a YAML file**

```shell
az container create -f grupo.yaml
```

**Parameters:** `-f` — Path to the YAML container group definition.

---

**Azure CLI — Deploy an ACI container group with specified CPU, memory, image, port and DNS label**

```shell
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

---

**Azure CLI — Deploy an ACI container group into a virtual network subnet**

```shell
az container create ... --vnet vnet1 --subnet sub-aci
```

**Parameters and arguments:**

- `--vnet` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.

---

**Azure CLI — Deploy an ACI container group configured not to restart automatically**

```shell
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

---

**PowerShell**

**PowerShell — Build the port and container settings, then create a public Linux container group**

```pwsh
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

---

**PowerShell — Create a public Linux container group with an HTTP port configuration**

```pwsh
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

---

**Original Command Fragments**

**Parameter or command fragment — Specify a DNS name label for a container group**

```text
--dns-name-label
```

**Parameters:** `--dns-name-label` — DNS label used for the resource's public hostname.

---

**Parameter or command fragment — Select the subnet for a container group by resource ID**

```text
-SubnetId <id>
```

**Parameters:** `-SubnetId` — Subnet name, ID or object where the resource is placed.

---

#### ACI: Operations

**Azure CLI**

**Azure CLI — Read the output logs of a container in ACI**

```shell
az container logs -n g1 -g RG1
```

**Parameters and arguments:**

- `-n` — Name of the container group.
- `-g` — Name of the Azure resource group.

---

**Azure CLI — Connect to a running container and stream its output**

```shell
az container attach
```

**Parameters:** None shown in the source.

---

**Azure CLI — Run a command inside a running container in ACI**

```shell
az container exec -n g1 --exec-command "/bin/sh"
```

**Parameters and arguments:**

- `-n` — Name of the container group.
- `--exec-command` — Command to run inside the container.

---

**Azure CLI — Show the DNS hostname of an ACI container group**

```shell
az container show --query ipAddress.fqdn
```

**Parameters and arguments:**

- `--query` — JMESPath expression used to filter or format the returned JSON.
- `ipAddress.fqdn` — Return the DNS hostname of the container group.

---

**Azure CLI — ACI command examples for restarting, stopping, starting and deleting a container group**

```shell
az container restart / stop / start / delete
```

**Parameters:** None shown in the source.

---

**Azure CLI — ACI command examples for logs, attaching, executing commands, inspecting, restarting and deleting**

```shell
az container logs / attach / exec / show / restart / delete -g RG1 -n c1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the container group.

---

**Azure CLI — Read the output logs of a container in ACI**

```shell
az container logs
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — Read the logs of a container instance**

```pwsh
Get-AzContainerInstanceLog
```

**Parameters:** None shown in the source.

---

**PowerShell — Get details of an Azure Container Instances group**

```pwsh
Get-AzContainerGroup
```

**Parameters:** None shown in the source.

---

**PowerShell — Restart an Azure Container Instances group**

```pwsh
Restart-AzContainerGroup
```

**Parameters:** None shown in the source.

---

**PowerShell — Delete an Azure Container Instances group**

```pwsh
Remove-AzContainerGroup
```

**Parameters:** None shown in the source.

---

#### ACR: Permissions

**Azure CLI**

**Azure CLI — Assign an Azure RBAC role to a principal at a scope**

```shell
az role assignment create --assignee <mi id> --role AcrPull --scope <acr id>
```

**Parameters and arguments:**

- `--assignee` — User, group or service principal that receives the role.
- `--role` — Name or ID of the RBAC role to assign or retrieve.
- `--scope` — Resource or hierarchy level where the role, policy or alert applies.

---

**PowerShell**

**PowerShell — Assign an Azure RBAC role to a principal**

```pwsh
New-AzRoleAssignment -ObjectId <mi> -RoleDefinitionName AcrPull -Scope <acr id>
```

**Parameters and arguments:**

- `-ObjectId` — Directory object ID of the principal.
- `-RoleDefinitionName` — Name or ID of the RBAC role to assign or retrieve.
- `-Scope` — Resource or hierarchy level where the role, policy or alert applies.

---

#### ACI: Storage

**Azure CLI**

**Azure CLI — Deploy an ACI container group with an Azure Files volume**

```shell
az container create ... --azure-file-volume-account-name st1 --azure-file-volume-account-key <key> --azure-file-volume-share-name share1 --azure-file-volume-mount-path /data
```

**Parameters and arguments:**

- `--azure-file-volume-account-name` — Name of the storage account.
- `--azure-file-volume-account-key` — Access key for the storage account.
- `--azure-file-volume-share-name` — Name of the Azure file share.
- `--azure-file-volume-mount-path` — Path inside the container where the Azure file share is mounted.

---

**PowerShell**

**PowerShell — Build a storage volume configuration for a container group**

```pwsh
New-AzContainerGroupVolumeObject -Name v1 -AzureFileShareName share1 -AzureFileStorageAccountName st1 -AzureFileStorageAccountKey <key>
```

**Parameters and arguments:**

- `-Name` — Name of the storage volume.
- `-AzureFileShareName` — Name of the Azure file share.
- `-AzureFileStorageAccountName` — Name of the storage account.
- `-AzureFileStorageAccountKey` — Access key for the storage account.

---

#### Azure Container Apps

**Azure CLI**

**Azure CLI — Deploy a container app using a simplified workflow**

```shell
az containerapp up
```

**Parameters:** None shown in the source.

---

**Azure CLI — Show logs from a container app**

```shell
az containerapp logs show
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create an environment for Azure Container Apps**

```shell
az containerapp env create -n env1 -g RG1 -l westeurope [--infrastructure-subnet-resource-id <subnet>] [--internal-only true]
```

**Parameters and arguments:**

- `-n` — Name of the Container Apps environment.
- `-g` — Name of the Azure resource group.
- `-l` — Azure region of the resource or operation.
- `--infrastructure-subnet-resource-id` — Resource ID of the subnet used by the Container Apps environment.
- `--internal-only` — Make the Container Apps environment accessible only through its internal network.

---

**Azure CLI — Create an Azure Container App and configure its image, ingress or scaling**

```shell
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

---

**Azure CLI — Update a container app to use image version v2**

```shell
az containerapp update -n app1 -g RG1 --image acr1.azurecr.io/app:v2
```

**Parameters and arguments:**

- `-n` — Name of the container app.
- `-g` — Name of the Azure resource group.
- `--image` — Operating system image or container image to use.

---

**Azure CLI — List the revisions of a container app**

```shell
az containerapp revision list -n app1 -g RG1 -o table
```

**Parameters and arguments:**

- `-n` — Name of the container app.
- `-g` — Name of the Azure resource group.
- `-o` — Output format, such as table, JSON or TSV.

---

**Azure CLI — Control how ingress traffic is shared between container app revisions**

```shell
az containerapp ingress traffic set -n app1 -g RG1 --revision-weight app1--v1=80 app1--v2=20
```

**Parameters and arguments:**

- `-n` — Name of the container app.
- `-g` — Name of the Azure resource group.
- `--revision-weight` — Percentage of incoming traffic sent to each container app revision.

---

**Azure CLI — Create a Container Apps job that runs tasks to completion**

```shell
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

---

**Azure CLI — Create an environment for Azure Container Apps**

```shell
az containerapp env create
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create an Azure Container App and configure its image, ingress or scaling**

```shell
az containerapp create --min-replicas 0 --max-replicas 10 --ingress external --target-port 80
```

**Parameters and arguments:**

- `--min-replicas` — Minimum number of container app replicas.
- `--max-replicas` — Maximum number of container app replicas.
- `--ingress` — Control whether the app accepts internal or external incoming traffic.
- `--target-port` — Port inside the container to which ingress traffic is forwarded.

---

**PowerShell**

**PowerShell — Create an Azure Container App**

```pwsh
New-AzContainerApp
```

**Parameters:** None shown in the source.

---

### 3.5. App Service

#### Plans and Applications

**Azure CLI**

**Azure CLI — Create an App Service plan that provides compute resources for web apps**

```shell
az appservice plan create -n plan1 -g RG1 --sku S1 --is-linux
```

**Parameters and arguments:**

- `-n` — Name of the App Service plan.
- `-g` — Name of the Azure resource group.
- `--sku` — Pricing tier and size of the App Service plan.
- `--is-linux` — Create an App Service plan for Linux.

---

**Azure CLI — Create a web app in an App Service plan**

```shell
az webapp create -n app1 -g RG1 --plan plan1 --runtime "DOTNETCORE:8.0"
```

**Parameters and arguments:**

- `-n` — Name of the web app.
- `-g` — Name of the Azure resource group.
- `--plan` — App Service plan that hosts the web app.
- `--runtime` — Programming language runtime and version used by the web app.

---

**Azure CLI — List supported App Service application runtimes**

```shell
az webapp list-runtimes
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — Create an App Service plan**

```pwsh
New-AzAppServicePlan -Name plan1 -ResourceGroupName RG1 -Location westeurope -Tier Standard -NumberofWorkers 2 -WorkerSize Small
```

**Parameters and arguments:**

- `-Name` — Name of the App Service plan.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-Tier` — App Service plan pricing tier.
- `-NumberofWorkers` — Number of App Service worker instances.
- `-WorkerSize` — Size of the App Service worker instance.

---

**PowerShell — Create an App Service web app**

```pwsh
New-AzWebApp -Name app1 -ResourceGroupName RG1 -AppServicePlan plan1
```

**Parameters and arguments:**

- `-Name` — Name of the web app.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-AppServicePlan` — App Service plan that hosts the web app.

---

**PowerShell — Add an access restriction rule to a web app**

```pwsh
Add-AzWebAppAccessRestrictionRule -ResourceGroupName RG1 -WebAppName app1 -Name office -Priority 100 -Action Allow -IpAddress 203.0.113.0/24
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-WebAppName` — Name of the App Service web app.
- `-Name` — Name of the access restriction rule.
- `-Priority` — Order in which the rule is evaluated; lower numbers have higher priority.
- `-Action` — Action to perform, such as allowing traffic, calling an operation or sending a notification.
- `-IpAddress` — IP address or IP range used by the rule or record.

---

**PowerShell — Create an App Service plan**

```pwsh
New-AzAppServicePlan -Tier Standard -NumberofWorkers 2 -WorkerSize Small ...
```

**Parameters and arguments:**

- `-Tier` — App Service plan pricing tier.
- `-NumberofWorkers` — Number of App Service worker instances.
- `-WorkerSize` — Size of the App Service worker instance.

---

**PowerShell — Create an App Service web app**

```pwsh
New-AzWebApp
```

**Parameters:** None shown in the source.

---

#### Scale

**Azure CLI**

**Azure CLI — Change the App Service plan to P1V3 and configure three workers**

```shell
az appservice plan update -n plan1 -g RG1 --sku P1V3 --number-of-workers 3
```

**Parameters and arguments:**

- `-n` — Name of the App Service plan.
- `-g` — Name of the Azure resource group.
- `--sku` — Pricing tier and size of the App Service plan.
- `--number-of-workers` — Number of App Service worker instances.

---

**Azure CLI — Create autoscale settings for a supported Azure resource**

```shell
az monitor autoscale create --resource plan1 --resource-type Microsoft.Web/serverfarms --min-count 2 --max-count 10 --count 2
```

**Parameters and arguments:**

- `--resource` — Resource that Azure Monitor will scale.
- `--resource-type` — Azure resource type used to identify the target.
- `--min-count` — Minimum number of instances allowed by autoscale.
- `--max-count` — Maximum number of instances allowed by autoscale.
- `--count` — Initial or default number of instances.

---

**Azure CLI — Add a rule that changes instance capacity based on a metric**

```shell
az monitor autoscale rule create --condition "CpuPercentage > 70 avg 10m" --scale out 1
```

**Parameters and arguments:**

- `--condition` — Metric, operator, threshold, aggregation and time window for scaling.
- `--scale` — Scale out by the specified number of instances.

---

**PowerShell**

**PowerShell — Configure a PremiumV3 App Service plan with three workers**

```pwsh
Set-AzAppServicePlan -Name plan1 -ResourceGroupName RG1 -Tier PremiumV3 -WorkerSize Medium -NumberofWorkers 3
```

**Parameters and arguments:**

- `-Name` — Name of the App Service plan.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Tier` — App Service plan pricing tier.
- `-WorkerSize` — Size of the App Service worker instance.
- `-NumberofWorkers` — Number of App Service worker instances.

---

#### Application Settings

**Azure CLI**

**Azure CLI — Create or update application configuration settings**

```shell
az webapp config appsettings set -n app1 -g RG1 --settings KEY=valor --slot-settings STICKY=1
```

**Parameters and arguments:**

- `-n` — Name of the web app.
- `-g` — Name of the Azure resource group.
- `--settings` — Application setting names and values.
- `--slot-settings` — Application settings that stay with the deployment slot.

---

**Azure CLI — Create or update an application connection string**

```shell
az webapp config connection-string set --connection-string-type SQLAzure --settings Db="..."
```

**Parameters and arguments:**

- `--connection-string-type` — Type of connection string stored in the application.
- `--settings` — Connection string names and values.

---

**Azure CLI — Enable Always On, set minimum TLS to 1.2 and disable FTPS**

```shell
az webapp config set --always-on true --min-tls-version 1.2 --ftps-state Disabled
```

**Parameters and arguments:**

- `--always-on` — Keep the web application loaded when it is idle.
- `--min-tls-version` — Lowest TLS version accepted by the service.
- `--ftps-state` — Allowed FTP or FTPS access mode for the web app.

---

**Azure CLI — Require HTTPS for the web app**

```shell
az webapp update --https-only true
```

**Parameters:** `--https-only` — Require HTTPS instead of plain HTTP.

---

**Azure CLI — Create or update application configuration settings**

```shell
az webapp config appsettings set --settings K=v --slot-settings K
```

**Parameters and arguments:**

- `--settings` — Application setting names and values.
- `--slot-settings` — Application settings that stay with the deployment slot.

---

**PowerShell**

**PowerShell — Set application settings, require HTTPS and enable Always On**

```pwsh
Set-AzWebApp -Name app1 -ResourceGroupName RG1 -AppSettings @{KEY="valor"} -HttpsOnly $true -AlwaysOn $true
```

**Parameters and arguments:**

- `-Name` — Name of the web app.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-AppSettings` — Application settings as key-value pairs.
- `-HttpsOnly` — Require HTTPS instead of plain HTTP.
- `-AlwaysOn` — Keep the web application loaded when it is idle.

---

**PowerShell — Select settings that stay with the deployment slot**

```pwsh
Set-AzWebAppSlotConfigName -AppSettingNames STICKY
```

**Parameters:** `-AppSettingNames` — Names of application settings that remain with a deployment slot.

---

**PowerShell — Set an App Service application setting**

```pwsh
Set-AzWebApp -AppSettings @{K="v"}
```

**Parameters:** `-AppSettings` — Application settings as key-value pairs.

---

**PowerShell — Select settings that stay with the deployment slot**

```pwsh
Set-AzWebAppSlotConfigName -AppSettingNames K
```

**Parameters:** `-AppSettingNames` — Names of application settings that remain with a deployment slot.

---

#### Deploy and View Logs

**Azure CLI**

**Azure CLI — Deploy app.zip to an App Service web app**

```shell
az webapp deploy --src-path app.zip
```

**Parameters:** `--src-path` — Path to the application package to deploy.

---

**Azure CLI — Create or deploy a web app with a simplified workflow**

```shell
az webapp up
```

**Parameters:** None shown in the source.

---

**Azure CLI — Deploy app.zip to app1 using ZIP deployment**

```shell
az webapp deploy -n app1 -g RG1 --src-path app.zip --type zip
```

**Parameters and arguments:**

- `-n` — Name of the web app.
- `-g` — Name of the Azure resource group.
- `--src-path` — Path to the application package to deploy.
- `--type` — Deployment package type, here a ZIP archive.

---

**Azure CLI — Configure deployment from a source code repository**

```shell
az webapp deployment source config --repo-url ... --branch main
```

**Parameters and arguments:**

- `--repo-url` — URL of the Git repository used for deployment.
- `--branch` — Git branch used for deployment.

---

**Azure CLI — Configure application logging**

```shell
az webapp log config --application-logging filesystem --level information
```

**Parameters and arguments:**

- `--application-logging` — Destination or mode for application logs.
- `--level` — Minimum application log level to collect.

---

**Azure CLI — Stream current web app logs**

```shell
az webapp log tail
```

**Parameters:** None shown in the source.

---

**Azure CLI — Restart a web app**

```shell
az webapp restart
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — Deploy app.zip to app1**

```pwsh
Publish-AzWebApp -ResourceGroupName RG1 -Name app1 -ArchivePath app.zip
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the web app.
- `-ArchivePath` — Path to the application archive to deploy.

---

**PowerShell — Restart an App Service web app**

```pwsh
Restart-AzWebApp
```

**Parameters:** None shown in the source.

---

**PowerShell — Deploy app.zip to an App Service web app**

```pwsh
Publish-AzWebApp -ArchivePath app.zip
```

**Parameters:** `-ArchivePath` — Path to the application archive to deploy.

---

#### Slots and Traffic Routing

**Azure CLI**

**Azure CLI — Create a deployment slot for testing or staging**

```shell
az webapp deployment slot create -n app1 -g RG1 --slot staging --configuration-source app1
```

**Parameters and arguments:**

- `-n` — Name of the web app.
- `-g` — Name of the Azure resource group.
- `--slot` — Name of the deployment slot.
- `--configuration-source` — App or slot whose settings are copied to the new slot.

---

**Azure CLI — Swap staging and production slots, with an optional preview action**

```shell
az webapp deployment slot swap -n app1 -g RG1 --slot staging --target-slot production [--action preview]
```

**Parameters and arguments:**

- `-n` — Name of the web app.
- `-g` — Name of the Azure resource group.
- `--slot` — Name of the deployment slot.
- `--target-slot` — Slot that receives the deployment during the swap.
- `--action` — Swap operation to perform, such as preview.

---

**Azure CLI — Send selected percentages of web traffic to deployment slots**

```shell
az webapp traffic-routing set --distribution staging=10
```

**Parameters:** `--distribution` — Percentage of web traffic sent to each deployment slot.

---

**Azure CLI — Create a deployment slot for testing or staging**

```shell
az webapp deployment slot create --slot staging
```

**Parameters:** `--slot` — Name of the deployment slot.

---

**Azure CLI — Swap staging and production deployment slots**

```shell
az webapp deployment slot swap --slot staging --target-slot production
```

**Parameters and arguments:**

- `--slot` — Name of the deployment slot.
- `--target-slot` — Slot that receives the deployment during the swap.

---

**Azure CLI — Swap the application and applicable settings between deployment slots**

```shell
az webapp deployment slot swap
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — Create a web app deployment slot**

```pwsh
New-AzWebAppSlot -Name app1 -ResourceGroupName RG1 -Slot staging
```

**Parameters and arguments:**

- `-Name` — Name of the parent web app.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Slot` — Name of the deployment slot.

---

**PowerShell — Swap staging and production deployment slots**

```pwsh
Switch-AzWebAppSlot -SourceSlotName staging -DestinationSlotName production -Name app1 -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-SourceSlotName` — Source deployment slot for the swap.
- `-DestinationSlotName` — Slot that receives the deployment during the swap.
- `-Name` — Name of the web app that owns the slots.
- `-ResourceGroupName` — Name of the Azure resource group.

---

**PowerShell — Configure traffic routing between deployment slots**

```pwsh
Add-AzWebAppTrafficRouting
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a web app deployment slot**

```pwsh
New-AzWebAppSlot
```

**Parameters:** None shown in the source.

---

**PowerShell — Swap staging and production deployment slots**

```pwsh
Switch-AzWebAppSlot -SourceSlotName staging -DestinationSlotName production
```

**Parameters and arguments:**

- `-SourceSlotName` — Source deployment slot for the swap.
- `-DestinationSlotName` — Slot that receives the deployment during the swap.

---

**PowerShell — Swap the application and applicable settings between deployment slots**

```pwsh
Switch-AzWebAppSlot
```

**Parameters:** None shown in the source.

---

#### Domains and TLS

**Azure CLI**

**Azure CLI — Add a custom hostname to a web app**

```shell
az webapp config hostname add --webapp-name app1 -g RG1 --hostname www.contoso.com
```

**Parameters and arguments:**

- `--webapp-name` — Name of the App Service web app.
- `-g` — Name of the Azure resource group.
- `--hostname` — Custom hostname(s) assigned to the web app.

---

**Azure CLI — Upload a TLS certificate to App Service**

```shell
az webapp config ssl upload --certificate-file c.pfx --certificate-password ...
```

**Parameters and arguments:**

- `--certificate-file` — Path to the TLS certificate file.
- `--certificate-password` — Password that protects the certificate file.

---

**Azure CLI — Bind a TLS certificate using SNI**

```shell
az webapp config ssl bind --certificate-thumbprint <t> --ssl-type SNI
```

**Parameters and arguments:**

- `--certificate-thumbprint` — Fingerprint used to select the TLS certificate.
- `--ssl-type` — TLS binding type, such as SNI or IP-based TLS.

---

**Azure CLI — Create an App Service managed certificate for a custom hostname**

```shell
az webapp config ssl create
```

**Parameters:** None shown in the source.

---

**Azure CLI — Import a TLS certificate from Azure Key Vault into App Service**

```shell
az webapp config ssl import --key-vault kv1 --key-vault-certificate-name cert1
```

**Parameters and arguments:**

- `--key-vault` — Key vault containing the certificate.
- `--key-vault-certificate-name` — Name of the certificate in Key Vault.

---

**Azure CLI — Add a custom hostname to a web app**

```shell
az webapp config hostname add --hostname www.contoso.com
```

**Parameters:** `--hostname` — Custom hostname(s) assigned to the web app.

---

**PowerShell**

**PowerShell — Configure the web app hostnames**

```pwsh
Set-AzWebApp -HostNames @("www.contoso.com","app1.azurewebsites.net")
```

**Parameters:** `-HostNames` — Custom hostname(s) assigned to the web app.

---

**PowerShell — Bind a TLS certificate to www.contoso.com using SNI**

```pwsh
New-AzWebAppSSLBinding -Name www.contoso.com -ResourceGroupName RG1 -Thumbprint <t> -SslState SniEnabled -WebAppName app1
```

**Parameters and arguments:**

- `-Name` — Custom hostname to bind to the TLS certificate.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Thumbprint` — Fingerprint used to select the TLS certificate.
- `-SslState` — TLS binding type, such as SNI or IP-based TLS.
- `-WebAppName` — Name of the App Service web app.

---

**PowerShell — Bind a TLS certificate to a web app hostname**

```pwsh
New-AzWebAppSSLBinding
```

**Parameters:** None shown in the source.

---

#### Backup and Restore

**Azure CLI**

**Azure CLI — Create a web app backup in a storage container**

```shell
az webapp config backup create -n app1 -g RG1 --container-url "<sas>" --backup-name b1
```

**Parameters and arguments:**

- `-n` — Name of the web app.
- `-g` — Name of the Azure resource group.
- `--container-url` — URL of the storage container used to store backups.
- `--backup-name` — Name of the web app backup.

---

**Azure CLI — Set daily web app backups and 30-day retention**

```shell
az webapp config backup update --frequency 1d --retain-one true --retention 30
```

**Parameters and arguments:**

- `--frequency` — How often to run scheduled backups.
- `--retain-one` — Keep at least one backup even after its normal retention period.
- `--retention` — Number of days to retain backups or logs.

---

**Azure CLI — Restore a web app from a backup**

```shell
az webapp config backup restore
```

**Parameters:** None shown in the source.

---

**Azure CLI — Command examples for listing or restoring web app snapshots**

```shell
az webapp config snapshot list / restore
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — Create a backup of an App Service web app**

```pwsh
New-AzWebAppBackup -Name app1 -ResourceGroupName RG1 -StorageAccountUrl "<sas>"
```

**Parameters and arguments:**

- `-Name` — Name of the web app to back up.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-StorageAccountUrl` — Storage URL used for the backup.

---

**PowerShell — Set daily App Service backups and 30-day retention**

```pwsh
Edit-AzWebAppBackupConfiguration -FrequencyInterval 1 -FrequencyUnit Day -RetentionPeriodInDays 30
```

**Parameters and arguments:**

- `-FrequencyInterval` — Number of time units between scheduled backups.
- `-FrequencyUnit` — Time unit used by the backup schedule.
- `-RetentionPeriodInDays` — Number of days to retain backups or logs.

---

**PowerShell — Restore an App Service web app backup**

```pwsh
Restore-AzWebAppBackup
```

**Parameters:** None shown in the source.

---

#### Networking and Access

**Azure CLI**

**Azure CLI — Enable outbound VNet integration for the web app**

```shell
az webapp vnet-integration add -n app1 -g RG1 --vnet vnet1 --subnet sub-apps
```

**Parameters and arguments:**

- `-n` — Name of the web app.
- `-g` — Name of the Azure resource group.
- `--vnet` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.

---

**Azure CLI — Add a network access restriction to a web app**

```shell
az webapp config access-restriction add -n app1 -g RG1 --rule-name office --action Allow --ip-address 203.0.113.0/24 --priority 100
```

**Parameters and arguments:**

- `-n` — Name of the web app.
- `-g` — Name of the Azure resource group.
- `--rule-name` — Name of the access restriction or other rule.
- `--action` — Allow or deny incoming requests that match the restriction.
- `--ip-address` — IP address or IP range used by the rule or record.
- `--priority` — Order in which the rule is evaluated; lower numbers have higher priority.

---

**Azure CLI — Create a private endpoint to access a service through a private IP address**

```shell
az network private-endpoint create ... --group-id sites
```

**Parameters:** `--group-id` — Private Link subresource to connect to, such as blob or sites.

---

**Azure CLI — Add a Hybrid Connection so the app can reach a remote TCP service**

```shell
az webapp hybrid-connection add
```

**Parameters:** None shown in the source.

---

## 4. Virtual Networks

### 4.1. VNet, IP, NIC, Peering and Routes

#### VNets and Subnets

**Azure CLI**

**Azure CLI — Create an Azure virtual network**

```shell
az network vnet create -g RG1 -n vnet1 --address-prefixes 10.0.0.0/16 --subnet-name sub1 --subnet-prefixes 10.0.1.0/24
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual network.
- `--address-prefixes` — IP address range(s) in CIDR notation.
- `--subnet-name` — Subnet name, ID or object where the resource is placed.
- `--subnet-prefixes` — IP address ranges assigned to the new subnet.

---

**Azure CLI — Create a subnet inside a virtual network**

```shell
az network vnet subnet create -g RG1 --vnet-name vnet1 -n sub2 --address-prefixes 10.0.2.0/24
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `-n` — Name of the subnet.
- `--address-prefixes` — IP address range(s) in CIDR notation.

---

**Azure CLI — Azure CLI shorthand for creating or updating a subnet**

```shell
az network vnet subnet create / update
```

**Parameters:** None shown in the source.

---

**Azure CLI — Configure a custom DNS server for a virtual network**

```shell
az network vnet update --dns-servers 10.0.0.4
```

**Parameters:** `--dns-servers` — IP addresses of the DNS servers used by the virtual network.

---

**PowerShell**

**PowerShell — Build a subnet configuration and create a virtual network containing it**

```pwsh
$sub = New-AzVirtualNetworkSubnetConfig -Name sub1 -AddressPrefix 10.0.1.0/24; New-AzVirtualNetwork -Name vnet1 -ResourceGroupName RG1 -Location westeurope -AddressPrefix 10.0.0.0/16 -Subnet $sub
```

**Parameters and arguments:**

- `-Name` — Names of the subnet and virtual network in their respective cmdlets.
- `-AddressPrefix` — IP address range(s) in CIDR notation.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-Subnet` — Subnet name, ID or object where the resource is placed.

---

**PowerShell — Add a subnet to a VNet configuration and save the VNet changes**

```pwsh
Add-AzVirtualNetworkSubnetConfig ... ; Set-AzVirtualNetwork
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a public IP address resource**

```pwsh
New-AzPublicIpAddress -Name pip1 -ResourceGroupName RG1 -Location westeurope -Sku Standard -AllocationMethod Static -Zone 1,2,3
```

**Parameters and arguments:**

- `-Name` — Name of the public IP address resource.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `-AllocationMethod` — Choose whether an IP address is static or dynamic.
- `-Zone` — Availability zone number(s) for the resource.

---

**PowerShell — Create a VNet and define a subnet as part of its configuration**

```pwsh
New-AzVirtualNetwork -AddressPrefix 10.0.0.0/16 -Subnet (New-AzVirtualNetworkSubnetConfig -Name sub1 -AddressPrefix 10.0.1.0/24)
```

**Parameters and arguments:**

- `-AddressPrefix` — IP address range(s) in CIDR notation.
- `-Subnet` — Subnet name, ID or object where the resource is placed.
- `-Name` — Name of the subnet.

---

**PowerShell — Add a subnet to a VNet configuration**

```pwsh
Add-AzVirtualNetworkSubnetConfig
```

**Parameters:** None shown in the source.

---

**PowerShell — Change settings of a subnet in a VNet configuration**

```pwsh
Set-AzVirtualNetworkSubnetConfig
```

**Parameters:** None shown in the source.

---

**PowerShell — Save changes to a VNet configuration**

```pwsh
Set-AzVirtualNetwork
```

**Parameters:** None shown in the source.

---

**PowerShell — Set the DNS server address in the VNet configuration object**

```pwsh
$vnet.DhcpOptions.DnsServers = @("10.0.0.4")
```

**Parameters:** `$vnet.DhcpOptions.DnsServers` — DNS server list in the VNet configuration object.

---

**PowerShell — Create a public IP address resource**

```pwsh
New-AzPublicIpAddress -Sku Standard -AllocationMethod Static -Zone 1,2,3
```

**Parameters and arguments:**

- `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `-AllocationMethod` — Choose whether an IP address is static or dynamic.
- `-Zone` — Availability zone number(s) for the resource.

---

**Original Command Fragments**

**Parameter or command fragment — Select the NSG to associate with a subnet**

```text
--network-security-group
```

**Parameters:** `--network-security-group` — Network security group to apply or manage.

---

**Parameter or command fragment — Select the route table to associate with a subnet**

```text
--route-table
```

**Parameters:** `--route-table` — Route table to create, update or associate with a subnet.

---

**Parameter or command fragment — Select the service endpoints to enable on a subnet**

```text
--service-endpoints
```

**Parameters:** `--service-endpoints` — Azure service endpoint(s) enabled on the subnet.

---

**Parameter or command fragment — Select the Azure service to delegate a subnet to**

```text
--delegations
```

**Parameters:** `--delegations` — Azure service that is allowed to manage resources inside the subnet.

---

**Parameter or command fragment — Select a NAT gateway for a subnet**

```text
--nat-gateway
```

**Parameters:** `--nat-gateway` — NAT gateway to associate with the subnet.

---

**Parameter or command fragment — Disable default outbound access for a subnet**

```text
--default-outbound false
```

**Parameters:** `--default-outbound` — Disable default outbound access; an explicit outbound method is needed for internet access.

---

#### Routes

**Azure CLI**

**Azure CLI — Associate an NSG and route table with a subnet and delegate it to App Service**

```shell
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

---

**Azure CLI — Create an Azure route table**

```shell
az network route-table create -g RG1 -n rt1 --disable-bgp-route-propagation true
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the route table.
- `--disable-bgp-route-propagation` — Prevent routes learned through BGP from being added to the route table.

---

**Azure CLI — Create a user-defined route in a route table**

```shell
az network route-table route create -g RG1 --route-table-name rt1 -n toNVA --address-prefix 0.0.0.0/0 --next-hop-type VirtualAppliance --next-hop-ip-address 10.0.100.4
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--route-table-name` — Route table to create, update or associate with a subnet.
- `-n` — Name of the route.
- `--address-prefix` — IP address range(s) in CIDR notation.
- `--next-hop-type` — Type of destination to which the route forwards traffic.
- `--next-hop-ip-address` — IP address of the next hop, such as a virtual appliance.

---

**Azure CLI — Associate a route table with a subnet**

```shell
az network vnet subnet update ... --route-table rt1
```

**Parameters:** `--route-table` — Route table to create, update or associate with a subnet.

---

**Azure CLI — Create an Azure route table**

```shell
az network route-table create -n rt1 --disable-bgp-route-propagation true
```

**Parameters and arguments:**

- `-n` — Name of the route table.
- `--disable-bgp-route-propagation` — Prevent routes learned through BGP from being added to the route table.

---

**Azure CLI — Create a user-defined route in a route table**

```shell
az network route-table route create --route-table-name rt1 -n toNVA --address-prefix 0.0.0.0/0 --next-hop-type VirtualAppliance --next-hop-ip-address 10.0.100.4
```

**Parameters and arguments:**

- `--route-table-name` — Route table to create, update or associate with a subnet.
- `-n` — Name of the route.
- `--address-prefix` — IP address range(s) in CIDR notation.
- `--next-hop-type` — Type of destination to which the route forwards traffic.
- `--next-hop-ip-address` — IP address of the next hop, such as a virtual appliance.

---

**PowerShell**

**PowerShell — Update subnet settings such as the NSG, route table and delegation, then save them**

```pwsh
Set-AzVirtualNetworkSubnetConfig -VirtualNetwork $vnet -Name sub1 -AddressPrefix ... -NetworkSecurityGroup $nsg -RouteTable $rt -Delegation $d; Set-AzVirtualNetwork
```

**Parameters and arguments:**

- `-VirtualNetwork` — Virtual network name, ID or object used by the operation.
- `-Name` — Name of the subnet to update.
- `-AddressPrefix` — IP address range(s) in CIDR notation.
- `-NetworkSecurityGroup` — Network security group to apply or manage.
- `-RouteTable` — Route table to create, update or associate with a subnet.
- `-Delegation` — Azure service that is allowed to manage resources inside the subnet.

---

**PowerShell — Create an Azure route table**

```pwsh
New-AzRouteTable -Name rt1 -ResourceGroupName RG1 -Location westeurope -DisableBgpRoutePropagation
```

**Parameters and arguments:**

- `-Name` — Name of the route table.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-DisableBgpRoutePropagation` — Prevent routes learned through BGP from being added to the route table.

---

**PowerShell — Add a default route through a virtual appliance and save the route table**

```pwsh
Add-AzRouteConfig -RouteTable $rt -Name toNVA -AddressPrefix 0.0.0.0/0 -NextHopType VirtualAppliance -NextHopIpAddress 10.0.100.4; Set-AzRouteTable
```

**Parameters and arguments:**

- `-RouteTable` — Route table to create, update or associate with a subnet.
- `-Name` — Name of the user-defined route.
- `-AddressPrefix` — IP address range(s) in CIDR notation.
- `-NextHopType` — Type of destination to which the route forwards traffic.
- `-NextHopIpAddress` — IP address of the next hop, such as a virtual appliance.

---

**PowerShell — Create an Azure route table**

```pwsh
New-AzRouteTable -DisableBgpRoutePropagation
```

**Parameters:** `-DisableBgpRoutePropagation` — Prevent routes learned through BGP from being added to the route table.

---

**PowerShell — Illustrate adding a default route through a virtual appliance and saving the table**

```pwsh
Add-AzRouteConfig -Name toNVA -AddressPrefix 0.0.0.0/0 -NextHopType VirtualAppliance -NextHopIpAddress 10.0.100.4; Set-AzRouteTable
```

**Parameters and arguments:**

- `-Name` — Name of the user-defined route.
- `-AddressPrefix` — IP address range(s) in CIDR notation.
- `-NextHopType` — Type of destination to which the route forwards traffic.
- `-NextHopIpAddress` — IP address of the next hop, such as a virtual appliance.

---

#### Public IPs and NICs

**Azure CLI**

**Azure CLI — Create a public IP address resource**

```shell
az network public-ip create -g RG1 -n pip1 --sku Standard --allocation-method Static --zone 1 2 3 --dns-name app1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the public IP address resource.
- `--sku` — Public IP address SKU, such as Standard.
- `--allocation-method` — Choose whether an IP address is static or dynamic.
- `--zone` — Availability zone number(s) for the resource.
- `--dns-name` — DNS label used to form the public DNS name.

---

**Azure CLI — Create a network interface for a virtual machine**

```shell
az network nic create -g RG1 -n nic1 --vnet-name vnet1 --subnet sub1 --public-ip-address pip1 --ip-forwarding true
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the network interface.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.
- `--public-ip-address` — Public IP address resource(s) to associate with the service or NIC.
- `--ip-forwarding` — Allow the network interface to forward traffic for other addresses.

---

**Azure CLI — Set the NIC private IP address to 10.0.1.10**

```shell
az network nic ip-config update -g RG1 --nic-name nic1 -n ipconfig1 --private-ip-address 10.0.1.10
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--nic-name` — Name of the network interface.
- `-n` — Name of the NIC IP configuration.
- `--private-ip-address` — Private IP address assigned to the IP configuration.

---

**Azure CLI — Show the private IP address from the first NIC IP configuration**

```shell
az network nic show -g RG1 -n nic1 --query "ipConfigurations[0].privateIPAddress" -o tsv
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the network interface.
- `--query` — JMESPath expression used to filter or format the returned JSON.
- `-o` — Output format, such as table, JSON or TSV.
- `ipConfigurations[0].privateIPAddress` — Select the private IP from the first NIC IP configuration.

---

**Azure CLI — Create a public IP address resource**

```shell
az network public-ip create -n pip1 --sku Standard --allocation-method Static --zone 1 2 3 --dns-name app1
```

**Parameters and arguments:**

- `-n` — Name of the public IP address resource.
- `--sku` — Public IP address SKU, such as Standard.
- `--allocation-method` — Choose whether an IP address is static or dynamic.
- `--zone` — Availability zone number(s) for the resource.
- `--dns-name` — DNS label used to form the public DNS name.

---

**Azure CLI — Create a network interface for a virtual machine**

```shell
az network nic create --vnet-name vnet1 --subnet sub1 --public-ip-address pip1 --ip-forwarding true
```

**Parameters and arguments:**

- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.
- `--public-ip-address` — Public IP address resource(s) to associate with the service or NIC.
- `--ip-forwarding` — Allow the network interface to forward traffic for other addresses.

---

**Azure CLI — Set the NIC private IP address to 10.0.1.10**

```shell
az network nic ip-config update --private-ip-address 10.0.1.10
```

**Parameters:** `--private-ip-address` — Private IP address assigned to the IP configuration.

---

**PowerShell**

**PowerShell — Create a network interface**

```pwsh
New-AzNetworkInterface -Name nic1 ... -SubnetId <id> -PublicIpAddressId <id> -EnableIPForwarding
```

**Parameters and arguments:**

- `-Name` — Name of the network interface.
- `-SubnetId` — Subnet name, ID or object where the resource is placed.
- `-PublicIpAddressId` — Public IP address resource(s) to associate with the service or NIC.
- `-EnableIPForwarding` — Allow the network interface to forward traffic for other addresses.

---

**PowerShell — Set static private IP allocation on the NIC and save the changes**

```pwsh
$nic.IpConfigurations[0].PrivateIpAllocationMethod = "Static"; Set-AzNetworkInterface
```

**Parameters:** `PrivateIpAllocationMethod` — NIC IP allocation setting changed to Static.

---

**PowerShell — Create a network interface**

```pwsh
New-AzNetworkInterface -EnableIPForwarding
```

**Parameters:** `-EnableIPForwarding` — Allow the network interface to forward traffic for other addresses.

---

**PowerShell — Change the NIC private IP configuration and save it**

```pwsh
Set-AzNetworkInterfaceIpConfig -PrivateIpAddress 10.0.1.10; Set-AzNetworkInterface
```

**Parameters:** `-PrivateIpAddress` — Private IP address assigned to the IP configuration.

---

**PowerShell — Read the private IP address from the first NIC IP configuration**

```pwsh
(Get-AzNetworkInterface ...).IpConfigurations[0].PrivateIpAddress
```

**Parameters:** `.IpConfigurations[0].PrivateIpAddress` — Private IP address of the first NIC IP configuration.

---

#### Peering

**Azure CLI**

**Azure CLI — Create a peering connection between virtual networks**

```shell
az network vnet peering create -g RG1 -n hub-to-spoke --vnet-name hub --remote-vnet spoke --allow-vnet-access --allow-gateway-transit
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the VNet peering.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--remote-vnet` — Remote virtual network to connect through peering.
- `--allow-vnet-access` — Allow communication between the peered VNets.
- `--allow-gateway-transit` — Allow the remote VNet to use this VNet's gateway.

---

**Azure CLI — Create a peering connection between virtual networks**

```shell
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

---

**Azure CLI — List the peerings of a virtual network**

```shell
az network vnet peering list
```

**Parameters:** None shown in the source.

---

**Azure CLI — Synchronize a peering after changes to remote VNet address spaces**

```shell
az network vnet peering sync
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create a peering connection between virtual networks**

```shell
az network vnet peering create -n hub-spoke --vnet-name hub --remote-vnet spoke --allow-vnet-access --allow-gateway-transit
```

**Parameters and arguments:**

- `-n` — Name of the VNet peering.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--remote-vnet` — Remote virtual network to connect through peering.
- `--allow-vnet-access` — Allow communication between the peered VNets.
- `--allow-gateway-transit` — Allow the remote VNet to use this VNet's gateway.

---

**PowerShell**

**PowerShell — Create a peering connection to another virtual network**

```pwsh
Add-AzVirtualNetworkPeering -Name hub-to-spoke -VirtualNetwork $hub -RemoteVirtualNetworkId $spoke.Id -AllowGatewayTransit
```

**Parameters and arguments:**

- `-Name` — Name of the peering connection.
- `-VirtualNetwork` — Virtual network name, ID or object used by the operation.
- `-RemoteVirtualNetworkId` — Remote virtual network to connect through peering.
- `-AllowGatewayTransit` — Allow the remote VNet to use this VNet's gateway.

---

**PowerShell — Create a peering connection to another virtual network**

```pwsh
Add-AzVirtualNetworkPeering -Name spoke-to-hub -VirtualNetwork $spoke -RemoteVirtualNetworkId $hub.Id -UseRemoteGateways -AllowForwardedTraffic
```

**Parameters and arguments:**

- `-Name` — Name of the peering connection.
- `-VirtualNetwork` — Virtual network name, ID or object used by the operation.
- `-RemoteVirtualNetworkId` — Remote virtual network to connect through peering.
- `-UseRemoteGateways` — Allow this VNet to use a gateway in the peered VNet.
- `-AllowForwardedTraffic` — Allow traffic forwarded from another network through the peering.

---

**PowerShell — Get VNet peering information**

```pwsh
Get-AzVirtualNetworkPeering
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a peering connection to another virtual network**

```pwsh
Add-AzVirtualNetworkPeering -Name hub-spoke -VirtualNetwork $hub -RemoteVirtualNetworkId $spoke.Id -AllowGatewayTransit
```

**Parameters and arguments:**

- `-Name` — Name of the peering connection.
- `-VirtualNetwork` — Virtual network name, ID or object used by the operation.
- `-RemoteVirtualNetworkId` — Remote virtual network to connect through peering.
- `-AllowGatewayTransit` — Allow the remote VNet to use this VNet's gateway.

---

**Original Command Fragments**

**Parameter or command fragment — Allow a peering connection to use remote gateways and forwarded traffic**

```text
--use-remote-gateways --allow-forwarded-traffic
```

**Parameters and arguments:**

- `--use-remote-gateways` — Allow this VNet to use a gateway in the peered VNet.
- `--allow-forwarded-traffic` — Allow traffic forwarded from another network through the peering.

---

**Parameter or command fragment — Allow a peering connection to use remote gateways and forwarded traffic**

```text
-UseRemoteGateways -AllowForwardedTraffic
```

**Parameters and arguments:**

- `-UseRemoteGateways` — Allow this VNet to use a gateway in the peered VNet.
- `-AllowForwardedTraffic` — Allow traffic forwarded from another network through the peering.

---

#### Troubleshooting

**Azure CLI**

**Azure CLI — Show the security rules that apply to a network interface**

```shell
az network nic list-effective-nsg
```

**Parameters:** None shown in the source.

---

**Azure CLI — Show effective routes for a network interface**

```shell
az network nic show-effective-route-table
```

**Parameters:** None shown in the source.

---

**Azure CLI — Show effective routes for a network interface**

```shell
az network nic show-effective-route-table -g RG1 -n nic1 -o table
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the network interface.
- `-o` — Output format, such as table, JSON or TSV.

---

**Azure CLI — Show the security rules that apply to a network interface**

```shell
az network nic list-effective-nsg -g RG1 -n nic1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the network interface.

---

**Azure CLI — Check whether the NSG allows inbound TCP traffic to port 3389 on the VM**

```shell
az network watcher test-ip-flow --vm vm1 -g RG1 --direction Inbound --protocol TCP --local 10.0.1.4:3389 --remote 203.0.113.5:60000
```

**Parameters and arguments:**

- `--vm` — Target virtual machine name or object.
- `-g` — Name of the Azure resource group.
- `--direction` — Inbound or outbound direction of the traffic to test.
- `--protocol` — Transport or application protocol used by the rule or test.
- `--local` — Local IP address and port for the IP flow test.
- `--remote` — Remote IP address and port for the IP flow test.

---

**Azure CLI — Identify the next hop used to reach a destination IP address**

```shell
az network watcher show-next-hop --vm vm1 -g RG1 --source-ip 10.0.1.4 --dest-ip 10.1.0.4
```

**Parameters and arguments:**

- `--vm` — Target virtual machine name or object.
- `-g` — Name of the Azure resource group.
- `--source-ip` — Source IP address used for the next-hop test.
- `--dest-ip` — Destination IP address or port for the network test.

---

**PowerShell**

**PowerShell — Show the effective routes applied to a network interface**

```pwsh
Get-AzEffectiveRouteTable -NetworkInterfaceName nic1 -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-NetworkInterfaceName` — Name of the network interface.
- `-ResourceGroupName` — Name of the Azure resource group.

---

**PowerShell — Show effective NSG rules for a network interface**

```pwsh
Get-AzEffectiveNetworkSecurityGroup
```

**Parameters:** None shown in the source.

---

**PowerShell — Check whether the NSG allows inbound TCP traffic to port 3389 on the VM**

```pwsh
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

---

**PowerShell — Determine the next hop for traffic from a VM to a destination**

```pwsh
Get-AzNetworkWatcherNextHop
```

**Parameters:** None shown in the source.

---

**PowerShell — Show the effective routes applied to a network interface**

```pwsh
Get-AzEffectiveRouteTable
```

**Parameters:** None shown in the source.

---

#### NAT Gateway

**Azure CLI**

**Azure CLI — Create a NAT gateway for outbound connectivity from subnets**

```shell
az network nat gateway create -g RG1 -n nat1 --public-ip-addresses pip-nat --idle-timeout 10
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the NAT gateway.
- `--public-ip-addresses` — Public IP address resource(s) to associate with the service or NIC.
- `--idle-timeout` — Time in minutes before an idle connection closes.

---

**Azure CLI — Associate a NAT gateway with a subnet**

```shell
az network vnet subnet update ... --nat-gateway nat1
```

**Parameters:** `--nat-gateway` — NAT gateway to associate with the subnet.

---

**PowerShell**

**PowerShell — Create a NAT gateway for subnet outbound connectivity**

```pwsh
New-AzNatGateway -Name nat1 -ResourceGroupName RG1 -Location westeurope -Sku Standard -PublicIpAddress $pip
```

**Parameters and arguments:**

- `-Name` — Name of the NAT gateway.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.
- `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `-PublicIpAddress` — Public IP address resource(s) to associate with the service or NIC.

---

**Original Command Fragments**

**Parameter or command fragment — Specify the NAT gateway to associate with a subnet**

```text
-NatGateway
```

**Parameters:** `-NatGateway` — NAT gateway to associate with the subnet.

---

### 4.2. NSG, ASG, Bastion and Private Endpoints

#### Bastion

**Azure CLI**

**Azure CLI — Open an RDP session to a VM through Azure Bastion**

```shell
az network bastion rdp
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create a subnet inside a virtual network**

```shell
az network vnet subnet create -g RG1 --vnet-name vnet1 -n AzureBastionSubnet --address-prefixes 10.0.255.0/26
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `-n` — Name of the subnet.
- `--address-prefixes` — IP address range(s) in CIDR notation.

---

**Azure CLI — Create Azure Bastion for private VM access**

```shell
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

---

**Azure CLI — Create Azure Bastion for private VM access**

```shell
az network bastion create -n bas1 --vnet-name vnet1 --public-ip-address pip-bas --sku Standard
```

**Parameters and arguments:**

- `-n` — Name of the Bastion resource.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--public-ip-address` — Public IP address resource(s) to associate with the service or NIC.
- `--sku` — Service SKU, which sets the supported features, capacity or redundancy.

---

**PowerShell**

**PowerShell — Create an Azure Bastion resource**

```pwsh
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

---

**PowerShell — Create an Azure Bastion resource**

```pwsh
New-AzBastion -Sku Standard ...
```

**Parameters:** `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.

---

**Other Tools**

**Windows CMD — Open the Windows Remote Desktop Connection client**

```bat
mstsc
```

**Parameters:** None shown in the source.

---

**Command line — Open the SSH client for secure remote access**

```shell
ssh
```

**Parameters:** None shown in the source.

---

#### NSGs and Rules

**Azure CLI**

**Azure CLI — Create a network security group**

```shell
az network nsg create -g RG1 -n nsg1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the network security group.

---

**Azure CLI — Create a network security rule to allow or deny traffic**

```shell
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

---

**Azure CLI — Change the RDP NSG rule action to Deny**

```shell
az network nsg rule update -g RG1 --nsg-name nsg1 -n AllowRDP --access Deny
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--nsg-name` — Network security group to apply or manage.
- `-n` — Name of the network security rule.
- `--access` — Allow or deny the network traffic.

---

**Azure CLI — List network security rules**

```shell
az network nsg rule list -g RG1 --nsg-name nsg1 --include-default -o table
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--nsg-name` — Network security group to apply or manage.
- `--include-default` — Include built-in default NSG rules in the results.
- `-o` — Output format, such as table, JSON or TSV.

---

**Azure CLI — Create a network security group**

```shell
az network nsg create -n nsg1
```

**Parameters:** `-n` — Name of the network security group.

---

**Azure CLI — Create a network security rule to allow or deny traffic**

```shell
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

---

**Azure CLI — List network security rules**

```shell
az network nsg rule list --include-default
```

**Parameters:** `--include-default` — Include built-in default NSG rules in the results.

---

**Azure CLI — Create a NAT gateway for outbound connectivity from subnets**

```shell
az network nat gateway create -n nat1 --public-ip-addresses pip-nat
```

**Parameters and arguments:**

- `-n` — Name of the NAT gateway.
- `--public-ip-addresses` — Public IP address resource(s) to associate with the service or NIC.

---

**PowerShell**

**PowerShell — Build an inbound RDP allow rule and create an NSG with that rule**

```pwsh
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

---

**PowerShell — Read an NSG, change the existing RDP rule to deny traffic and save the NSG**

```pwsh
$nsg = Get-AzNetworkSecurityGroup -Name nsg1 -ResourceGroupName RG1; Set-AzNetworkSecurityRuleConfig -NetworkSecurityGroup $nsg -Name AllowRDP -Access Deny ...; Set-AzNetworkSecurityGroup -NetworkSecurityGroup $nsg
```

**Parameters and arguments:**

- `-Name` — Names of the existing NSG and security rule.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-NetworkSecurityGroup` — Network security group to apply or manage.
- `-Access` — Allow or deny the network traffic.

---

**PowerShell — Read security rules in an NSG configuration**

```pwsh
Get-AzNetworkSecurityRuleConfig -DefaultRules
```

**Parameters:** `-DefaultRules` — Include the default network security group rules.

---

**PowerShell — Create an NSG with a configuration that allows inbound RDP from the specified source range**

```pwsh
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

---

**PowerShell — Add a rule to the NSG configuration and save the updated NSG**

```pwsh
Add-AzNetworkSecurityRuleConfig; Set-AzNetworkSecurityGroup
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a NAT gateway for subnet outbound connectivity**

```pwsh
New-AzNatGateway
```

**Parameters:** None shown in the source.

---

**Original Command Fragments**

**Parameter or command fragment — Use AzureLoadBalancer as the NSG rule source service tag**

```text
-SourceAddressPrefix AzureLoadBalancer
```

**Parameters:** `-SourceAddressPrefix` — Source IP range or service tag for the NSG rule.

---

**Parameter or command fragment — Set the source and destination application security groups for an NSG rule**

```text
-SourceApplicationSecurityGroupId <asg-web> -DestinationApplicationSecurityGroupId <asg-db>
```

**Parameters and arguments:**

- `-SourceApplicationSecurityGroupId` — Source application security group(s) for the NSG rule.
- `-DestinationApplicationSecurityGroupId` — Destination application security group(s) for the NSG rule.

---

**Parameter or command fragment — Use AzureLoadBalancer as the NSG rule source service tag**

```text
--source-address-prefixes AzureLoadBalancer
```

**Parameters:** `--source-address-prefixes` — Source IP range or service tag for the NSG rule.

---

**Parameter or command fragment — Set the source and destination application security groups for an NSG rule**

```text
--source-asgs asg-web --destination-asgs asg-db
```

**Parameters and arguments:**

- `--source-asgs` — Source application security group(s) for the NSG rule.
- `--destination-asgs` — Destination application security group(s) for the NSG rule.

---

#### Associate an NSG

**Azure CLI**

**Azure CLI — Associate an NSG with a subnet**

```shell
az network vnet subnet update -g RG1 --vnet-name vnet1 -n sub1 --network-security-group nsg1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `-n` — Name of the subnet.
- `--network-security-group` — Network security group to apply or manage.

---

**Azure CLI — Associate an NSG with a network interface**

```shell
az network nic update -g RG1 -n nic1 --network-security-group nsg1
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the network interface.
- `--network-security-group` — Network security group to apply or manage.

---

**PowerShell**

**PowerShell — Associate an NSG with a subnet configuration and save the VNet**

```pwsh
Set-AzVirtualNetworkSubnetConfig ... -NetworkSecurityGroup $nsg; Set-AzVirtualNetwork
```

**Parameters:** `-NetworkSecurityGroup` — Network security group to apply or manage.

---

**PowerShell — Associate an NSG with a NIC and save the NIC configuration**

```pwsh
$nic.NetworkSecurityGroup = $nsg; Set-AzNetworkInterface
```

**Parameters:** `$nic.NetworkSecurityGroup` — NSG reference in the NIC object.

---

**Original Command Fragments**

**Parameter or command fragment — Remove the NSG association by passing an empty value**

```text
--network-security-group ""
```

**Parameters:** `--network-security-group` — An empty value removes the NSG association from this resource.

---

#### ASG

**Azure CLI**

**Azure CLI — Create an application security group for grouping network interfaces in NSG rules**

```shell
az network asg create -g RG1 -n asg-web
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the application security group.

---

**Azure CLI — Associate the NIC IP configuration with an application security group**

```shell
az network nic ip-config update -g RG1 --nic-name nic1 -n ipconfig1 --application-security-groups asg-web
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--nic-name` — Name of the network interface.
- `-n` — Name of the NIC IP configuration.
- `--application-security-groups` — Application security groups to associate with the network interface IP configuration.

---

**Azure CLI — Create an application security group for grouping network interfaces in NSG rules**

```shell
az network asg create
```

**Parameters:** None shown in the source.

---

**Azure CLI — Associate the NIC IP configuration with an application security group**

```shell
az network nic ip-config update --application-security-groups asg-web
```

**Parameters:** `--application-security-groups` — Application security groups to associate with the network interface IP configuration.

---

**PowerShell**

**PowerShell — Create an application security group**

```pwsh
New-AzApplicationSecurityGroup -Name asg-web -ResourceGroupName RG1 -Location westeurope
```

**Parameters and arguments:**

- `-Name` — Name of the application security group.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.

---

**PowerShell — Associate an application security group with the NIC IP configuration and save it**

```pwsh
$nic.IpConfigurations[0].ApplicationSecurityGroups = @($asg); Set-AzNetworkInterface
```

**Parameters:** `ApplicationSecurityGroups` — ASG list assigned to the first NIC IP configuration.

---

**PowerShell — Create an application security group**

```pwsh
New-AzApplicationSecurityGroup
```

**Parameters:** None shown in the source.

---

#### Effective Security Rules

**PowerShell**

**PowerShell — Show effective NSG rules for a network interface**

```pwsh
Get-AzEffectiveNetworkSecurityGroup -NetworkInterfaceName nic1 -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-NetworkInterfaceName` — Name of the network interface.
- `-ResourceGroupName` — Name of the Azure resource group.

---

#### Service Endpoints

**Azure CLI**

**Azure CLI — Enable Microsoft.Storage and Microsoft.Sql service endpoints on a subnet**

```shell
az network vnet subnet update -g RG1 --vnet-name vnet1 -n sub1 --service-endpoints Microsoft.Storage Microsoft.Sql
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `-n` — Name of the subnet.
- `--service-endpoints` — Azure service endpoint(s) enabled on the subnet.

---

**Azure CLI — Add an allowed IP address or virtual network to the storage firewall**

```shell
az storage account network-rule add -n st1 --vnet-name vnet1 --subnet sub1
```

**Parameters and arguments:**

- `-n` — Name of the storage account.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.

---

**PowerShell**

**PowerShell — Enable Storage and SQL service endpoints on a subnet and save the VNet**

```pwsh
Set-AzVirtualNetworkSubnetConfig ... -ServiceEndpoint Microsoft.Storage,Microsoft.Sql; Set-AzVirtualNetwork
```

**Parameters:** `-ServiceEndpoint` — Azure service endpoint(s) enabled on the subnet.

---

**PowerShell — Allow an IP range or subnet in a storage account firewall**

```pwsh
Add-AzStorageAccountNetworkRule -VirtualNetworkResourceId <subnet id>
```

**Parameters:** `-VirtualNetworkResourceId` — Virtual network name, ID or object used by the operation.

---

#### Private Endpoints

**Azure CLI**

**Azure CLI — Create a private endpoint to access a service through a private IP address**

```shell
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

---

**Azure CLI — Create a private Azure DNS zone**

```shell
az network private-dns zone create -g RG1 -n privatelink.blob.core.windows.net
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the private DNS zone.

---

**Azure CLI — Link a virtual network to a private DNS zone**

```shell
az network private-dns link vnet create -g RG1 -z privatelink.blob.core.windows.net -n link1 -v vnet1 -e false
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-z` — Name of the DNS zone.
- `-n` — Name of the private DNS VNet link.
- `-v` — Name or ID of the VNet to link.
- `-e` — Enable or disable automatic DNS record registration for the linked VNet.

---

**Azure CLI — Link a private endpoint to private DNS zones for DNS record management**

```shell
az network private-endpoint dns-zone-group create -g RG1 --endpoint-name pe-st1 -n zg --private-dns-zone privatelink.blob.core.windows.net --zone-name blob
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--endpoint-name` — Name of the private endpoint.
- `-n` — Name of the DNS zone group.
- `--private-dns-zone` — Private DNS zone used by the endpoint or DNS record.
- `--zone-name` — DNS zone containing the record.

---

**Azure CLI — Create a private endpoint to access a service through a private IP address**

```shell
az network private-endpoint create --private-connection-resource-id <id> --group-id blob --connection-name c1 --vnet-name vnet1 --subnet sub1
```

**Parameters and arguments:**

- `--private-connection-resource-id` — Resource ID of the service that the private endpoint connects to.
- `--group-id` — Private Link subresource to connect to, such as blob or sites.
- `--connection-name` — Name of the private endpoint connection request.
- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.

---

**Azure CLI — Create a private Azure DNS zone**

```shell
az network private-dns zone create -n privatelink.blob.core.windows.net
```

**Parameters:** `-n` — Name of the private DNS zone.

---

**Azure CLI — Link a virtual network to a private DNS zone**

```shell
az network private-dns link vnet create -z ... -n link1 -v vnet1 -e false
```

**Parameters and arguments:**

- `-z` — Name of the DNS zone.
- `-n` — Name of the private DNS VNet link.
- `-v` — Name or ID of the VNet to link.
- `-e` — Enable or disable automatic DNS record registration for the linked VNet.

---

**PowerShell**

**PowerShell — Create a private endpoint with a Private Link connection to Blob Storage**

```pwsh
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

---

**PowerShell — Create an Azure private DNS zone**

```pwsh
New-AzPrivateDnsZone -Name privatelink.blob.core.windows.net
```

**Parameters:** `-Name` — Name of the private DNS zone.

---

**PowerShell — Link a virtual network to a private DNS zone**

```pwsh
New-AzPrivateDnsVirtualNetworkLink
```

**Parameters:** None shown in the source.

---

**PowerShell — Associate private DNS zones with a private endpoint**

```pwsh
New-AzPrivateDnsZoneGroup
```

**Parameters:** None shown in the source.

---

**PowerShell — Illustrate creating a private endpoint with a Blob Storage connection**

```pwsh
New-AzPrivateEndpoint -PrivateLinkServiceConnection (New-AzPrivateLinkServiceConnection -PrivateLinkServiceId <id> -GroupId blob ...)
```

**Parameters and arguments:**

- `-PrivateLinkServiceConnection` — Private Link connection configuration for the endpoint.
- `-PrivateLinkServiceId` — Resource ID of the service that the private endpoint connects to.
- `-GroupId` — Private Link subresource to connect to, such as blob or sites.

---

**PowerShell — Create an Azure private DNS zone**

```pwsh
New-AzPrivateDnsZone
```

**Parameters:** None shown in the source.

---

### 4.3. DNS, Load Balancer and Traffic Manager

#### Public DNS

**Azure CLI**

**Azure CLI — Azure CLI shorthand for importing or exporting DNS records**

```shell
az network dns zone import / export
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create a public Azure DNS zone**

```shell
az network dns zone create -g RG1 -n contoso.com
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the DNS zone.

---

**Azure CLI — Add an IPv4 address to a public DNS A record set**

```shell
az network dns record-set a add-record -g RG1 -z contoso.com -n www -a 203.0.113.10
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-z` — Name of the DNS zone.
- `-n` — Name of the DNS record set.
- `-a` — IPv4 address to add to the DNS A record set.

---

**Azure CLI — Create a public DNS A record set or Azure alias record**

```shell
az network dns record-set a create -g RG1 -z contoso.com -n @ --target-resource <pip id>
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-z` — Name of the DNS zone.
- `-n` — Name of the DNS record set.
- `--target-resource` — Resource targeted by the DNS alias record.

---

**Azure CLI — Set the target hostname of a public DNS CNAME record**

```shell
az network dns record-set cname set-record -g RG1 -z contoso.com -n app -c app1.azurewebsites.net
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-z` — Name of the DNS zone.
- `-n` — Name of the DNS record set.
- `-c` — Target hostname of the CNAME record.

---

**Azure CLI — Show the name servers assigned to the public DNS zone**

```shell
az network dns zone show -g RG1 -n contoso.com --query nameServers
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the DNS zone.
- `--query` — JMESPath expression used to filter or format the returned JSON.
- `nameServers` — Return the authoritative name servers of the DNS zone.

---

**Azure CLI — Create a public Azure DNS zone**

```shell
az network dns zone create -n contoso.com
```

**Parameters:** `-n` — Name of the DNS zone.

---

**Azure CLI — Add an IPv4 address to a public DNS A record set**

```shell
az network dns record-set a add-record -z contoso.com -n www -a 203.0.113.10
```

**Parameters and arguments:**

- `-z` — Name of the DNS zone.
- `-n` — Name of the DNS record set.
- `-a` — IPv4 address to add to the DNS A record set.

---

**Azure CLI — Set the target hostname of a public DNS CNAME record**

```shell
az network dns record-set cname set-record -n app -c app1.azurewebsites.net
```

**Parameters and arguments:**

- `-n` — Name of the DNS record set.
- `-c` — Target hostname of the CNAME record.

---

**PowerShell**

**PowerShell — Create an Azure public DNS zone**

```pwsh
New-AzDnsZone -Name contoso.com -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-Name` — Name of the public DNS zone.
- `-ResourceGroupName` — Name of the Azure resource group.

---

**PowerShell — Create a public IPv4 DNS record for the specified hostname**

```pwsh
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

---

**PowerShell — Retrieve DNS record sets in a public DNS zone**

```pwsh
Get-AzDnsRecordSet
```

**Parameters:** None shown in the source.

---

**PowerShell — Create an Azure public DNS zone**

```pwsh
New-AzDnsZone
```

**Parameters:** None shown in the source.

---

**PowerShell — Illustrate creating a public A record with the supplied IPv4 address**

```pwsh
New-AzDnsRecordSet -Name www -RecordType A -Ttl 3600 -DnsRecords (New-AzDnsRecordConfig -IPv4Address 203.0.113.10)
```

**Parameters and arguments:**

- `-Name` — Name of the DNS record set.
- `-RecordType` — DNS record type, such as A or CNAME.
- `-Ttl` — Time in seconds for which DNS answers may remain cached.
- `-DnsRecords` — DNS record objects to add to the record set.
- `-IPv4Address` — IP address or IP range used by the rule or record.

---

**Original Command Fragments**

**Parameter or command fragment — Specify the target public IP resource ID for an alias DNS record**

```text
-TargetResourceId <pip id>
```

**Parameters:** `-TargetResourceId` — Resource ID of the target resource or VM.

---

#### DNS Troubleshooting

**Other Tools**

**Command line — Query the SOA record for contoso.com**

```shell
nslookup -type=SOA contoso.com
```

**Parameters and arguments:**

- `-type` — DNS record type to query, here SOA.
- `contoso.com` — Domain whose SOA record is requested.

---

**Command line — Resolve www.contoso.com using a specific Azure DNS server**

```shell
nslookup www.contoso.com ns1-01.azure-dns.com
```

**Parameters and arguments:**

- `www.contoso.com` — Hostname to resolve.
- `ns1-01.azure-dns.com` — DNS server to query.

---

**Command line — Query DNS records and inspect DNS responses**

```shell
dig
```

**Parameters:** None shown in the source.

---

#### Private DNS

**Azure CLI**

**Azure CLI — Create a private Azure DNS zone**

```shell
az network private-dns zone create -g RG1 -n contoso.internal
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the private DNS zone.

---

**Azure CLI — Link a virtual network to a private DNS zone**

```shell
az network private-dns link vnet create -g RG1 -z contoso.internal -n link1 -v vnet1 --registration-enabled true
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-z` — Name of the DNS zone.
- `-n` — Name of the private DNS VNet link.
- `-v` — Name or ID of the VNet to link.
- `--registration-enabled` — Enable automatic DNS record registration for linked VNets.

---

**Azure CLI — Add a private IPv4 address to a DNS A record set**

```shell
az network private-dns record-set a add-record -g RG1 -z contoso.internal -n db -a 10.0.1.4
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-z` — Name of the DNS zone.
- `-n` — Name of the private DNS record set.
- `-a` — IPv4 address to add to the DNS A record set.

---

**Azure CLI — Add a private IPv4 address to a DNS A record set**

```shell
az network private-dns record-set a add-record
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — Create an Azure private DNS zone**

```pwsh
New-AzPrivateDnsZone -Name contoso.internal -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-Name` — Name of the private DNS zone.
- `-ResourceGroupName` — Name of the Azure resource group.

---

**PowerShell — Link a virtual network to a private DNS zone**

```pwsh
New-AzPrivateDnsVirtualNetworkLink -ZoneName contoso.internal -ResourceGroupName RG1 -Name link1 -VirtualNetworkId <id> -EnableRegistration
```

**Parameters and arguments:**

- `-ZoneName` — DNS zone containing the record.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the VNet link.
- `-VirtualNetworkId` — Virtual network name, ID or object used by the operation.
- `-EnableRegistration` — Enable automatic DNS record registration for linked VNets.

---

**PowerShell — Create a private A record for the database hostname**

```pwsh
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

---

**PowerShell — Create a record set in a private DNS zone**

```pwsh
New-AzPrivateDnsRecordSet
```

**Parameters:** None shown in the source.

---

#### VNet DNS

**Azure CLI**

**Azure CLI — Configure two custom DNS servers for a virtual network**

```shell
az network vnet update -g RG1 -n vnet1 --dns-servers 10.0.0.4 10.0.0.5
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the virtual network.
- `--dns-servers` — IP addresses of the DNS servers used by the virtual network.

---

**PowerShell**

**PowerShell — Set the VNet DNS server and save the VNet configuration**

```pwsh
$vnet.DhcpOptions.DnsServers = @("10.0.0.4"); Set-AzVirtualNetwork
```

**Parameters:** `$vnet.DhcpOptions.DnsServers` — DNS server list to assign before saving the VNet.

---

**Original Command Fragments**

**Parameter or command fragment — Reset a virtual network to the default Azure DNS configuration**

```text
--dns-servers null
```

**Parameters:** `--dns-servers` — Clear custom DNS server settings and return to Azure-provided DNS.

---

#### Private DNS Resolver

**Azure CLI**

**Azure CLI — Create an Azure DNS Private Resolver**

```shell
az dns-resolver create
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create an inbound endpoint that receives DNS queries**

```shell
az dns-resolver inbound-endpoint create
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create an outbound endpoint that forwards DNS queries**

```shell
az dns-resolver outbound-endpoint create
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create a DNS forwarding ruleset**

```shell
az dns-resolver forwarding-ruleset create
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create a rule that forwards DNS queries to specific DNS servers**

```shell
az dns-resolver forwarding-rule create --domain-name contoso.local. --target-dns-servers '[{"ip-address":"192.168.1.10"}]'
```

**Parameters and arguments:**

- `--domain-name` — DNS domain name.
- `--target-dns-servers` — Destination DNS server IP addresses and ports.

---

**PowerShell**

**PowerShell — Create a DNS Private Resolver**

```pwsh
New-AzDnsResolver
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a resolver inbound endpoint for receiving DNS queries**

```pwsh
New-AzDnsResolverInboundEndpoint
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a resolver outbound endpoint for forwarding DNS queries**

```pwsh
New-AzDnsResolverOutboundEndpoint
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a DNS forwarding ruleset**

```pwsh
New-AzDnsForwardingRuleset
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a DNS forwarding rule within a ruleset**

```pwsh
New-AzDnsForwardingRulesetForwardingRule
```

**Parameters:** None shown in the source.

---

#### Load Balancer

**Azure CLI**

**Azure CLI — Create an Azure Load Balancer**

```shell
az network lb create -g RG1 -n lb1 --sku Standard --public-ip-address pip-lb --frontend-ip-name fe --backend-pool-name be
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the load balancer.
- `--sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `--public-ip-address` — Public IP address resource(s) to associate with the service or NIC.
- `--frontend-ip-name` — Name of the load balancer frontend IP configuration.
- `--backend-pool-name` — Name of the backend pool to use.

---

**Azure CLI — Create a health probe to check backend availability**

```shell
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

---

**Azure CLI — Create a rule that distributes frontend traffic to healthy backends**

```shell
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

---

**Azure CLI — Create a rule that forwards incoming traffic to a specific backend instance and port**

```shell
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

---

**Azure CLI — Add a NIC IP configuration to a load balancer backend pool**

```shell
az network nic ip-config address-pool add -g RG1 --nic-name nic1 -n ipconfig1 --lb-name lb1 --address-pool be
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--nic-name` — Name of the network interface.
- `-n` — Name of the NIC IP configuration.
- `--lb-name` — Name of the load balancer.
- `--address-pool` — Name of the load balancer backend pool.

---

**Azure CLI — Create a rule that provides outbound SNAT for a load balancer backend pool**

```shell
az network lb outbound-rule create
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create an Azure Load Balancer**

```shell
az network lb create -n lb1 --sku Standard --public-ip-address pip-lb --frontend-ip-name fe --backend-pool-name be
```

**Parameters and arguments:**

- `-n` — Name of the load balancer.
- `--sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `--public-ip-address` — Public IP address resource(s) to associate with the service or NIC.
- `--frontend-ip-name` — Name of the load balancer frontend IP configuration.
- `--backend-pool-name` — Name of the backend pool to use.

---

**Azure CLI — Create a health probe to check backend availability**

```shell
az network lb probe create --protocol Http --port 80 --path /
```

**Parameters and arguments:**

- `--protocol` — Transport or application protocol used by the rule or test.
- `--port` — Port number(s) used by the service, container or health probe.
- `--path` — HTTP URL path checked by the health probe.

---

**Azure CLI — Create a rule that distributes frontend traffic to healthy backends**

```shell
az network lb rule create --protocol Tcp --frontend-port 80 --backend-port 80 --probe-name p80 --load-distribution SourceIP --floating-ip true
```

**Parameters and arguments:**

- `--protocol` — Transport or application protocol used by the rule or test.
- `--frontend-port` — Port on which the load balancer accepts incoming connections.
- `--backend-port` — Port on backend servers that receives forwarded traffic.
- `--probe-name` — Name of the health probe linked to the load balancing rule.
- `--load-distribution` — Load distribution method, such as default or source IP affinity.
- `--floating-ip` — Enable floating IP for a load balancing rule.

---

**Azure CLI — Create a rule that forwards incoming traffic to a specific backend instance and port**

```shell
az network lb inbound-nat-rule create --frontend-port 50001 --backend-port 3389
```

**Parameters and arguments:**

- `--frontend-port` — Port on which the load balancer accepts incoming connections.
- `--backend-port` — Port on backend servers that receives forwarded traffic.

---

**Azure CLI — Add a NIC IP configuration to a load balancer backend pool**

```shell
az network nic ip-config address-pool add --lb-name lb1 --address-pool be
```

**Parameters and arguments:**

- `--lb-name` — Name of the load balancer.
- `--address-pool` — Name of the load balancer backend pool.

---

**PowerShell**

**PowerShell — Create an Azure Load Balancer from its configuration**

```pwsh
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

---

**PowerShell — Build a frontend IP configuration for a load balancer**

```pwsh
New-AzLoadBalancerFrontendIpConfig
```

**Parameters:** None shown in the source.

---

**PowerShell — Build a backend pool configuration for a load balancer**

```pwsh
New-AzLoadBalancerBackendAddressPoolConfig
```

**Parameters:** None shown in the source.

---

**PowerShell — Build the configuration of a load balancer health probe**

```pwsh
New-AzLoadBalancerProbeConfig -Protocol Http -Port 80 -RequestPath / -IntervalInSeconds 5 -ProbeCount 2
```

**Parameters and arguments:**

- `-Protocol` — Transport or application protocol used by the rule or test.
- `-Port` — Port number(s) used by the service, container or health probe.
- `-RequestPath` — HTTP path checked by the health monitor or probe.
- `-IntervalInSeconds` — Time between health probe checks, in seconds.
- `-ProbeCount` — Number of failed probes before the backend is marked unhealthy.

---

**PowerShell — Build a load balancing rule configuration**

```pwsh
New-AzLoadBalancerRuleConfig -Protocol Tcp -FrontendPort 80 -BackendPort 80 -EnableFloatingIP -LoadDistribution SourceIP
```

**Parameters and arguments:**

- `-Protocol` — Transport or application protocol used by the rule or test.
- `-FrontendPort` — Port on which the load balancer accepts incoming connections.
- `-BackendPort` — Port on backend servers that receives forwarded traffic.
- `-EnableFloatingIP` — Enable floating IP for a load balancing rule.
- `-LoadDistribution` — Load distribution method, such as default or source IP affinity.

---

**PowerShell — Add an inbound NAT rule to a load balancer configuration**

```pwsh
Add-AzLoadBalancerInboundNatRuleConfig
```

**Parameters:** None shown in the source.

---

**PowerShell — Add a NIC IP configuration to a backend address pool and save the NIC**

```pwsh
$nic.IpConfigurations[0].LoadBalancerBackendAddressPools.Add($pool); Set-AzNetworkInterface
```

**Parameters:** `$pool` — Backend pool object to add to the NIC configuration.

---

**PowerShell — Create a load balancer using a frontend, backend pool, health probe and forwarding rule**

```pwsh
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

---

**Original Command Fragments**

**Parameter or command fragment — Specify the VNet, subnet and static private frontend IP for a load balancer**

```text
--vnet-name vnet1 --subnet sub1 --private-ip-address 10.0.1.100
```

**Parameters and arguments:**

- `--vnet-name` — Virtual network name, ID or object used by the operation.
- `--subnet` — Subnet name, ID or object where the resource is placed.
- `--private-ip-address` — Private IP address assigned to the IP configuration.

---

#### Application Gateway and Traffic Manager

**Azure CLI**

**Azure CLI — Create an Application Gateway using the WAF_v2 SKU**

```shell
az network application-gateway create --sku WAF_v2 ...
```

**Parameters:** `--sku` — Service SKU, which sets the supported features, capacity or redundancy.

---

**Azure CLI — Create a DNS-based Traffic Manager profile**

```shell
az network traffic-manager profile create -n tm1 -g RG1 --routing-method Performance --unique-dns-name contoso
```

**Parameters and arguments:**

- `-n` — Name of the Traffic Manager profile.
- `-g` — Name of the Azure resource group.
- `--routing-method` — Method used by Traffic Manager to select an endpoint.
- `--unique-dns-name` — Unique DNS name of the Traffic Manager profile.

---

**Azure CLI — Add an endpoint to an Azure Traffic Manager profile**

```shell
az network traffic-manager endpoint create --type azureEndpoints --target-resource-id <pip id>
```

**Parameters and arguments:**

- `--type` — Traffic Manager endpoint type.
- `--target-resource-id` — Resource ID of the target resource or VM.

---

**PowerShell**

**PowerShell — Create an Azure Application Gateway**

```pwsh
New-AzApplicationGateway
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a DNS-based Traffic Manager profile**

```pwsh
New-AzTrafficManagerProfile -TrafficRoutingMethod Priority -RelativeDnsName contoso -Ttl 30 -MonitorProtocol HTTPS -MonitorPort 443 -MonitorPath /
```

**Parameters and arguments:**

- `-TrafficRoutingMethod` — Method used by Traffic Manager to select an endpoint.
- `-RelativeDnsName` — Relative DNS name for the Traffic Manager profile.
- `-Ttl` — Time in seconds for which DNS answers may remain cached.
- `-MonitorProtocol` — Protocol used by the Traffic Manager health monitor.
- `-MonitorPort` — Port checked by the Traffic Manager health monitor.
- `-MonitorPath` — HTTP path checked by the health monitor or probe.

---

**PowerShell — Add an endpoint to a Traffic Manager profile**

```pwsh
New-AzTrafficManagerEndpoint
```

**Parameters:** None shown in the source.

---

## 5. Monitoring and Backup

### 5.1. Azure Monitor, Log Analytics and Network Watcher

#### Log Analytics

**Azure CLI**

**Azure CLI — Create a Log Analytics workspace**

```shell
az monitor log-analytics workspace create -g RG1 -n law1 --retention-time 90
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the Log Analytics workspace.
- `--retention-time` — Number of days to retain backups or logs.

---

**Azure CLI — Set the Log Analytics workspace retention period to 365 days**

```shell
az monitor log-analytics workspace update --retention-time 365
```

**Parameters:** `--retention-time` — Number of days to retain backups or logs.

---

**Azure CLI — Set the Event table analytics retention to 30 days and total retention to 730 days**

```shell
az monitor log-analytics workspace table update -n Event --retention-time 30 --total-retention-time 730
```

**Parameters and arguments:**

- `-n` — Name of the Log Analytics table.
- `--retention-time` — Number of days to retain backups or logs.
- `--total-retention-time` — Total time in days to retain log data, including long-term retention.

---

**Azure CLI — Run a KQL query against a Log Analytics workspace**

```shell
az monitor log-analytics query -w <id> --analytics-query "<consulta KQL>"
```

**Parameters and arguments:**

- `-w` — Log Analytics workspace ID.
- `--analytics-query` — KQL query to run in Log Analytics.

---

**Azure CLI — Create a Log Analytics workspace**

```shell
az monitor log-analytics workspace create -n law1 -g RG1 --retention-time 90
```

**Parameters and arguments:**

- `-n` — Name of the Log Analytics workspace.
- `-g` — Name of the Azure resource group.
- `--retention-time` — Number of days to retain backups or logs.

---

**Azure CLI — Run a KQL query against a Log Analytics workspace**

```shell
az monitor log-analytics query -w <id> --analytics-query "..."
```

**Parameters and arguments:**

- `-w` — Log Analytics workspace ID.
- `--analytics-query` — KQL query to run in Log Analytics.

---

**PowerShell**

**PowerShell — Create a Log Analytics workspace**

```pwsh
New-AzOperationalInsightsWorkspace -ResourceGroupName RG1 -Name law1 -Location westeurope -Sku PerGB2018 -RetentionInDays 90
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-Name` — Name of the Log Analytics workspace.
- `-Location` — Azure region where the resource is managed or created.
- `-Sku` — Service SKU, which sets the supported features, capacity or redundancy.
- `-RetentionInDays` — Number of days to retain backups or logs.

---

**PowerShell — Update a Log Analytics workspace**

```pwsh
Set-AzOperationalInsightsWorkspace -RetentionInDays 365
```

**Parameters:** `-RetentionInDays` — Number of days to retain backups or logs.

---

**PowerShell — Set the Event table analytics retention to 30 days and total retention to 730 days**

```pwsh
Update-AzOperationalInsightsTable -TableName Event -RetentionInDays 30 -TotalRetentionInDays 730
```

**Parameters and arguments:**

- `-TableName` — Name of the Log Analytics table to manage.
- `-RetentionInDays` — Number of days to retain backups or logs.
- `-TotalRetentionInDays` — Total time in days to retain log data, including long-term retention.

---

**PowerShell — Run a KQL query against a Log Analytics workspace**

```pwsh
Invoke-AzOperationalInsightsQuery -WorkspaceId <id> -Query "<consulta KQL>"
```

**Parameters and arguments:**

- `-WorkspaceId` — Log Analytics workspace name or resource ID.
- `-Query` — KQL query used to retrieve or evaluate log data.

---

**PowerShell — Create a Log Analytics workspace**

```pwsh
New-AzOperationalInsightsWorkspace -RetentionInDays 90
```

**Parameters:** `-RetentionInDays` — Number of days to retain backups or logs.

---

**PowerShell — Run a KQL query against a Log Analytics workspace**

```pwsh
Invoke-AzOperationalInsightsQuery -WorkspaceId <id> -Query "..."
```

**Parameters and arguments:**

- `-WorkspaceId` — Log Analytics workspace name or resource ID.
- `-Query` — KQL query used to retrieve or evaluate log data.

---

**PowerShell — Update the retention or other settings of a Log Analytics table**

```pwsh
Update-AzOperationalInsightsTable
```

**Parameters:** None shown in the source.

---

#### Diagnostic settings

**Azure CLI**

**Azure CLI — Send resource logs and metrics to a Log Analytics workspace**

```shell
az monitor diagnostic-settings create -n ds1 --resource <id> --workspace <law id> --logs '[{"categoryGroup":"allLogs","enabled":true}]' --metrics '[{"category":"AllMetrics","enabled":true}]'
```

**Parameters and arguments:**

- `-n` — Name of the diagnostic setting.
- `--resource` — Resource ID whose logs and metrics will be collected.
- `--workspace` — Log Analytics workspace name or resource ID.
- `--logs` — Diagnostic log categories and their enabled state.
- `--metrics` — Metric category or metric settings to collect.

---

**Azure CLI — Send resource logs and metrics to a Log Analytics workspace**

```shell
az monitor diagnostic-settings create -n ds1 --resource <id> --workspace <id> --logs '[{"categoryGroup":"allLogs","enabled":true}]' --metrics '[{"category":"AllMetrics","enabled":true}]'
```

**Parameters and arguments:**

- `-n` — Name of the diagnostic setting.
- `--resource` — Resource ID whose logs and metrics will be collected.
- `--workspace` — Log Analytics workspace name or resource ID.
- `--logs` — Diagnostic log categories and their enabled state.
- `--metrics` — Metric category or metric settings to collect.

---

**PowerShell**

**PowerShell — Send selected resource logs and metrics to a Log Analytics workspace**

```pwsh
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

---

**PowerShell — Create diagnostic settings to export logs or metrics**

```pwsh
New-AzDiagnosticSetting -ResourceId <id> -WorkspaceId <id> -Log ... -Metric ...
```

**Parameters and arguments:**

- `-ResourceId` — Full Azure resource ID of the target resource.
- `-WorkspaceId` — Log Analytics workspace name or resource ID.
- `-Log` — Diagnostic log categories and their enabled state.
- `-Metric` — Metric category or metric settings to collect.

---

**Original Command Fragments**

**Parameter or command fragment — Specify a storage account destination for diagnostic settings**

```text
--storage-account st1
```

**Parameters:** `--storage-account` — Storage account name or ID used by the command.

---

**Parameter or command fragment — Specify an Event Hub destination and its authorization rule**

```text
--event-hub eh1 --event-hub-rule <auth rule id>
```

**Parameters and arguments:**

- `--event-hub` — Event Hub that receives diagnostic data.
- `--event-hub-rule` — Authorization rule used to send data to Event Hubs.

---

#### Activity log

**Azure CLI**

**Azure CLI — List Activity Log operations and callers from the last day**

```shell
az monitor activity-log list -g RG1 --offset 1d --query "[].{op:operationName.value, who:caller}"
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--offset` — Time range before the current time to search.
- `--query` — Return each operation name and its caller.

---

**PowerShell**

**PowerShell — Read events recorded in the Azure Activity Log**

```pwsh
Get-AzActivityLog -ResourceGroupName RG1 -StartTime (Get-Date).AddDays(-1)
```

**Parameters and arguments:**

- `-ResourceGroupName` — Name of the Azure resource group.
- `-StartTime` — Start of the time range to search.

---

**PowerShell — Read Azure Activity Log events**

```pwsh
Get-AzLog
```

**Parameters:** None shown in the source.

---

#### Alerts and Action Groups

**Azure CLI**

**Azure CLI — Create an alert action group with email and SMS notifications**

```shell
az monitor action-group create -g RG1 -n ag1 --short-name ag1 --action email ops ops@contoso.com --action sms oncall 34 600000000
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `-n` — Name of the action group.
- `--short-name` — Short action group name used in notifications.
- `--action` — Action type and its details, such as email or SMS.

---

**Azure CLI — Create an alert that evaluates a metric condition**

```shell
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

---

**Azure CLI — Create an alert that evaluates a log query on a schedule**

```shell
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

---

**Azure CLI — Create an alert based on Azure Activity Log events**

```shell
az monitor activity-log alert create -n vmdel -g RG1 --scope /subscriptions/<id> --condition category=Administrative and operationName=Microsoft.Compute/virtualMachines/delete --action-group <ag id>
```

**Parameters and arguments:**

- `-n` — Name of the Activity Log alert.
- `-g` — Name of the Azure resource group.
- `--scope` — Resource or hierarchy level where the role, policy or alert applies.
- `--condition` — Activity Log category and operation that trigger the alert.
- `--action-group` — Action group resource ID or configuration used to send alert notifications.

---

**Azure CLI — Create an alert action group with email notifications**

```shell
az monitor action-group create -n ag1 --short-name ag1 --action email ops ops@contoso.com
```

**Parameters and arguments:**

- `-n` — Name of the action group.
- `--short-name` — Short action group name used in notifications.
- `--action` — Action type and its details, such as email or SMS.

---

**Azure CLI — Create an alert that evaluates a metric condition**

```shell
az monitor metrics alert create -n cpu80 --scopes <id> --condition "avg Percentage CPU > 80" --window-size 5m --evaluation-frequency 1m --action <ag id>
```

**Parameters and arguments:**

- `-n` — Name of the metric alert.
- `--scopes` — Resource or hierarchy level where the role, policy or alert applies.
- `--condition` — Metric and threshold that trigger the alert.
- `--window-size` — Time window of data used to evaluate the alert.
- `--evaluation-frequency` — How often the alert evaluates the condition.
- `--action` — Action group ID to notify when the alert triggers.

---

**Azure CLI — Create an alert that evaluates a log query on a schedule**

```shell
az monitor scheduled-query create
```

**Parameters:** None shown in the source.

---

**Azure CLI — Create an alert based on Azure Activity Log events**

```shell
az monitor activity-log alert create --condition category=Administrative and operationName=Microsoft.Compute/virtualMachines/delete
```

**Parameters:** `--condition` — Activity Log category and operation that trigger the alert.

---

**Azure CLI — Create an alert that evaluates a metric condition**

```shell
az monitor metrics alert create
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — Build an email receiver and create an action group**

```pwsh
$email = New-AzActionGroupEmailReceiverObject -Name ops -EmailAddress ops@contoso.com; New-AzActionGroup -ResourceGroupName RG1 -Name ag1 -ShortName ag1 -Location global -EmailReceiver $email
```

**Parameters and arguments:**

- `-Name` — Names of the email receiver and action group.
- `-EmailAddress` — Email address of the alert receiver.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-ShortName` — Short action group name used in notifications.
- `-Location` — Azure region where the resource is managed or created.
- `-EmailReceiver` — Email receiver configuration for the action group.

---

**PowerShell — Build a CPU metric condition and create an alert for CPU use above 80 percent**

```pwsh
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

---

**PowerShell — Create a scheduled alert that triggers when the log query returns more than five results**

```pwsh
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

---

**PowerShell — Create an Activity Log alert for VM deletion operations**

```pwsh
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

---

**PowerShell — Illustrate creating an action group with an email receiver**

```pwsh
New-AzActionGroup -EmailReceiver (New-AzActionGroupEmailReceiverObject ...)
```

**Parameters:** `-EmailReceiver` — Email receiver configuration for the action group.

---

**PowerShell — Illustrate creating a metric alert with a condition**

```pwsh
Add-AzMetricAlertRuleV2 -Condition (New-AzMetricAlertRuleV2Criteria ...)
```

**Parameters:** `-Condition` — Condition that must be met to trigger the rule or alert.

---

**PowerShell — Create a scheduled log query alert**

```pwsh
New-AzScheduledQueryRule
```

**Parameters:** None shown in the source.

---

**PowerShell — Create an alert for matching Activity Log events**

```pwsh
New-AzActivityLogAlert
```

**Parameters:** None shown in the source.

---

**PowerShell — Create or update a metric alert rule**

```pwsh
Add-AzMetricAlertRuleV2
```

**Parameters:** None shown in the source.

---

#### Azure Monitor Agent and DCR

**Azure CLI**

**Azure CLI — Install the Azure Monitor Windows Agent and enable automatic upgrades**

```shell
az vm extension set -n AzureMonitorWindowsAgent --publisher Microsoft.Azure.Monitor --vm-name vm1 -g RG1 --enable-auto-upgrade true
```

**Parameters and arguments:**

- `-n` — Name or type of the VM extension.
- `--publisher` — Publisher of the VM extension.
- `--vm-name` — Target virtual machine name or object.
- `-g` — Name of the Azure resource group.
- `--enable-auto-upgrade` — Allow automatic upgrades of the VM extension.

---

**Azure CLI — Create a rule that defines which monitoring data to collect**

```shell
az monitor data-collection rule create ... --rule-file dcr.json
```

**Parameters:** `--rule-file` — Path to the file containing the data collection rule.

---

**Azure CLI — Associate a data collection rule with a monitored resource**

```shell
az monitor data-collection rule association create -n a1 --rule-id <dcr id> --resource <vm id>
```

**Parameters and arguments:**

- `-n` — Name of the data collection rule association.
- `--rule-id` — Resource ID of the data collection rule.
- `--resource` — Resource ID associated with the data collection rule.

---

**Azure CLI — Install the Azure Monitor Windows Agent**

```shell
az vm extension set -n AzureMonitorWindowsAgent --publisher Microsoft.Azure.Monitor ...
```

**Parameters and arguments:**

- `-n` — Name or type of the VM extension.
- `--publisher` — Publisher of the VM extension.

---

**Azure CLI — Associate a data collection rule with a monitored resource**

```shell
az monitor data-collection rule association create
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — Install the Azure Monitor Windows Agent and enable automatic upgrades**

```pwsh
Set-AzVMExtension -Publisher Microsoft.Azure.Monitor -ExtensionType AzureMonitorWindowsAgent -Name AMA -EnableAutomaticUpgrade $true ...
```

**Parameters and arguments:**

- `-Publisher` — Publisher of the VM extension.
- `-ExtensionType` — Type of VM extension to install.
- `-Name` — Name of the VM extension.
- `-EnableAutomaticUpgrade` — Allow automatic upgrades of the VM extension.

---

**PowerShell — Create a data collection rule for Azure Monitor**

```pwsh
New-AzDataCollectionRule
```

**Parameters:** None shown in the source.

---

**PowerShell — Associate a data collection rule with a monitored resource**

```pwsh
New-AzDataCollectionRuleAssociation -TargetResourceId <vm id> -DataCollectionRuleId <dcr id> -AssociationName a1
```

**Parameters and arguments:**

- `-TargetResourceId` — Resource ID of the target resource or VM.
- `-DataCollectionRuleId` — Resource ID of the data collection rule.
- `-AssociationName` — Name of the data collection rule association.

---

**PowerShell — Install the Azure Monitor Windows Agent**

```pwsh
Set-AzVMExtension -Publisher Microsoft.Azure.Monitor -ExtensionType AzureMonitorWindowsAgent ...
```

**Parameters and arguments:**

- `-Publisher` — Publisher of the VM extension.
- `-ExtensionType` — Type of VM extension to install.

---

**PowerShell — Associate a data collection rule with a monitored resource**

```pwsh
New-AzDataCollectionRuleAssociation
```

**Parameters:** None shown in the source.

---

#### Network Watcher

**Azure CLI**

**Azure CLI — Enable Network Watcher in West Europe**

```shell
az network watcher configure -l westeurope --enabled true
```

**Parameters and arguments:**

- `-l` — Azure region of the resource or operation.
- `--enabled` — Turn the specified feature or configuration on or off.

---

**Azure CLI — Create a connection monitor to track network reachability and performance**

```shell
az network watcher connection-monitor create
```

**Parameters:** None shown in the source.

---

**Azure CLI — Start a packet capture on a target VM**

```shell
az network watcher packet-capture create -g RG1 --vm vm1 -n pc1 --storage-account st1 --time-limit 300
```

**Parameters and arguments:**

- `-g` — Name of the Azure resource group.
- `--vm` — Target virtual machine name or object.
- `-n` — Name of the packet capture.
- `--storage-account` — Storage account name or ID used by the command.
- `--time-limit` — Maximum duration of the packet capture in seconds.

---

**Azure CLI — Test connectivity from an Azure source to a destination**

```shell
az network watcher test-connectivity --source-resource vm1 --dest-address www.contoso.com --dest-port 443
```

**Parameters and arguments:**

- `--source-resource` — Resource from which the connectivity test starts.
- `--dest-address` — Destination address or hostname for a connectivity test.
- `--dest-port` — Destination IP address or port for the network test.

---

**Azure CLI — Create a VNet flow log to record network flow information**

```shell
az network watcher flow-log create --vnet vnet1 --storage-account st1 --workspace law1 --traffic-analytics true
```

**Parameters and arguments:**

- `--vnet` — Virtual network whose traffic is recorded.
- `--storage-account` — Storage account name or ID used by the command.
- `--workspace` — Log Analytics workspace name or resource ID.
- `--traffic-analytics` — Enable or disable analysis of VNet flow log data.

---

**Azure CLI — Check whether the NSG allows inbound TCP traffic to port 3389**

```shell
az network watcher test-ip-flow --vm vm1 --direction Inbound --protocol TCP --local 10.0.1.4:3389 --remote 203.0.113.5:60000
```

**Parameters and arguments:**

- `--vm` — Target virtual machine name or object.
- `--direction` — Inbound or outbound direction of the traffic to test.
- `--protocol` — Transport or application protocol used by the rule or test.
- `--local` — Local IP address and port for the IP flow test.
- `--remote` — Remote IP address and port for the IP flow test.

---

**Azure CLI — Identify the next hop used to reach a destination IP address**

```shell
az network watcher show-next-hop
```

**Parameters:** None shown in the source.

---

**Azure CLI — Test connectivity from an Azure source to a destination**

```shell
az network watcher test-connectivity
```

**Parameters:** None shown in the source.

---

**Azure CLI — Start a packet capture on a target VM**

```shell
az network watcher packet-capture create
```

**Parameters:** None shown in the source.

---

**Azure CLI — Check whether NSG rules allow or deny a specific traffic flow**

```shell
az network watcher test-ip-flow
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — Get a Network Watcher resource**

```pwsh
Get-AzNetworkWatcher
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a connection monitor**

```pwsh
New-AzNetworkWatcherConnectionMonitor
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a packet capture session in Network Watcher**

```pwsh
New-AzNetworkWatcherPacketCapture -NetworkWatcher $nw -TargetVirtualMachineId <id> -PacketCaptureName pc1 -StorageAccountId <id> -TimeLimitInSeconds 300
```

**Parameters and arguments:**

- `-NetworkWatcher` — Network Watcher object used for the diagnostic operation.
- `-TargetVirtualMachineId` — Resource ID of the target resource or VM.
- `-PacketCaptureName` — Name of the packet capture session.
- `-StorageAccountId` — Storage account name or ID used by the command.
- `-TimeLimitInSeconds` — Maximum duration of the packet capture in seconds.

---

**PowerShell — Check whether NSG rules allow or deny a specific traffic flow**

```pwsh
Test-AzNetworkWatcherIPFlow
```

**Parameters:** None shown in the source.

---

**PowerShell — Test connectivity from an Azure source to a destination**

```pwsh
Test-AzNetworkWatcherConnectivity
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a packet capture session in Network Watcher**

```pwsh
New-AzNetworkWatcherPacketCapture
```

**Parameters:** None shown in the source.

---

#### KQL Queries

**KQL**

**KQL — Show the latest heartbeat time reported by each computer in the last hour**

```kusto
Heartbeat | where TimeGenerated > ago(1h) | summarize LastBeat = max(TimeGenerated) by Computer
```

**Query elements:**

- `Heartbeat` — VM heartbeat table.
- `ago(1h)` — Look back one hour.
- `max(TimeGenerated) by Computer` — Return the latest heartbeat for each computer.

---

**KQL — Plot average processor use for each computer in five-minute intervals**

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

---

**KQL — Find the ten groups of computer and event source with the most errors in the last day**

```kusto
Event | where EventLevelName == "Error" and TimeGenerated > ago(24h) | summarize count() by Computer, Source | top 10 by count_
```

**Query elements:**

- `Event` — Windows event log table.
- `EventLevelName == "Error"` — Keep only error events.
- `ago(24h)` — Look back 24 hours.
- `count() by Computer, Source` — Count errors by computer and source.
- `top 10 by count_` — Return the ten groups with the highest counts.

---

**KQL — Find successful Azure management deletion operations and their callers**

```kusto
AzureActivity | where OperationNameValue has "delete" and ActivityStatusValue == "Success"
| project TimeGenerated, Caller, ResourceGroup, OperationNameValue
```

**Query elements:**

- `AzureActivity` — Azure Activity Log table.
- `OperationNameValue has "delete"` — Find deletion operations.
- `ActivityStatusValue == "Success"` — Keep successful operations.
- `project` — Return the selected columns.

---

**KQL — Show the minimum available memory recorded for each computer**

```kusto
InsightsMetrics | where Name == "AvailableMB" | summarize min(Val) by Computer
```

**Query elements:**

- `InsightsMetrics` — VM insights metric table.
- `Name == "AvailableMB"` — Select available memory.
- `min(Val) by Computer` — Return the minimum value for each computer.

---

**KQL — Count storage blob requests with HTTP status codes of 400 or higher**

```kusto
StorageBlobLogs | where StatusCode >= 400 | summarize count() by StatusText, bin(TimeGenerated, 1h)
```

**Query elements:**

- `StorageBlobLogs` — Blob Storage resource log table.
- `StatusCode >= 400` — Keep requests with HTTP errors.
- `count()` — Count matching requests.
- `bin(TimeGenerated, 1h)` — Group records into one-hour intervals.

---

**KQL — Search the available tables for vm-sql01 over the last day**

```kusto
search "vm-sql01" | where TimeGenerated > ago(1d) | distinct $table
```

**Query elements:**

- `search "vm-sql01"` — Search across accessible tables for the specified value.
- `ago(1d)` — Look back one day.
- `distinct $table` — List the different tables containing matches.

---

### 5.2. Backup and Site Recovery

#### Recovery Services vault

**Azure CLI**

**Azure CLI — Create a Recovery Services vault**

```shell
az backup vault create -n rsv1 -g RG1 -l westeurope
```

**Parameters and arguments:**

- `-n` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.
- `-l` — Azure region of the resource or operation.

---

**Azure CLI — Set geo-redundant backup storage and enable cross-region restore**

```shell
az backup vault backup-properties set -n rsv1 -g RG1 --backup-storage-redundancy GeoRedundant --cross-region-restore-flag true
```

**Parameters and arguments:**

- `-n` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.
- `--backup-storage-redundancy` — Redundancy option for backup storage, such as geo-redundant storage.
- `--cross-region-restore-flag` — Enable or disable restore in the paired secondary region when supported.

---

**Azure CLI — Enable soft delete for the Recovery Services vault**

```shell
az backup vault backup-properties set --soft-delete-feature-state Enable
```

**Parameters:** `--soft-delete-feature-state` — Enable or disable soft delete for backup data.

---

**Azure CLI — Set geo-redundant backup storage and enable cross-region restore**

```shell
az backup vault backup-properties set --backup-storage-redundancy GeoRedundant --cross-region-restore-flag true
```

**Parameters and arguments:**

- `--backup-storage-redundancy` — Redundancy option for backup storage, such as geo-redundant storage.
- `--cross-region-restore-flag` — Enable or disable restore in the paired secondary region when supported.

---

**PowerShell**

**PowerShell — Create a Recovery Services vault**

```pwsh
New-AzRecoveryServicesVault -Name rsv1 -ResourceGroupName RG1 -Location westeurope
```

**Parameters and arguments:**

- `-Name` — Name of the Recovery Services vault.
- `-ResourceGroupName` — Name of the Azure resource group.
- `-Location` — Azure region where the resource is managed or created.

---

**PowerShell — Select a Recovery Services vault for later backup commands**

```pwsh
Set-AzRecoveryServicesVaultContext -Vault $v
```

**Parameters:** `-Vault` — Recovery Services vault object or resource ID.

---

**PowerShell — Change properties of a Recovery Services vault**

```pwsh
Set-AzRecoveryServicesBackupProperty -Vault $v -BackupStorageRedundancy GeoRedundant
```

**Parameters and arguments:**

- `-Vault` — Recovery Services vault object or resource ID.
- `-BackupStorageRedundancy` — Redundancy option for backup storage, such as geo-redundant storage.

---

**PowerShell — Download a vault credentials file for registration or backup**

```pwsh
Get-AzRecoveryServicesVaultSettingsFile -Backup
```

**Parameters:** `-Backup` — Request a vault credentials file for backup operations.

---

**PowerShell — Create a Recovery Services vault**

```pwsh
New-AzRecoveryServicesVault
```

**Parameters:** None shown in the source.

---

**PowerShell — Select a Recovery Services vault for later backup commands**

```pwsh
Set-AzRecoveryServicesVaultContext
```

**Parameters:** None shown in the source.

---

**Original Command Fragments**

**Parameter or command fragment — Identify a Recovery Services vault by its resource ID**

```text
-VaultId
```

**Parameters:** `-VaultId` — Recovery Services vault object or resource ID.

---

#### Restore

**Azure CLI**

**Azure CLI — List available backup recovery points**

```shell
az backup recoverypoint list -v rsv1 -g RG1 -c vm1 -i vm1 --backup-management-type AzureIaasVM
```

**Parameters and arguments:**

- `-v` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.
- `-c` — Name of the backup container that holds the protected item.
- `-i` — Name of the protected backup item.
- `--backup-management-type` — Type of backup workload.

---

**Azure CLI — Restore VM disks from a selected backup recovery point**

```shell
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

---

**Azure CLI — List available backup recovery points**

```shell
az backup recoverypoint list
```

**Parameters:** None shown in the source.

---

**Azure CLI — Restore VM disks from a selected backup recovery point**

```shell
az backup restore restore-disks --rp-name <rp> --storage-account st1 --target-resource-group RG2
```

**Parameters and arguments:**

- `--rp-name` — Name of the backup recovery point to restore.
- `--storage-account` — Storage account name or ID used by the command.
- `--target-resource-group` — Resource group where the restored or target resources are placed.

---

**PowerShell**

**PowerShell — Change properties of a Recovery Services vault**

```pwsh
Set-AzRecoveryServicesBackupProperty -EnableCrossRegionRestore
```

**Parameters:** `-EnableCrossRegionRestore` — Enable or disable restore in the paired secondary region when supported.

---

**PowerShell — Get recovery points for the backup item and restore the selected point**

```pwsh
$rp = Get-AzRecoveryServicesBackupRecoveryPoint -Item $item; Restore-AzRecoveryServicesBackupItem -RecoveryPoint $rp[0] -StorageAccountName st1 -StorageAccountResourceGroupName RG1 -TargetResourceGroupName RG-restore
```

**Parameters and arguments:**

- `-Item` — Backup item object to protect, restore or manage.
- `-RecoveryPoint` — Backup recovery point object to use for restore.
- `-StorageAccountName` — Name of the storage account.
- `-StorageAccountResourceGroupName` — Resource group containing the target storage account.
- `-TargetResourceGroupName` — Resource group where the restored or target resources are placed.
- `$rp[0]` — First recovery point in the retrieved collection.

---

**PowerShell — Stop backup protection for an item**

```pwsh
Disable-AzRecoveryServicesBackupProtection -Item $item [-RemoveRecoveryPoints -Force]
```

**Parameters and arguments:**

- `-Item` — Backup item object to protect, restore or manage.
- `-RemoveRecoveryPoints` — Delete existing backup recovery points when disabling protection.
- `-Force` — Proceed without the normal confirmation prompt when supported.

---

**PowerShell — List available backup recovery points for an item**

```pwsh
Get-AzRecoveryServicesBackupRecoveryPoint
```

**Parameters:** None shown in the source.

---

**PowerShell — Restore a protected backup item from a recovery point**

```pwsh
Restore-AzRecoveryServicesBackupItem
```

**Parameters:** None shown in the source.

---

**PowerShell — Stop backup protection for an item**

```pwsh
Disable-AzRecoveryServicesBackupProtection [-RemoveRecoveryPoints]
```

**Parameters:** `-RemoveRecoveryPoints` — Delete existing backup recovery points when disabling protection.

---

**Original Command Fragments**

**Parameter or command fragment — Specify that restored VM disks should be unmanaged disks**

```text
-RestoreAsUnmanagedDisks
```

**Parameters:** `-RestoreAsUnmanagedDisks` — Request restoration as unmanaged disks where supported.

---

**Parameter or command fragment — Request restoration to a secondary region**

```text
-RestoreToSecondaryRegion
```

**Parameters:** `-RestoreToSecondaryRegion` — Restore backup data in the secondary region.

---

**Parameter or command fragment — Select the original location as the restore destination**

```text
--restore-mode OriginalLocation
```

**Parameters:** `--restore-mode` — Where the backup is restored, such as the original location.

---

#### Policies

**Azure CLI**

**Azure CLI — List backup policies in a Recovery Services vault**

```shell
az backup policy list -v rsv1 -g RG1
```

**Parameters and arguments:**

- `-v` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.

---

**Azure CLI — Create a backup policy in a Recovery Services vault**

```shell
az backup policy create -n p1 -v rsv1 -g RG1 --backup-management-type AzureIaasVM --policy @policy.json
```

**Parameters and arguments:**

- `-n` — Name of the backup policy.
- `-v` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.
- `--backup-management-type` — Type of backup workload.
- `--policy` — JSON backup policy definition file.

---

**Azure CLI — Update a backup policy**

```shell
az backup policy set
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — Get a backup protection policy**

```pwsh
Get-AzRecoveryServicesBackupProtectionPolicy -Name DefaultPolicy
```

**Parameters:** `-Name` — Name of the backup policy to retrieve.

---

**PowerShell — Build the backup schedule and retention settings, then create a backup policy**

```pwsh
$sched = Get-AzRecoveryServicesBackupSchedulePolicyObject -WorkloadType AzureVM -PolicySubType Enhanced; $ret = Get-AzRecoveryServicesBackupRetentionPolicyObject -WorkloadType AzureVM; New-AzRecoveryServicesBackupProtectionPolicy -Name p1 -WorkloadType AzureVM -SchedulePolicy $sched -RetentionPolicy $ret
```

**Parameters and arguments:**

- `-WorkloadType` — Type of protected workload, such as Azure VM or Azure Files.
- `-PolicySubType` — Backup policy subtype, such as Enhanced.
- `-Name` — Name of the backup protection policy.
- `-SchedulePolicy` — Backup schedule configuration object.
- `-RetentionPolicy` — Backup retention policy object.

---

#### Protect VMs and Run On-demand Backups

**Azure CLI**

**Azure CLI — Enable Azure Backup for a virtual machine**

```shell
az backup protection enable-for-vm -v rsv1 -g RG1 --vm vm1 --policy-name DefaultPolicy
```

**Parameters and arguments:**

- `-v` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.
- `--vm` — Target virtual machine name or object.
- `--policy-name` — Name of the backup policy or stored access policy.

---

**Azure CLI — Start an on-demand backup of a protected item**

```shell
az backup protection backup-now -v rsv1 -g RG1 -c vm1 -i vm1 --backup-management-type AzureIaasVM --retain-until 31-12-2026
```

**Parameters and arguments:**

- `-v` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.
- `-c` — Name of the backup container that holds the protected item.
- `-i` — Name of the protected backup item.
- `--backup-management-type` — Type of backup workload.
- `--retain-until` — Date until which the on-demand backup is kept.

---

**Azure CLI — Start an on-demand backup of a protected item**

```shell
az backup protection backup-now
```

**Parameters:** None shown in the source.

---

**Azure CLI — Enable Azure Backup for a virtual machine**

```shell
az backup protection enable-for-vm
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — Enable Azure Backup for vm1 using the selected policy**

```pwsh
Enable-AzRecoveryServicesBackupProtection -Policy $pol -Name vm1 -ResourceGroupName RG1
```

**Parameters and arguments:**

- `-Policy` — Backup protection policy assigned to the workload.
- `-Name` — Name of the virtual machine to protect.
- `-ResourceGroupName` — Name of the Azure resource group.

---

**PowerShell — Start an on-demand backup of a protected item**

```pwsh
Backup-AzRecoveryServicesBackupItem -Item $item
```

**Parameters:** `-Item` — Backup item object to protect, restore or manage.

---

**PowerShell — Change properties of a Recovery Services vault**

```pwsh
Set-AzRecoveryServicesBackupProperty -BackupStorageRedundancy GeoRedundant
```

**Parameters:** `-BackupStorageRedundancy` — Redundancy option for backup storage, such as geo-redundant storage.

---

**PowerShell — Start an on-demand backup of a protected item**

```pwsh
Backup-AzRecoveryServicesBackupItem
```

**Parameters:** None shown in the source.

---

**PowerShell — Enable backup protection for a selected workload**

```pwsh
Enable-AzRecoveryServicesBackupProtection
```

**Parameters:** None shown in the source.

---

#### Azure Files and MARS

**Azure CLI**

**Azure CLI — Prepare access to files from a VM backup recovery point for file recovery**

```shell
az backup restore files mount-rp
```

**Parameters:** None shown in the source.

---

**Azure CLI — Enable Azure Backup for an Azure file share**

```shell
az backup protection enable-for-azurefileshare -v rsv1 -g RG1 --storage-account st1 --azure-file-share share1 --policy-name p1
```

**Parameters and arguments:**

- `-v` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.
- `--storage-account` — Storage account name or ID used by the command.
- `--azure-file-share` — Name of the Azure file share.
- `--policy-name` — Name of the backup policy or stored access policy.

---

**PowerShell**

**PowerShell — Enable Azure Backup for an Azure file share using the selected policy**

```pwsh
Enable-AzRecoveryServicesBackupProtection -WorkloadType AzureFiles -Name share1 -StorageAccountName st1 -Policy $pol
```

**Parameters and arguments:**

- `-WorkloadType` — Type of protected workload, such as Azure VM or Azure Files.
- `-Name` — Name of the Azure file share to protect.
- `-StorageAccountName` — Name of the storage account.
- `-Policy` — Backup protection policy assigned to the workload.

---

#### Stop Protection and Manage Jobs

**Azure CLI**

**Azure CLI — Stop backup protection, optionally deleting backup data**

```shell
az backup protection disable -v rsv1 -g RG1 -c vm1 -i vm1 [--delete-backup-data true]
```

**Parameters and arguments:**

- `-v` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.
- `-c` — Name of the backup container that holds the protected item.
- `-i` — Name of the protected backup item.
- `--delete-backup-data` — Control whether backup data is deleted when protection stops.

---

**Azure CLI — List backup and restore jobs**

```shell
az backup job list -v rsv1 -g RG1 -o table
```

**Parameters and arguments:**

- `-v` — Name of the Recovery Services vault.
- `-g` — Name of the Azure resource group.
- `-o` — Output format, such as table, JSON or TSV.

---

**Azure CLI — Recover a soft-deleted backup item**

```shell
az backup protection undelete
```

**Parameters:** None shown in the source.

---

**Azure CLI — Stop backup protection, optionally deleting backup data**

```shell
az backup protection disable [--delete-backup-data true]
```

**Parameters:** `--delete-backup-data` — Control whether backup data is deleted when protection stops.

---

**Azure CLI — List backup and restore jobs**

```shell
az backup job list
```

**Parameters:** None shown in the source.

---

**PowerShell**

**PowerShell — List backup jobs that are currently in progress**

```pwsh
Get-AzRecoveryServicesBackupJob -Status InProgress
```

**Parameters:** `-Status` — Filter backup jobs by their current status, or return VM runtime status.

---

**PowerShell — Restore a soft-deleted backup item**

```pwsh
Undo-AzRecoveryServicesBackupItemDeletion
```

**Parameters:** None shown in the source.

---

**PowerShell — List or retrieve backup and restore jobs**

```pwsh
Get-AzRecoveryServicesBackupJob
```

**Parameters:** None shown in the source.

---

#### Site Recovery

**PowerShell**

**PowerShell — Create a Site Recovery fabric that represents the recovery infrastructure**

```pwsh
New-AzRecoveryServicesAsrFabric
```

**Parameters:** None shown in the source.

---

**PowerShell — Map Site Recovery protection containers using a replication policy**

```pwsh
New-AzRecoveryServicesAsrProtectionContainerMapping
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a Site Recovery policy with 24-hour recovery point retention and four-hour application-consistent snapshots**

```pwsh
New-AzRecoveryServicesAsrPolicy -AzureToAzure -RecoveryPointRetentionInHours 24 -ApplicationConsistentSnapshotFrequencyInHours 4
```

**Parameters and arguments:**

- `-AzureToAzure` — Use Azure-to-Azure disaster recovery.
- `-RecoveryPointRetentionInHours` — Number of hours to keep Site Recovery recovery points.
- `-ApplicationConsistentSnapshotFrequencyInHours` — Time between application-consistent recovery snapshots, in hours.

---

**PowerShell — Enable replication for a protected workload in Site Recovery**

```pwsh
New-AzRecoveryServicesAsrReplicationProtectedItem
```

**Parameters:** None shown in the source.

---

**PowerShell — Test Site Recovery failover without switching the production workload**

```pwsh
Start-AzRecoveryServicesAsrTestFailoverJob
```

**Parameters:** None shown in the source.

---

**PowerShell — Start an unplanned failover using Azure Site Recovery**

```pwsh
Start-AzRecoveryServicesAsrUnplannedFailoverJob -Direction PrimaryToRecovery
```

**Parameters:** `-Direction` — Direction in which Site Recovery failover will run.

---

**PowerShell — Commit a successful Site Recovery failover**

```pwsh
Start-AzRecoveryServicesAsrCommitFailoverJob
```

**Parameters:** None shown in the source.

---

**PowerShell — Change the replication direction of a protected workload**

```pwsh
Update-AzRecoveryServicesAsrProtectionDirection
```

**Parameters:** None shown in the source.

---

**PowerShell — Create a Site Recovery policy with 24-hour recovery point retention**

```pwsh
New-AzRecoveryServicesAsrPolicy -AzureToAzure -RecoveryPointRetentionInHours 24
```

**Parameters and arguments:**

- `-AzureToAzure` — Use Azure-to-Azure disaster recovery.
- `-RecoveryPointRetentionInHours` — Number of hours to keep Site Recovery recovery points.

---

**PowerShell — Start an unplanned failover using Azure Site Recovery**

```pwsh
Start-AzRecoveryServicesAsrUnplannedFailoverJob
```

**Parameters:** None shown in the source.

---
