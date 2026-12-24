targetScope = 'subscription'

// Parameters
param resourceGroupLocation string = 'spaincentral'

param rgAppName string = 'rg-medicore-app'
param rgNetworkName string = 'rg-medicore-net'
param rgMonitorName string = 'rg-medicore-monitor'
param rgSecurityName string = 'rg-medicore-sec'

// Sql parameter
@description('Enable Azure SQL deployment')
param deploySql bool = true

@secure()
@description('Azure SQL administrator password')
param sqlAdminPassword string = ''

@description('Resource ID of the Application Gateway managed identity')
param managedIdentityId string

@secure()
@description('Key Vault secret URI for the TLS certificate')
param certificateSecretId string

param sshSourceCidr string
param sshPublicKey string
param appServiceSku string
param frontendName string
param sqlServerName string
param keyVaultName string
param sqlEntraAdmin object

// Tags parameters
param tagResourceGroup object = {
  Project: 'p01-web'
  Environment: 'Lab'
  Owner: 'IT'
  CostCenter: 'IT-001'
}

//=======================================//
// Resource Groups
//=======================================//

resource rgApp 'Microsoft.Resources/resourceGroups@2025-04-01' = {
  name: rgAppName
  location: resourceGroupLocation
  tags: tagResourceGroup
}

resource rgNetwork 'Microsoft.Resources/resourceGroups@2025-04-01' = {
  name: rgNetworkName
  location: resourceGroupLocation
  tags: tagResourceGroup
}

resource rgMonitor 'Microsoft.Resources/resourceGroups@2025-04-01' = {
  name: rgMonitorName
  location: resourceGroupLocation
  tags: tagResourceGroup
}

resource rgSecurity 'Microsoft.Resources/resourceGroups@2025-04-01' = {
  name: rgSecurityName
  location: resourceGroupLocation
  tags: tagResourceGroup
}

//=======================================//
// Networking - Network Security Groups
//=======================================//

module nsgAppGw './networking/nsg-app-gw.bicep' = {
  name: 'deploy-nsg-app-gw'
  scope: rgNetwork
}

module nsgAppInt './networking/nsg-app-int.bicep' = {
  name: 'deploy-nsg-app-int'
  scope: rgNetwork
}

module nsgPe './networking/nsg-pe.bicep' = {
  name: 'deploy-nsg-pe'
  scope: rgNetwork
}

module nsgBackend './networking/nsg-backend.bicep' = {
  name: 'deploy-nsg-backend'
  scope: rgNetwork
  params: {
    sshSourceCidr: sshSourceCidr
  }
}

//=======================================//
// Networking - Virtual Network
//=======================================//

module vnet './networking/vnet.bicep' = {
  name: 'deploy-medicore-vnet'
  scope: rgNetwork

  params: {
    location: resourceGroupLocation
  }

  dependsOn: [
    nsgAppGw
    nsgAppInt
    nsgPe
    nsgBackend
  ]
}

//=======================================//
// Networking - Private DNS Zone
//=======================================//

module privateDns './networking/private-dns-app.bicep' = {
  name: 'deploy-medicore-private-dns'
  scope: rgNetwork

  dependsOn: [
    vnet
  ]
}

module privateDnsSql './networking/private-dns-sql.bicep' = {
  name: 'deploy-medicore-private-dns-sql'
  scope: rgNetwork

  dependsOn: [
    vnet
  ]
}

//=======================================//
// Networking - Public IP
//=======================================//

module publicIpAgw './networking/public-ip-agw.bicep' = {
  name: 'deploy-public-ip-agw'
  scope: rgNetwork
}

/////////////////////////////////////////////////
//=======================================//
// Application - Frontend F1
//=======================================//

// Resource group created previously
// The F1 plan is created by the workload, not referenced as 'existing'.
module appServicePlanF1 './application/app-service-plan.bicep' = {
  name: 'deploy-app-service-plan-f1'
  scope: rgApp
  params: {
    appServiceSku: appServiceSku
    location: resourceGroupLocation
  }
}

// Use the reusable frontend module (no old Plan ID or generated hostnames).
module frontend './application/app-service-frontend.bicep' = {
  name: 'deploy-medicore-frontend'
  scope: rgApp
  params: {
    appName: frontendName
    location: resourceGroupLocation
    appServicePlanId: appServicePlanF1.outputs.appServicePlanId
  }
}


//=======================================//
// Application - Azure SQL Database
//=======================================//

module azureSql './application/azure-sql.bicep' = if (deploySql) {
  name: 'deploy-medicore-sql'
  scope: rgApp

  params: {
    location: resourceGroupLocation
    administratorPassword: sqlAdminPassword
    servers_sql_medicore_name: sqlServerName
    entraAdmin: sqlEntraAdmin
  }
}

//===========================================//
// Networking - Private endpoints
//============================================//

// peFrontend disabled: F1 does not support App Service Private Endpoint.

module peDb './networking/pe-db.bicep' = if (deploySql) {
  name: 'deploy-pe-db'


  scope: rgNetwork
  params: {
    servers_sql_medicore_externalid: azureSql!.outputs.sqlServerId
  }

  dependsOn: [
    vnet
    azureSql
    privateDnsSql
  ]
}

module privateDnsKv './networking/private-dns-kv.bicep' = {
  name: 'deploy-private-dns-kv'
  scope: rgNetwork
  dependsOn: [
    vnet
  ]
}

module peKv './networking/pe-kv.bicep' = {
  name: 'deploy-pe-kv'
  scope: rgNetwork

  params: {
    privateEndpointName: 'pe-kv'
    location: resourceGroupLocation
    keyVaultName: keyVaultName
    keyVaultResourceGroup: rgSecurity.name
    vnetName: 'medicore-vnet'
    subnetName: 'pe-subnet'
    privateDnsZoneName: 'privatelink.vaultcore.azure.net'
  }

  dependsOn: [
    vnet
    privateDnsKv
    //keyVault
  ]
}

//=======================================//
// Networking - Application Gateway
//=======================================//

module applicationGateway './networking/app-gw.bicep' = {
  name: 'deploy-application-gateway'
  scope: rgNetwork

  params: {
    managedIdentityId: managedIdentityId
    certificateSecretId: certificateSecretId
    frontendFqdn: frontend.outputs.frontendFqdn
    virtualNetworks_medicore_vnet_externalid: vnet.outputs.vnetId
    publicIPAddresses_public_ip_agw_externalid: publicIpAgw.outputs.publicIpId
    backendPrivateIp: backendNic.outputs.privateIpAddress
  }

  dependsOn: [
    vnet
    publicIpAgw
    //peFrontend
    //peBackend
    frontend
    peKv
  ]
}

// Backend network interface
module backendNic './application/nic-backend.bicep' = {
  name: 'deploy-backend-nic'
  scope: rgApp
  params: {
    location: resourceGroupLocation
    subnetId: vnet.outputs.backendSubnetId
  }
}

// Backend virtual machine
module backendVm './application/vm-backend.bicep' = {
  name: 'deploy-backend-vm'
  scope: rgApp
  params: {
    location: resourceGroupLocation
    backendNicId: backendNic.outputs.nicId
    sshPublicKey: sshPublicKey
  }
}
