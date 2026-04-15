---
name: bug-loop
description: Bucle disciplinado para diagnosticar y corregir errores. Úsala cuando algo falla o un test está roto.
---

1. Reproduce el error: ejecuta el comando o test que falla y captura el output completo
2. Lee el stack trace completo, no solo la última línea
3. Identifica la causa raíz (no el síntoma — busca de dónde viene realmente)
4. Propón el fix mínimo necesario antes de aplicarlo
5. Aplica el fix
6. Verifica ejecutando el mismo test o comando que fallaba
7. Comprueba regresiones: corre el resto de tests
8. Si el fix no funciona en 2 intentos con el mismo approach, cambia de estrategia
9. Resume: qué causaba el problema y cómo se resolvió
