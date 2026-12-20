#!/usr/bin/env bash
# Uso: npm run deploy            (mensagem padrão)
#      npm run deploy -- "Minha mensagem de commit"
set -e
cd "$(dirname "$0")"

MSG="${1:-Atualiza portfólio}"

echo "→ Compilando CSS (Tailwind)..."
npm run build --silent

echo
echo "→ Mudanças que vão para o commit:"
git add -A
git status --short
echo

if git diff --cached --quiet; then
  echo "Nada novo para commitar."
else
  read -r -p "Commitar com a mensagem \"$MSG\" e publicar? (s/n) " R
  [[ "$R" =~ ^[sSyY]$ ]] || { echo "Cancelado."; git reset -q; exit 1; }
  git commit -q -m "$MSG"
fi

echo "→ Enviando para o GitHub..."
git push

echo
echo "✓ Enviado. O Netlify publica em 1–2 minutos:"
echo "  https://ian-lanni-product-design-portfolio.netlify.app/"
