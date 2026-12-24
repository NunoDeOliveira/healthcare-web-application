@description('Application Gateway name')
param applicationGateways_app_gw_name string = 'app-gw'

@description('Existing virtual network resource ID')
param virtualNetworks_medicore_vnet_externalid string

@description('Existing public IP resource ID')
param publicIPAddresses_public_ip_agw_externalid string

@description('Resource ID of the user-assigned managed identity')
param managedIdentityId string

@description('Versionless Key Vault secret URI containing the TLS certificate')
@secure()
param certificateSecretId string

@description('Default hostname of the frontend App Service')
param frontendFqdn string

@description('Private IP of the backend VM')
param backendPrivateIp string = '10.0.1.84'

// Application Gateway resource ID.
// Using resourceId() avoids referencing the resource from its own declaration.
var appGwId = resourceId('Microsoft.Network/applicationGateways', applicationGateways_app_gw_name)

resource applicationGateways_app_gw_name_resource 'Microsoft.Network/applicationGateways@2025-09-01' = {
  name: applicationGateways_app_gw_name
  location: 'spaincentral'

  zones: [
    '1'
    '2'
    '3'
  ]

  // Managed Identity for Key Vault certificate access
  identity: {
    type: 'UserAssigned'
    userAssignedIdentities: {
      '${managedIdentityId}': {}
    }
  }

  properties: {
    sku: {
      name: 'Standard_v2'
      tier: 'Standard_v2'
      family: 'Generation_1'
    }

    gatewayIPConfigurations: [
      {
        name: 'appGatewayIpConfig'
        id: '${appGwId}/gatewayIPConfigurations/appGatewayIpConfig'
        properties: {
          subnet: {
            id: '${virtualNetworks_medicore_vnet_externalid}/subnets/${applicationGateways_app_gw_name}-subnet'
          }
        }
      }
    ]

    // TLS certificate stored in Azure Key Vault
    sslCertificates: [
      {
        name: 'cert-medicarecore'
        id: '${appGwId}/sslCertificates/cert-medicarecore'
        properties: {
          keyVaultSecretId: certificateSecretId
        }
      }
    ]

    trustedRootCertificates: []
    trustedClientCertificates: []
    sslProfiles: []

    frontendIPConfigurations: [
      {
        name: 'appGwPublicFrontendIpIPv4'
        id: '${appGwId}/frontendIPConfigurations/appGwPublicFrontendIpIPv4'
        properties: {
          privateIPAllocationMethod: 'Dynamic'
          publicIPAddress: {
            id: publicIPAddresses_public_ip_agw_externalid
          }
        }
      }
    ]

    frontendPorts: [
      {
        name: 'port_443'
        id: '${appGwId}/frontendPorts/port_443'
        properties: {
          port: 443
        }
      }
      {
        name: 'port_80'
        id: '${appGwId}/frontendPorts/port_80'
        properties: {
          port: 80
        }
      }
    ]

    backendAddressPools: [
      {
        name: 'pool-frontend'
        id: '${appGwId}/backendAddressPools/pool-frontend'
        properties: {
          backendAddresses: [
            {
              fqdn: frontendFqdn
            }
          ]
        }
      }
      {
        name: 'pool-backend'
        id: '${appGwId}/backendAddressPools/pool-backend'
        properties: {
          backendAddresses: [
            {
              ipAddress: backendPrivateIp
            }
          ]
        }
      }
    ]

    loadDistributionPolicies: []

    backendHttpSettingsCollection: [
      {
        name: 'settings-frontend'
        id: '${appGwId}/backendHttpSettingsCollection/settings-frontend'
        properties: {
          port: 443
          protocol: 'Https'
          cookieBasedAffinity: 'Disabled'
          pickHostNameFromBackendAddress: true
          dedicatedBackendConnection: false
          validateCertChainAndExpiry: true
          validateSNI: true
          requestTimeout: 20
        }
      }
      {
        name: 'settings-backend'
        id: '${appGwId}/backendHttpSettingsCollection/settings-backend'
        properties: {
          port: 80
          protocol: 'Http'
          cookieBasedAffinity: 'Disabled'
          pickHostNameFromBackendAddress: false
          dedicatedBackendConnection: false
          validateCertChainAndExpiry: true
          validateSNI: true
          requestTimeout: 20
          probe: {
            id: '${appGwId}/probes/probe-backend'
          }
        }
      }
    ]

    backendSettingsCollection: []

    httpListeners: [
      {
        name: 'listener-https'
        id: '${appGwId}/httpListeners/listener-https'
        properties: {
          frontendIPConfiguration: {
            id: '${appGwId}/frontendIPConfigurations/appGwPublicFrontendIpIPv4'
          }
          frontendPort: {
            id: '${appGwId}/frontendPorts/port_443'
          }
          protocol: 'Https'
          sslCertificate: {
            id: '${appGwId}/sslCertificates/cert-medicarecore'
          }
          hostNames: []
          requireServerNameIndication: false
          customErrorConfigurations: []
        }
      }
      {
        name: 'listener-http'
        id: '${appGwId}/httpListeners/listener-http'
        properties: {
          frontendIPConfiguration: {
            id: '${appGwId}/frontendIPConfigurations/appGwPublicFrontendIpIPv4'
          }
          frontendPort: {
            id: '${appGwId}/frontendPorts/port_80'
          }
          protocol: 'Http'
          hostNames: []
          requireServerNameIndication: false
        }
      }
    ]

    listeners: []

    urlPathMaps: [
      {
        name: 'map-medicarecore'
        id: '${appGwId}/urlPathMaps/map-medicarecore'
        properties: {
          defaultBackendAddressPool: {
            id: '${appGwId}/backendAddressPools/pool-frontend'
          }
          defaultBackendHttpSettings: {
            id: '${appGwId}/backendHttpSettingsCollection/settings-frontend'
          }

          pathRules: [
            {
              name: 'route-api'
              id: '${appGwId}/urlPathMaps/map-medicarecore/pathRules/route-api'
              properties: {
                paths: [
                  '/api'
                  '/api/*'
                ]
                backendAddressPool: {
                  id: '${appGwId}/backendAddressPools/pool-backend'
                }
                backendHttpSettings: {
                  id: '${appGwId}/backendHttpSettingsCollection/settings-backend'
                }
              }
            }
          ]
        }
      }
    ]

    requestRoutingRules: [
      {
        name: 'rule-medicarecore'
        id: '${appGwId}/requestRoutingRules/rule-medicarecore'
        properties: {
          ruleType: 'PathBasedRouting'
          priority: 100
          httpListener: {
            id: '${appGwId}/httpListeners/listener-https'
          }
          urlPathMap: {
            id: '${appGwId}/urlPathMaps/map-medicarecore'
          }
        }
      }
      {
        name: 'rule-http-redirect'
        id: '${appGwId}/requestRoutingRules/rule-http-redirect'
        properties: {
          ruleType: 'Basic'
          priority: 200
          httpListener: {
            id: '${appGwId}/httpListeners/listener-http'
          }
          redirectConfiguration: {
            id: '${appGwId}/redirectConfigurations/redirect-https'
          }
        }
      }
    ]

    routingRules: []

    // Health probe for the FastAPI backend.
    probes: [
      {
        name: 'probe-backend'
        id: '${appGwId}/probes/probe-backend'
        properties: {
          protocol: 'Http'
          host: backendPrivateIp
          path: '/health'
          interval: 30
          timeout: 20
          unhealthyThreshold: 3
          match: {
            statusCodes: [
              '200-399'
            ]
          }
        }
      }
    ]

    rewriteRuleSets: []

    redirectConfigurations: [
      {
        name: 'redirect-https'
        id: '${appGwId}/redirectConfigurations/redirect-https'
        properties: {
          redirectType: 'Permanent'
          targetListener: {
            id: '${appGwId}/httpListeners/listener-https'
          }
          includePath: true
          includeQueryString: true
          requestRoutingRules: [
            {
              id: '${appGwId}/requestRoutingRules/rule-http-redirect'
            }
          ]
        }
      }
    ]

    privateLinkConfigurations: []
    entraJWTValidationConfigs: []

    enableHttp2: true
    enableFips: false

    autoscaleConfiguration: {
      minCapacity: 0
      maxCapacity: 2
    }
  }
}
