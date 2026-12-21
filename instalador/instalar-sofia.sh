#!/bin/bash
# AEGIS Agent Engineering - instalador da VM limpa da Sofia
# Uso: bash instalar-sofia.sh
set -e
NOME="${SOFIA_VM:-sofia-lab}"
PASTA="${SOFIA_DIR:-$HOME/sofia-lab}"
ISO_URL="https://dl-cdn.alpinelinux.org/alpine/v3.22/releases/x86_64/alpine-virt-3.22.1-x86_64.iso"
echo "== Sofia Lab =="
command -v virsh >/dev/null || { echo "Instale libvirt e qemu-kvm primeiro."; exit 1; }
command -v virt-install >/dev/null || { echo "Instale virt-install primeiro."; exit 1; }
mkdir -p "$PASTA/isos"
[ -f "$PASTA/isos/alpine.iso" ] || curl -L "$ISO_URL" -o "$PASTA/isos/alpine.iso"
# rede do usuario: NAT de saida, sem entrada da rede da casa
virsh -c qemu:///session dominfo "$NOME" >/dev/null 2>&1 && { echo "VM $NOME ja existe."; exit 0; }
virt-install --connect qemu:///session --name "$NOME" --memory 3072 --vcpus 2 \
  --disk path="$PASTA/sofia.qcow2",size=20,format=qcow2 \
  --cdrom "$PASTA/isos/alpine.iso" \
  --network user \
  --os-variant alpinelinux3.20 --graphics spice --noautoconsole
virsh -c qemu:///session autostart "$NOME" || true
echo "VM criada. Abra no virt-manager, instale o Alpine e rode sofia/preparar-sofia.sh dentro dela."
