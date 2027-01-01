#!/usr/bin/env bash
#
# build.sh - Build PDFs for WestlakeU-LaTeX templates
#
# Usage:
#   ./build.sh              # Build all templates
#   ./build.sh report       # Build only report
#   ./build.sh letter       # Build only letter
#   ./build.sh beamer       # Build only beamer
#   ./build.sh poster       # Build only poster
#   ./build.sh note         # Build the academic note
#   ./build.sh clean        # Remove auxiliary files
#   ./build.sh help         # Show this usage message
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD_DIR="${SCRIPT_DIR}/.build"

# ---------- LaTeX compilation settings ----------
LATEX_ENGINE="xelatex"
VERBOSE=false
REBUILD=false
SELECTED_TEMPLATE="all"
OUTPUT_DIR="${BUILD_DIR}"
LATEXMK_OPTS=()

# ---------- Helper functions ----------
info()  { echo -e "\033[1;34m[INFO]\033[0m  $*"; }
ok()    { echo -e "\033[1;32m[OK]\033[0m    $*"; }
warn()  { echo -e "\033[1;33m[WARN]\033[0m  $*" >&2; }
err()   { echo -e "\033[1;31m[ERROR]\033[0m $*" >&2; }

usage() {
    cat <<'EOF'
Usage: ./scripts/build.sh [--rebuild] [all | report | letter | beamer | poster | note | clean | help]

Targets:
  all       Build all templates (default)
  report    Build report template
  letter    Build letter template
  beamer    Build beamer presentation
  poster    Build poster
  note      Build the academic note
  clean     Remove auxiliary files and build artifacts
  help      Show this usage message

  --rebuild  Force latexmk to rerun even when inputs are unchanged

Outputs:
  PDFs: output/
  Intermediate files: .build/
EOF
}

# ---------- Check prerequisites ----------
check_prerequisites() {
    if ! command -v latexmk &>/dev/null; then
        err "latexmk not found. Please install TeX Live (or MacTeX / MikTeX) first."
        exit 1
    fi
    info "Using latexmk: $(command -v latexmk)"
}

# ---------- Build one template ----------
build_template() {
    local name="$1"
    if [[ "${SELECTED_TEMPLATE}" != "all" && "${SELECTED_TEMPLATE}" != "${name}" ]]; then return; fi
    local dir="${SCRIPT_DIR}/src/${name}"
    local main_tex="${dir}/main.tex"

    if [[ ! -f "${main_tex}" ]]; then
        warn "Skipping '${name}': ${main_tex} not found."
        return
    fi

    info "Building ${name} ..."
    mkdir -p "${BUILD_DIR}/${name}"

    # latexmk cannot track the calendar date used by \today.
    local stamp="${BUILD_DIR}/${name}/.build-context"
    local context="${LATEX_ENGINE} $(date +%F)"
    local opts=("${LATEXMK_OPTS[@]}")
    if $REBUILD || [[ ! -f "$stamp" || "$(<"$stamp")" != "$context" ]]; then
        opts+=(-g)
    fi

    local style_path="${SCRIPT_DIR}/style"
    local tex_path_separator=":"
    case "$(uname -s)" in
        CYGWIN*|MINGW*|MSYS*)
            style_path="$(cygpath -m "$style_path")"
            tex_path_separator=";"
            ;;
    esac

    (
        cd "${dir}"
        TEXINPUTS="${style_path}//${tex_path_separator}${TEXINPUTS:-}" \
            latexmk "${opts[@]}" \
            -outdir="${BUILD_DIR}/${name}" \
            main.tex
    )

    # Copy the final PDF to the output directory
    mkdir -p "${SCRIPT_DIR}/output"
    local pdf="${BUILD_DIR}/${name}/main.pdf"
    if [[ -f "${pdf}" ]]; then
        printf '%s' "$context" > "$stamp"
        cp "${pdf}" "${SCRIPT_DIR}/output/${name}.pdf"
        ok "Created: ${SCRIPT_DIR}/output/${name}.pdf"
    else
        err "Failed to find ${BUILD_DIR}/${name}/main.pdf"
    fi
}

# ---------- Clean auxiliary files ----------
clean() {
    info "Cleaning auxiliary files ..."

    # Remove build directory
    rm -rf "${BUILD_DIR}"

    # Remove generated PDFs from output directory
    rm -f "${SCRIPT_DIR}/output"/*.pdf

    # Remove stray auxiliary files in src directories
    find "${SCRIPT_DIR}/src" -maxdepth 3 \
        \( -name "*.aux" -o -name "*.log" -o -name "*.out" \
           -o -name "*.toc" -o -name "*.nav" -o -name "*.snm" \
           -o -name "*.bbl" -o -name "*.bcf" -o -name "*.blg" \
           -o -name "*.run.xml" -o -name "*.fls" -o -name "*.fdb_latexmk" \
           -o -name "*.synctex.gz" -o -name "*.vrb" \) -delete

    ok "Cleanup completed."
}

# ---------- Main ----------
main() {
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --engine) LATEX_ENGINE="$2"; shift 2 ;;
            --template) SELECTED_TEMPLATE="$2"; shift 2 ;;
            --output) OUTPUT_DIR="$2"; shift 2 ;;
            --verbose) VERBOSE=true; shift ;;
            --rebuild) REBUILD=true; shift ;;
            *) break ;;
        esac
    done
    case "${LATEX_ENGINE}" in
        xelatex|lualatex) ;;
        *) err "Unsupported engine: ${LATEX_ENGINE}"; exit 2 ;;
    esac
    case "${SELECTED_TEMPLATE}" in
        all|report|letter|beamer|poster|note) ;;
        *) err "Unsupported template: ${SELECTED_TEMPLATE}"; exit 2 ;;
    esac
    if [[ "${OUTPUT_DIR}" != /* ]]; then
        OUTPUT_DIR="${SCRIPT_DIR}/${OUTPUT_DIR}"
    fi
    BUILD_DIR="${OUTPUT_DIR}"
    LATEXMK_OPTS=(
        "-${LATEX_ENGINE}"
        "$(if $VERBOSE; then echo "-verbose"; else echo "-silent"; fi)"
        -interaction=nonstopmode
        -halt-on-error
        -synctex=1
    )
    case "${1:-all}" in
        all)
            check_prerequisites
            build_template "report"
            build_template "letter"
            build_template "beamer"
            build_template "poster"
            build_template "note"
            ;;
        report)
            check_prerequisites
            build_template "report"
            ;;
        letter)
            check_prerequisites
            build_template "letter"
            ;;
        beamer)
            check_prerequisites
            build_template "beamer"
            ;;
        poster)
            check_prerequisites
            build_template "poster"
            ;;
        note)
            check_prerequisites
            build_template "note"
            ;;
        clean)
            clean
            ;;
        help)
            usage
            ;;
        *)
            usage >&2
            exit 1
            ;;
    esac
}

main "$@"
