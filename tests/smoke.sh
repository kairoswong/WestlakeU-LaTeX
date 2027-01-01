#!/usr/bin/env bash

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD_SCRIPT="${REPO_ROOT}/scripts/build.sh"
TEMPLATES=(report letter beamer poster note)

if ! command -v pdfinfo >/dev/null 2>&1; then
    echo "pdfinfo not found. Install poppler-utils or poppler first." >&2
    exit 1
fi

failures=0

for template in "${TEMPLATES[@]}"; do
    pdf="${REPO_ROOT}/.build/${template}/main.pdf"
    log="${REPO_ROOT}/.build/${template}/main.log"

    rm -f "${pdf}" "${log}"

    echo "==> Building ${template}"
    if ! "${BUILD_SCRIPT}" "${template}"; then
        echo "FAIL: ${template} build failed" >&2
        failures=$((failures + 1))
        continue
    fi

    if [[ ! -f "${pdf}" ]]; then
        echo "FAIL: ${template} PDF not found at ${pdf}" >&2
        failures=$((failures + 1))
        continue
    fi

    if [[ ! -f "${log}" ]]; then
        echo "FAIL: ${template} log not found at ${log}" >&2
        failures=$((failures + 1))
        continue
    fi

    pages="$(pdfinfo "${pdf}" 2>/dev/null | awk '$1 == "Pages:" { print $2; exit }')"
    if [[ ! "${pages:-}" =~ ^[0-9]+$ ]] || (( pages <= 0 )); then
        echo "FAIL: ${template} PDF has no pages" >&2
        failures=$((failures + 1))
        continue
    fi

    if grep -Fq "LaTeX Error" "${log}" || grep -Fq "Undefined control sequence" "${log}"; then
        echo "FAIL: ${template} log contains a LaTeX error" >&2
        failures=$((failures + 1))
        continue
    fi

    echo "PASS: ${template} (${pages} pages)"
done

if (( failures > 0 )); then
    echo "${failures} template(s) failed smoke checks" >&2
    exit 1
fi

echo "All template smoke checks passed."
