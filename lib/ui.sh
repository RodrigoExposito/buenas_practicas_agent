# shellcheck shell=bash
# Mensajes legibles. Color solo si la salida es una terminal y NO_COLOR no está definido.
# Cada símbolo va con una palabra, para que se entienda sin color.
if [ -t 1 ] && [ -z "${NO_COLOR+x}" ]; then
  c_ok=$'\033[32m'; c_warn=$'\033[33m'; c_err=$'\033[31m'; c_off=$'\033[0m'
else
  c_ok=""; c_warn=""; c_err=""; c_off=""
fi

ok()   { printf '%s✓ %s%s\n' "$c_ok" "$*" "$c_off"; }
warn() { printf '%s! aviso: %s%s\n' "$c_warn" "$*" "$c_off"; }
fail() { printf '%s✗ error: %s%s\n' "$c_err" "$*" "$c_off"; }
