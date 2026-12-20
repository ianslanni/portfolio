#!/usr/bin/env bash
# Uso: npm run dev
# Abre o portfólio em http://localhost:3000, recompila o Tailwind
# e recarrega o navegador a cada arquivo salvo. Ctrl+C para parar.
cd "$(dirname "$0")"

npx tailwindcss -i src/input.css -o assets/styles.css --watch &
TW_PID=$!
trap 'kill $TW_PID 2>/dev/null' EXIT INT TERM

npx -y browser-sync start --server --port 3000 --no-notify \
  --startPath "/cebra-marca-e-site.html" \
  --files "*.html" "assets/**/*"
