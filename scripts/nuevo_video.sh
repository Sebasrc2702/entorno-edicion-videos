#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Uso: $0 <nombre_del_video>" >&2
  exit 1
fi

RAW_NAME="$*"

# Resolver raíz del repositorio (directorio padre de scripts/)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
WORKSPACES_DIR="$REPO_ROOT/workspaces"

mkdir -p "$WORKSPACES_DIR"

# Limpiar nombre: minúsculas, sin tildes/caracteres especiales, espacios -> guiones bajos
SLUG="$(
  printf '%s' "$RAW_NAME" \
    | iconv -f UTF-8 -t ASCII//TRANSLIT 2>/dev/null || printf '%s' "$RAW_NAME"
)"
SLUG="$(
  printf '%s' "$SLUG" \
    | tr '[:upper:]' '[:lower:]' \
    | sed -E 's/[^a-z0-9]+/_/g; s/^_+//; s/_+$//'
)"

if [ -z "$SLUG" ]; then
  echo "Error: el nombre proporcionado no genera un slug válido." >&2
  exit 1
fi

# Detectar el número más alto existente en workspaces/ (01_, 02_, ...)
MAX_NUM=0
shopt -s nullglob
for dir in "$WORKSPACES_DIR"/*/; do
  base="$(basename "$dir")"
  if [[ "$base" =~ ^([0-9]+)_ ]]; then
    num=$((10#${BASH_REMATCH[1]}))
    if [ "$num" -gt "$MAX_NUM" ]; then
      MAX_NUM=$num
    fi
  fi
done
shopt -u nullglob

NEXT_NUM=$((MAX_NUM + 1))
PREFIX="$(printf '%02d' "$NEXT_NUM")"
TARGET_DIR="$WORKSPACES_DIR/${PREFIX}_${SLUG}"

mkdir -p \
  "$TARGET_DIR/input" \
  "$TARGET_DIR/assets" \
  "$TARGET_DIR/output" \
  "$TARGET_DIR/referencias"

echo "Workspace creado: workspaces/${PREFIX}_${SLUG}/"
echo "  - workspaces/${PREFIX}_${SLUG}/input/"
echo "  - workspaces/${PREFIX}_${SLUG}/assets/"
echo "  - workspaces/${PREFIX}_${SLUG}/output/"
echo "  - workspaces/${PREFIX}_${SLUG}/referencias/"
