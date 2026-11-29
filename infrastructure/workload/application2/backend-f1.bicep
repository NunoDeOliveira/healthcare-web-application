@description('Nombre del App Service backend.')
param appName string = 'medicore-backend'

@description('Region de despliegue.')
param location string = 'spaincentral'

@description('Resource ID del App Service Plan Linux.')
param appServicePlanId string

// ============================================================
// Backend: FastAPI + Python 3.12
// ============================================================

resource backend 'Microsoft.Web/sites@2024-11-01' = {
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
      linuxFxVersion: 'PYTHON|3.12'

      // FastAPI startup
      appCommandLine: 'python -m uvicorn main:app --host 0.0.0.0 --port 8000'

      // Compatible with the F1 plan
      alwaysOn: false

      // TLS and FTP
      minTlsVersion: '1.2'
      ftpsState: 'Disabled'

      // Enable dependency installation through Oryx
      appSettings: [
        {
          name: 'SCM_DO_BUILD_DURING_DEPLOYMENT'
          value: 'true'
        }
      ]
    }
  }
}

// ============================================================
// Disable basic authentication for FTP publishing
// ============================================================

resource ftpPolicy 'Microsoft.Web/sites/basicPublishingCredentialsPolicies@2024-11-01' = {
  parent: backend
  name: 'ftp'

  properties: {
    allow: false
  }
}

// ============================================================
// Disable basic authentication for SCM publishing
// ============================================================

resource scmPolicy 'Microsoft.Web/sites/basicPublishingCredentialsPolicies@2024-11-01' = {
  parent: backend
  name: 'scm'

  properties: {
    allow: false
  }
}

// ============================================================
// Outputs
// ============================================================

output backendId string = backend.id

output backendName string = backend.name

output backendFqdn string = backend.properties.defaultHostName

output backendUrl string = 'https://${backend.properties.defaultHostName}'
