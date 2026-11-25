#!/usr/bin/env bash
# inspeccionar_helper_script.sh — Descarga y audita en seco un guion comunitario sin ejecutarlo
# Uso: ./inspeccionar_helper_script.sh uptimekuma
# Autor: Francisco Sánchez Ruz (Licencia MIT)

set -euo pipefail

APP_SLUG="${1:-uptimekuma}"
URL_CT="https://raw.githubusercontent.com/community-scripts/ProxmoxVE/main/ct/${APP_SLUG}.sh"
TMP_FILE="/tmp/auditoria_${APP_SLUG}.sh"

echo "[+] Descargando en modo seguro (sin ejecutar): $URL_CT"
curl -fsSL "$URL_CT" -o "$TMP_FILE"

echo "------------------------------------------------------------"
echo " PARÁMETROS DECLARADOS EN EL SCRIPT:"
echo "------------------------------------------------------------"
grep -E "^(APP|var_cpu|var_ram|var_disk|var_os|var_version|var_unprivileged)=" "$TMP_FILE" || true
echo "------------------------------------------------------------"
echo "[INFO] Archivo guardado en $TMP_FILE para su revisión completa con 'less $TMP_FILE'."
