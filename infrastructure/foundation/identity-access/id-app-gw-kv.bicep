@description('Name of the user-assigned managed identity')
param identityName string = 'id-app-gw-kv'

@description('Azure deployment region')
param location string = 'spaincentral'

// Managed identity used by Application Gateway
// to authenticate with Azure Key Vault.
resource managedIdentity 'Microsoft.ManagedIdentity/userAssignedIdentities@2023-01-31' = {
  name: identityName
  location: location
}

// Outputs for other Bicep modules
output identityId string = managedIdentity.id
output principalId string = managedIdentity.properties.principalId
output clientId string = managedIdentity.properties.clientId
