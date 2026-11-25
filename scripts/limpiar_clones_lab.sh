#!/usr/bin/env bash
# limpiar_clones_lab.sh — Detiene y elimina los clones temporales de prácticas (IDs 111-113)
# Autor: Francisco Sánchez Ruz (Licencia MIT)

set -euo pipefail

for NUM in 111 112 113; do
    if qm status "$NUM" >/dev/null 2>&1; then
        echo "[-] Eliminando clon temporal $NUM..."
        qm stop "$NUM" || true
        qm destroy "$NUM" --purge
    fi
done
echo "[OK] Limpieza completada."
