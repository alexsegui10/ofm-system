#!/bin/bash
# protect-secrets.sh — bloquea ediciones en archivos sensibles
# Se ejecuta en PreToolUse antes de Edit o Write

INPUT=$(cat)
FILE=$(echo "$INPUT" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('file_path', d.get('path','')))" 2>/dev/null)

block() {
  echo "BLOQUEADO por protect-secrets: intento de editar '$FILE' — $1" >&2
  exit 2
}

echo "$FILE" | grep -qE '\.env($|\.)' && block "archivo .env protegido"
echo "$FILE" | grep -qE 'secrets/' && block "carpeta secrets/ protegida"
echo "$FILE" | grep -qE '\.(pem|key|p12|pfx)$' && block "clave privada protegida"
echo "$FILE" | grep -qE 'credentials' && block "archivo de credenciales protegido"
echo "$FILE" | grep -qE 'config/prod' && block "config de producción protegida"

exit 0
