# Proxmox VE desde Cero — Repositorio Oficial de Prácticas, Plantillas y Automatización

Repositorio complementario del libro técnico:  
***Proxmox VE desde cero: instalación, administración, virtualización y servicios en un entorno profesional***  
**Autor:** Francisco Sánchez Ruz  
**Editorial:** Editorial Monsálvez (2026)  
**Versión de referencia verificada:** Proxmox VE `9.2` sobre Debian GNU/Linux `13` (*Trixie*)

---

## Estructura del Repositorio

```text
proxmox-ve-desde-cero/
├── configs-pve9/
│   ├── proxmox.sources                # Repositorio oficial gratuito No-Subscription (formato DEB822)
│   ├── pve-enterprise.sources         # Ejemplo de repositorio Enterprise deshabilitado (Enabled: false)
│   ├── interfaces-puente-nat.example  # Puente LAN vmbr0 (VLAN aware) + Puente aislado vmbr1 con NAT
│   └── cluster.fw.example             # Grupo de seguridad reutilizable para cortafuegos Proxmox
├── scripts/
│   ├── auditar_nodo_pve.sh            # Diagnóstico rápido de salud (CPU, RAM, ZFS, LVM-Thin, servicios)
│   ├── crear_plantilla_debian13_cloudinit.sh # Crea la plantilla maestra 9000 con Cloud-Init
│   ├── desplegar_clones_cloudinit.sh  # Despliega lotes de servidores clonados en 10 segundos
│   ├── limpiar_clones_lab.sh          # Elimina de forma segura los clones temporales de prácticas
│   ├── backup_config_nodo_pve.sh      # Respalda /etc/pve, red y ajustes críticos del propio nodo
│   └── inspeccionar_helper_script.sh  # Revisa un Helper-Script comunitario antes de decidir su ejecución
└── ansible/
    └── playbook_laboratorio_pve.yml   # Aprovisionamiento declarativo mediante API Token seguro
```

## Uso Rápido

```bash
git clone https://github.com/franciscosanchezruz/proxmox-ve-desde-cero.git
cd proxmox-ve-desde-cero
chmod +x scripts/*.sh
./scripts/auditar_nodo_pve.sh
```

## Licencia

Publicado bajo licencia abierta **MIT** (© 2026 Francisco Sánchez Ruz). Libre para uso personal, docente y profesional.
