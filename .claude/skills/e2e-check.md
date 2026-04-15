---
name: e2e-check
description: Verifica la UI con Playwright. Úsala después de cambios que afecten al frontend.
---

1. Identifica los flujos críticos del proyecto (login, navegación principal, formularios clave)
2. Corre los tests e2e existentes
3. Si alguno falla:
   - Captura el error completo y el screenshot si está disponible
   - Localiza la línea exacta del test que falla
   - Intenta corregir el problema
   - Vuelve a correr el test
4. Si después de 2 intentos sigue fallando, documenta:
   - Pasos exactos para reproducir el fallo
   - Qué se intentó y por qué no funcionó
   - Si es un problema del test o del código de la app
5. Devuelve solo incidencias reales, no falsos positivos
