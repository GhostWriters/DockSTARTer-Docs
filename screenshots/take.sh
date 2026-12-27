#!/usr/bin/env bash
# Takes the docs screenshots with ntrecord
# (https://github.com/NimbleTerminal/ntrecord) on a Linux host with the app set
# up, Dozzle added and TZ set.
#
# Usage: take.sh [ds2 | guide | legacy | <tape>...]
#   ds2      DockSTARTer2's tapes (needs ds2)
#   guide    DockSTARTer2's guide_* tapes, with callouts (needs ds2 and
#            python3), and the text of ds2 --help
#   legacy   DockSTARTer's legacy_* tapes (needs ds)
#   <tape>   tapes by name, without .tape
# With no arguments it takes every tape.
#
# OUT_DIR is where the pictures go (default: the docs repo's docs/assets);
# NTRECORD is the ntrecord to run. With oxipng installed, each PNG is
# optimized.
set -euo pipefail
OUT_DIR="${OUT_DIR:-$(dirname "$0")/../docs/assets}"
mkdir -p "${OUT_DIR}"
OUT_DIR="$(cd "${OUT_DIR}" && pwd)"
NTRECORD="${NTRECORD:-ntrecord}"
cd "$(dirname "$0")"
mkdir -p out

[[ $# -gt 0 ]] || set -- ds2 guide legacy
tapes=()
for arg in "$@"; do
	case "${arg}" in
		ds2)
			for file in *.tape; do
				case "${file}" in
					settings.tape | guide_* | legacy_*) ;;
					*) tapes+=("${file%.tape}") ;;
				esac
			done
			;;
		guide)
			for file in guide_*.tape; do
				tapes+=("${file%.tape}")
			done
			ds2 --help > "${OUT_DIR}/ds2_help.txt" 2> /dev/null
			;;
		legacy)
			for file in legacy_*.tape; do
				tapes+=("${file%.tape}")
			done
			;;
		*) tapes+=("${arg}") ;;
	esac
done

# DS1's value prompt tape moves down its list, which starts on the first
# variable, to TZ.
TZ_DOWN=0
if [[ " ${tapes[*]} " == *" legacy_menu_value_prompt "* ]]; then
	ENV_FILE="${ENV_FILE:-${HOME}/.config/compose/.env}"
	line_of() { grep -n -m1 -E "$1" "${ENV_FILE}" | cut -d: -f1; }
	TZ_DOWN=$(($(line_of '^TZ=') - $(line_of '^[A-Za-z_][A-Za-z0-9_]*=')))
fi

# DS1's variables tape moves down its list of added apps to Dozzle.
DOZZLE_DOWN=0
if [[ " ${tapes[*]} " == *" legacy_menu_config_vars "* ]]; then
	added=$(ds --list-added 2> /dev/null | tr -d '\r\000' | sed 's/\x1b[[(][0-9;]*[A-Za-z]//g' | grep -v -E '\[[A-Z]+ *\]' || true)
	DOZZLE_DOWN=$(($(grep -n -i -x -m1 dozzle <<< "${added}" | cut -d: -f1) - 1))
fi

for name in "${tapes[@]}"; do
	echo "Taking ${name}"
	run=".run-${name}.tape"
	# A move of 0 is dropped: ntrecord needs a count of at least 1.
	sed -e "s/TZ_DOWN/${TZ_DOWN}/" -e "s/DOZZLE_DOWN/${DOZZLE_DOWN}/" -e "s#OUT_DIR#${OUT_DIR}#" \
		-e '/^Down@[^ ]* 0$/d' "${name}.tape" > "${run}"
	"${NTRECORD}" "${run}" || {
		rm -f "${run}"
		exit 1
	}
	rm -f "${run}"
	png="${OUT_DIR}/${name}.png"
	[[ ${name} != guide_* ]] || png="out/${name}.png"
	# Lossless, so ImgBot has nothing left to do.
	if command -v oxipng > /dev/null; then
		oxipng -q -o max --strip safe "${png}"
	fi
	if [[ ${name} == guide_* ]]; then
		python3 callouts.py "${name}.tape" "out/${name}.txt" "${png}" "${OUT_DIR}/${name}.svg"
	fi
done
