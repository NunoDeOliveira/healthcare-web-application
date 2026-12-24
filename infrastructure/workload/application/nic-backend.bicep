param location string = 'spaincentral'
param subnetId string
param nicName string = 'nic-medicore-backend'
param privateIp string = '10.0.1.84'

resource pip 'Microsoft.Network/publicIPAddresses@2024-05-01' = {
  name: 'pip-medicore-backend-temp'
  location: location
  sku: {
    name: 'Standard'
  }
  zones: [
    '2'
  ]
  properties: {
    publicIPAllocationMethod: 'Static'
    publicIPAddressVersion: 'IPv4'
  }
}

resource nic 'Microsoft.Network/networkInterfaces@2024-05-01' = {
  name: nicName
  location: location
  properties: {
    ipConfigurations: [
      {
        name: 'ipconfig1'
        properties: {
          primary: true
          privateIPAddress: privateIp
          privateIPAllocationMethod: 'Static'
          privateIPAddressVersion: 'IPv4'
          subnet: {
            id: subnetId
          }
          publicIPAddress: {
            id: pip.id
          }
        }
      }
    ]
  }
}

output nicId string = nic.id
output publicIpAddress string = pip.properties.ipAddress
output privateIpAddress string = privateIp
