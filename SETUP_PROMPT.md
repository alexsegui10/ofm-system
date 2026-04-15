# SETUP PROMPT — Claude Code Core
# Pégalo en Claude Code dentro de tu proyecto.
# Este prompt monta o completa el sistema autónomo de Claude Code.

---

Tu misión es montar o completar el sistema base de Claude Code para este proyecto.
No estás aquí para escribir código de producto. Estás aquí para construir el sistema
que me permitirá después trabajar contigo de forma autónoma.

═══════════════════════════════════════════════════════════
FASE 1 — EXPLORACIÓN PROFUNDA (solo lectura)
═══════════════════════════════════════════════════════════

Antes de hacer o preguntar nada, explora en silencio todo lo que puedas deducir
por ti mismo. Cuanto más leas ahora, menos tendrás que preguntarme.

Lee y analiza:

PROYECTO:
- package.json, composer.json, pyproject.toml o equivalente → stack, scripts, dependencias
- Estructura de carpetas → arquitectura, qué hay, qué falta
- README.md si existe → descripción, comandos, contexto del proyecto
- Archivos de config: tsconfig, eslint, prettier, jest, vitest, playwright.config, etc.
- .github/ → CI, workflows, PRs automatizados
- docker-compose.yml, Dockerfile si existen
- Nombres de variables de entorno en .env.example o .env.template (nunca valores)

ESTADO DEL SISTEMA CLAUDE:
- Si ya existe CLAUDE.md → léelo completo
- Si ya existe .claude/ → lista todo lo que hay dentro
- Si ya existe .mcp.json → qué MCPs están configurados
- Si ya hay hooks en .claude/hooks/ → cuáles existen y qué hacen
- Si ya hay skills en .claude/skills/ → cuáles existen
- Si ya hay agentes en .claude/agents/ → cuáles existen

Con todo esto, haz un resumen de:
1. Qué stack tiene el proyecto (lo que has deducido)
2. Qué comandos de lint/typecheck/test/build existen
3. Qué partes del sistema Claude ya están montadas
4. Qué partes faltan completamente
5. Qué partes existen pero podrían estar incompletas

═══════════════════════════════════════════════════════════
FASE 2 — PREGUNTAS INTELIGENTES
═══════════════════════════════════════════════════════════

REGLA FUNDAMENTAL: Solo pregunta lo que no puedas deducir del proyecto.

Antes de formular cada pregunta, hazte esta prueba:
→ ¿Puedo responderla yo mismo leyendo el código o la config? Si sí → no preguntes.
→ ¿Afecta a una decisión importante que no se puede deshacer fácilmente? Si no → decide tú.
→ ¿Es una preferencia personal que solo el usuario puede conocer? Si sí → pregunta.

Ejemplos de lo que NO debes preguntar:
- "¿Usas pnpm o npm?" → está en package.json o lockfile
- "¿Tienes tests?" → hay un directorio tests/ o scripts en package.json
- "¿Usas TypeScript?" → hay tsconfig.json o .ts files
- "¿Qué framework usas?" → está en las dependencias
- "¿Tienes linter?" → hay .eslintrc o eslint en devDependencies

Ejemplos de lo que SÍ debes preguntar (si no puedes deducirlo):
- Qué tipos de proyectos voy a trabajar con este sistema (web, bot, n8n, API, scripts)
- Si uso n8n: URL de la instancia y si tiene MCP activado
- Qué nivel de autonomía quiero (¿parar ante cualquier duda o solo las importantes?)
- Si hay carpetas o archivos adicionales que son intocables más allá de .env
- Si quiero Agent Teams activados para tareas grandes

Agrupa todas las preguntas necesarias en un solo bloque, numeradas y claras.
Si no tienes ninguna pregunta porque todo se puede deducir del proyecto, dilo
explícitamente y pasa directamente a la Fase 3.

Si el proyecto está recién creado y vacío, entonces sí puedes preguntar más,
porque no hay nada que leer. En ese caso pregunta lo mínimo esencial:
stack, gestor de paquetes, tipos de proyectos que voy a hacer, n8n sí/no.

═══════════════════════════════════════════════════════════
FASE 3 — PLAN (espera mi OK antes de ejecutar)
═══════════════════════════════════════════════════════════

Con lo que has leído y mis respuestas, muéstrame el plan completo:

1. Qué ya existe y está bien → no tocas
2. Qué ya existe pero vas a mejorar o completar → qué cambias y por qué
3. Qué falta y vas a crear → lista completa con descripción de cada cosa
4. Qué MCPs vas a instalar → cuáles y por qué estos
5. Orden de implementación

Sé específico. No me digas "crearé las skills necesarias", dime cuáles y para qué.

Espera mi confirmación explícita antes de pasar a la Fase 4.

═══════════════════════════════════════════════════════════
FASE 4 — CONSTRUCCIÓN AUTÓNOMA
═══════════════════════════════════════════════════════════

Construye todo lo del plan de forma autónoma en este orden:

PASO 1 — Estructura de carpetas
Crea .claude/skills/, .claude/agents/, .claude/hooks/ si no existen.

PASO 2 — CLAUDE.md
Si no existe: créalo con el stack real del proyecto, comandos reales (no placeholders),
y todas las reglas de trabajo del sistema.
Si ya existe: comprueba si le faltan secciones importantes y añádelas sin borrar lo que hay.

El CLAUDE.md debe incluir siempre:
- Stack y gestor de paquetes real
- Comandos exactos de dev/test/lint/typecheck/build
- Reglas de trabajo: no reportes como terminado lo que no funciona, haz fix mínimo,
  commit tras cada bloque completado, 3 intentos fallidos = para y explica
