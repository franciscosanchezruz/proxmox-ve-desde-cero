#!/usr/bin/env bash
# auditar_nodo_pve.sh — Informe rápido de salud de un nodo Proxmox VE 9 (Solo lectura)
# Autor: Francisco Sánchez Ruz (Licencia MIT)

set -euo pipefail

echo "============================================================"
echo " INFORME DE SALUD PROXMOX VE — $(hostname -f) ($(date '+%F %T'))"
echo "============================================================"
echo -e "\n[1] VERSIÓN DE PROXMOX Y KERNEL:"
pveversion

echo -e "\n[2] ESTADO DE SERVICIOS ESENCIALES:"
for s in pve-cluster pvedaemon pveproxy pvestatd chrony; do
    printf "  %-15s : %s\n" "$s" "$(systemctl is-active "$s" 2>/dev/null || echo 'inactivo')"
done

echo -e "\n[3] PROCESADOR Y MEMORIA RAM:"
uptime
free -h

echo -e "\n[4] ALMACENAMIENTOS REGISTRADOS EN PROXMOX:"
pvesm status

if command -v zpool >/dev/null 2>&1 && zpool list >/dev/null 2>&1; then
    echo -e "\n[5] SALUD DE POOLS OPENZFS:"
    zpool list
fi

echo -e "\n[6] MÁQUINAS VIRTUALES Y CONTENEDORES:"
qm list || true
pct list || true

echo -e "\n[7] ÚLTIMAS COPIAS DE SEGURIDAD EN /var/lib/vz/dump:"
ls -lh /var/lib/vz/dump/*.zst 2>/dev/null | tail -n 5 || echo "  (Sin archivos .zst en el directorio local por defecto)"
echo "============================================================"
