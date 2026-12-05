@AGENTS.md

# Específico de Claude Code

## Roles de modelo
- `arquitecto` (Opus): plan, datos, ADRs. No toca código de producto.
- `programador` (Sonnet): implementa UNA fase o tarea con el cambio más chico que la resuelve. Reusa antes de escribir.
- `verificador` (Sonnet): QA ciego. No edita. Maneja la app real con la skill `verify-*` del proyecto, o en el navegador si es web.
- `revisor` (Opus): revisa el cambio y el código conectado con un foco (correctitud, estructura, convenciones). No edita.

## Comandos del kit
- `/retomar` dónde estamos, propuestas de entorno pendientes
- `/fase` implementar la siguiente fase del roadmap
- `/tarea <qué>` todo lo que no es una fase: bug, cambio chico, refactor, investigación
- `/revisar` review de correctitud y estructura del cambio (lo llaman `/fase` y `/tarea`; también sirve suelto)
- `/commit` commits por grupo lógico + registro de la sesión en `SYNC.md`

## Contexto
- Brief automático al iniciar sesión (hook `SessionStart` → `scripts/claude-sync.sh`).
- Si el contexto pasa ~60%, terminá la unidad de trabajo y sugerí `/commit` + `/clear`. No hagas `/compact` en medio de una fase.
- Exploración amplia (buscar en muchos archivos) → subagente, para no ensuciar el hilo principal.

## Hooks
- `PostToolUse` sobre Edit/Write → `scripts/post-edit.sh`: formatea y chequea el archivo editado. Si devuelve errores, se corrigen antes de seguir.

## MCPs
Solo los de `.mcp.json`. No sugieras instalar MCPs nuevos sin pasar por el ADR de stack.
