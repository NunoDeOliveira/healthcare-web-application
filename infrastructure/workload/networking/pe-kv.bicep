@description('Private Endpoint name')
param privateEndpointName string = 'pe-kv'

@description('Azure region')
param location string = 'spaincentral'

@description('Key Vault name')
param keyVaultName string = 'kv-medicarecore'

@description('Key Vault resource group')
param keyVaultResourceGroup string = 'rg-medicore-sec'

@description('Virtual network name')
param vnetName string = 'medicore-vnet'

@description('Private Endpoint subnet name')
param subnetName string = 'pe-subnet'

@description('Existing Private Link connection name')
param connectionName string = 'pe-kv_5c14459a-46df-423a-922b-5538764fc035'

@description('Private DNS zone name')
param privateDnsZoneName string = 'privatelink.vaultcore.azure.net'

@description('Private DNS zone group name')
param dnsZoneGroupName string = 'default'

@description('Private DNS zone configuration name')
param dnsZoneConfigName string = 'privatelink.vaultcore.azure.net'

// Existing Key Vault
resource keyVault 'Microsoft.KeyVault/vaults@2025-05-01' existing = {
  name: keyVaultName
  scope: resourceGroup(keyVaultResourceGroup)
}

// Existing virtual network
resource vnet 'Microsoft.Network/virtualNetworks@2025-09-01' existing = {
  name: vnetName
}

// Existing subnet
resource subnet 'Microsoft.Network/virtualNetworks/subnets@2025-09-01' existing = {
  parent: vnet
  name: subnetName
}

// Existing Private DNS Zone
resource privateDnsZone 'Microsoft.Network/privateDnsZones@2024-06-01' existing = {
  name: privateDnsZoneName
}

// Private Endpoint
resource privateEndpoint 'Microsoft.Network/privateEndpoints@2025-09-01' = {
  name: privateEndpointName
  location: location

  properties: {
    subnet: {
      id: subnet.id
    }

    privateLinkServiceConnections: [
      {
        name: connectionName
        properties: {
          privateLinkServiceId: keyVault.id

          groupIds: [
            'vault'
          ]
        }
      }
    ]

    ipVersionType: 'IPv4'
  }
}

// Private DNS Zone Group
resource privateDnsZoneGroup 'Microsoft.Network/privateEndpoints/privateDnsZoneGroups@2025-05-01' = {
  parent: privateEndpoint
  name: dnsZoneGroupName

  properties: {
    privateDnsZoneConfigs: [
      {
        name: dnsZoneConfigName
        properties: {
          privateDnsZoneId: privateDnsZone.id
        }
      }
    ]
  }
}

// Outputs
output privateEndpointId string = privateEndpoint.id
output privateEndpointName string = privateEndpoint.name
output privateDnsZoneGroupId string = privateDnsZoneGroup.id
