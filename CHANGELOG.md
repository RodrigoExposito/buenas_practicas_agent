# Changelog

Todos los cambios relevantes del kit se registran en este archivo.

El formato sigue [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/)
y el proyecto usa [versionado semántico](https://semver.org/lang/es/).

## [Sin publicar]

### Cambiado
- Archivos de entorno en dos grupos. Los secretos (`.env`, `.env.local`, `.env.production*`) siguen
  bloqueados para los agentes. Los locales (`.env.development.local`, `.env.test.local`) los crean y
  mantienen los agentes, solo con valores de desarrollo; ya no se le pide al humano que los cree.
- Si falta un archivo de secretos, el agente lo crea desde `.env.example` y pide solo los valores.
- El arquitecto no escribe pasos previos para el humano que un agente puede hacer.
- `.gitignore` y el hook `pre-commit` aceptan plantillas `.env.*.example` (por ejemplo
  `.env.development.example`).

## [4.1.0] - 2026-12-05

Sin cambios de comportamiento en el flujo de trabajo: documentación, onboarding, instalador y CI.

### Agregado
- Guías para principiantes: `docs/EMPEZAR.md`, `docs/GLOSARIO.md`, `docs/PROBLEMAS.md`,
  `docs/COSTOS.md` y `docs/QUE-TOCA.md`.
- `uninstall.sh`: borra solo los archivos del kit que siguen sin editar, con `--dry-run` y confirmación.
- `install.sh --version`, que lee el archivo `VERSION`.
- Chequeo previo en `install.sh`: sistema operativo, `git`, `python3` (3.9 o más), `node`, `npx` y
  `claude`, con el comando para instalar lo que falte.
- CI en GitHub Actions (shellcheck, ruff, prueba del instalador y links), plantillas de issues y de
  PR, `CONTRIBUTING.md` y `SECURITY.md`.

### Cambiado
- El README pasa a ser una página de producto para quien nunca usó Claude Code.
- El historial de versiones se muda a este archivo y la referencia técnica a `docs/REFERENCIA.md`.
- `install.sh` se detiene sin escribir nada si falta `git` o `python3`. Antes avisaba al final.
- La salida del instalador usa ✓ / ! / ✗ con texto, y color solo en una terminal sin `NO_COLOR`.
- La lista de archivos del kit vive en `lib/kit-files.sh`, compartida por el instalador y el
  desinstalador.

### Corregido
- Hallazgos de shellcheck (SC2254 en `claude-sync-update.sh`) y de ruff en `ai-lint.py` y
  `session-report.py`, sin cambio de comportamiento.

## [4.0.0]

<!-- Sección original del README: "Qué cambió en v4" -->

### Qué cambió en v4

Sale de medir el uso real del kit: de nueve comandos se usaban tres, y la mayor parte del trabajo
(arreglos, ajustes, entender código) pasaba por fuera de `/fase` porque no había otro camino.

| # | Cambio | Dónde |
|---|--------|-------|
| 1 | **`/tarea`**: un camino corto para bug, cambio chico, refactor e investigación. Absorbe a `/rescate` | `commands/tarea.md` |
| 2 | **El cierre va dentro de `/commit`**: línea en el log de `SYNC.md` y lista de docs a re-subir. `/cerrarsesion` deja de existir | `commands/commit.md` |
| 3 | **Fricciones del entorno** se anotan como `propuesta` al terminar `/fase` o `/tarea` y se aprueban en `/retomar` | `fase.md`, `tarea.md`, `retomar.md`, `HARNESS.md` |
| 4 | **Prueba humana solo si se toca un flujo crítico** | `commands/fase.md`, `commands/tarea.md` |
| 5 | **Cuatro comandos pasan a opcionales** | `opcionales/commands/`, `install.sh --con-opcionales` |
| 6 | El instalador **retira** los comandos que ya no se usan a `~/.claude/.kit-retirados-<fecha>/` | `install.sh` |
| 7 | **Programador: reusar antes de escribir.** Busca callers, usa lo que ya existe en el repo, la librería estándar o una dependencia instalada, y recién después escribe el mínimo. Nunca recorta validación, errores, seguridad ni accesibilidad | `agents/programador.md` |
| 8 | **Tests condicionales.** Test primero siempre en flujos críticos; en bugs y lógica nueva, cuando hay un camino barato; en cambios triviales, ninguno. Mejor ningún test que uno que prueba mocks | `agents/programador.md` |
| 9 | **Review que mira estructura.** `/revisar` lee los callers y helpers fuera del diff y suma un foco `estructura` que puede bloquear: duplicados de algo que ya existe, casos especiales pegados en flujos ajenos, lógica en la capa equivocada, archivos que pasan el límite. Los hallazgos salen numerados y en lenguaje simple. Solo se valida lo que bloquea | `agents/revisor.md`, `commands/revisar.md` |
| 10 | **El motivo de cada cambio queda en git.** `/commit` escribe en el cuerpo del commit por qué se hizo (pedido, síntoma o decisión). `/tarea por qué <algo>` lo lee desde ahí | `commands/commit.md`, `templates/WRITING.md` |
| 11 | **Skill de verificación por proyecto** (`verify-<app>`): cómo arrancar, manejar y comprobar la app real, sea web, CLI o pipeline. El verificador la usa antes que el navegador | `templates/verify-skill.md`, `agents/verificador.md`, Etapa 6 |

Los umbrales de `/tarea` (~5 archivos para ser fase, ~50 líneas para pedir review) son un punto de partida, no una medición. Ajustalos con el uso.

Proyectos creados con v3: los comandos se actualizan solos al reinstalar. La lista de comandos en el `CLAUDE.md`
del proyecto queda vieja; copiá el bloque "Comandos del kit" de `templates/CLAUDE.md`.

## [3.0.0]

<!-- Sección original del README: "Qué cambió en v3" -->

### Qué cambió en v3

Ideas tomadas de los repos públicos de Anthropic (`claude-plugins-official`, `launch-your-agent`,
`claude-code-action`, `skills`, `claude-code-playground`) y adaptadas al flujo del kit.

| # | Cambio | Dónde |
|---|--------|-------|
| 1 | **Review del diff de alta señal**: tres revisores en paralelo (bugs, convenciones, fallos silenciosos) y una pasada que valida cada hallazgo | agente `revisor`, `/revisar`, paso 4 de `/fase` |
| 2 | **Criterios de aceptación binarios** (3–6 por fase) y tabla criterio / veredicto / evidencia | `ROADMAP.md`, arquitecto, verificador |
| 3 | **Hook de edición**: formato, lint y tipos sobre cada archivo tocado; regla violada dos veces → control determinista | `post-edit.sh`, `settings.json`, `/cerrarsesion` |
| 4 | **Entrevista iterativa**: una pregunta abierta, después tandas cortas con opciones | Etapa 1 |
| 5 | **Parking Lot con versión, motivo y cómo** | `PRODUCT.md`, Etapa 2 |
| 6 | **2–3 enfoques con trade-offs** antes de fijar el stack; exploración en paralelo en retrofit | Etapa 3, arquitecto |
| 7 | **Auditoría de vigencia de AGENTS.md / CLAUDE.md** con rúbrica | `/cerrarsesion`, `references/agents-md-rubric.md` |
| 8 | **Review de PRs en CI** (opcional) con permisos mínimos | `templates/github/claude-review.yml`, Etapa 6 |
| 9 | **Preflight de publicación** y pautas para escribir skills cortas | `/humanizar`, `references/preflight-publicacion.md`, `project-skill.md` |

Notas:
- El hook de edición solo corre herramientas que el proyecto ya tiene instaladas (prettier, eslint, tsc, ruff).
  Sin ninguna, no hace nada. `POST_EDIT_TSC=0` saltea el chequeo de tipos si tsc es lento en tu proyecto.
  Usa `.venv/bin/ruff` si existe, porque los hooks heredan el PATH del shell y no el del entorno virtual.
- El `revisor` usa Opus. Desde v4 cada `/revisar` lanza dos o tres revisores y valida solo los hallazgos que bloquean. Si el costo pesa, cambiá `model:` a `sonnet` en `agents/revisor.md`.
- El workflow de CI necesita el secret `ANTHROPIC_API_KEY` y consume tokens en cada PR. No pushea ni mergea.
- Proyectos creados con v2: copiá `scripts/post-edit.sh` y agregá el bloque `PostToolUse` de `templates/settings.json`
  a mano; los agentes y comandos se actualizan solos al reinstalar.

## [2.0.0]

<!-- Sección original del README: "Qué cambió en v2 (respecto de v1)" -->

### Qué cambió en v2 (respecto de v1)

| # | Cambio | Dónde |
|---|--------|-------|
| 1 | **Nunca OK sin evidencia**: todo lo no verificado se declara BLOQUEO / NO VERIFICADO | AGENTS.md, programador, verificador |
| 2 | **QA en navegador** desktop + móvil (390×844) con capturas, consola y red | verificador + Playwright MCP |
| 3 | **Flujos críticos** con test obligatorio; la fase no cierra si fallan | PRODUCT, ARCHITECTURE, `critical-flows.py`, `/fase` |
| 4 | **Smoke post-deploy** | `smoke.txt`, `smoke-test.sh`, `/postdeploy` |
| 5 | **MCPs mínimos**: lista blanca y justificación por MCP | `mcp.json`, `enabledMcpjsonServers`, Etapa 3 |
| 6 | **Skills de convenciones** por proyecto; CLAUDE.md corto | `project-skill.md`, Etapa 6 |
| 7 | **Observabilidad** de sesiones y OTel opcional | `session-report.py`, `/auditarsesion` |
| 8 | **Iterar el entorno**: cada fricción → cambio de regla/skill/hook aprobado | `/cerrarsesion`, `HARNESS.md` |
| 9 | **Revisión de componentes de terceros** | `review-component.py`, `/revisarcomponente` |
| 10 | **AGENTS.md** como fuente canónica | AGENTS.md + CLAUDE.md con `@AGENTS.md` |

Además: permisos `ask` para instalar dependencias, deploy y `curl`; detección de claves en el diff;
`clean-assets.sh` usa exiftool/ffmpeg (ya no requiere `--with-assets` ni uv).

**Decisión deliberada:** el push es manual. La review la hacen agentes, pero el merge y el push los decide una persona.
(Hasta v3 la prueba humana era en cada fase; desde v4 es solo cuando se toca un flujo crítico.)

