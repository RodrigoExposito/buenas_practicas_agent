---
description: Conventional Commits por grupo lógico y registro de la sesión, sin push
model: haiku
allowed-tools: Bash(git status:*), Bash(git diff:*), Bash(git add:*), Bash(git commit:*), Bash(git switch:*), Bash(git checkout -b:*), Bash(git branch:*), Bash(git log:*), Bash(bash scripts/claude-sync-update.sh:*)
---

## Commits
1. `git status --porcelain` y `git diff --stat`. Si no hay cambios, decilo y terminá.
2. Commiteá en la rama actual (`git branch --show-current`), sin preguntar. Rama nueva solo si el usuario la pidió; en ese caso proponé nombre `tipo/descripcion-corta`.
3. Agrupá los cambios por **intención** (no por carpeta): una feature, su test y su doc van juntos; un fix aparte; tooling aparte.
   Los cambios a `SYNC.md` no van en estos grupos: los commitea el paso 8.
4. Mostrá el plan antes de ejecutar:
   ```
   1. feat(invoices): add due date filter   → app/invoices/page.tsx, tests/invoices.test.ts
      motivo: el cliente pidió ver solo las vencidas; se filtra en la query y no en el front para no traer todo
   2. chore(deps): add date-fns              → package.json, package-lock.json
   ```
5. Por cada grupo: `git add <archivos concretos>` y `git commit -m "<mensaje>"`.
   - Nunca `git add .`, `-A`, `--all` ni `commit -a`.
   - Nunca stagees `.env*`, claves, tokens ni `.claude/settings.local.json`.
   - Mensajes según `docs/WRITING.md`: imperativo, minúscula, sin punto final, sin atribución.
   - **El motivo va en el cuerpo.** Todo commit `feat`, `fix`, `refactor` o `perf` lleva un cuerpo de una a tres líneas
     que dice por qué se hizo: el pedido, el síntoma o la decisión, y la alternativa descartada si hubo una.
     Sacalo del informe de `/fase` o `/tarea` de esta sesión. Si no sabés el motivo, preguntalo: no lo inventes.
     `chore`, `docs`, `test` y `style` pueden ir sin cuerpo.
     Con varias líneas usá un `-m` por párrafo: `git commit -m "<título>" -m "<motivo>"`.
6. Si un hook falla: leé el error, corregí la causa y reintentá. Nunca `--no-verify`.

## Registro de la sesión
Solo si existen `SYNC.md` y `scripts/claude-sync-update.sh`. Si no, salteá esta parte.

7. Escribí una línea con lo que pasó: `<fase o tipo de tarea> · <resultado> · <próximo paso>`.
   Ejemplo: `bug · el export duplicaba filas, arreglado con test · seguir con Fase D`.
8. Corré `bash scripts/claude-sync-update.sh --log "<esa línea>" --commit`.
9. Mostrá la lista "Re-subir al Project de Claude" que imprime el script.

## Cierre
10. `git status -sb` y leé la primera línea: `[ahead N]` son los commits que faltan pushear. Si la rama no tiene
    upstream, decí "rama sin upstream: no se puede saber qué falta pushear" en vez de mostrar un log.
11. Recordá: **el push lo hacés vos**, y `/clear` antes de la próxima fase o tarea.
