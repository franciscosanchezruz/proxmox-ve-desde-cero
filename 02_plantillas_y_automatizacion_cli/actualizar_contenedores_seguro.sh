#!/usr/bin/env bash
# ==============================================================================
# actualizar_contenedores_seguro.sh
# Toma una instantánea previa de cada contenedor LXC en marcha y lo actualiza
# Autor: Francisco Sánchez Ruz | Licencia: MIT
# ==============================================================================
set -euo pipefail

SELLO="auto_$(date +%Y%m%d_%H%M)"

for CTID in $(pct list | awk 'NR>1 && $2=="running" {print $1}'); do
    NOMBRE=$(pct config "$CTID" | awk '/^hostname:/ {print $2}')
    echo "=== Procesando CT $CTID ($NOMBRE) ==="
    pct snapshot "$CTID" "$SELLO" --description "Instantanea automatica previa a actualizacion"
    if pct exec "$CTID" -- which apt-get >/dev/null 2>&1; then
        pct exec "$CTID" -- bash -c "DEBIAN_FRONTEND=noninteractive apt-get update -qq && DEBIAN_FRONTEND=noninteractive apt-get dist-upgrade -y -qq && apt-get autoremove -y -qq"
    elif pct exec "$CTID" -- which apk >/dev/null 2>&1; then
        pct exec "$CTID" -- sh -c "apk update && apk upgrade"
    fi
    echo "[OK] Contenedor $CTID actualizado con exito (instantanea: $SELLO)."
done
