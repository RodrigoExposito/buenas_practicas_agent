---
description: Implementa la siguiente fase - programador, verificador, review, prueba humana, commit
argument-hint: "[letra o nombre de fase; vacío = la siguiente pendiente]"
---

Ejecutá UNA fase del roadmap. Fase pedida: `$ARGUMENTS` (si está vacío, la primera `[ ]` de `ROADMAP.md`).

## 1. Preparar
- Marcá la fase como `[~]` en `ROADMAP.md` y corré `bash scripts/claude-sync-update.sh --fase "<nombre de la fase>"`.
- Mostrá en 3 líneas: objetivo, archivos, flujos críticos que toca.

## 2. Implementar
Delegá al subagente **programador** con este encargo:
> Implementá la fase "<nombre>" de ROADMAP.md siguiendo AGENTS.md y las skills convenciones-* que apliquen. Tests según tu tabla; si toca CF-xx, el test crítico va primero. Devolvé el resumen obligatorio con salidas reales y bloqueos.

Si el programador reporta **BLOQUEOS**, frená y mostralos al humano antes de seguir.

## 3. Verificar
Delegá al subagente **verificador** (contexto limpio, sin el razonamiento del programador):
> Verificá la fase "<nombre>" de ROADMAP.md contra sus criterios de aceptación. Informe en el formato fijo.

- **RECHAZADA** → volvé al paso 2 con el informe (máximo 2 vueltas). A la tercera frená: mostrá qué se probó y qué se descartó, y proponé partir la fase con el subagente **arquitecto**. No sigas parchando.
  En cada vuelta el programador corrige lo que marca el informe y nada más: si se cambian varias cosas a la vez no se sabe cuál arregló o rompió qué.
- **NO VERIFICABLE** → mostrale al humano qué falta (acceso, datos, servicio) y esperá.
- **APROBADA** → seguí.

## 4. Review del diff
Corré `/revisar` sobre los cambios sin commitear de la fase (correctitud y estructura en paralelo, y validación de lo que bloquea).
- **SIN HALLAZGOS** → seguí.
- **SOLO MEJORAS** → seguí. Las mejoras van a **Pendientes** de `SYNC.md`.
- **BLOQUEA** → volvé al paso 2 con los hallazgos que bloquean, y después repetí el paso 3. Cuenta dentro de las 2 vueltas.

## 5. Gate de flujos críticos
Corré `python3 scripts/critical-flows.py check --strict` solo sobre los CF que toca la fase y `python3 scripts/critical-flows.py run`.
Si algún CF de esta fase falla o no tiene test, la fase **no cierra**.

## 6. Prueba humana (solo si la fase toca un flujo crítico)
Si la fase toca algún CF: mostrá la sección "Para el humano" del informe del verificador como checklist y
**esperá confirmación explícita**. No avances con un "dale" ambiguo: pedí que confirme que los probó.
Si no toca ninguno: no esperes. Mostrá la tabla de criterios con su evidencia y seguí al paso 7.

## 7. Cerrar
- Marcá la fase `[x]` en `ROADMAP.md`.
- Si algo del entorno frenó la fase (faltó contexto en AGENTS.md o en una skill, un permiso o un MCP bloqueó, el
  agente repitió un error que una regla habría evitado, o dijo que algo andaba y no era cierto), agregá una fila a
  `docs/HARNESS.md` con estado `propuesta` y el cambio concreto. No lo apliques: se aprueba en el próximo `/retomar`.
  Si el síntoma ya tiene una fila `propuesta` sin aprobar, no la dupliques. Si ya tiene una fila `aplicada` y volvió
  a pasar, la propuesta nueva es un control determinista (hook, chequeo en pre-commit o permiso `deny`), no otra
  regla en prosa.
- Corré `/commit`, que también registra la sesión.