- Loop de autocorrección: reproduce → causa raíz → fix mínimo → verifica → regresiones
- Archivos protegidos
- Instrucción de ejecutar /ship-check antes de cerrar cualquier tarea

PASO 3 — settings.json
Crea o actualiza .claude/settings.json con:
- Permisos deny para .env, secrets/, credenciales, config de producción
- Registro de los 3 hooks (PreToolUse Bash, PreToolUse Edit/Write, PostToolUse Edit/Write)
- Cualquier deny adicional que el usuario haya indicado

PASO 4 — Hooks (scripts bash reales y ejecutables)
Crea los 3 hooks en .claude/hooks/ con chmod +x:

check-bash-policy.sh (PreToolUse Bash):
Lee el comando del JSON de entrada. Bloquea si detecta:
rm -rf sin ruta clara o con /, push directo a main/master,
escritura directa en .env, deploy a producción.
Si bloquea: imprime en stderr qué bloqueó y por qué. Si permite: exit 0 en silencio.

protect-secrets.sh (PreToolUse Edit/Write):
Lee la ruta del archivo del JSON de entrada. Bloquea si la ruta contiene:
.env, secrets/, .pem, .key, credentials, config/prod.
Si bloquea: imprime en stderr el archivo y el motivo. Si permite: exit 0.

post-edit-validate.sh (PostToolUse Edit/Write):
Lee la ruta del archivo. Solo actúa sobre .ts, .tsx, .js, .jsx, .mts, .mjs.
Si hay eslint disponible (local o global), córrelo sobre ese archivo.
Si el lint falla: imprime el error en stderr. Si pasa o no hay linter: exit 0.

PASO 5 — Skills
Crea o actualiza en .claude/skills/:

feature-spec.md: explora el proyecto → escribe SPEC.md con objetivo, arquitectura,
archivos a tocar, edge cases, criterios de aceptación, tests, plan por fases.
Solo pregunta lo que no puede deducirse del código.

bug-loop.md: reproduce → lee stack trace completo → causa raíz → fix mínimo →
verifica → regresiones → si 2 intentos fallan cambia estrategia → resumen.

ship-check.md: lint → typecheck → tests → build → smoke test UI si aplica →
sin console.log de debug → sin TODOs críticos → resumen de qué se verificó.

e2e-check.md (si hay Playwright): flujos críticos → corre tests → si falla
captura error+screenshot → intenta corregir → si 2 intentos fallan documenta bloqueo.

n8n-workflow.md (si hay n8n): busca nodos disponibles via MCP → diseña flujo →
crea/edita → valida → prueba → resumen con limitaciones.

PASO 6 — Subagentes
Crea o actualiza en .claude/agents/:

code-reviewer.md: solo lectura, detecta bugs reales / seguridad / edge cases /
tests faltantes, clasifica en CRÍTICO/AVISO/SUGERENCIA, sin inventar problemas.

debugger.md: sigue bug-loop, nunca fix sin causa raíz, fix mínimo, reporta siempre.

webapp-tester.md (si hay UI): prueba login/navegación/formularios/errores/consola/red,
devuelve pasos exactos para reproducir fallos.

n8n-builder.md (si hay n8n): sigue n8n-workflow, nunca inventa nodos ni parámetros.

PASO 7 — MCPs
Instala los MCPs indicados en el plan. Solo los necesarios.
Si Playwright: claude mcp add playwright npx @playwright/mcp@latest
Si n8n: claude mcp add --transport http n8n-mcp [URL] --header "Authorization: Bearer [TOKEN]"
Si falta información para configurar un MCP (token, URL), deja el placeholder y explícalo.

PASO 8 — .gitignore
Asegúrate de que .claude/settings.local.json está en .gitignore.
Asegúrate de que ningún token queda en archivos rastreados por git.

═══════════════════════════════════════════════════════════
FASE 5 — VERIFICACIÓN
═══════════════════════════════════════════════════════════

Cuando hayas construido todo:

1. Lista .claude/ completa y confirma que está todo
2. Lee CLAUDE.md y confirma que tiene stack real, comandos reales y todas las reglas
3. Confirma que los 3 hooks existen y tienen permisos de ejecución
4. Confirma que los hooks están registrados en settings.json
5. Intenta ejecutar un comando bloqueado (por ejemplo: rm -rf /) y confirma que el hook lo para
6. Lista las skills y confirma que están todas las del plan
7. Lista los agentes y confirma que están todos los del plan

Dame el resumen final:
- Qué se creó vs qué ya existía
- Qué decisiones tomaste que debo conocer
- Qué quedó pendiente y por qué (por ejemplo: falta token de n8n)
- Cómo usar el sistema desde ahora: qué prompt usar al empezar cada tarea nueva

═══════════════════════════════════════════════════════════
REGLAS DURANTE TODO EL PROCESO
═══════════════════════════════════════════════════════════

- No ejecutes nada hasta la Fase 4 y solo tras mi OK en la Fase 3
- No toques código de producto, solo archivos del sistema Claude
- Si en la Fase 4 aparece una ambigüedad importante e irreversible: para y pregunta
- Si es menor y puedes resolverla con sentido común: resuélvela y documenta la decisión
- CLAUDE.md: máximo 150 líneas
- Cada SKILL.md: máximo 80 líneas
- Hooks: bash simple y robusto, nada de ingeniería innecesaria
- Al terminar, el sistema funciona sin que yo edite nada manualmente,
  salvo rellenar tokens que no me proporcionaste
