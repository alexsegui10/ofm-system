---
name: feature-spec
description: Convierte una idea en especificación técnica completa antes de tocar código. Úsala al inicio de cualquier feature nueva.
---

1. Lee el proyecto: estructura, stack, archivos relevantes para esta feature
2. Analiza qué ya existe que pueda reutilizarse o que pueda verse afectado
3. Escribe un SPEC.md con:
   - Objetivo concreto
   - Arquitectura propuesta (qué cambia, qué se añade)
   - Lista de archivos a tocar con descripción de cada cambio
   - Edge cases identificados
   - Criterios de aceptación verificables
   - Tests necesarios (unitarios, integración, e2e)
   - Plan de implementación por fases ordenadas
4. Haz preguntas solo si son críticas y no se pueden deducir del código existente
5. Espera confirmación antes de empezar a implementar
