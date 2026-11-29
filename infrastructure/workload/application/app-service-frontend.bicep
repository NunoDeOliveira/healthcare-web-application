@description('Frontend App Service name.')
param appName string = 'medicore-frontend'

@description('Deployment region.')
param location string = 'spaincentral'

@description('Resource ID of an existing Linux App Service Plan.')
param appServicePlanId string

// ============================================================
// Frontend: Node.js 22 LTS
// ============================================================

resource frontend 'Microsoft.Web/sites@2024-11-01' = {
  name: appName
  location: location
  kind: 'app,linux'

  properties: {
    enabled: true
    serverFarmId: appServicePlanId
    reserved: true

    // Security
    httpsOnly: true
    publicNetworkAccess: 'Enabled'

    // Runtime
    siteConfig: {
      linuxFxVersion: 'NODE|22-lts'
      appCommandLine: 'npm start'

      // Compatible with the F1 plan
      alwaysOn: false

      // TLS and FTP
      minTlsVersion: '1.2'
      ftpsState: 'Disabled'
    }
  }
}

// ============================================================
// Disable FTP basic authentication
// ============================================================

resource ftpPolicy 'Microsoft.Web/sites/basicPublishingCredentialsPolicies@2024-11-01' = {
  parent: frontend
  name: 'ftp'

  properties: {
    allow: false
  }
}

// ============================================================
// Disable SCM basic authentication
// ============================================================

resource scmPolicy 'Microsoft.Web/sites/basicPublishingCredentialsPolicies@2024-11-01' = {
  parent: frontend
  name: 'scm'

  properties: {
    allow: false
  }
}

// ============================================================
// Outputs
// ============================================================

output frontendId string = frontend.id

output frontendName string = frontend.name

output frontendFqdn string = frontend.properties.defaultHostName

output frontendUrl string = 'https://${frontend.properties.defaultHostName}'
