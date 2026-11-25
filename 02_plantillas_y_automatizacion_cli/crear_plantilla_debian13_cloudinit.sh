#!/usr/bin/env bash
# ==============================================================================
# crear_plantilla_debian13_cloudinit.sh
# Crea automáticamente una plantilla maestra Debian 13 (Trixie) con Cloud-Init
# Autor: Francisco Sánchez Ruz | Licencia: MIT
# ==============================================================================
set -euo pipefail

VMID="${1:-9000}"
NOMBRE="${2:-tpl-debian13-cloud}"
STORAGE="${3:-local-lvm}"
BRIDGE="${4:-vmbr1}"
IMG_URL="https://cloud.debian.org/images/cloud/trixie/latest/debian-13-genericcloud-amd64.qcow2"
IMG_PATH="/tmp/debian-13-genericcloud-amd64.qcow2"

if qm status "$VMID" >/dev/null 2>&1; then
    echo "[ERROR] Ya existe una máquina virtual o plantilla con el ID $VMID."
    exit 1
fi

echo "[1/4] Descargando imagen oficial Cloud de Debian 13..."
wget -q --show-progress -O "$IMG_PATH" "$IMG_URL"

echo "[2/4] Creando esqueleto de la máquina $VMID ($NOMBRE)..."
qm create "$VMID" --name "$NOMBRE" --memory 2048 --cores 2 --cpu x86-64-v2-AES \
    --net0 "virtio,bridge=${BRIDGE}" --scsihw virtio-scsi-single --ostype l26 --agent enabled=1

echo "[3/4] Importando disco en el almacenamiento $STORAGE..."
qm importdisk "$VMID" "$IMG_PATH" "$STORAGE"
qm set "$VMID" --scsi0 "${STORAGE}:vm-${VMID}-disk-0,discard=on,iothread=1" \
    --ide2 "${STORAGE}:cloudinit" --boot order=scsi0 --serial0 socket --vga serial0 \
    --ciuser adminlab --nameserver 1.1.1.1

echo "[4/4] Convirtiendo $VMID en plantilla inmutable..."
qm template "$VMID"
rm -f "$IMG_PATH"
echo "[OK] Plantilla $VMID ($NOMBRE) lista para clonar en segundos."
