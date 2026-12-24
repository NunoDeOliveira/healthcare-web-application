#!/usr/bin/env python3

import socket
import ssl
import json
import sys
import time
import urllib.request

HOST = "medicorecare.duckdns.org"
BASE_URL = f"https://{HOST}"


def test_dns():
    return socket.gethostbyname(HOST)


def test_tls():
    context = ssl.create_default_context()
    with socket.create_connection((HOST, 443), timeout=10) as sock:
        with context.wrap_socket(sock, server_hostname=HOST) as tls:
            return tls.version()


def test_http(path, expected_json=False):
    with urllib.request.urlopen(BASE_URL + path, timeout=15) as response:
        if response.status != 200:
            raise RuntimeError(f"HTTP {response.status}")

        if expected_json:
            json.load(response)

        return f"HTTP {response.status}"


def run_test(name, function):
    for attempt in range(12):
        try:
            print(f"[PASS] {name}: {function()}")
            return True
        except Exception as error:
            if attempt == 11:
                print(f"[FAIL] {name}: {error}")
                return False
            time.sleep(10)


def main():
    tests = [
        ("DNS resolution", test_dns),
        ("TLS validation", test_tls),
        ("Frontend", lambda: test_http("/")),
        ("API centers", lambda: test_http("/api/centers", True)),
    ]

    results = [run_test(name, function) for name, function in tests]

    print(f"\nTests passed: {sum(results)}/{len(results)}")
    sys.exit(0 if all(results) else 1)


if __name__ == "__main__":
    main()
