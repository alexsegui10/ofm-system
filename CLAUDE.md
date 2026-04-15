# Proyecto

- Stack: [RELLENAR]
- Gestor de paquetes: [pnpm / npm / yarn / bun]
- Framework: [RELLENAR]

# Comandos esenciales

```bash
# Instalar dependencias
[RELLENAR]

# Dev server
[RELLENAR]

# Tests
[RELLENAR]

# Lint y typecheck
[RELLENAR]

# Build
[RELLENAR]
```

# Reglas de trabajo

- Usa siempre [GESTOR], nunca otro
- Antes de dar una tarea por terminada ejecuta siempre: lint → typecheck → tests → build
- Si algo falla, corrígelo antes de seguir. No reportes como terminado lo que no funciona.
- Para cambios grandes: explora → planifica → implementa → verifica
- Haz cambios mínimos y reversibles. No refactorices lo que no toca.
- Si rompes algo que antes funcionaba, corrígelo antes de continuar.
- Si llevas 3 intentos fallidos en el mismo error, para y explica qué está pasando.
- Haz commit después de cada bloque completado y verificado.

# Archivos protegidos

- Nunca leas ni modifiques: .env, .env.*, secrets/, credenciales, config de producción
- Nunca hagas push directo a main sin confirmación explícita

# Loop de autocorrección

Cuando algo falla:
1. Lee el error completo
2. Identifica causa raíz (no el síntoma)
3. Aplica fix mínimo
4. Verifica que resuelve el problema
5. Comprueba que no rompiste nada más
6. Si el fix no funciona en 2 intentos, cambia de estrategia

# Verificación antes de cerrar cualquier tarea

Ejecuta /ship-check siempre antes de marcar algo como terminado.
