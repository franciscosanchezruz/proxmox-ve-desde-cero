#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
auditar_estado_pve_api.py
Consulta de estado del servidor Proxmox VE 9 mediante PVEAPIToken sin contraseñas.
Uso:
  export PVE_HOST="192.168.1.15"
  export PVE_TOKEN="root@pam!ansible-token=TU_SECRETO"
  python3 auditar_estado_pve_api.py
Autor: Francisco Sánchez Ruz | Licencia: MIT
"""

import os
import ssl
import json
import urllib.request

HOST = os.environ.get("PVE_HOST", "192.168.1.15")
TOKEN = os.environ.get("PVE_TOKEN", "")

if not TOKEN:
    raise SystemExit("Define la variable de entorno PVE_TOKEN='usuario@reino!id=secreto'")

def api_get(path):
    ctx = ssl._create_unverified_context()
    req = urllib.request.Request(
        f"https://{HOST}:8006/api2/json{path}",
        headers={"Authorization": f"PVEAPIToken={TOKEN}"}
    )
    with urllib.request.urlopen(req, context=ctx, timeout=10) as r:
        return json.loads(r.read().decode("utf-8"))["data"]

if __name__ == "__main__":
    ver = api_get("/version")
    print(f"Conectado a Proxmox VE {ver['version']} (release {ver['release']})")
    recursos = api_get("/cluster/resources")
    for item in sorted(recursos, key=lambda x: (x.get("type", ""), x.get("id", ""))):
        if item.get("type") in ("node", "qemu", "lxc", "storage"):
            print(f" - [{item['type']:7s}] {item['id']:22s} | estado: {item.get('status', 'n/a')}")
