# shellcheck shell=bash
# Lista común de archivos del kit. La cargan install.sh y uninstall.sh para que nunca diverjan.
# Las rutas son relativas a la raíz del repo; el script que la carga tiene que estar parado ahí.

# Comandos de versiones anteriores que install.sh retira (los mueve, no los borra).
# Se usa sin comillas para separar por espacios: no agregar rutas con espacios.
# shellcheck disable=SC2034  # se usa en install.sh
KIT_RETIRED="commands/cerrarsesion.md commands/rescate.md"

# kit_sources <core|opcionales>: archivos de origen, separados por NUL.
kit_sources() {
  local dirs
  case "$1" in
    core) dirs="./skills ./agents ./commands" ;;
    opcionales) dirs="./opcionales" ;;
    *) echo "kit_sources: grupo desconocido: $1" >&2; return 2 ;;
  esac
  # shellcheck disable=SC2086  # $dirs son varias carpetas a propósito
  find $dirs -type f ! -path '*/__pycache__/*' ! -name '*.pyc' ! -name '.DS_Store' -print0
}

# kit_dest_rel <archivo de origen>: dónde queda dentro del destino (~/.claude).
kit_dest_rel() {
  case "$1" in
    ./opcionales/*) printf '%s\n' "${1#./opcionales/}" ;;
    *) printf '%s\n' "${1#./}" ;;
  esac
}
