#!/usr/bin/env bash
# Desinstala el kit /iniciarproyecto de ~/.claude
# Uso: ./uninstall.sh [--dry-run] [--yes]
#   --dry-run  muestra qué borraría, sin borrar nada
#   --yes      no pide confirmación
# Solo borra los archivos que instala el kit (lista común en lib/kit-files.sh) y solo si siguen
# iguales a los del kit. Si editaste uno, lo deja y avisa. Nunca toca los backups .bak-<fecha>
# ni las carpetas .kit-retirados-<fecha>.
set -euo pipefail
cd "$(dirname "$0")"
# shellcheck source=lib/ui.sh
. lib/ui.sh
# shellcheck source=lib/kit-files.sh
. lib/kit-files.sh

dry=0; yes=0
for arg in "$@"; do
  case "$arg" in
    --dry-run) dry=1 ;;
    --yes) yes=1 ;;
    -h|--help) sed -n '2,8p' "$0"; exit 0 ;;
    *) echo "opción desconocida: $arg"; exit 2 ;;
  esac
done
dest="${CLAUDE_HOME:-$HOME/.claude}"
kit_dir="skills/iniciarproyecto"

remove=(); edited=()
for group in core opcionales; do
  while IFS= read -r -d '' src; do
    rel="$(kit_dest_rel "$src")"
    [ -f "$dest/$rel" ] || continue
    if cmp -s "$src" "$dest/$rel"; then remove+=("$rel"); else edited+=("$rel"); fi
  done < <(kit_sources "$group")
done

for rel in ${edited[@]+"${edited[@]}"}; do
  warn "no se borra $dest/$rel: es distinto del archivo del kit (lo editaste o es de otra versión). Bórralo a mano si no lo quieres."
done

if [ ${#remove[@]} = 0 ]; then
  ok "no hay archivos del kit para borrar en $dest"
  exit 0
fi

echo "Archivos del kit en $dest (${#remove[@]}):"
for rel in "${remove[@]}"; do echo "  $rel"; done

if [ $dry = 1 ]; then
  echo
  echo "Ensayo: no se borró nada. Para desinstalar, ejecuta ./uninstall.sh sin --dry-run"
  exit 0
fi

if [ $yes = 0 ]; then
  if [ ! -t 0 ]; then
    fail "no hay una terminal para confirmar. Para borrar sin preguntar, usa --yes"
    exit 1
  fi
  printf '¿Borrar estos %s archivos? [s/N] ' "${#remove[@]}"
  read -r answer
  case "$answer" in
    s|S|si|sí|Si|Sí|SI|y|Y|yes) ;;
    *) echo "Cancelado. No se borró nada."; exit 0 ;;
  esac
fi

for rel in "${remove[@]}"; do rm -f "$dest/$rel"; done
# Carpetas propias del kit que quedaron vacías. agents/, commands/ y skills/ no se tocan:
# pueden ser tuyas.
if [ -d "$dest/$kit_dir" ]; then
  find "$dest/$kit_dir" -depth -type d -empty -exec rmdir {} \;
fi
ok "desinstalado: ${#remove[@]} archivos borrados de $dest"

backups="$(find "$dest" -name '*.bak-*' -o -name '.kit-retirados-*' -prune 2>/dev/null | wc -l | tr -d ' ')"
if [ "$backups" -gt 0 ]; then
  echo
  echo "Tus backups siguen ahí ($backups). Para verlos:"
  echo "  find \"$dest\" -name '*.bak-*' -o -name '.kit-retirados-*'"
  echo "Cómo restaurar uno: docs/PROBLEMAS.md#volver-atras"
fi
echo "Reinicia Claude Code para que deje de cargar los comandos del kit."
