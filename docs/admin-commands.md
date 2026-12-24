## This file contains the necessary comnads to administrate the infrastructure


### Recursos principales

**Región:** `spaincentral`

**Resource Groups:**
- `rg-medicore-app`
- `rg-medicore-net`
- `rg-medicore-sec`
- `rg-medicore-monitor`

**Red:**
- VNet: `medicore-vnet` (`10.0.0.0/23`).
- Backend subnet: `10.0.1.80/28`.
- Application Gateway subnet: `10.0.0.0/24`.
- NSG del backend: `nsg-backend`.

**Backend:**
- VM: `vm-medicore-backend`.
- Ubuntu Server 24.04.
- Tamaño: `Standard_B2ls_v2`.
- Zona de disponibilidad: 2.
- IP privada: `10.0.1.84`.
- IP pública temporal: `68.221.171.79`.
- Docker Compose con FastAPI y Uvicorn.
- Puerto 80 de la VM → puerto 8000 del contenedor.

**Azure SQL:**
- Servidor: `sql-medicore-bf4d3048.database.windows.net`.
- Base de datos: `sqldb-medicore`.
- Private Endpoint: `10.0.1.69`.
- Acceso público deshabilitado.
- Autenticación mediante Managed Identity.

---


## 3. Infraestructura Azure

## 3.1 Despliege y destruccion

El siguiente script crea la infraestructura, configura la VM, instala la aplicación y prepara las herramientas de diagnóstico.

```text
infrastructure/scripts/deploy.py
```

---


### 3.2. Máquina virtual

Clave local SSH para conectarse a VM

```text
~/.ssh/id_ed25519_medicore
```

---


### 3.3. FastAPI y Azure SQL

La aplicación utiliza:

- Python y FastAPI.
- Uvicorn.
- Docker Compose.
- SQLModel y SQLAlchemy.
- Microsoft ODBC Driver 18.
- `DefaultAzureCredential` para obtener tokens de Microsoft Entra ID.


Permisos concedidos:
- `db_datareader`.
- `db_datawriter`.

El permiso temporal `db_ddladmin` se retiró correctamente.

**Tablas creadas:**
- `centers`.
- `specialties`.
- `appointments`.

Se introdujeron centros y especialidades iniciales.

**Pruebas realizadas:**

| Prueba | Resultado |
|---|---|
| `/health` | HTTP 200 |
| `/ready` | HTTP 200 |
| Consultar centros | HTTP 200 |
| Crear reserva ficticia | HTTP 201 |
| Consultar reservas | HTTP 200 |
| Docker healthcheck | `healthy` |

Se creó una reserva de prueba para el 15 de enero de 2027, confirmando lectura y escritura en Azure SQL.

### 3.4. Application Gateway


- Recurso: `app-gw`.
- IP pública: `70.156.162.40`.
- Listener HTTPS/443.
- Backend HTTP/80.
- Backend pool: `pool-backend`.
- HTTP settings: `settings-backend`.
- Health probe: `probe-backend`.
- Endpoint de comprobación: `/health`.

**Estado comprobado:**

```text
10.0.1.84 → Healthy
```

El frontend continúa apareciendo como `Unhealthy`.

### 3.5. Dominio y certificado HTTPS

Se registró el dominio definitivo:

**https://medicorecare.duckdns.org**

DuckDNS apunta a:

```text
70.156.162.40
```

Se generó un certificado Let's Encrypt mediante Certbot y validación DNS TXT.

**Certificado:**
- Dominio: `medicorecare.duckdns.org`.
- Caducidad: **24 de marzo de 2027**.
- Renovación automática: **no configurada**.

El certificado se convirtió a PFX y se importó a Azure Key Vault.

**Key Vault:**

```text
kv-medicarecore
```

**Certificado nuevo:**

```text
cert-medicorecare
```

Application Gateway utiliza actualmente esta referencia:

```text
https://kv-medicarecore.vault.azure.net/secrets/cert-medicorecare
```

El recurso SSL de Application Gateway conserva el nombre antiguo `cert-medicarecore`, pero apunta al certificado nuevo. No es necesario renombrarlo para que funcione.

Se comprobó HTTPS sin desactivar la validación del certificado.

**Prueba externa realizada:**

```bash
curl -i https://medicorecare.duckdns.org/api/centers
```

**Resultado:**

```text
HTTP/2 200

{"centers":[{"name":"Clínica Bilbao","id":1}]}
```

Por tanto, el recorrido desde Internet hasta Azure SQL está funcionando.

La excepción temporal que permitía acceder a Key Vault desde la IP doméstica fue retirada.

---

## 4. Problemas encontrados y resueltos

### Error SQL 18456

Azure SQL rechazaba la identidad de la VM.

**Solución:** crear un usuario SQL asociado a Managed Identity y conceder permisos.

### Application Gateway — Backend Unhealthy

La sonda predeterminada consultaba `/` y FastAPI devolvía HTTP 404.

**Solución:** configurar una sonda personalizada para `/health`.

### Certificado HTTPS

La primera validación DNS de Let's Encrypt falló porque el registro TXT no estaba publicado correctamente.

**Solución:** actualizar el TXT mediante la API de DuckDNS y verificar su propagación antes de continuar con Certbot.

### Key Vault — ForbiddenByFirewall

