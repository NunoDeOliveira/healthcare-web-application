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

module nsgDiag './networking/nsg-diag.bicep' = {
  name: 'deploy-nsg-diag'
  scope: rgNetwork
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
    nsgDiag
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
// Application - App Services F1
//=======================================//

// Resource group created previously
resource rgAppF1 'Microsoft.Resources/resourceGroups@2025-04-01' existing = {
  name: 'rg-medicarecore-app'
}

// Existing Linux F1 App Service Plan
resource planF1 'Microsoft.Web/serverfarms@2024-11-01' existing = {
  name: 'ASP-rgmedicarecoreapp-91fa'
  scope: rgAppF1
}

// Frontend F1
module frontendF1 './application2/frontend-f1.bicep' = {
  name: 'deploy-medicore-frontend-f1'
  scope: rgAppF1

  params: {
    appName: 'medicore-frontend'
    location: resourceGroupLocation
    appServicePlanId: planF1.id
  }
}

// Backend F1
module backendF1 './application2/backend-f1.bicep' = {
  name: 'deploy-medicore-backend-f1'
  scope: rgAppF1

  params: {
    appName: 'medicore-backend'
    location: resourceGroupLocation
    appServicePlanId: planF1.id
  }
}
////////////////////////////////////////////////////



/*
//=======================================//
// Security - Azure Key Vault
//=======================================//

module keyVault '../foundation/security/key-vault.bicep' = {
  name: 'deploy-medicore-key-vault'
  scope: rgSecurity

  params: {
    keyVaultName: 'kv-medicarecore'
    location: resourceGroupLocation
  }
}
*/

/*
//=======================================//
// Application - App Service Plan
//=======================================//

module appServicePlan './application/app-service-plan.bicep' = {
  name: 'deploy-app-service-plan'
  scope: rgApp

  params: {
    location: resourceGroupLocation
  }
}

//=======================================//
// Application - Frontend
//=======================================//

module frontend './application/app-service-frontend.bicep' = {
  name: 'deploy-medicore-frontend'
  scope: rgApp

  dependsOn: [
    appServicePlan
    vnet
  ]
}

//=======================================//
// Application - Backend
//=======================================//

module backend './application/app-service-backend.bicep' = {
  name: 'deploy-medicore-backend'
  scope: rgApp

  dependsOn: [
    appServicePlan
    vnet
  ]
} 
*/

//=======================================//
// Application - Azure SQL Database
//=======================================//

module azureSql './application/azure-sql.bicep' = if (deploySql) {
  name: 'deploy-medicore-sql'
  scope: rgApp

  params: {
    location: resourceGroupLocation
    administratorPassword: sqlAdminPassword
  }
}


//===========================================//
// Networking - Private endpoints
//============================================//

module peFrontend './networking/pe-frontend.bicep' = {
  name: 'deploy-pe-frontend'
  scope: rgNetwork
  dependsOn: [
    vnet
    frontend
    privateDns
  ]
}

module peBackend './networking/pe-backend.bicep' = {
  name: 'deploy-pe-backend'
  scope: rgNetwork
  dependsOn: [
    vnet
    backend
    privateDns
  ]
}

module peDb './networking/pe-db.bicep' = if (deploySql) {
  name: 'deploy-pe-db'
  scope: rgNetwork

  dependsOn: [
    vnet
    azureSql
    privateDnsSql
  ]
}

module peKv './networking/pe-kv.bicep' = {
  name: 'deploy-pe-kv'
  scope: rgNetwork

  params: {
    privateEndpointName: 'pe-kv'
    location: resourceGroupLocation
    keyVaultName: 'kv-medicarecore'
    keyVaultResourceGroup: rgSecurity.name
    vnetName: 'medicore-vnet'
    subnetName: 'pe-subnet'
    privateDnsZoneName: 'privatelink.vaultcore.azure.net'
  }

  dependsOn: [
    vnet
    keyVault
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
  }

  dependsOn: [
    vnet
    publicIpAgw
    //peFrontend
    //peBackend
    frontendF1
    backendF1
    peKv
  ]
}






