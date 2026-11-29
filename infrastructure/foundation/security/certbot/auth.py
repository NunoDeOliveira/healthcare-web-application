#!/usr/bin/env python3

import os
import time
import subprocess
import urllib.parse
import urllib.request
from pathlib import Path

DOMAIN = "medicarecore"
PROJECT_ROOT = Path(__file__).resolve().parents[3]
TOKEN_FILE = PROJECT_ROOT / ".secrets" / "duckdns-token"
DNS_SERVER = "1.1.1.1"


def update_dns():
    token = TOKEN_FILE.read_text().strip()
    validation = os.environ["CERTBOT_VALIDATION"]

    params = urllib.parse.urlencode({
        "domains": DOMAIN,
        "token": token,
        "txt": validation
    })

    url = f"https://www.duckdns.org/update?{params}"

    with urllib.request.urlopen(url, timeout=15) as response:
        result = response.read().decode().strip()

    if result != "OK":
        raise RuntimeError(f"DuckDNS rechazó la actualización: {result}")

    print("Registro TXT actualizado en DuckDNS.")


def verify_dns():
    expected = os.environ["CERTBOT_VALIDATION"]
    hostname = f"_acme-challenge.{DOMAIN}.duckdns.org"

    for attempt in range(36):
        result = subprocess.run(
            ["dig", "+short", "TXT", hostname, f"@{DNS_SERVER}"],
            capture_output=True,
            text=True,
            check=True
        )

        records = [
            record.strip().strip('"')
            for record in result.stdout.splitlines()
        ]

        if expected in records:
            print("Validación DNS preparada.")
            return

        print(f"Esperando propagación DNS: {attempt + 1}/36")
        time.sleep(10)

    raise TimeoutError("El registro TXT no se ha propagado.")


def main():
    update_dns()
    verify_dns()


if __name__ == "__main__":
    main()
