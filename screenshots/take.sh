#!/usr/bin/env bash
# Takes the docs screenshots with ntrecord
# (https://github.com/NimbleTerminal/ntrecord) on a Linux host with the app set
# up, Dozzle added and TZ set.
#
# Usage: take.sh [ds2 | guide | legacy | legacy_guide | <tape>...]
#   ds2            DockSTARTer2's tapes (needs ds2)
#   guide          DockSTARTer2's guide_* tapes, with callouts (needs ds2 and
#                  python3), and the text of ds2 --help
#   legacy         DockSTARTer's legacy_* tapes (needs ds)
#   legacy_guide   DockSTARTer's legacy_guide_* tapes, with callouts (needs ds
#                  and python3), and the text of ds --help
#   <tape>         tapes by name, without .tape
# With no arguments it takes every tape.
#
# DockSTARTer draws its menus with dialog. A tape with the comment
# "# engine whiptail" gets them drawn by whiptail.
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

[[ $# -gt 0 ]] || set -- ds2 guide legacy legacy_guide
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
				[[ ${file} == legacy_guide_* ]] || tapes+=("${file%.tape}")
			done
			;;
		legacy_guide)
			for file in legacy_guide_*.tape; do
				tapes+=("${file%.tape}")
			done
			# DS1 keeps its colors and prints its versions first.
			ds --help 2> /dev/null | tr -d '\r\000' |
				sed -n -e 's/\x1b[[(][0-9;]*[A-Za-z]//g' -e '/^Usage:/,$p' > "${OUT_DIR}/ds_help.txt"
			;;
		*) tapes+=("${arg}") ;;
	esac
done

# Tapes that contain TZ_DOWN move down DS1's list of global variables, which
# starts on the first one, to TZ.
TZ_DOWN=0
if grep -q TZ_DOWN "${tapes[@]/%/.tape}"; then
	ENV_FILE="${ENV_FILE:-${HOME}/.config/compose/.env}"
	line_of() { grep -n -m1 -E "$1" "${ENV_FILE}" | cut -d: -f1; }
	TZ_DOWN=$(($(line_of '^TZ=') - $(line_of '^[A-Za-z_][A-Za-z0-9_]*=')))
fi

# Those that contain DOZZLE_DOWN move down its list of added apps to Dozzle.
DOZZLE_DOWN=0
if grep -q DOZZLE_DOWN "${tapes[@]/%/.tape}"; then
	added=$(ds --list-added 2> /dev/null | tr -d '\r\000' | sed 's/\x1b[[(][0-9;]*[A-Za-z]//g' | grep -v -E '\[[A-Z]+ *\]' || true)
	DOZZLE_DOWN=$(($(grep -n -i -x -m1 dozzle <<< "${added}" | cut -d: -f1) - 1))
fi

for name in "${tapes[@]}"; do
	echo "Taking ${name}"
	run=".run-${name}.tape"
	# A move of 0 is dropped: ntrecord needs a count of at least 1.
	sed -e "s/TZ_DOWN/${TZ_DOWN}/" -e "s/DOZZLE_DOWN/${DOZZLE_DOWN}/" -e "s#OUT_DIR#${OUT_DIR}#" \
		-e '/^Down@[^ ]* 0$/d' "${name}.tape" > "${run}"
	engine=$(sed -n 's/^# engine //p' "${name}.tape")
	[[ -z ${engine} ]] || ds --config-display-engine "${engine}"
	failed=0
	"${NTRECORD}" "${run}" || failed=1
	[[ -z ${engine} ]] || ds --config-display-engine dialog
	rm -f "${run}"
	[[ ${failed} == 0 ]] || exit 1
	callouts=$(grep -c '^# callout ' "${name}.tape" || true)
	png="${OUT_DIR}/${name}.png"
	[[ ${callouts} == 0 ]] || png="out/${name}.png"
	# Lossless, so ImgBot has nothing left to do.
	if command -v oxipng > /dev/null; then
		oxipng -q -o max --strip safe "${png}"
	fi
	if [[ ${callouts} != 0 ]]; then
		python3 callouts.py "${name}.tape" "out/${name}.txt" "${png}" "${OUT_DIR}/${name}.svg"
	fi
done
