"""One-off SQL permissions for MediCore VM managed identity.

Usage inside the MediCore Docker image:
  python sql_bootstrap.py --client-id UUID
  python sql_bootstrap.py --revoke-ddl

Connects with SQL admin ONLY for provisioning; does not store passwords.
Requires SQL server Entra authentication configured separately.
"""

import argparse
import getpass
import os
import uuid
import sys

import pyodbc

PRINCIPAL = "vm-medicore-backend"


def role_exists(cursor, role):
    cursor.execute(
        """SELECT COUNT(*)
             FROM sys.database_role_members AS m
             JOIN sys.database_principals AS r ON r.principal_id=m.role_principal_id
             JOIN sys.database_principals AS u ON u.principal_id=m.member_principal_id
             WHERE r.name=? AND u.name=?""",
        role, PRINCIPAL
    )
    return cursor.fetchone()[0] != 0


def main():
    parser = argparse.ArgumentParser()
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--client-id", help="Entra application/client ID of VM system-assigned identity")
    group.add_argument("--revoke-ddl", action="store_true", help="Remove temporary schema-creation privilege")
    args = parser.parse_args()

    server = os.environ["AZURE_SQL_SERVER"]
    database = os.environ["AZURE_SQL_DATABASE"]
    print(f"Database: {server}/{database}")
    login = "medicoreadmin"
    password = getpass.getpass("SQL administrator password: ") if sys.stdin.isatty() else sys.stdin.readline().rstrip("\r\n")
    if not password:
        raise RuntimeError("Missing SQL administrator password")
    # Escape ODBC connection-string delimiter characters in administrator credentials.
    login_escaped = login.replace("}", "}}")
    password_escaped = password.replace("}", "}}")
    conn_str = (
        "DRIVER={ODBC Driver 18 for SQL Server};"
        f"SERVER=tcp:{server},1433;DATABASE={database};"
        f"UID={{{login_escaped}}};PWD={{{password_escaped}}};"
        "Encrypt=yes;TrustServerCertificate=no;Connection Timeout=20"
    )
    password = ""
    with pyodbc.connect(conn_str, autocommit=True) as conn:
        cur = conn.cursor()
        cur.execute("SELECT COUNT(*) FROM sys.database_principals WHERE name=?", PRINCIPAL)
        exists = cur.fetchone()[0] > 0
        if args.revoke_ddl:
            if not exists:
                raise RuntimeError(f"User {PRINCIPAL} does not exist")
            if role_exists(cur, "db_ddladmin"):
                cur.execute(f"ALTER ROLE [db_ddladmin] DROP MEMBER [{PRINCIPAL}]")
            print("Removed temporary db_ddladmin permission")
            return

        # SQL syntax documented by Microsoft for Entra principals without Graph validation.
        # For service principals and managed identities, the SID uses CLIENT ID (not object ID).
        client_id = uuid.UUID(args.client_id)
        sid = "0x" + client_id.bytes_le.hex()
        if exists:
            cur.execute("SELECT sid FROM sys.database_principals WHERE name=?", PRINCIPAL)
            if bytes(cur.fetchone()[0]) != client_id.bytes_le:
                raise RuntimeError("Existing SQL user has a different identity SID")
        if not exists:
            cur.execute(f"CREATE USER [{PRINCIPAL}] WITH SID = {sid}, TYPE = E")
            print(f"Created Entra database principal {PRINCIPAL}")
        for role in ("db_datareader", "db_datawriter", "db_ddladmin"):
            if not role_exists(cur, role):
                cur.execute(f"ALTER ROLE [{role}] ADD MEMBER [{PRINCIPAL}]")
                print(f"Granted {role}")
        print("Bootstrap completed. Run init_db.py using managed identity, then --revoke-ddl.")


if __name__ == "__main__":
    main()
