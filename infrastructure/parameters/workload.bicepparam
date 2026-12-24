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

// Set true only once app-service-plan.bicep has been integrated into main.bicep.

param tagResourceGroup = {
  Project: 'p01-web'
  Environment: 'Lab'
  Owner: 'IT'
  CostCenter: 'IT-001'
}