Key Vault rechazaba la importación del certificado desde Ubuntu local.

**Solución:** autorizar temporalmente la IP de origen, importar el certificado y retirar la excepción.

---

## 5. Trabajo pendiente

### PRIORIDAD 1 — Recuperar el frontend

El recurso existente es:

```text
medicore-frontend.azurewebsites.net
```

Utiliza App Service Free F1.

Se detectó anteriormente el estado `QuotaExceeded`, y Application Gateway continúa indicando `Unhealthy`.

**Pendiente:**
1. Comprobar el estado actual y las cuotas de App Service.
2. Evaluar si conviene mantener App Service o utilizar otra alternativa compatible con Python.
3. Recuperar el funcionamiento del frontend.
4. Verificar la comunicación frontend → backend.
5. Abrir la aplicación completa desde `https://medicorecare.duckdns.org`.

**No modificar el backend ni Azure SQL, que ya funcionan.**

### PRIORIDAD 2 — Persistencia y despliegue reproducible

Actualmente se conservan las configuraciones mientras los recursos existan, aunque se detengan.

**No está garantizada una reconstrucción automática completa después de eliminar toda la infraestructura.**

Pendiente incorporar al procedimiento de despliegue:

- Creación de la VM y NIC.
- Instalación y configuración de Docker.
- Despliegue de FastAPI.
- Managed Identity y permisos SQL.
- Inicialización de la base de datos.
- Health probe de Application Gateway.
- Certificado HTTPS y configuración del dominio.

Definir también cómo conservar o restaurar las reservas cuando se destruya Azure SQL.

### PRIORIDAD 3 — Automatización de DuckDNS y certificados

- Actualizar DuckDNS automáticamente tras cada despliegue si cambia la IP de Application Gateway.
- Comprobar y actualizar el token local del script de DuckDNS, porque anteriormente contenía un token incorrecto.
- Automatizar la renovación de Let's Encrypt.
- Actualizar el certificado en Key Vault después de cada renovación.

La caducidad actual es el **24/03/2027**.

### PRIORIDAD 4 — Seguridad

- Revisar las reglas de `nsg-backend`.
- Restringir el tráfico interno a lo estrictamente necesario.
- Evaluar Azure Bastion Developer para administrar la VM sin IP pública.
- Retirar la IP pública temporal y la regla SSH cuando exista una alternativa funcional.
- Resolver la conectividad saliente de la VM antes de eliminar su IP pública.
- Revisar los permisos mínimos de la identidad administrada.

### PRIORIDAD 5 — Pruebas y documentación

Definir un problema empresarial relacionado con la disponibilidad, conectividad o seguridad de la aplicación web.

Diseñar pruebas que permitan reproducir, diagnosticar y resolver incidencias.

Posibles escenarios:
- Fallo de conectividad entre Application Gateway y FastAPI.
- Interrupción del servicio backend.
- Problemas de autenticación con Azure SQL.
- Fallos DNS y Private Endpoint.
- Problemas de disponibilidad del frontend.
- Errores HTTP 502 y 500.

Documentar síntomas, herramientas de diagnóstico, causa raíz, corrección y verificación de recuperación.

Después, valorar Azure Monitor, Log Analytics y alertas.

---

## 6. Administración de la infraestructura

**Desde Ubuntu local:**

Arrancar la VM:

```bash
az vm start -g rg-medicore-app -n vm-medicore-backend
```

Arrancar Application Gateway:

```bash
az network application-gateway start -g rg-medicore-net -n app-gw
```

Conectarse por SSH:

```bash
ssh -i ~/.ssh/id_ed25519_medicore \
  -o IdentityAgent=none \
  azureuser@68.221.171.79
```

**Desde la VM:**

Comprobar Docker:

```bash
cd ~/medicore-backend

sudo docker compose -f compose.medicore.yaml ps
```

Comprobar Azure SQL:

```bash
curl -i http://10.0.1.84/ready
```

**Desde Ubuntu local:**

Detener la VM conservando su disco:

```bash
az vm deallocate -g rg-medicore-app -n vm-medicore-backend
```

Detener Application Gateway:

```bash
az network application-gateway stop -g rg-medicore-net -n app-gw
```

Azure SQL Basic, los discos, los Private Endpoints y las IP públicas pueden seguir generando costes aunque la VM esté detenida.

---

## 7. Instrucciones para continuar el proyecto

**No repetir configuraciones que ya funcionan.**

El backend, Docker, Managed Identity, Azure SQL, Application Gateway y HTTPS ya están integrados.

El siguiente trabajo debe centrarse en recuperar el frontend y verificar que la aplicación completa funciona desde el navegador.

Trabajar con estas reglas:

1. Priorizar tareas cortas y resultados comprobables.
2. Indicar claramente si los comandos se ejecutan en Ubuntu local o en la VM Azure.
3. Utilizar Azure CLI y comandos Linux sencillos.
4. Evitar scripts administrativos complejos cuando existan alternativas simples.
5. No añadir servicios que no estén justificados por el problema empresarial.
6. Mantener el proyecto alineado con administración Azure, redes, seguridad y troubleshooting.
7. Actualizar el repositorio para que la infraestructura sea reproducible.

**Estado general:** infraestructura backend operativa, acceso HTTPS validado y base de datos funcional. Frontend y automatización del despliegue pendientes.


