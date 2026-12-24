# 

## 1. Configure Aplication Gateway by CLI


---

## 2. Configure Application Gateway Health Probe

### Create the health probe

Crear una sonda de salud para verificar que el backend FastAPI responde correctamente a las peticiones HTTP.

En la terminal de Ubuntu local, ejecutar:

```bash
az network application-gateway probe create \
  -g rg-medicore-net \
  --gateway-name app-gw \
  -n probe-backend \
  --protocol Http \
  --host 10.0.1.84 \
  --path /health \
  --interval 30 \
  --timeout 20 \
  --threshold 3 \
  -o none
```

**Parameters:**

- `--gateway-name`: nombre de Application Gateway.
- `-n`: nombre de la sonda.
- `--protocol`: protocolo HTTP utilizado para comprobar el backend.
- `--host`: dirección privada del backend.
- `--path`: endpoint utilizado para comprobar su disponibilidad.
- `--interval`: intervalo entre comprobaciones, en segundos.
- `--timeout`: tiempo máximo de respuesta.
- `--threshold`: número de comprobaciones fallidas antes de marcarlo como no disponible.

---

### Associate the health probe

Asociar la sonda a la configuración HTTP del backend:

```bash
az network application-gateway http-settings update \
  -g rg-medicore-net \
  --gateway-name app-gw \
  -n settings-backend \
  --probe probe-backend \
  -o none
```

**Parameters:**

- `-n`: configuración HTTP del backend.
- `--probe`: sonda de salud que se asociará.

---

### Verify backend health

Comprobar el estado de los servidores configurados en Application Gateway:

```bash
az network application-gateway show-backend-health \
  -g rg-medicore-net \
  -n app-gw \
  --query "backendAddressPools[].{Pool:backendAddressPool.id,Servidores:backendHttpSettingsCollection[].servers[].{Direccion:address,Estado:health}}" \
  -o json
```

**Expected result:**

```json
{
  "Direccion": "10.0.1.84",
  "Estado": "Healthy"
}
```

---

## 3. Configure DuckDNS Domain

### Register the domain

1. Acceder a `https://www.duckdns.org/domains`.
2. Iniciar sesión.
3. Registrar el subdominio `medicorecare`.
4. Comprobar que aparece entre los dominios de la cuenta.

**Domain name:**

```text
medicorecare.duckdns.org
```

DuckDNS puede asignar inicialmente la IP pública del ordenador local. Debemos sustituirla por la de Application Gateway.

---

### Get Application Gateway Public IP

En la terminal de Ubuntu local:

```bash
az network public-ip show \
  -g rg-medicore-net \
  -n public-ip-agw \
  --query ipAddress -o tsv
```

**IP obtenida durante el despliegue:**

```text
70.156.162.40
```

Esta IP debe comprobarse de nuevo si se destruye y recrea Application Gateway.

---

### Update DuckDNS IP

En la página de DuckDNS:

1. Localizar `medicorecare.duckdns.org`.
2. Introducir `70.156.162.40` en el campo de dirección IP.
3. Pulsar **Update IP**.

Comprobar la resolución DNS desde Ubuntu local:

```bash
dig +short medicorecare.duckdns.org
```

**Expected result:**

```text
70.156.162.40
```

---

## 4. Configure HTTPS Certificate

### Request Let's Encrypt certificate

En la terminal de Ubuntu local, solicitar un certificado mediante Certbot:

```bash
sudo certbot certonly \
  --manual \
  --preferred-challenges dns \
  -d medicorecare.duckdns.org
```

Certbot solicitará crear un registro DNS TXT con estas características:

```text
Record: _acme-challenge.medicorecare.duckdns.org
Value: <valor generado por Certbot>
```

**No pulsar Enter todavía.**

---

### Configure DNS TXT record

Abrir **una segunda terminal de Ubuntu local**, dejando Certbot esperando en la primera.

Introducir el token de la cuenta DuckDNS cuando se solicite:

```bash
read -rsp "Token DuckDNS: " TOKEN
echo
```

Copiar el valor TXT generado por Certbot:

```bash
TXT="VALOR_GENERADO_POR_CERTBOT"
```

Sustituir `VALOR_GENERADO_POR_CERTBOT` por el valor exacto mostrado en la primera terminal.

Actualizar el registro TXT:

```bash
curl -fsSG "https://www.duckdns.org/update" \
  --data-urlencode "domains=medicorecare" \
  --data-urlencode "token=$TOKEN" \
  --data-urlencode "txt=$TXT"
```

**Expected result:**

