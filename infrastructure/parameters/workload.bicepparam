using '../workload/main.bicep'

// MediCore workload deployment settings
param resourceGroupLocation = 'spaincentral'
param rgAppName = 'rg-medicore-app'
param rgNetworkName = 'rg-medicore-net'
param rgMonitorName = 'rg-medicore-monitor'
param deploySql = true
param sqlAdminPassword = readEnvironmentVariable('MEDICORE_SQL_ADMIN_PASSWORD', '')
param managedIdentityId = readEnvironmentVariable('MEDICORE_MANAGED_IDENTITY_ID')
param certificateSecretId = readEnvironmentVariable('MEDICORE_CERTIFICATE_SECRET_ID')
param sshSourceCidr = readEnvironmentVariable('MEDICORE_SSH_CIDR')

// Set true only once app-service-plan.bicep has been integrated into main.bicep.

param tagResourceGroup = {
  Project: 'p01-web'
  Environment: 'Lab'
  Owner: 'IT'
  CostCenter: 'IT-001'
}

param sshPublicKey = readEnvironmentVariable('MEDICORE_SSH_PUBLIC_KEY')

param sqlEntraAdmin = json(readEnvironmentVariable('MEDICORE_SQL_ENTRA_ADMIN'))

param appServiceSku = readEnvironmentVariable('APP_SERV')

param frontendName = readEnvironmentVariable('FRONTEND_NAME')

param sqlServerName = readEnvironmentVariable('SQL_SERVER_NAME')

param keyVaultName = readEnvironmentVariable('KV_NAME')
