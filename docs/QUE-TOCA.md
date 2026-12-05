# Qué toca el kit

Qué archivos crea o cambia el kit, en tu computadora y en cada proyecto, y qué no hace nunca.
Cada afirmación indica el archivo del kit donde se puede comprobar.

## En tu computadora

### Qué instala

`./install.sh` copia archivos dentro de `~/.claude`, la carpeta de configuración de Claude Code.
No toca nada fuera de ella. Si defines la variable `CLAUDE_HOME`, usa esa carpeta en su lugar.
La lista sale de `lib/kit-files.sh`, la misma que usa `uninstall.sh` para desinstalar.
Fuente: `install.sh`.

Siempre:

```
~/.claude/agents/arquitecto.md
~/.claude/agents/programador.md
~/.claude/agents/revisor.md
~/.claude/agents/verificador.md
~/.claude/commands/commit.md
~/.claude/commands/fase.md
~/.claude/commands/retomar.md
~/.claude/commands/revisar.md
~/.claude/commands/tarea.md
~/.claude/skills/iniciarproyecto/SKILL.md
~/.claude/skills/iniciarproyecto/references/agents-md-rubric.md
~/.claude/skills/iniciarproyecto/references/preflight-publicacion.md
~/.claude/skills/iniciarproyecto/scripts/ai-lint.py
~/.claude/skills/iniciarproyecto/scripts/claude-sync-update.sh
~/.claude/skills/iniciarproyecto/scripts/claude-sync.sh
~/.claude/skills/iniciarproyecto/scripts/clean-assets.sh
~/.claude/skills/iniciarproyecto/scripts/critical-flows.py
~/.claude/skills/iniciarproyecto/scripts/post-edit.sh
~/.claude/skills/iniciarproyecto/scripts/review-component.py
~/.claude/skills/iniciarproyecto/scripts/session-report.py
~/.claude/skills/iniciarproyecto/scripts/smoke-test.sh
~/.claude/skills/iniciarproyecto/scripts/sync-manifest.txt
~/.claude/skills/iniciarproyecto/templates/ADR.md
~/.claude/skills/iniciarproyecto/templates/AGENTS.md
~/.claude/skills/iniciarproyecto/templates/ARCHITECTURE.md
~/.claude/skills/iniciarproyecto/templates/CLAUDE.md
~/.claude/skills/iniciarproyecto/templates/HARNESS.md
~/.claude/skills/iniciarproyecto/templates/PRODUCT.md
~/.claude/skills/iniciarproyecto/templates/ROADMAP.md
~/.claude/skills/iniciarproyecto/templates/SYNC.md
~/.claude/skills/iniciarproyecto/templates/WRITING.md
~/.claude/skills/iniciarproyecto/templates/gitignore
~/.claude/skills/iniciarproyecto/templates/githooks/commit-msg
~/.claude/skills/iniciarproyecto/templates/githooks/pre-commit
~/.claude/skills/iniciarproyecto/templates/github/claude-review.yml
~/.claude/skills/iniciarproyecto/templates/mcp.json
~/.claude/skills/iniciarproyecto/templates/project-skill.md
~/.claude/skills/iniciarproyecto/templates/settings.json
~/.claude/skills/iniciarproyecto/templates/settings.telemetry.json
~/.claude/skills/iniciarproyecto/templates/smoke.txt
~/.claude/skills/iniciarproyecto/templates/verify-skill.md
```

Solo con `./install.sh --con-opcionales`:

```
~/.claude/commands/auditarsesion.md
~/.claude/commands/humanizar.md
~/.claude/commands/postdeploy.md
~/.claude/commands/revisarcomponente.md
```

También marca como ejecutables los scripts (`scripts/*.sh`, `scripts/*.py`) y los hooks de git
(`templates/githooks/*`) de esa lista.

### Qué hace con lo que ya tenías

- **Archivo igual al del kit:** no lo toca.
- **Archivo distinto:** antes de reemplazarlo guarda una copia al lado, con el sufijo `.bak-<fecha>`.
- **Comandos que el kit ya no usa** (`cerrarsesion.md`, `rescate.md`) y, si instalas sin
  `--con-opcionales`, los cuatro opcionales: los mueve a `~/.claude/.kit-retirados-<fecha>/`.
  No los borra.

Nunca borra archivos. Para ver qué haría sin cambiar nada:

```bash
./install.sh --dry-run
```

