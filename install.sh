#!/usr/bin/env bash
# Instala el kit /iniciarproyecto en ~/.claude
# Uso: ./install.sh [--dry-run] [--con-opcionales] [--version]
#   --dry-run         muestra qué crearía o reemplazaría, sin escribir nada
#   --con-opcionales  instala también /humanizar, /auditarsesion, /postdeploy y /revisarcomponente
#   --version         muestra la versión del kit
# Si un archivo existe y difiere, se guarda una copia <archivo>.bak-<fecha> antes de reemplazarlo.
# Los comandos que el kit ya no usa se mueven a ~/.claude/.kit-retirados-<fecha>/ (no se borran).
# Para desinstalar: ./uninstall.sh
set -euo pipefail
cd "$(dirname "$0")"
# shellcheck source=lib/ui.sh
. lib/ui.sh
# shellcheck source=lib/kit-files.sh
. lib/kit-files.sh

version="$(cat VERSION)"
dry=0; opcionales=0
for arg in "$@"; do
  case "$arg" in
    --dry-run) dry=1 ;;
    --con-opcionales) opcionales=1 ;;
    --version) echo "$version"; exit 0 ;;
    -h|--help) sed -n '2,9p' "$0"; exit 0 ;;
    *) echo "opción desconocida: $arg"; exit 2 ;;
  esac
done
dest="${CLAUDE_HOME:-$HOME/.claude}"
stamp="$(date +%Y%m%d-%H%M%S)"
installed=0; backed=0; same=0; retired=0
help_url="https://code.claude.com/docs/en/setup"

# ---------- preflight: nada se escribe hasta que pase ----------

detect_os() {
  case "$(uname -s)" in
    Darwin) echo macos ;;
    Linux) if grep -qi microsoft /proc/version 2>/dev/null; then echo wsl; else echo linux; fi ;;
    MINGW*|MSYS*|CYGWIN*) echo windows-bash ;;
    *) echo otro ;;
  esac
}

install_hint() { # install_hint <paquete en brew> <paquete en apt>
  case "$os" in
    macos) echo "brew install $1" ;;
    linux|wsl) echo "sudo apt install -y $2" ;;
    *) echo "instala $2 con el gestor de paquetes de tu sistema" ;;
  esac
}

check_required() { # check_required <bin> <paquete brew> <paquete apt>
  if command -v "$1" >/dev/null 2>&1; then return 0; fi
  fail "falta $1. Instálalo con: $(install_hint "$2" "$3")"
  missing_required=1
  return 1
}

preflight() {
  os="$(detect_os)"
  case "$os" in
    windows-bash)
      fail "este instalador no funciona en Git Bash, MSYS ni Cygwin."
      echo "  En Windows, instala WSL y ejecuta el instalador desde Ubuntu: docs/EMPEZAR.md#windows"
      exit 1 ;;
    macos) ok "sistema: macOS" ;;
    wsl) ok "sistema: Windows con WSL" ;;
    linux) ok "sistema: Linux" ;;
    *) warn "sistema no probado ($(uname -s)). Se sigue, pero puede fallar." ;;
  esac

  missing_required=0; warnings=0
  if check_required git git git; then ok "git $(git --version | awk '{print $3}')"; fi
  if check_required python3 python python3; then
    local pyver
    pyver="$(python3 -c 'import sys; print("%d.%d" % sys.version_info[:2])')"
    if python3 -c 'import sys; sys.exit(0 if sys.version_info >= (3, 9) else 1)'; then
      ok "python3 $pyver"
    else
      fail "python3 $pyver es muy viejo: se necesita 3.9 o más. Actualízalo con: $(install_hint python python3)"
      missing_required=1
    fi
  fi
  for bin in node npx; do
    if command -v "$bin" >/dev/null 2>&1; then
      ok "$bin"
    else
      warn "falta $bin. Lo usa el MCP de Playwright para probar apps web. Instálalo con: $(install_hint node 'nodejs npm')"
      warnings=1
    fi
  done
  if command -v claude >/dev/null 2>&1; then
    ok "claude (Claude Code)"
  else
    warn "no se encontró el comando claude. Instala Claude Code: $help_url"
    warnings=1
  fi

  if [ "$missing_required" = 1 ]; then
    echo "  Más ayuda: docs/PROBLEMAS.md"
    echo "No se instaló nada. Resuelve lo marcado con ✗ y vuelve a ejecutar ./install.sh"
    exit 1
  fi
  if [ "$warnings" = 1 ]; then echo "  Más ayuda: docs/PROBLEMAS.md"; fi
  echo
}

