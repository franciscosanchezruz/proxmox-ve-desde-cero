#!/usr/bin/env bash
# ==============================================================================
# backup_config_nodo_pve.sh
# Respalda los archivos esenciales de configuración del propio anfitrión Proxmox
# Autor: Francisco Sánchez Ruz | Licencia: MIT
# ==============================================================================
set -euo pipefail

DESTINO="${1:-/var/lib/vz/dump}"
ARCHIVO="${DESTINO}/config-nodo-$(hostname)-$(date +%Y%m%d_%H%M%S).tar.gz"

mkdir -p "$DESTINO"
tar -czf "$ARCHIVO" \
    /etc/pve \
    /etc/network/interfaces \
    /etc/hosts \
    /etc/hostname \
    /etc/resolv.conf \
    /etc/apt/sources.list.d

chmod 600 "$ARCHIVO"
echo "[OK] Configuración del nodo guardada en: $ARCHIVO ($(du -h "$ARCHIVO" | cut -f1))"