```text
OK
```

Eliminar las variables de la terminal:

```bash
unset TOKEN TXT
```

---

### Verify DNS TXT record

Comprobar que el registro DNS se ha publicado correctamente:

```bash
dig +short TXT _acme-challenge.medicorecare.duckdns.org @1.1.1.1
```

Comprobar también con Google DNS:

```bash
dig +short TXT _acme-challenge.medicorecare.duckdns.org @8.8.8.8
```

**Expected result:** ambos servidores deben devolver exactamente el valor TXT proporcionado por Certbot.

Cuando esté confirmado, volver a la primera terminal y pulsar **Enter**.

**Expected result:**

```text
Successfully received certificate.
```

El certificado se almacena en:

```text
/etc/letsencrypt/live/medicorecare.duckdns.org/fullchain.pem
/etc/letsencrypt/live/medicorecare.duckdns.org/privkey.pem
```

---

## 5. Import HTTPS Certificate into Azure Key Vault

### Convert certificate to PFX

Application Gateway necesita acceder al certificado y su clave privada. Los importaremos en Azure Key Vault.

En Ubuntu local, preparar un archivo temporal con permisos restringidos:

```bash
sudo install -m 600 /dev/null /tmp/medicorecare.pfx
```

Convertir el certificado a formato PFX:

```bash
sudo openssl pkcs12 -export \
  -out /tmp/medicorecare.pfx \
  -inkey /etc/letsencrypt/live/medicorecare.duckdns.org/privkey.pem \
  -in /etc/letsencrypt/live/medicorecare.duckdns.org/fullchain.pem \
  -passout pass:
```

Permitir que el usuario local pueda importar el archivo:

```bash
sudo chown "$USER" /tmp/medicorecare.pfx
```

---

### Import certificate into Key Vault

Utilizar el Key Vault existente:

```bash
az keyvault certificate import \
  --vault-name kv-medicarecore \
  --name cert-medicorecare \
  --file /tmp/medicorecare.pfx \
  -o none
```

Comprobar que se ha importado:

```bash
az keyvault certificate show \
  --vault-name kv-medicarecore \
  --name cert-medicorecare \
  --query "{Nombre:name,Activo:attributes.enabled}" \
  -o json
```

Eliminar el archivo temporal, que contiene la clave privada:

```bash
rm -f /tmp/medicorecare.pfx
```

---

## 6. Update Application Gateway HTTPS Certificate

### Verify existing SSL certificate

En Ubuntu local, consultar los certificados asociados a Application Gateway:

```bash
az network application-gateway ssl-cert list \
  -g rg-medicore-net \
  --gateway-name app-gw \
  --query "[].{Nombre:name,KeyVault:keyVaultSecretId}" \
  -o table
```

Identificar el certificado utilizado actualmente por el listener HTTPS.

---

### Update SSL certificate

Introducir el nombre del certificado mostrado anteriormente:

```bash
read -rp "Nombre del certificado de Application Gateway: " CERT_AGW
```

Actualizar su referencia para utilizar el nuevo certificado almacenado en Key Vault:

```bash
az network application-gateway ssl-cert update \
  -g rg-medicore-net \
  --gateway-name app-gw \
  -n "$CERT_AGW" \
  --key-vault-secret-id \
  "https://kv-medicarecore.vault.azure.net/secrets/cert-medicorecare/" \
  -o none
```

Se utiliza una referencia sin versión para facilitar futuras actualizaciones del certificado.

---

## 7. Verify HTTPS Connection

### Check DNS resolution

Desde Ubuntu local:

```bash
dig +short medicorecare.duckdns.org
```

La dirección debe coincidir con la IP pública de Application Gateway.

---

### Test HTTPS access

Comprobar el acceso público al backend:

```bash
curl -i https://medicorecare.duckdns.org/api/centers
```

**Expected result:**

```text
HTTP/2 200
```

La respuesta debe contener los centros médicos almacenados en Azure SQL.

Abrir después en el navegador:

```text
https://medicorecare.duckdns.org/api/centers
```

---

## 8. Certificate Renewal

El certificado Let's Encrypt obtenido mediante el modo manual de Certbot **no se renueva automáticamente**.

Antes de su caducidad será necesario:

1. Renovar el certificado mediante una nueva validación DNS.
2. Actualizar el certificado almacenado en Azure Key Vault.
3. Verificar que Application Gateway utiliza el certificado actualizado.

**Fecha de caducidad del certificado emitido:** 24 de marzo de 2027.

La automatización de la renovación queda pendiente.


























