# MediCore — Conectar FastAPI con Azure SQL mediante Managed Identity

## Objective

Permitir que el backend FastAPI consulte y registre reservas en Azure SQL Database mediante Managed Identity, sin almacenar contraseñas SQL.

**Infraestructura necesaria:**
- VM Ubuntu con FastAPI ejecutándose en Docker.
- Azure SQL Database con Private Endpoint.
- Identidad administrada habilitada en la VM.
- Administrador Microsoft Entra ID configurado en Azure SQL.

---

## 1. Verificar los recursos y la conectividad

**Ubuntu local — Azure CLI.**

Comprobar que la base de datos está disponible:

```bash
az sql db show \
  -g rg-medicore-app \
  -s sql-medicore-bf4d3048 \
  -n sqldb-medicore \
  --query status -o tsv
```

**Esperado:** `Online`.

Verificar que la VM dispone de una identidad administrada:

```bash
az vm identity show \
  -g rg-medicore-app \
  -n vm-medicore-backend \
  --query type -o tsv
```

**Esperado:** `SystemAssigned`.

---

**VM Azure — Ubuntu.**

Verificar que el DNS de Azure SQL resuelve mediante Private Endpoint:

```bash
getent ahostsv4 sql-medicore-bf4d3048.database.windows.net
```

**Esperado:** `10.0.1.69`.

Comprobar la conectividad TCP/1433:

```bash
nc -zv sql-medicore-bf4d3048.database.windows.net 1433
```

Comprobar que Docker y FastAPI funcionan:

```bash
cd ~/medicore-backend

sudo docker compose -f compose.medicore.yaml ps

curl -i http://10.0.1.84/health
```

**Esperado:** contenedor `healthy` y HTTP 200.

---

## 2. Crear el usuario SQL asociado a Managed Identity

**Finalidad:** autorizar al backend para acceder a las tablas de la aplicación.

Esta operación se realiza una vez por identidad y base de datos.

### 2.1. Preparar la herramienta de administración SQL

**VM Azure.**

Instalar `sqlcmd` si todavía no está disponible:

```bash
curl -fsSLo /tmp/packages-microsoft-prod.deb \
  https://packages.microsoft.com/config/ubuntu/24.04/packages-microsoft-prod.deb

sudo dpkg -i /tmp/packages-microsoft-prod.deb

sudo apt update

sudo env ACCEPT_EULA=Y apt install -y mssql-tools18
```

---

### 2.2. Autenticarse como administrador de Entra ID

**Ubuntu local — Azure CLI.**

Comprobar que hemos iniciado sesión con la cuenta administradora de Azure SQL:

```bash
az account show --query user.name -o tsv
```

Obtener un token temporal para administrar Azure SQL:

```bash
az account get-access-token \
  --resource https://database.windows.net/ \
  --query accessToken -o tsv \
  | tr -d '\n' \
  | iconv -f UTF-8 -t UTF-16LE \
  > /tmp/medicore-sql-token

chmod 600 /tmp/medicore-sql-token
```

Copiarlo a la VM:

```bash
scp -i ~/.ssh/id_ed25519_medicore \
  /tmp/medicore-sql-token \
  azureuser@68.221.171.79:~/.medicore-sql-token

rm -f /tmp/medicore-sql-token
```

**Nota:** el token es temporal y debe protegerse como una contraseña. No se incorpora al repositorio.

---

### 2.3. Crear el usuario SQL

**VM Azure.**

Conectarse a Azure SQL utilizando el token del administrador:

```bash
chmod 600 ~/.medicore-sql-token

/opt/mssql-tools18/bin/sqlcmd \
  -S sql-medicore-bf4d3048.database.windows.net \
  -d sqldb-medicore \
  -G -P ~/.medicore-sql-token -l 30
```

Una vez conectado, ejecutar:

```sql
CREATE USER [vm-medicore-backend]
FROM EXTERNAL PROVIDER;
GO
```

Asignar permisos:

