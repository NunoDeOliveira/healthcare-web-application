MediCore - deploy files

Place these four files alongside your EXISTING main.py, init_db.py and requirements.txt:
  Dockerfile.medicore
  Dockerfile.medicore.dockerignore
  compose.medicore.yaml
  sql_bootstrap.py

Do not change or overwrite main.py or init_db.py.
Commands on VM:
  sudo docker compose -f compose.medicore.yaml up -d --build
  sudo docker compose -f compose.medicore.yaml ps

SQL provisioning (only after VM's system-assigned managed identity is enabled,
Entra SQL admin is configured and SQL FQDN resolves privately):
  sudo docker compose -f compose.medicore.yaml run --rm api python sql_bootstrap.py --client-id UUID
  sudo docker compose -f compose.medicore.yaml exec api python init_db.py
  sudo docker compose -f compose.medicore.yaml run --rm api python sql_bootstrap.py --revoke-ddl

Note: Depending on SQL permissions/policies, SQL authentication might not be
permitted to CREATE USER with SID and TYPE=E. If that operation is denied,
connect to Azure SQL as an Entra SQL administrator via a client in the VNet
and execute the equivalent CREATE USER + ALTER ROLE statements.
