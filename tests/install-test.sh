#!/usr/bin/env bash
# Prueba install.sh y uninstall.sh en un CLAUDE_HOME temporal. No toca ~/.claude.
# Uso: bash tests/install-test.sh
set -euo pipefail
repo="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
export CLAUDE_HOME="$tmp/claude"
export NO_COLOR=1
failures=0

pass() { echo "PASA  $1"; }
flunk() { echo "FALLA $1"; failures=$((failures + 1)); }
snapshot() { # lista de archivos y carpetas con su contenido, para comparar antes y después
  (cd "$CLAUDE_HOME" && find . -print | LC_ALL=C sort | while IFS= read -r p; do
    if [ -f "$p" ]; then echo "$p $(cksum < "$p")"; else echo "$p/"; fi
  done)
}
run() { # run <nombre> <comando...>: muestra la salida con sangría
  echo "--- $1"
  shift
  "$@" 2>&1 | sed 's/^/    /'
  return "${PIPESTATUS[0]}"
}

# Un ~/.claude que ya tiene cosas del usuario.
mkdir -p "$CLAUDE_HOME/agents" "$CLAUDE_HOME/commands" "$CLAUDE_HOME/skills/otra"
echo "mío" > "$CLAUDE_HOME/commands/mio.md"
echo "mía" > "$CLAUDE_HOME/skills/otra/SKILL.md"
before="$(snapshot)"

# 1. --dry-run no escribe nada
run "install --dry-run" "$repo/install.sh" --dry-run
[ "$(snapshot)" = "$before" ] && pass "dry-run no escribe nada" || flunk "dry-run escribió archivos"

# 2. install, después uninstall: queda como antes
run "install" "$repo/install.sh"
[ -f "$CLAUDE_HOME/agents/revisor.md" ] && pass "install copia los agentes" || flunk "install no copió agents/revisor.md"

# 3. install dos veces: la segunda no cambia nada
out="$(run "install otra vez" "$repo/install.sh")"; echo "$out"
echo "$out" | grep -q "sin cambios: el kit ya estaba instalado" && pass "reinstalar dice sin cambios" \
  || flunk "reinstalar no dijo sin cambios"
[ -z "$(find "$CLAUDE_HOME" -name '*.bak-*')" ] && pass "reinstalar no crea backups" || flunk "reinstalar creó backups"

# 4. uninstall --dry-run no borra nada
installed="$(snapshot)"
run "uninstall --dry-run" "$repo/uninstall.sh" --dry-run
[ "$(snapshot)" = "$installed" ] && pass "uninstall --dry-run no borra nada" || flunk "uninstall --dry-run borró archivos"

# 5. uninstall sin terminal y sin --yes no borra nada
if run "uninstall sin --yes" "$repo/uninstall.sh" < /dev/null; then flunk "uninstall sin --yes debería fallar sin terminal"
else [ "$(snapshot)" = "$installed" ] && pass "uninstall sin confirmar no borra nada" || flunk "uninstall borró sin confirmar"; fi

run "uninstall --yes" "$repo/uninstall.sh" --yes
[ "$(snapshot)" = "$before" ] && pass "install + uninstall deja todo como antes" \
  || { flunk "install + uninstall no dejó todo como antes"; diff <(echo "$before") <(snapshot) | sed 's/^/    /'; }

# 6. uninstall no borra un archivo del kit que el usuario editó
run "install" "$repo/install.sh" >/dev/null
echo "# editado" >> "$CLAUDE_HOME/agents/revisor.md"
run "uninstall --yes con un archivo editado" "$repo/uninstall.sh" --yes
[ -f "$CLAUDE_HOME/agents/revisor.md" ] && pass "uninstall respeta archivos editados" || flunk "uninstall borró un archivo editado"
rm "$CLAUDE_HOME/agents/revisor.md"

# 7. install con un archivo propio en una ruta del kit: backup, y uninstall lo deja en el backup
echo "mi commit" > "$CLAUDE_HOME/commands/commit.md"
run "install sobre un archivo propio" "$repo/install.sh" >/dev/null
bak="$(find "$CLAUDE_HOME/commands" -name 'commit.md.bak-*' | head -1)"
[ -n "$bak" ] && [ "$(cat "$bak")" = "mi commit" ] && pass "install hace backup del archivo propio" || flunk "install no hizo backup"
run "uninstall --yes" "$repo/uninstall.sh" --yes >/dev/null
[ -f "$bak" ] && pass "uninstall conserva los backups" || flunk "uninstall borró un backup"

# 8. --version coincide con VERSION
[ "$("$repo/install.sh" --version)" = "$(cat "$repo/VERSION")" ] && pass "--version lee VERSION" || flunk "--version no coincide con VERSION"

# 9. sin git en el PATH: sale con 1 y no escribe nada
rm -rf "$CLAUDE_HOME"; mkdir -p "$CLAUDE_HOME"
nogit="$tmp/bin"; mkdir -p "$nogit"
for b in bash python3 uname grep awk cat sed dirname date find cmp cp mkdir mv chmod; do
  p="$(command -v "$b")" && ln -sf "$p" "$nogit/$b"
done
if PATH="$nogit" run "install sin git" "$nogit/bash" "$repo/install.sh"; then flunk "install sin git debería salir con 1"
else [ -z "$(ls -A "$CLAUDE_HOME")" ] && pass "sin git: sale con error y no escribe nada" || flunk "sin git escribió archivos"; fi

echo
if [ $failures = 0 ]; then echo "Todas las pruebas pasaron."; else echo "$failures prueba(s) fallaron."; exit 1; fi