Cómo volver atrás: [PROBLEMAS.md](PROBLEMAS.md#volver-atras).

<a id="desinstalar"></a>
### Cómo desinstalar

```bash
./uninstall.sh
```

Borra solo los archivos de la lista de arriba, y solo si siguen iguales a los del kit: si editaste
uno, lo deja y te avisa. Pide confirmación (`--yes` la saltea) y acepta `--dry-run`. No toca los
backups `.bak-<fecha>` ni `.kit-retirados-<fecha>`, ni las carpetas `agents/`, `commands/` y
`skills/`, ni tus proyectos. Fuente: `uninstall.sh`.

### Qué no hace

- **No manda nada a internet.** `install.sh` y `uninstall.sh` solo leen y copian archivos locales.
  El único script del kit que hace pedidos de red es `scripts/smoke-test.sh`, y solo a la URL que le
  pases para probar tu app publicada.
- No instala programas ni dependencias. Antes de copiar nada revisa `git`, `python3` (3.9 o más),
  `node`, `npx` y `claude`, y te muestra el comando para instalar lo que falte. Si falta `git` o
  `python3`, se detiene sin escribir nada; el resto solo lo avisa.
- No cambia la configuración global de Claude Code (`~/.claude/settings.json`).

## En cada proyecto

### Archivos que crea `/iniciarproyecto`

Antes de sobrescribir un archivo que ya existe, pregunta. Fuente: `skills/iniciarproyecto/SKILL.md`,
etapas 2 a 6.

| Archivo | Qué es |
|---------|--------|
| `docs/PRODUCT.md` | Qué hace la app, para quién, [flujos críticos](GLOSARIO.md#flujo-critico) y [Parking Lot](GLOSARIO.md#parking-lot). |
| `docs/adr/0001-stack.md` | La decisión de tecnología ([ADR](GLOSARIO.md#adr)). |
| `docs/ARCHITECTURE.md` | Árbol de archivos, modelo de datos y tabla de flujos críticos. |
| `ROADMAP.md` | El plan en [fases](GLOSARIO.md#fase). |
| `AGENTS.md`, `CLAUDE.md` | Las reglas que Claude lee en cada sesión. |
| `SYNC.md` | Estado y registro de sesiones. |
| `docs/WRITING.md`, `docs/HARNESS.md` | Guía de escritura y registro de ajustes del entorno. |
| `.claude/settings.json` | Permisos y hooks de Claude Code para este proyecto. |
| `.mcp.json` | [MCPs](GLOSARIO.md#mcp) permitidos. Por defecto, solo Playwright. |
| `.gitignore` | Si ya existe, suma sus líneas a las tuyas. |
| `.githooks/` | Hooks de git (ver abajo). |
| `smoke.txt` | Rutas para el [smoke test](GLOSARIO.md#smoke-test). |
| `.claude/skills/convenciones-*/`, `.claude/skills/verify-*/` | [Skills](GLOSARIO.md#skill) del proyecto. |
| `scripts/` | Copia de los scripts del kit. |
| `.github/workflows/claude-review.yml` | Solo si aceptas la review en GitHub. |

También crea las carpetas vacías del plan (con un `.gitkeep`) y hace 4 commits
([baseline](GLOSARIO.md#baseline)). No escribe código de la app. En un proyecto existente no toca
`src/`.

### Hooks de git

`/iniciarproyecto` copia los hooks a `.githooks/` y ejecuta `git config core.hooksPath .githooks`
en ese repositorio. Fuente: `skills/iniciarproyecto/templates/githooks/`.

- **`pre-commit`** frena el commit si:
  - hay archivos `.env`, `.pem`, `.key` o `id_rsa` (salvo `.env.example`);
  - el cambio contiene algo con forma de clave o token (Anthropic, OpenAI, AWS, GitHub, clave privada);
  - hay caracteres invisibles o atribuciones a herramientas de IA (`scripts/ai-lint.py staged`).
- **`commit-msg`** borra del mensaje de commit las atribuciones a herramientas de IA y avisa si el
  mensaje no sigue el formato Conventional Commits.

### Permisos de Claude Code

`.claude/settings.json` define qué puede hacer Claude solo, qué tiene que preguntarte y qué no puede
hacer nunca en ese proyecto. Fuente: `skills/iniciarproyecto/templates/settings.json`.

- **Puede solo:** ver el estado de git, agregar archivos uno por uno, hacer commits, crear ramas,
  ejecutar los scripts del proyecto, los tests y el chequeo de tipos.
- **Te pregunta antes de:** instalar o quitar dependencias (`npm install`), cambiar commits ya hechos
  (`--amend`, `rebase`, `merge`), desplegar (`vercel`, `netlify`), publicar un paquete
  (`npm publish`) y hacer pedidos a internet con `curl`.
- **No puede nunca:** hacer `git push`, agregar todo de golpe (`git add .`, `-A`), saltarse los hooks
  (`--no-verify`), borrar cambios (`git reset --hard`, `git clean -f`, `rm -rf`), ni leer o editar
  archivos `.env`.

Además, solo habilita los MCPs de la lista (`enabledMcpjsonServers`), y registra dos hooks de
Claude Code: un resumen del proyecto al abrir la sesión (`scripts/claude-sync.sh`) y el formato y
chequeo de cada archivo editado (`scripts/post-edit.sh`).

## Qué NO hace el kit

- **No hace push.** `git push` está prohibido en los permisos; lo haces tú.
  Fuente: `templates/settings.json`, `deny`.
- **No despliega.** `vercel` y `netlify` piden tu aprobación. El kit solo prueba una URL que ya
  publicaste (`scripts/smoke-test.sh`). Fuente: `templates/settings.json`, `ask`.
- **No instala dependencias sin preguntar.** `npm install`, `npm i` y `npm uninstall` piden
  aprobación. Fuente: `templates/settings.json`, `ask`.
- **No sube tus claves.** No puede leer ni editar los archivos con credenciales reales (`.env`,
  `.env.local`, `.env.production*`), `.gitignore` los deja fuera de git y el hook
  `pre-commit` frena claves en el código. Fuente: `templates/settings.json`, `templates/gitignore`,
  `templates/githooks/pre-commit`.
