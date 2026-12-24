@description('Resource ID de la NIC creada por Bicep')
param backendNicId string

@description('Contenido de la clave pública SSH del administrador')
param sshPublicKey string

param location string = 'spaincentral'
param vmName string = 'vm-medicore-backend'

resource vm 'Microsoft.Compute/virtualMachines@2026-04-01' = {
  name: vmName
  location: location

  zones: [
    '2'
  ]

  identity: {
    type: 'SystemAssigned'
  }

  properties: {
    hardwareProfile: {
      vmSize: 'Standard_B2ls_v2'
    }

    storageProfile: {
      imageReference: {
        publisher: 'Canonical'
        offer: 'ubuntu-24_04-lts'
        sku: 'server'
        version: 'latest'
      }

      osDisk: {
        name: '${vmName}-osdisk'
        createOption: 'FromImage'
        deleteOption: 'Delete'
        diskSizeGB: 30
        caching: 'ReadWrite'

        managedDisk: {
          storageAccountType: 'StandardSSD_LRS'
        }
      }
    }

    osProfile: {
      customData: loadFileAsBase64('cloud-init.yaml')
      computerName: vmName
      adminUsername: 'azureuser'

      linuxConfiguration: {
        disablePasswordAuthentication: true

        ssh: {
          publicKeys: [
            {
              path: '/home/azureuser/.ssh/authorized_keys'
              keyData: sshPublicKey
            }
          ]
        }
      }
    }

    networkProfile: {
      networkInterfaces: [
        {
          id: backendNicId
          properties: {
            primary: true
          }
        }
      ]
    }
  }
}

output vmId string = vm.id
output principalId string = vm.identity.principalId
