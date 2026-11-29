@description('Backend App Service name.')
param appName string = 'medicore-backend'

@description('Deployment region.')
param location string = 'spaincentral'

@description('Resource ID of an existing Linux App Service Plan.')
param appServicePlanId string

// FastAPI application
resource backend 'Microsoft.Web/sites@2024-11-01' = {
  name: appName
  location: location
  kind: 'app,linux'

  properties: {
    enabled: true
    serverFarmId: appServicePlanId
    reserved: true
    httpsOnly: true
    publicNetworkAccess: 'Enabled'

    siteConfig: {
      linuxFxVersion: 'PYTHON|3.12'
      appCommandLine: 'python -m uvicorn main:app --host 0.0.0.0 --port 8000'
      alwaysOn: false
      minTlsVersion: '1.2'
      ftpsState: 'Disabled'

      appSettings: [
        {
          name: 'SCM_DO_BUILD_DURING_DEPLOYMENT'
          value: 'true'
        }
      ]
    }
  }
}

// Disable FTP basic authentication
resource ftpPolicy 'Microsoft.Web/sites/basicPublishingCredentialsPolicies@2024-11-01' = {
  parent: backend
  name: 'ftp'
  properties: {
    allow: false
  }
}

// Disable SCM basic authentication
resource scmPolicy 'Microsoft.Web/sites/basicPublishingCredentialsPolicies@2024-11-01' = {
  parent: backend
  name: 'scm'
  properties: {
    allow: false
  }
}

// Outputs
output backendId string = backend.id
output backendName string = backend.name
output backendFqdn string = backend.properties.defaultHostName
output backendUrl string = 'https://${backend.properties.defaultHostName}'
