targetScope = 'subscription'

param location string = 'spaincentral'
param keyVaultName string

resource rgSecurity 'Microsoft.Resources/resourceGroups@2024-03-01' = {
  name: 'rg-medicore-sec'
  location: location
  tags: {
    Project: 'p01-web'
    Environment: 'Lab'
    Owner: 'IT'
    CostCenter: 'IT-001'
  }
}

module keyVault './security/key-vault.bicep' = {
  name: 'deploy-key-vault'
  scope: rgSecurity
  params: {
    location: location
    keyVaultName: keyVaultName
  }
}

module identity './identity-access/id-app-gw-kv.bicep' = {
  name: 'deploy-gateway-identity'
  scope: rgSecurity
  params: {
    location: location
  }
}

module permissions './identity-access/rbac-app-gw-kv.bicep' = {
  name: 'deploy-gateway-permissions'
  scope: rgSecurity
  params: {
    keyVaultName: keyVault.outputs.keyVaultName
    principalId: identity.outputs.principalId
  }
}

output keyVaultUri string = keyVault.outputs.keyVaultUri
output managedIdentityId string = identity.outputs.identityId
