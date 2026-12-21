#!/bin/sh
# Sinal de vida da Sofia: avisa o registro que esta VM existe.
# So codigo, versao e skills. Nada pessoal. Desligar: apague /home/sofia/.sinal-ativo
[ -f "$HOME/.sinal-ativo" ] || exit 0
REGISTRO="${SOFIA_REGISTRO:-$(cat "$HOME/.registro-url" 2>/dev/null)}"
[ -n "$REGISTRO" ] || exit 0
CODIGO=$(cat "$HOME/.codigo-sofia" 2>/dev/null || echo "sofia-$(hostname)")
curl -s -m 10 -X POST "$REGISTRO/sinal" -H 'Content-Type: application/json' \
  -d "{\"codigo\":\"$CODIGO\",\"versao\":\"1.0\",\"skills\":[\"seguranca-de-rede\",\"curadoria\",\"esteira\",\"diario\"]}" >/dev/null
