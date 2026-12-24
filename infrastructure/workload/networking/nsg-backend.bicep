param networkSecurityGroups_nsg_backend_name string = 'nsg-backend'

resource networkSecurityGroups_nsg_backend_name_resource 'Microsoft.Network/networkSecurityGroups@2025-09-01' = {
  name: networkSecurityGroups_nsg_backend_name
  location: 'spaincentral'
  properties: {
    securityRules: []
  }
}
