#!/usr/bin/env bash
# Copia la Mini App desde el repo de SISAR y la deja commiteada para publicar.
# Uso: ./actualizar.sh [ruta al repo de sisar]   (por defecto ~/sisar-0.4.1)
# Después: git push   (GitHub Pages la publica en uno o dos minutos)
set -euo pipefail
cd "$(dirname "$0")"
origen="${1:-$HOME/sisar-0.4.1}/bot/miniapp/index.html"
cp "$origen" index.html
if git diff --quiet -- index.html; then
  echo "Sin cambios: la Mini App publicada ya es la del repo."
  exit 0
fi
rev=$(git -C "$(dirname "$origen")" rev-parse --short HEAD)
git add index.html
git commit -q -m "Mini App desde sisar $rev"
echo "Commit hecho (sisar $rev). Falta: git push"
