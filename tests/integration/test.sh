#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
ENGINE="${ENGINE:-xelatex}"
TEMPLATE="${TEMPLATE:-all}"
OUT="${OUT:-${ROOT}/.build}"
command -v pdfinfo >/dev/null || { echo 'pdfinfo is required' >&2; exit 1; }
command -v pdftotext >/dev/null || { echo 'pdftotext is required' >&2; exit 1; }
"${ROOT}/scripts/build.sh" --engine "${ENGINE}" --template "${TEMPLATE}" --output "${OUT}"
for d in report letter beamer poster note; do
  [[ "${TEMPLATE}" == all || "${TEMPLATE}" == "$d" ]] || continue
  pdf="${OUT}/${d}/main.pdf"; log="${OUT}/${d}/main.log"
  test -s "$pdf"; pages=$(pdfinfo "$pdf" | awk '/^Pages:/ {print $2}')
  test "${pages:-0}" -gt 0; pdftotext "$pdf" "${OUT}/${d}/main.txt"
  ! grep -Eiq '(LaTeX Error|Package .+ Error|Undefined control sequence)' "$log"
  entry=$(grep "^$d|" "$ROOT/tests/baseline.txt") || { echo "$d baseline missing" >&2; exit 1; }
  IFS='|' read -r _ baseline expected <<< "${entry%$'\r'}"
  [[ "$entry" != *$'\n'* && "$baseline" =~ ^[1-9][0-9]*$ && -n "$expected" ]] || {
    echo "$d baseline invalid or duplicated" >&2
    exit 1
  }
  [[ "$pages" == "$baseline" ]] || { echo "$d page count changed: $pages (expected $baseline)" >&2; exit 1; }
  [[ "$(tr '\n' ' ' < "$OUT/$d/main.txt")" == *"$expected"* ]] || {
    echo "$d extracted text does not contain baseline text: $expected" >&2
    exit 1
  }
done
