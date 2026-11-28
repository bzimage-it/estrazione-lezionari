#!/bin/bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)" || exit 1
cd "$SCRIPT_DIR" || exit 1

SPECROOT="${EXTRACT_SPECROOT:-spec}"
MODE="${1:-PREFIX}"
case "$MODE" in
    PREFIX|NOPREFIX|BOTH) ;;
    *) echo "modalita non valida: $MODE (PREFIX, NOPREFIX o BOTH)" >&2; exit 4 ;;
esac
[[ -d "$SPECROOT" ]] || { echo "not a directory: $SPECROOT" >&2; exit 1; }

tmp=$(mktemp) || exit 1
trap 'rm -f "$tmp"' EXIT

# Mantiene la ricerca corrente di tutti i marcatori final, senza potatura.
find "$SPECROOT" -type f -name final -print0 > "$tmp" || exit 1

status=0
while IFS= read -r -d '' marker; do
    bash "$SCRIPT_DIR/run.sh" "${marker%/final}" "$MODE" || status=1
done < "$tmp"
exit "$status"

