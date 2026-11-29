@description('Azure Key Vault name')
param keyVaultName string = 'kv-medicarecore'

@description('Azure deployment region')
param location string = 'spaincentral'

// Azure Key Vault
resource keyVault 'Microsoft.KeyVault/vaults@2025-05-01' = {
  name: keyVaultName
  location: location

  properties: {
    sku: {
      family: 'A'
      name: 'standard'
    }

    tenantId: tenant().tenantId

    // Identity and access control
    enableRbacAuthorization: true
    accessPolicies: []

    // Resource access
    enabledForDeployment: false
    enabledForDiskEncryption: false
    enabledForTemplateDeployment: false

    // Recovery
    enableSoftDelete: true
    softDeleteRetentionInDays: 7

    // Network security
    publicNetworkAccess: 'Enabled'

    networkAcls: {
      bypass: 'AzureServices'
      defaultAction: 'Deny'
      ipRules: []
      virtualNetworkRules: []
    }
  }
}

// Outputs for main.bicep
output keyVaultId string = keyVault.id
output keyVaultName string = keyVault.name
output keyVaultUri string = keyVault.properties.vaultUri
