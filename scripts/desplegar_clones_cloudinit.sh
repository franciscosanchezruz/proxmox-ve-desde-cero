#!/usr/bin/env bash
# desplegar_clones_cloudinit.sh — Despliega clones enlazados rapidos a partir de la plantilla 9000
# Autor: Francisco Sánchez Ruz (Licencia MIT)

set -euo pipefail

PLANTILLA_ID="${1:-9000}"
PUERTA_ENLACE="${2:-10.10.10.1}"

for NUM in 111 112 113; do
    NOMBRE="srv-lab-${NUM}"
    IP_CIDR="10.10.10.${NUM}/24"

    if qm status "$NUM" >/dev/null 2>&1; then
        echo "[AVISO] El ID $NUM ya existe; se omite para no sobrescribir nada."
        continue
    fi

    echo "[+] Creando clon enlazado $NUM ($NOMBRE) con IP $IP_CIDR..."
    qm clone "$PLANTILLA_ID" "$NUM" --name "$NOMBRE" --full 0
    qm set "$NUM" --ipconfig0 "ip=${IP_CIDR},gw=${PUERTA_ENLACE}" --onboot 0
    qm start "$NUM"
done

echo "[OK] Laboratorio desplegado. Estado actual:"
qm list