```sql
ALTER ROLE db_datareader
ADD MEMBER [vm-medicore-backend];

ALTER ROLE db_datawriter
ADD MEMBER [vm-medicore-backend];

ALTER ROLE db_ddladmin
ADD MEMBER [vm-medicore-backend];
GO
```

Salir:

```sql
QUIT
```

**Permisos:**
- `db_datareader`: lectura.
- `db_datawriter`: escritura.
- `db_ddladmin`: creación temporal de tablas.

Eliminar el token del equipo:

```bash
rm -f ~/.medicore-sql-token
```

---

## 3. Inicializar las tablas

**VM Azure.**

Ejecutar el programa de inicialización de la base de datos e introducir los datos iniciales de centros y especialidades.

Se crearán las tablas:

- `centers`: centros médicos.
- `specialties`: especialidades.
- `appointments`: reservas de citas.

```bash
cd ~/medicore-backend

sudo docker compose -f compose.medicore.yaml exec api \
  python init_db.py
```

**Esperado:** `Azure SQL: tablas y catálogos preparados`.

---

## 4. Validar las conexiones

**VM Azure.**

### 4.1. Verificar el acceso a Azure SQL

```bash
curl -i http://10.0.1.84/ready
```

**Esperado:** HTTP 200 y confirmación de conexión con Azure SQL.

---

### 4.2. Consultar los datos

Consultar centros médicos:

```bash
curl -i http://10.0.1.84/api/centers
```

Consultar especialidades:

```bash
curl -i http://10.0.1.84/api/specialties
```

---

### 4.3. Crear una reserva

Crear una reserva con datos ficticios. El ejemplo utiliza los identificadores `1`; deben comprobarse previamente.

```bash
curl -i -X POST http://10.0.1.84/api/appointments \
  -H "Content-Type: application/json" \
  -d '{
    "patient_name": "Paciente Prueba",
    "center_id": 1,
    "specialty_id": 1,
    "modality": "PRESENTIAL",
    "appointment_date": "2027-01-15",
    "appointment_time": "10:00:00"
  }'
```

**Esperado:** HTTP 201.

Verificar que la reserva está registrada:

```bash
curl -i http://10.0.1.84/api/appointments
```

Repetir la solicitud de creación para comprobar que la aplicación rechaza una reserva duplicada.

**Esperado:** HTTP 409.

---

## 5. Retirar permisos administrativos temporales

**VM Azure.**

Una vez creadas las tablas, volver a conectarse mediante `sqlcmd` como administrador Entra, utilizando un token temporal nuevo si el anterior ha caducado.

Ejecutar:

```sql
ALTER ROLE db_ddladmin
DROP MEMBER [vm-medicore-backend];
GO
```

Comprobar que la identidad conserva los permisos de lectura y escritura:

```sql
SELECT r.name AS rol
FROM sys.database_role_members rm
JOIN sys.database_principals r
  ON rm.role_principal_id = r.principal_id
JOIN sys.database_principals u
  ON rm.member_principal_id = u.principal_id
WHERE u.name = 'vm-medicore-backend';
GO
```

**Esperado:** `db_datareader` y `db_datawriter`.

Finalizar la sesión y eliminar el token temporal.

---

## 6. Validar el acceso desde Application Gateway

**Ubuntu local — Azure CLI.**

Configurar una sonda para comprobar el endpoint `/health`:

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
  --threshold 3
```

Asociar la sonda a la configuración HTTP del backend:

```bash
az network application-gateway http-settings update \
  -g rg-medicore-net \
  --gateway-name app-gw \
  -n settings-backend \
  --probe probe-backend
```

Comprobar el estado:

```bash
az network application-gateway show-backend-health \
  -g rg-medicore-net \
  -n app-gw -o json
```

**Esperado:** backend `10.0.1.84` en estado `Healthy`.

---

## Resultado esperado

El backend FastAPI puede consultar y registrar reservas en Azure SQL mediante Managed Identity.

- Autenticación sin contraseñas SQL.
- Conectividad privada mediante Private Endpoint.
- Permisos de lectura y escritura controlados.
- Operaciones SQL validadas mediante la API REST.
- Backend accesible a través de Application Gateway.
