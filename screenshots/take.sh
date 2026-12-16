#!/usr/bin/env bash
# Retakes the docs screenshots into docs/assets with ntrecord
# (https://github.com/NimbleTerminal/ntrecord). Run it on a Linux host with
# DockSTARTer2 (ds2) and DockSTARTer (ds) installed and set up, Dozzle added
# and TZ set; give tape names to take only those.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p out
NTRECORD="${NTRECORD:-ntrecord}"
if [[ $# -eq 0 ]]; then
	set -- $(ls -- *.tape | grep -v '^settings\.tape$' | sed 's/\.tape$//')
fi

# DS1's value prompt tape moves down its list, which starts on the first
# variable, to TZ.
ENV_FILE="${ENV_FILE:-${HOME}/.config/compose/.env}"
line_of() { grep -n -m1 -E "$1" "${ENV_FILE}" | cut -d: -f1; }
TZ_DOWN=$(($(line_of '^TZ=') - $(line_of '^[A-Za-z_][A-Za-z0-9_]*=')))

# DS1's variables tape moves down its list of added apps to Dozzle.
added=$(ds --list-added 2>/dev/null | tr -d '\r\000' | sed 's/\x1b[[(][0-9;]*[A-Za-z]//g' | grep -v -E '\[[A-Z]+ *\]' || true)
DOZZLE_DOWN=$(($(grep -n -i -x -m1 dozzle <<< "${added}" | cut -d: -f1) - 1))

for name in "$@"; do
	echo "Taking ${name}"
	run=".run-${name}.tape"
	sed -e "s/TZ_DOWN/${TZ_DOWN}/" -e "s/DOZZLE_DOWN/${DOZZLE_DOWN}/" "${name}.tape" > "${run}"
	"${NTRECORD}" "${run}" || { rm -f "${run}"; exit 1; }
	rm -f "${run}"
done
