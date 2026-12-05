#!/usr/bin/env bash
# Instala el kit /iniciarproyecto en ~/.claude
# Uso: ./install.sh [--dry-run] [--con-opcionales]
#   --con-opcionales  instala también /humanizar, /auditarsesion, /postdeploy y /revisarcomponente
# Si un archivo existe y difiere, se guarda una copia <archivo>.bak-<fecha> antes de reemplazarlo.
# Los comandos que el kit ya no usa se mueven a ~/.claude/.kit-retirados-<fecha>/ (no se borran).
set -euo pipefail
cd "$(dirname "$0")"

dry=0; opcionales=0
for arg in "$@"; do
  case "$arg" in
    --dry-run) dry=1 ;;
    --con-opcionales) opcionales=1 ;;
    -h|--help) sed -n '2,6p' "$0"; exit 0 ;;
    *) echo "opción desconocida: $arg"; exit 2 ;;
  esac
done
dest="${CLAUDE_HOME:-$HOME/.claude}"
stamp="$(date +%Y%m%d-%H%M%S)"
installed=0; backed=0; same=0; retired=0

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

copy_tree() { # copy_tree <carpeta origen> <prefijo a quitar>
  while IFS= read -r -d '' f; do
    copy "$f" "$dest/${f#"$2"}"
  done < <(find "$1" -type f ! -path '*/__pycache__/*' ! -name '*.pyc' ! -name '.DS_Store' -print0)
}

for dir in skills agents commands; do copy_tree "./$dir" "./"; done

# Fusionados en v4: /cerrarsesion quedó dentro de /commit y /retomar; /rescate dentro de /tarea.
for rel in commands/cerrarsesion.md commands/rescate.md; do retire "$rel"; done

if [ $opcionales = 1 ]; then
  copy_tree "./opcionales" "./opcionales/"
else
  while IFS= read -r -d '' f; do
    retire "${f#./opcionales/}"
  done < <(find ./opcionales -type f ! -name '.DS_Store' -print0)
fi

if [ $dry = 0 ]; then
  chmod +x "$dest"/skills/iniciarproyecto/scripts/*.sh "$dest"/skills/iniciarproyecto/scripts/*.py \
           "$dest"/skills/iniciarproyecto/templates/githooks/* 2>/dev/null || true
fi

echo
echo "Kit /iniciarproyecto v4 → $dest"
echo "  nuevos o actualizados: $installed · sin cambios: $same · backups: $backed · retirados: $retired"
if [ $backed -gt 0 ]; then echo "  (backups con sufijo .bak-$stamp)"; fi
if [ $retired -gt 0 ]; then echo "  (retirados en $dest/.kit-retirados-$stamp)"; fi
if [ $opcionales = 0 ]; then echo "  opcionales no instalados; para sumarlos: ./install.sh --con-opcionales"; fi

missing=""
for bin in git python3 node npx; do command -v "$bin" >/dev/null || missing="$missing $bin"; done
if [ -n "$missing" ]; then echo "  AVISO: faltan en el sistema:$missing"; fi
for bin in exiftool ffmpeg; do command -v "$bin" >/dev/null || echo "  opcional: $bin (para clean-assets.sh)"; done

cat <<'EOT'

Siguiente:
  1. Reiniciá Claude Code.
  2. Verificá con /agents → arquitecto, programador, verificador, revisor.
  3. En un repo nuevo: /iniciarproyecto <tu idea>. En uno que ya usa el kit: /retomar.
EOT
