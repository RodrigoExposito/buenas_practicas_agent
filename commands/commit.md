---
description: Conventional Commits por grupo lógico y registro de la sesión, sin push
model: haiku
allowed-tools: Bash(git status:*), Bash(git diff:*), Bash(git add:*), Bash(git commit:*), Bash(git switch:*), Bash(git checkout -b:*), Bash(git branch:*), Bash(git log:*), Bash(bash scripts/claude-sync-update.sh:*)
---

## Commits
1. `git status --porcelain` y `git diff --stat`. Si no hay cambios, decilo y terminá.
2. Preguntá: ¿commit en la rama actual (`git branch --show-current`) o en una rama nueva? Si es nueva, proponé nombre `tipo/descripcion-corta`.
3. Agrupá los cambios por **intención** (no por carpeta): una feature, su test y su doc van juntos; un fix aparte; tooling aparte.
4. Mostrá el plan antes de ejecutar:
   ```
   1. feat(invoices): add due date filter   → app/invoices/page.tsx, tests/invoices.test.ts
   2. chore(deps): add date-fns              → package.json, package-lock.json
   ```
5. Por cada grupo: `git add <archivos concretos>` y `git commit -m "<mensaje>"`.
   - Nunca `git add .`, `-A`, `--all` ni `commit -a`.
   - Nunca stagees `.env*`, claves, tokens ni `.claude/settings.local.json`.
   - Mensajes según `docs/WRITING.md`: imperativo, minúscula, sin punto final, sin atribución.
6. Si un hook falla: leé el error, corregí la causa y reintentá. Nunca `--no-verify`.

## Registro de la sesión
Solo si existen `SYNC.md` y `scripts/claude-sync-update.sh`. Si no, salteá esta parte.

7. Escribí una línea con lo que pasó: `<fase o tipo de tarea> · <resultado> · <próximo paso>`.
   Ejemplo: `bug · el export duplicaba filas, arreglado con test · seguir con Fase D`.
8. Corré `bash scripts/claude-sync-update.sh --log "<esa línea>" --commit`.
9. Mostrá la lista "Re-subir al Project de Claude" que imprime el script.

## Cierre
10. `git log --oneline @{u}..HEAD 2>/dev/null || git log --oneline -5` para ver lo que falta pushear.
11. Recordá: **el push lo hacés vos**, y `/clear` antes de la próxima fase o tarea.