# ---------- copia ----------

copy() { # copy <origen> <destino>
  local src="$1" dst="$2"
  if [ -f "$dst" ] && cmp -s "$src" "$dst"; then same=$((same + 1)); return; fi
  if [ $dry = 1 ]; then
    if [ -f "$dst" ]; then echo "reemplazaría (con backup) $dst"; else echo "crearía      $dst"; fi
    return
  fi
  mkdir -p "$(dirname "$dst")"
  if [ -f "$dst" ]; then cp -p "$dst" "$dst.bak-$stamp"; backed=$((backed + 1)); fi
  cp -p "$src" "$dst"
  installed=$((installed + 1))
}

retire() { # retire <ruta relativa a dest>
  local rel="$1" src="$dest/$1" attic="$dest/.kit-retirados-$stamp"
  [ -f "$src" ] || return 0
  if [ $dry = 1 ]; then echo "retiraría    $src"; return; fi
  mkdir -p "$attic/$(dirname "$rel")"
  mv "$src" "$attic/$rel"
  retired=$((retired + 1))
}

copy_group() { # copy_group <core|opcionales>
  local f
  while IFS= read -r -d '' f; do
    copy "$f" "$dest/$(kit_dest_rel "$f")"
  done < <(kit_sources "$1")
}

preflight

copy_group core

# Fusionados en v4: /cerrarsesion quedó dentro de /commit y /retomar; /rescate dentro de /tarea.
for rel in $KIT_RETIRED; do retire "$rel"; done

if [ $opcionales = 1 ]; then
  copy_group opcionales
else
  while IFS= read -r -d '' f; do
    retire "$(kit_dest_rel "$f")"
  done < <(kit_sources opcionales)
fi

if [ $dry = 0 ]; then
  chmod +x "$dest"/skills/iniciarproyecto/scripts/*.sh "$dest"/skills/iniciarproyecto/scripts/*.py \
           "$dest"/skills/iniciarproyecto/templates/githooks/* 2>/dev/null || true
fi

# ---------- resumen ----------

echo
echo "Kit /iniciarproyecto v$version → $dest"
if [ $dry = 1 ]; then
  echo "  Ensayo: no se escribió nada. Para instalar, ejecuta ./install.sh sin --dry-run"
  exit 0
fi
if [ $installed = 0 ] && [ $retired = 0 ]; then
  ok "sin cambios: el kit ya estaba instalado y al día ($same archivos)"
else
  ok "instalado"
fi
echo "  nuevos o actualizados: $installed · sin cambios: $same · backups: $backed · retirados: $retired"
if [ $backed -gt 0 ]; then echo "  (backups con sufijo .bak-$stamp)"; fi
if [ $retired -gt 0 ]; then echo "  (retirados en $dest/.kit-retirados-$stamp)"; fi
if [ $opcionales = 0 ]; then echo "  opcionales no instalados; para sumarlos: ./install.sh --con-opcionales"; fi
for bin in exiftool ffmpeg; do command -v "$bin" >/dev/null || echo "  opcional: $bin (para clean-assets.sh)"; done

cat <<'EOT'

Siguiente:
  1. Reinicia Claude Code.
  2. Comprueba con /agents → arquitecto, programador, verificador, revisor.
  3. En un repo nuevo: /iniciarproyecto <tu idea>. En uno que ya usa el kit: /retomar.
EOT
