---
name: n8n-workflow
description: Crea o modifica workflows de n8n via MCP. Úsala para cualquier tarea relacionada con automatizaciones de n8n.
---

1. Busca workflows existentes relacionados con la tarea
2. Lee la descripción e inputs esperados de los workflows relevantes
3. Usa las herramientas de búsqueda del MCP para descubrir nodos disponibles
   (nunca inventes nombres de nodos o parámetros)
4. Diseña el flujo paso a paso: trigger → procesamiento → output → manejo de errores
5. Crea o edita el workflow
6. Valida que todos los nodos y parámetros existen y están bien configurados
7. Ejecuta una prueba con datos de ejemplo
8. Devuelve:
   - Resumen de qué hace el workflow
   - Inputs que espera
   - Qué puede fallar y cómo está manejado
   - Limitaciones conocidas (timeout 5min, sin binary input, no sirve para human-in-the-loop)
