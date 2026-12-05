---
description: Review del cambio - correctitud y estructura en paralelo, leyendo más allá del diff, con validación de lo que bloquea
argument-hint: "[rango git, ej. main..HEAD; vacío = cambios sin commitear]"
---

Revisá los cambios sin editar nada. Rango pedido: `$ARGUMENTS`.

## 1. Juntar el cambio
- Sin argumento: `git diff HEAD` más los archivos nuevos de `git status --porcelain` (los `??` no salen en el diff: leelos enteros).
- Con argumento: `git diff $ARGUMENTS`.
- Si no hay cambios, decilo y terminá.
- Listá las funciones, tipos y rutas que cambiaron de firma o de comportamiento.
- Fijate si hay skills `convenciones-*` que apliquen a los archivos tocados.

## 2. Revisar (en paralelo, en un mismo mensaje)
Lanzá un subagente **revisor** por foco:
- `correctitud`: siempre.
- `estructura`: siempre.
- `convenciones`: solo si existe alguna skill `convenciones-*` para esos archivos, o si `AGENTS.md` tiene completadas
  las secciones "Estructura" o "Estilo de código". Reglas de trabajo (cuándo testear, qué no pushear) no cuentan.

A cada uno pasale: el foco, qué se quiso hacer (nombre y objetivo de la fase o tarea; en una revisión suelta decí
"sin objetivo declarado, deducilo del cambio"), la lista de archivos tocados,
cómo obtener el diff y la lista de lo que cambió de firma. No les pases el razonamiento del programador ni les sugieras qué buscar.

## 3. Validar lo que bloquea
Por cada hallazgo marcado `bloquea`, lanzá un subagente **revisor** en modo validar (en paralelo).
- `CONFIRMADO` → queda. Si el validador corrige un detalle (un caller mal nombrado, una línea), usá su versión.
- `DESCARTADO` → se elimina del informe. No lo menciones como "posible".

Los hallazgos `mejora` no se validan: van al informe tal como llegaron.

Antes de validar, unificá:
- El mismo problema en el mismo lugar reportado por dos focos es un solo hallazgo, con la severidad más alta y los dos focos.
- Dos problemas distintos en el mismo lugar (por ejemplo, un wrapper y su test) son dos hallazgos.
- Una nota que un revisor deja para otro foco: si coincide con un hallazgo que ya está, se ignora; si no, entra como
  hallazgo de ese foco y se valida si bloquea.

## 4. Informe
Numerá los hallazgos de corrido, para que se pueda contestar "arreglá el 2 y el 5".
```
REVIEW: <fase, tarea o rango>
Qué hace este cambio: <dos o tres frases simples>
VEREDICTO: SIN HALLAZGOS | BLOQUEA | SOLO MEJORAS

Bloquean:
1. <título> (<archivo>:<líneas>) [correctitud | estructura | convenciones]
   Qué es: ...
   Problema: ...
   Arreglo: ...
   Si no se arregla: ...

Mejoras:
2. ...

Líneas que se podrían borrar: <n aproximado, si hay hallazgos de estructura>
Descartados en validación: <n>
No revisado: <lo que importaba y no se pudo comprobar | nada>
```
Si quedó en cero: "Sin hallazgos. Se revisaron correctitud y estructura" (y convenciones, si corrió).

## 5. Qué sigue
- **BLOQUEA** dentro de `/fase` o `/tarea`: los hallazgos que bloquean vuelven al programador. Corrige esos y nada más.
  Las mejoras se arreglan en la misma vuelta solo si son de pocas líneas; si no, van a **Pendientes** de `SYNC.md`.
- **SOLO MEJORAS**: no frena. Van a **Pendientes** de `SYNC.md`, salvo que el humano pida arreglarlas ahora.
- Fuera de `/fase` y `/tarea`: mostrá el informe y preguntá qué números se arreglan.

Este review no reemplaza al verificador (que prueba comportamiento) ni a la prueba humana en flujos críticos.
