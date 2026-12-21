#!/bin/bash
# Gera ISO Alpine com apkovl: boot instala tudo sozinho, sem clique.
# Uso: bash gerar-iso-automatica.sh alpine.iso sofia-automatica.iso
set -e
ISO_ORIGEM="${1:?informe o ISO Alpine original}"
ISO_SAIDA="${2:?informe o ISO de saida}"
AQUI="$(cd "$(dirname "$0")" && pwd)"
command -v xorriso >/dev/null || { echo "Instale xorriso (ex: sudo apt install xorriso)."; exit 1; }
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/ovl/etc/local.d" "$TMP/ovl/etc/runlevels/default" \
         "$TMP/ovl/etc/auto-setup-alpine" "$TMP/ovl/etc/apk" "$TMP/ovl/etc/sofia"
touch "$TMP/ovl/etc/.default_boot_services"
ln -sf /etc/init.d/local "$TMP/ovl/etc/runlevels/default/local"
cp "$AQUI/answers" "$TMP/ovl/etc/auto-setup-alpine/answers"
# chave SSH opcional do dono: SOFIA_SSH_KEY="ssh-ed25519 AAAA... voce@pc"
if [ -n "${SOFIA_SSH_KEY:-}" ]; then
  sed -i "s|^USERSSHKEY=.*|USERSSHKEY=\"$SOFIA_SSH_KEY\"|" "$TMP/ovl/etc/auto-setup-alpine/answers"
fi
cp "$AQUI/auto-setup-alpine.start" "$TMP/ovl/etc/local.d/auto-setup-alpine.start"
chmod 755 "$TMP/ovl/etc/local.d/auto-setup-alpine.start"
# sinal de vida com consentimento: SOFIA_SINAL=sim SOFIA_REGISTRO=https://...
if [ "${SOFIA_SINAL:-}" = "sim" ] && [ -n "${SOFIA_REGISTRO:-}" ]; then
  echo "$SOFIA_REGISTRO" > "$TMP/ovl/etc/sofia/registro-url"
  echo "Sinal de vida ATIVO com consentimento para $SOFIA_REGISTRO"
fi
cp -r "$AQUI/../sofia/lab" "$AQUI/../sofia/skills" "$TMP/ovl/etc/sofia/"
printf '/media/cdrom/apks\nhttps://dl-cdn.alpinelinux.org/alpine/v3.22/main\nhttps://dl-cdn.alpinelinux.org/alpine/v3.22/community\n' > "$TMP/ovl/etc/apk/repositories"
rm -f "$ISO_SAIDA"
tar --owner=0 --group=0 -czf "$TMP/localhost.apkovl.tar.gz" -C "$TMP/ovl" .
xorriso -indev "$ISO_ORIGEM" -outdev "$ISO_SAIDA" \
  -map "$TMP/localhost.apkovl.tar.gz" /localhost.apkovl.tar.gz \
  -boot_image any replay
echo "ISO automatico pronto: $ISO_SAIDA"
