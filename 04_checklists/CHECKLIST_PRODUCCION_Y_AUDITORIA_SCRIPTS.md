# Lista de Verificación Pre-Producción y Auditoría de Scripts

## 1. Diez comprobaciones antes de dar por terminado tu servidor Proxmox VE 9

- [ ] **IP fija fuera del rango DHCP:** `/etc/network/interfaces` y `/etc/hosts` coinciden exactamente en la misma IP y FQDN (`pve01.home.arpa`).
- [ ] **Arranque eléctrico automático:** BIOS configurada con *Restore on AC Power Loss = Power On*.
- [ ] **Repositorios DEB822 limpios:** `pve-enterprise.sources` y `ceph.sources` con `Enabled: false`; `proxmox.sources` activo (o suscripción válida).
- [ ] **Hora sincronizada:** `timedatectl` confirma `System clock synchronized: yes`.
- [ ] **Descarte SSD activo:** Todas las máquinas virtuales sobre `LVM-Thin` o `ZFS` tienen marcada la casilla *Discard* y `qemu-guest-agent` corriendo.
- [ ] **Contenedores aislados:** Todos los contenedores LXC trabajan como *Sin privilegios (Unprivileged)*.
- [ ] **Mínimo privilegio y 2FA:** Usuarios `@pve` para operación diaria, doble factor TOTP activado y claves de recuperación impresas.
- [ ] **Cero exposición directa:** Los puertos `8006` y `22` NO están abiertos en el router hacia Internet (acceso exterior solo por VPN WireGuard).
- [ ] **Copia 3-2-1 probada:** Tarea nocturna automática con retención hacia almacenamiento externo y al menos una restauración verificada.
- [ ] **Respaldo del propio nodo:** Copia actualizada de `/etc/pve` y `/etc/network/interfaces` guardada fuera del servidor.

## 2. Protocolo de 4 pasos antes de ejecutar cualquier Helper-Script comunitario

1. Verificar letra por letra que el dominio es `github.com/community-scripts/ProxmoxVE`.
2. Descargar primero a un archivo temporal (`curl -fsSL <URL> -o /tmp/revisar.sh`) sin canalizar directo a `bash`.
3. Comprobar dentro del script `var_unprivileged="1"`, sistema operativo base, recursos asignados y origen oficial del binario en `install/<app>-install.sh`.
4. Ejecutar eligiendo ajustes avanzados para fijar `CTID` ordenado, red deseada y contraseña propia.
