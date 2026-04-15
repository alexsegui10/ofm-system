#!/bin/bash
# post-edit-validate.sh — lint rápido tras editar archivos de código
# Se ejecuta en PostToolUse después de Edit o Write

INPUT=$(cat)
FILE=$(echo "$INPUT" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('file_path', d.get('path','')))" 2>/dev/null)

# Solo actúa sobre archivos de código relevantes
echo "$FILE" | grep -qE '\.(ts|tsx|js|jsx|mts|mjs)$' || exit 0

# Intenta ESLint sobre el archivo concreto si está disponible
if command -v eslint &>/dev/null; then
  eslint --quiet "$FILE" 2>&1
  exit $?
fi

# Intenta con npx si no está instalado globalmente
if [ -f "node_modules/.bin/eslint" ]; then
  node_modules/.bin/eslint --quiet "$FILE" 2>&1
  exit $?
fi

# Si no hay linter disponible, sale sin error
exit 0
