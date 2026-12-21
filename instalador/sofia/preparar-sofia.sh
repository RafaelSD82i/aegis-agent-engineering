#!/bin/sh
# Rode dentro da VM, como root, depois de instalar o Alpine.
set -e
apk update
apk add bash curl wget git python3 py3-pip htop nano jq tmux rsync openssh bind-tools iputils nmap nftables sudo gnupg py3-requests
adduser -D -s /bin/bash sofia || true
mkdir -p /home/sofia/lab /home/sofia/relatorios/aprendizado /home/sofia/projetos
cp -r lab/* /home/sofia/lab/ 2>/dev/null || true
cp -r skills /home/sofia/skills 2>/dev/null || true
chown -R sofia:sofia /home/sofia
rc-update add sshd default || true
echo "Sofia preparada: ferramentas, pastas e skills instaladas."
