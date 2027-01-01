#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
mkdir -p "$ROOT/assets/preview"
for template in report letter beamer poster note; do
    pdf="$ROOT/output/$template.pdf"
    [[ -s "$pdf" ]] || { echo "Missing $pdf. Run make all first." >&2; exit 1; }
    output="$ROOT/assets/preview/$template"
    if command -v pdftoppm >/dev/null; then
        pdftoppm -f 1 -singlefile -jpeg -r 144 "$pdf" "$output"
    elif command -v magick >/dev/null; then
        magick -density 144 "$pdf[0]" -quality 85 "$output.jpg"
    elif command -v mutool >/dev/null; then
        mutool draw -r 144 -o "$output.jpg" "$pdf" 1
    else
        echo 'preview requires pdftoppm, magick, or mutool' >&2
        exit 1
    fi
done
