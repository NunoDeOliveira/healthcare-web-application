param sshSourceCidr string
param backendPrivateIp string = '10.0.1.84'

resource nsgBackend 'Microsoft.Network/networkSecurityGroups@2025-09-01' = {
  name: 'nsg-backend'
  location: 'spaincentral'

  properties: {
    securityRules: [
      {
        name: 'Allow-SSH-Temporary'
        properties: {
          priority: 100
          direction: 'Inbound'
          access: 'Allow'
          protocol: 'Tcp'
          sourceAddressPrefix: sshSourceCidr
          sourcePortRange: '*'
          destinationAddressPrefix: backendPrivateIp
          destinationPortRange: '22'
        }
      }
      {
        name: 'Allow-AppGateway-HTTP'
        properties: {
          priority: 110
          direction: 'Inbound'
          access: 'Allow'
          protocol: 'Tcp'
          sourceAddressPrefix: '10.0.0.0/24'
          sourcePortRange: '*'
          destinationAddressPrefix: backendPrivateIp
          destinationPortRange: '80'
        }
      }
    ]
  }
}
