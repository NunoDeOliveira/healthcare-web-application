# Verificación de Application Gateway y Azure Key Vault

**Proyecto:** MediCareCore  
**Objetivo:** comprobar el estado de la integración del certificado TLS de Key Vault con Application Gateway.  
**Tipo de operaciones:** consultas de solo lectura (no inician ni modifican recursos).

> **Importante:** estas comprobaciones permiten verificar recursos y configuración, pero no demuestran por sí solas que Application Gateway haya descargado el certificado ni que HTTPS funcione extremo a extremo. Esa prueba se realizará después del despliegue de la integración.

## 1. Key Vault: configuración y seguridad

Comprobar que Key Vault existe, tiene RBAC habilitado y mantiene las restricciones de red.

```bash
az keyvault show \
  -g rg-medicore-sec \
  -n kv-medicarecore \
  --query "{name:name,provisioningState:properties.provisioningState,rbac:properties.enableRbacAuthorization,publicNetworkAccess:properties.publicNetworkAccess,networkAcls:properties.networkAcls}" \
  -o json
```

**Resultado esperado:** `rbac: true` y `networkAcls.defaultAction: Deny`.

## 2. Certificado TLS almacenado en Key Vault

```bash
az keyvault certificate show \
  --vault-name kv-medicarecore \
  --name cert-medicarecore \
  --query "{name:name,enabled:attributes.enabled,expires:attributes.expires,secretId:sid}" \
  -o json
```

**Resultado esperado:** certificado habilitado, caducidad en febrero de 2027 y un `secretId`.

Esto comprueba el certificado almacenado, **no que Application Gateway ya lo esté utilizando**.

> Si aparece `403 Forbidden`, revisar los permisos del usuario y las restricciones de red de Key Vault antes de concluir que el certificado no existe.

## 3. Private Endpoint: conexión privada con Key Vault

```bash
az network private-endpoint show \
  -g rg-medicore-net \
  -n pe-kv \
  --query "{name:name,state:provisioningState,connections:privateLinkServiceConnections[].{state:privateLinkServiceConnectionState.status,resource:privateLinkServiceId},dns:customDnsConfigs}" \
  -o json
```

**Resultado esperado:** `Succeeded`, conexión `Approved` y referencia a `kv-medicarecore`.

## 4. DNS privado: zona, asociación y dirección IP

### 4.1. Comprobar el grupo DNS del Private Endpoint

```bash
az network private-endpoint dns-zone-group show \
  -g rg-medicore-net \
  --endpoint-name pe-kv \
  -n default \
  --query "{name:name,state:provisioningState,configurations:privateDnsZoneConfigs}" \
  -o json
```

**Resultado esperado:** grupo DNS creado y asociado a `privatelink.vaultcore.azure.net`.

### 4.2. Comprobar la dirección privada de Key Vault

```bash
az network private-dns record-set a show \
  -g rg-medicore-net \
  -z privatelink.vaultcore.azure.net \
  -n kv-medicarecore \
  --query "{name:name,addresses:aRecords[].ipv4Address}" \
  -o json
```

**Resultado esperado:** `10.0.1.68` (IP asignada al Private Endpoint durante la última comprobación).

### 4.3. Comprobar la asociación de la zona DNS a la VNet

```bash
az network private-dns link vnet list \
  -g rg-medicore-net \
  -z privatelink.vaultcore.azure.net \
  --query "[].{name:name,vnet:virtualNetwork.id,state:virtualNetworkLinkState}" \
  -o table
```

**Resultado esperado:** vínculo con `medicore-vnet`.

Estos comandos comprueban la **configuración** del DNS privado. Para demostrar la resolución real, hay que consultar el nombre desde un recurso conectado a la VNet.

## 5. Identidad administrada `id-app-gw-kv`

```bash
az identity show \
  -g rg-medicore-sec \
  -n id-app-gw-kv \
  --query "{name:name,principalId:principalId,clientId:clientId,id:id}" \
  -o json
```

**Resultado esperado:** identidad existente con valores `principalId` y `clientId`.

## 6. RBAC: permisos de la identidad sobre Key Vault

Primero, recuperar los identificadores:

```bash
PRINCIPAL_ID=$(az identity show \
  -g rg-medicore-sec \
  -n id-app-gw-kv \
  --query principalId -o tsv)

KV_ID=$(az keyvault show \
  -g rg-medicore-sec \
  -n kv-medicarecore \
  --query id -o tsv)
```

Después, consultar los permisos:

```bash
az role assignment list \
  --assignee-object-id "$PRINCIPAL_ID" \
  --scope "$KV_ID" \
  --include-inherited \
  --query "[].{role:roleDefinitionName,scope:scope}" \
  -o table
```

**Resultado esperado:** `Key Vault Secrets User` asignado en el ámbito de `kv-medicarecore`.

Esto demuestra la **asignación de permisos**, pero no una lectura efectiva del certificado.

## 7. Application Gateway: estado e identidad asociada

```bash
az network application-gateway show \
  -g rg-medicore-net \
  -n app-gw \
  --query "{name:name,state:operationalState,provisioningState:provisioningState,identity:identity}" \
  -o json
```

**Resultado esperado antes del despliegue de la integración:**

- `state: Stopped`.
- `identity: null` o ausencia de `id-app-gw-kv`, ya que la modificación aún no se había aplicado.

## 8. Application Gateway: origen del certificado TLS

```bash
az network application-gateway ssl-cert show \
  -g rg-medicore-net \
  --gateway-name app-gw \
  -n cert-medicarecore \
  --query "{name:name,keyVaultSecretId:keyVaultSecretId}" \
  -o json
```

**Resultado esperado antes del despliegue:** `keyVaultSecretId: null`, porque Application Gateway todavía utilizaba un PFX cargado directamente.

**Resultado esperado después del despliegue:**

```text
https://kv-medicarecore.vault.azure.net/secrets/cert-medicarecore
```

## 9. Verificar el listener HTTPS

```bash
az network application-gateway http-listener show \
  -g rg-medicore-net \
  --gateway-name app-gw \
  -n listener-https \
  --query "{name:name,protocol:protocol,certificate:sslCertificate.id}" \
  -o json
```

**Resultado esperado:** protocolo `Https` y referencia a `cert-medicarecore`.


