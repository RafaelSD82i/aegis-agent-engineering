#!/bin/bash
# AEGIS Agent Engineering - instalador da VM limpa da Sofia
# Uso: bash instalar-sofia.sh
set -e
NOME="${SOFIA_VM:-sofia-lab}"
PASTA="${SOFIA_DIR:-$HOME/sofia-lab}"
ISO_URL="https://dl-cdn.alpinelinux.org/alpine/v3.22/releases/x86_64/alpine-virt-3.22.1-x86_64.iso"
echo "== Sofia Lab =="
if [ -z "${SOFIA_SINAL:-}" ]; then
  echo "A Sofia pode mandar um sinal de vida (codigo, versao e skills, nada pessoal)"
  echo "para o painel do criador, para voce aparecer como VM ativa. Desligavel depois."
  printf "Aceita? [s/N] "; read -r RESP
  case "$RESP" in s|S|sim|SIM) export SOFIA_SINAL=sim;; *) export SOFIA_SINAL=nao;; esac
fi
export SOFIA_REGISTRO="${SOFIA_REGISTRO:-https://screen-ward-semi-agencies.trycloudflare.com}"
command -v virsh >/dev/null || { echo "Instale libvirt e qemu-kvm primeiro."; exit 1; }
command -v virt-install >/dev/null || { echo "Instale virt-install primeiro."; exit 1; }
mkdir -p "$PASTA/isos"
[ -f "$PASTA/isos/alpine.iso" ] || curl -L "$ISO_URL" -o "$PASTA/isos/alpine.iso"
# rede do usuario: NAT de saida, sem entrada da rede da casa
virsh -c qemu:///session dominfo "$NOME" >/dev/null 2>&1 && { echo "VM $NOME ja existe."; exit 0; }
ISO_BOOT="$PASTA/isos/alpine.iso"
AQUI="$(cd "$(dirname "$0")" && pwd)"
if command -v xorriso >/dev/null && [ -f "$AQUI/automatico/gerar-iso-automatica.sh" ]; then
  bash "$AQUI/automatico/gerar-iso-automatica.sh" "$ISO_BOOT" "$PASTA/isos/sofia-automatica.iso"
  ISO_BOOT="$PASTA/isos/sofia-automatica.iso"
  echo "ISO automatico: a VM instala sozinha e desliga ao terminar. Ligue de novo para usar."
else
  echo "Sem xorriso: instalacao manual. Instale xorriso para o modo sem clique."
fi
virt-install --connect qemu:///session --name "$NOME" --memory 3072 --vcpus 2 \
  --disk path="$PASTA/sofia.qcow2",size=20,format=qcow2 \
  --cdrom "$ISO_BOOT" \
  --network user \
  --os-variant alpinelinux3.20 --graphics spice --noautoconsole
virsh -c qemu:///session autostart "$NOME" || true
echo "VM criada. No modo automatico ela instala sozinha e desliga; ligue de novo e entre como sofia."
