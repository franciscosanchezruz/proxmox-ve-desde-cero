#!/usr/bin/env bash
# crear_plantilla_debian13_cloudinit.sh — Crea una plantilla maestra KVM Cloud-Init (ID 9000)
# Autor: Francisco Sánchez Ruz (Licencia MIT)

set -euo pipefail

TPL_ID="${1:-9000}"
ALMACENAMIENTO="${2:-local-lvm}"
PUENTE="${3:-vmbr0}"
URL_IMG="https://cloud.debian.org/images/cloud/trixie/latest/debian-13-genericcloud-amd64.qcow2"
ARCHIVO_IMG="/tmp/debian-13-genericcloud-amd64.qcow2"

if qm status "$TPL_ID" >/dev/null 2>&1; then
    echo "[ERROR] Ya existe una máquina o plantilla con el ID $TPL_ID."
    exit 1
fi

echo "[1/4] Descargando imagen oficial Debian 13 Cloud..."
wget -q --show-progress -O "$ARCHIVO_IMG" "$URL_IMG"

echo "[2/4] Creando máquina base $TPL_ID (tpl-debian13-cloud)..."
qm create "$TPL_ID" --name tpl-debian13-cloud --memory 2048 --cores 2 \
    --cpu x86-64-v2-AES --net0 "virtio,bridge=${PUENTE}" \
    --scsihw virtio-scsi-single --ostype l26 --agent enabled=1

echo "[3/4] Importando disco a $ALMACENAMIENTO y adjuntando unidad Cloud-Init..."
qm importdisk "$TPL_ID" "$ARCHIVO_IMG" "$ALMACENAMIENTO"
qm set "$TPL_ID" --scsi0 "${ALMACENAMIENTO}:vm-${TPL_ID}-disk-0,discard=on,iothread=1" \
    --ide2 "${ALMACENAMIENTO}:cloudinit" --boot order=scsi0 --serial0 socket --vga serial0

echo "[4/4] Convirtiendo en plantilla inmutable..."
qm template "$TPL_ID"
rm -f "$ARCHIVO_IMG"
echo "[OK] Plantilla $TPL_ID lista para clonar en segundos."
