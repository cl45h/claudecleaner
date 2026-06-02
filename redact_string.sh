#!/bin/bash
set -euo pipefail

read -rsp "String a redactar: " TARGET
echo ""
read -rp "Reemplazo [REDACTED]: " REPLACEMENT
REPLACEMENT="${REPLACEMENT:-REDACTED}"
COUNT=0

redact_file() {
    local f="$1"
    if grep -qF "$TARGET" "$f" 2>/dev/null; then
        sed -i "s|$(printf '%s\n' "$TARGET" | sed 's|[\\&/]|\\&|g')|$REPLACEMENT|g" "$f"
        echo "Cleaned: $f"
        ((COUNT++))
    fi
}

echo "Buscando en ~/.claude/ (memorias, historial, comandos, settings)..."
echo ""

while IFS= read -r f; do
    [[ -f "$f" ]] && redact_file "$f"
done < <(grep -rFl "$TARGET" ~/.claude/ 2>/dev/null)

echo ""
echo "Listo — $COUNT archivo(s) limpiado(s)."
