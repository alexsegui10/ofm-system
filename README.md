# Claude Code Core Template

Repo plantilla para arrancar cualquier proyecto con el sistema autónomo de Claude Code
ya configurado desde el primer momento. Clónalo, pega un prompt, y Claude monta todo solo.

---

## Requisitos

- Claude Code CLI instalado (`curl -fsSL https://claude.ai/install.sh | bash`)
- Claude Code v2.1.32 o superior (`claude --version`)
- Cuenta Claude Pro, Max, Teams o Enterprise (el plan gratuito no incluye Claude Code)

---

## Cómo usarlo en un proyecto nuevo

```bash
# Opción A — usando GitHub template (recomendado)
gh repo create mi-proyecto --template TU_USUARIO/claude-core-template --clone
cd mi-proyecto
claude
# Pega el contenido de SETUP_PROMPT.md
```

```bash
# Opción B — copiar solo los archivos de Claude a un proyecto existente
cd mi-proyecto-existente
git clone https://github.com/TU_USUARIO/claude-core-template .claude-tmp
cp -r .claude-tmp/.claude .
cp .claude-tmp/SETUP_PROMPT.md .
cp .claude-tmp/CLAUDE.md .        # solo si no tienes CLAUDE.md ya
cp .claude-tmp/.mcp.json .        # solo si no tienes .mcp.json ya
rm -rf .claude-tmp
claude
# Pega el contenido de SETUP_PROMPT.md
```

---

## Qué hace el SETUP_PROMPT

Cuando lo pegas en Claude Code CLI, Claude:

1. **Explora** el proyecto en silencio — lee tu stack, dependencias, scripts, tests, config
2. **Pregunta solo lo que no puede deducir** — tipos de proyectos, si usas n8n, nivel de autonomía
3. **Espera tu OK** con el plan antes de tocar nada
4. **Construye todo solo** — CLAUDE.md con tu stack real, hooks ejecutables, skills, agentes, MCPs
5. **Verifica** que todo funciona antes de darte el resumen final

---

## Estructura del repo

```
claude-core-template/
├── SETUP_PROMPT.md          → pégalo en Claude Code CLI al iniciar cada proyecto
├── CLAUDE.md                → plantilla base (Claude la rellena con tu stack real)
├── .mcp.json                → MCPs del proyecto (vacío, Claude lo configura)
├── .gitignore
├── README.md
└── .claude/
    ├── settings.json        → permisos deny + registro de hooks
    ├── settings.local.json  → config local ignorada por git
    ├── hooks/
    │   ├── check-bash-policy.sh    → bloquea comandos bash peligrosos
    │   ├── protect-secrets.sh      → bloquea ediciones en .env y credenciales
    │   └── post-edit-validate.sh   → corre eslint tras cada edición
    ├── skills/
    │   ├── feature-spec.md   → convierte una idea en especificación técnica
    │   ├── bug-loop.md       → bucle disciplinado para corregir errores
    │   ├── ship-check.md     → checklist final antes de cerrar una tarea
    │   ├── e2e-check.md      → verifica UI con Playwright
    │   └── n8n-workflow.md   → crea y valida workflows de n8n
    └── agents/
        ├── code-reviewer.md  → revisa diffs y detecta problemas reales
        ├── debugger.md       → especialista en errores y tests rotos
        ├── webapp-tester.md  → prueba flujos críticos en el navegador
        └── n8n-builder.md   → construye workflows de n8n via MCP
```

---

## MCPs disponibles

El template viene sin MCPs activos. Claude los instala según tu proyecto:

- **Playwright** — para testing de UI y bots con navegador
- **n8n** — para crear y editar workflows de n8n (necesitas URL y token de tu instancia)

---

## Agent Teams (experimental)

Para tareas grandes que se pueden paralelizar, activa Agent Teams:

```bash
# En .claude/settings.json añade:
{
  "env": {
    "CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS": "1"
  }
}
```

Requiere Claude Code v2.1.32+. Usa Opus 4.6 para mejores resultados.

---

## Cómo subir este repo a GitHub como template

```bash
# 1. Crear el repo en GitHub
gh repo create claude-core-template --public --description "Claude Code core template"

# 2. Push inicial
git remote add origin https://github.com/TU_USUARIO/claude-core-template
git push -u origin main

# 3. Activarlo como template en GitHub
# Ve a github.com/TU_USUARIO/claude-core-template → Settings → 
# marca el checkbox "Template repository" → Save
```
