---
name: ship-check
description: Checklist final obligatoria antes de cerrar una tarea o abrir PR. Siempre. Sin excepciones.
disable-model-invocation: true
---

Ejecuta esto en orden. No marques como terminado si algo falla:

1. Lint — cero errores
2. Typecheck — cero errores de tipos
3. Tests — todos en verde
4. Build — completa sin errores
5. Si hay UI: smoke test de los flujos principales
6. Revisa que no hay console.log de debug olvidados
7. Revisa que no hay TODOs críticos sin resolver
8. Confirma que los archivos protegidos no fueron tocados

Resultado esperado: un resumen de qué se ejecutó, qué pasó cada check y si queda
algún riesgo conocido que el humano deba revisar.
