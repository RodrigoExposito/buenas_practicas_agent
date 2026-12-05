---
description: Trabajo fuera del roadmap - bug, cambio chico, refactor o investigación, por el camino más corto
argument-hint: "<qué hay que hacer, qué se rompió o qué querés entender>"
---

Encargo: `$ARGUMENTS`. Si está vacío, preguntá qué hay que hacer y esperá.

`/fase` es para las features del `ROADMAP.md`. `/tarea` es para todo lo demás.

## 1. Clasificar
Decí en una línea el tipo y seguí. Preguntá solo si de verdad no se puede saber.

| Tipo | Es cuando |
|------|-----------|
| `investigación` | hay que entender cómo funciona algo o por qué está hecho así. No se edita nada. |
| `bug` | algo anda mal, incluida una fase que no converge. |
| `cambio` | un ajuste acotado que no es feature nueva. |
| `refactor` | cambia la estructura y el comportamiento queda igual. |

**Es una fase, no una tarea** si agrega una feature nueva, crea un flujo crítico o toca más de ~5 archivos de producto.
En ese caso frená, decilo y proponé sumarla al `ROADMAP.md` con el subagente **arquitecto**.

## 2. Alcance, antes de editar
Leé el código que vas a tocar y mostrá, en no más de 5 líneas:
- archivos que cambian;
- quién llama a lo que cambia (`grep` de cada función, tipo o ruta que modificás);
- flujos críticos que toca (tabla de `docs/ARCHITECTURE.md`).

Seguí sin esperar aprobación. **Esperá un ok explícito** solo si la tarea toca un flujo crítico, datos persistidos
o migraciones, agrega una dependencia o borra archivos.

## 3. Camino según el tipo

### investigación
Solo lectura. Para "cómo funciona": recorré el flujo de punta a punta y citá `archivo:línea`.
Para "por qué está así": la respuesta sale del registro, no de suponer. Buscá en este orden: el cuerpo del commit que
introdujo la línea (`git blame` y `git log -1 --format=%B <hash>`), `docs/adr/` y el log de `SYNC.md`.
Si el registro no lo dice, respondé "no hay registro del motivo" y lo que sí se puede inferir, marcado como inferencia.
Si la búsqueda es amplia, delegala a un subagente de exploración. Saltá al paso 5 y terminá ahí: una investigación
no escribe ningún archivo, tampoco `SYNC.md` ni `docs/HARNESS.md`. Lo que haya para anotar queda en el informe.

### bug
1. **Reproducir**: comando y salida real. Si no se reproduce, decilo y pedí los pasos.
2. **Acotar**: `git log --oneline -15` y `git diff --stat`. ¿Desde qué commit falla? Va en "Causa o cambio" del informe
   (`desde <hash>` o `desde el origen`).
3. **Causa raíz**: hasta 3 hipótesis, cada una con la prueba que la confirma o descarta, usando comandos de solo
   lectura o tests. La causa es el primer lugar donde el sistema se equivoca, no donde se nota.
   Si está en código compartido, se arregla ahí una vez, no en cada caller.
4. **Test de regresión primero** cuando hay un camino barato: ya existe un archivo de test para ese código y el caso
   entra en pocas líneas. Tiene que fallar antes del arreglo por la razón correcta.
   Si no lo hay, usá el chequeo ejecutable más cercano (script, comando, recorrido) y decí por qué no hubo test.
   En un flujo crítico el test crítico es obligatorio.
5. **Arreglo mínimo.**

### cambio
Antes de escribir: ¿ya existe en el repo algo que lo resuelve? Usalo como lo usa el código de alrededor.
El diff más chico que resuelve el pedido completo, incluidos los callers, tests y fixtures que el cambio rompe.
Los tests los decide la tabla del programador: sí para una rama o una regla nueva, no para una composición directa de
piezas que ya tienen test.

### refactor
1. Corré los tests antes: tienen que estar en verde. Si nada cubre lo que vas a mover, primero un test que fije el
   comportamiento actual; si eso es caro, frená y decilo.
2. Primero borrar lo que sobra, después reorganizar.
3. Corré los mismos tests después. Un test que hubo que modificar es una señal de que cambió el comportamiento: explicalo.

### Quién edita
Delegá la edición al subagente **programador** con un encargo autocontenido:
> No es una fase del ROADMAP. Encargo: <qué>. Archivos de producto: <lista>. Callers a respetar: <lista>. Camino: <bug | cambio | refactor> según `/tarea`. Si hace falta un test y cuál, lo decide tu tabla de tests. Devolvé el resumen obligatorio con salidas reales y bloqueos.

## 4. Probar y revisar
- Corré tests y lint/types (comandos de `AGENTS.md`) y pegá la salida real. Nada es OK sin evidencia.
- Si tocó un flujo crítico: `python3 scripts/critical-flows.py run`, y **prueba humana** con un checklist corto. Esperá confirmación.
- Si cambió algo que el usuario usa (una pantalla, un comando, un archivo de salida) y el proyecto tiene una skill
  `verify-*` o es web: subagente **verificador** sobre ese recorrido. Si no hay ninguna de las dos: verificá la
  salida con un comando y pegala.
- `/revisar` si el diff pasa de ~50 líneas, toca un flujo crítico o cambia código con dos o más callers.
  Si no, salteala y decilo en el informe.
- Si no converge en 2 vueltas: frená. Mostrá qué se probó y qué se descartó, y proponé partir el problema o
  replanificar con el **arquitecto**. No sigas parchando.

## 5. Informe (formato fijo)
```
TAREA: <tipo> — <una línea>
Causa o cambio: <qué estaba mal y dónde, o qué se hizo>
Archivos: <lista>
Evidencia: <comando → resultado>
Revisión: <resultado de /revisar | salteada: motivo>
No verificado: <qué y por qué | nada>
Fuera de alcance: <lo roto que viste y no tocaste | nada>
Fricción de entorno: <qué te frenó que no era del código | ninguna>
```

## 6. Cerrar (solo si hubo ediciones)
- Lo de "Fuera de alcance" va a **Pendientes** de `SYNC.md`. No lo commitees aparte: entra en el commit de sync que hace `/commit`.
- Si hubo fricción de entorno, agregá una fila a `docs/HARNESS.md` con estado `propuesta` y el cambio concreto que
  la evitaría. No lo apliques: se aprueba en el próximo `/retomar`.
  - Si el síntoma ya tiene una fila `propuesta` sin aprobar: no la dupliques.
  - Si ya tiene una fila `aplicada` y volvió a pasar: la regla no alcanzó. La propuesta nueva es un control
    determinista (hook, chequeo en pre-commit o permiso `deny`), no otra regla en prosa.
- `/commit`, que también registra la sesión. El push lo hace el humano.
