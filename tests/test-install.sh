#!/bin/sh
set -eu

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
INSTALL_SH="$SCRIPT_DIR/../install.sh"

echo "Testing installer syntax..."
sh -n "$INSTALL_SH"
echo "Syntax check passed."

echo "Testing installer help output..."
sh "$INSTALL_SH" --help >/dev/null
echo "Help flag passed."

echo "Testing embedded flamebaze CLI syntax..."
TMP_CLI="$(mktemp)"
trap 'rm -f "$TMP_CLI"' EXIT
sed -n "/^cat/d; /^    \$SUDO tee \"\${PREFIX}\/flamebaze\"/,/^CLI_EOF$/p" "$INSTALL_SH" | sed '1d;$d' > "$TMP_CLI"
sh -n "$TMP_CLI"
echo "Embedded CLI syntax check passed."
