#!/bin/bash
# Skill: varredura de dispositivos numa rede autorizada pelo dono.
REDE="${1:?informe a rede, ex: 192.168.50.0/24}"
SAIDA="$HOME/relatorios/varredura-$(date +%Y-%m-%d-%H%M).md"
{ echo "# Varredura - $REDE"; date; nmap -Pn -p 22,80,443,445,3389,5555,8080 "$REDE" --open; } > "$SAIDA"
cat "$SAIDA"
