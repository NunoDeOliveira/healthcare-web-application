@allowed(['F1', 'B1'])
param appServiceSku string

@description('F1 App Service Plan name')
param planName string = 'asp-medicore-f1'

@description('Azure region')
param location string = 'spaincentral'

// Linux Free plan. Does not support VNet integration or private endpoints.
resource plan 'Microsoft.Web/serverfarms@2024-11-01' = {
  name: planName
  location: location
  kind: 'linux'
  properties: {
    reserved: true
  }
  sku: {
    name: appServiceSku
  }
}

output appServicePlanId string = plan.id
