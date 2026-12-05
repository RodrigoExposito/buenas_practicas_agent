# Cómo contribuir

Gracias por querer mejorar el kit. Cualquier aporte suma: un error en la documentación, un paso que no
se entendía, un problema que te pasó.

## El principio del kit

**Cada línea que agregues tiene que evitar un error real.** El kit es chico a propósito: cada regla
se lee en cada sesión, consume contexto y compite con las demás. Antes de proponer algo, cuenta qué
salió mal sin eso.

Por la misma razón, **los prompts internos se mantienen cortos**: `skills/`, `agents/` y `commands/`
son instrucciones que Claude lee enteras. Una regla nueva reemplaza o acorta otra cuando se puede.
Si una regla se puede volver un control automático (un hook, un script, un permiso), mejor eso que
más texto.

## Cómo proponer un cambio

- **Algo no funciona, una idea o una duda:** abre un
  [issue](https://github.com/RodrigoExposito/buenas_practicas_agent/issues/new/choose). Hay plantillas
  para cada caso.
- **Un cambio concreto:**
  1. Haz un fork del repositorio y crea una rama.
  2. Haz el cambio más chico que resuelve el problema.
  3. Corre los tests (abajo).
  4. Abre un pull request contra `main` contando qué cambia, por qué y cómo lo probaste.

Commits en formato [Conventional Commits](https://www.conventionalcommits.org/es/v1.0.0/)
(`fix:`, `feat:`, `docs:`…), con el porqué en el cuerpo. Si el cambio afecta a quien usa el kit,
agrega una línea en [CHANGELOG.md](CHANGELOG.md), sección `[Sin publicar]`.

La documentación va en español neutro, con frases cortas y un paso por acción.

## Cómo correr los tests

Los mismos que corre la CI (`.github/workflows/ci.yml`). Necesitas `shellcheck` y `ruff`; la forma
más simple de tener las mismas versiones que la CI es un entorno virtual:

```bash
python3 -m venv .venv
```

```bash
.venv/bin/pip install shellcheck-py==0.11.0.1 ruff==0.17.6
```

Después, desde la raíz del repo:

```bash
.venv/bin/shellcheck -x -S warning install.sh uninstall.sh lib/*.sh tests/*.sh skills/iniciarproyecto/scripts/*.sh skills/iniciarproyecto/templates/githooks/*
```

```bash
.venv/bin/ruff check --isolated skills/iniciarproyecto/scripts/ tests/
```

```bash
bash tests/install-test.sh
```

```bash
python3 tests/check-links.py
```

`tests/install-test.sh` instala y desinstala en una carpeta temporal: no toca tu `~/.claude`.
`.venv/` no se sube al repositorio.
