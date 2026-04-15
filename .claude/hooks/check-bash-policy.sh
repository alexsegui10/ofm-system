#!/bin/bash
# check-bash-policy.sh — bloquea comandos bash peligrosos
# Se ejecuta en PreToolUse antes de cualquier comando Bash

INPUT=$(cat)
CMD=$(echo "$INPUT" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('command',''))" 2>/dev/null)

block() {
  echo "BLOQUEADO por check-bash-policy: $1" >&2
  exit 2
}

# Borrados destructivos sin ruta clara
echo "$CMD" | grep -qE 'rm\s+-rf\s+/' && block "rm -rf / detectado"
echo "$CMD" | grep -qE 'rm\s+-rf\s+\*' && block "rm -rf * detectado"

# Push directo a main/master
echo "$CMD" | grep -qE 'git push.*\bmain\b|git push.*\bmaster\b' && block "push directo a main/master"

# Tocar .env directamente desde bash
echo "$CMD" | grep -qE '(cat|echo|printf|tee|>|>>)\s+.*\.env' && block "escritura directa en .env"

# Comandos de deploy sin flag explícito de producción (ajusta según tu stack)
echo "$CMD" | grep -qE '\bdeploy\b.*\bprod\b|\bprod\b.*\bdeploy\b' && block "deploy a producción detectado — hazlo manualmente"

exit 0
