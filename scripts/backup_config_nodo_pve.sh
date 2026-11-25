#!/usr/bin/env bash
# backup_config_nodo_pve.sh — Empaqueta la configuración crítica del nodo anfitrión Proxmox VE
# Autor: Francisco Sánchez Ruz (Licencia MIT)

set -euo pipefail

DESTINO="${1:-/var/lib/vz/dump}"
ARCHIVO="${DESTINO}/config-nodo-$(hostname)-$(date +%F_%H%M).tar.gz"

mkdir -p "$DESTINO"
tar -czf "$ARCHIVO" \
    /etc/pve \
    /etc/network/interfaces \
    /etc/hosts \
    /etc/hostname \
    /etc/resolv.conf \
    /etc/apt/sources.list.d

chmod 600 "$ARCHIVO"
echo "[OK] Respaldo de configuración del nodo guardado en: $ARCHIVO ($(du -h "$ARCHIVO" | awk '{print $1}'))"
