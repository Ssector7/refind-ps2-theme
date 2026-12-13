#!/usr/bin/env bash
# Instala o tema rEFInd PS2 na partição EFI.
# Uso: sudo ./install.sh        (ESP padrão: /boot/efi)
#      sudo ESP=/boot ./install.sh
set -euo pipefail

if [[ $EUID -ne 0 ]]; then
  echo "Erro: execute como root (sudo ./install.sh)." >&2
  exit 1
fi

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ESP="${ESP:-/boot/efi}"
REFIND_DIR="$ESP/EFI/refind"
DEST="$REFIND_DIR/themes/ps2"
CONF="$REFIND_DIR/refind.conf"
INCLUDE_LINE="include themes/ps2/theme.conf"

if [[ ! -d "$REFIND_DIR" ]]; then
  echo "Erro: $REFIND_DIR não encontrado. Ajuste com ESP=/caminho ./install.sh" >&2
  exit 1
fi
if [[ ! -f "$CONF" ]]; then
  echo "Erro: $CONF não encontrado." >&2
  exit 1
fi

echo "Instalando em $DEST ..."
mkdir -p "$DEST"
rm -rf "$DEST/icons"
cp -r "$SRC/icons" "$DEST/icons"
cp "$SRC/background.png" "$SRC/theme.conf" "$DEST/"

if grep -qxF "$INCLUDE_LINE" "$CONF"; then
  echo "refind.conf já inclui o tema."
else
  cp "$CONF" "$CONF.bak.$(date +%Y%m%d%H%M%S)"
  printf '\n%s\n' "$INCLUDE_LINE" >> "$CONF"
  echo "Adicionado '$INCLUDE_LINE' ao refind.conf (backup criado)."
fi
echo "Pronto. Reinicie para ver o tema."
