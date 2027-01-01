# Makefile for WestlakeU-LaTeX
#
# Templates are located under src/ (e.g. src/report/).
# Generated PDFs are placed in the output/ directory.
#
# Targets:
#   make          — Build all templates (default)
#   make report   — Build report only
#   make beamer   — Build beamer only
#   make poster   — Build poster only
#   make letter   — Build letter only
#   make note     — Build the academic note
#   make clean    — Remove auxiliary files and build artifacts
#   make help     — Show this usage message

# Detect OS and select appropriate build script
ifeq ($(OS),Windows_NT)
    BUILD_SCRIPT := powershell -ExecutionPolicy Bypass -File scripts/build.ps1
    PACKAGE_SCRIPT := powershell -ExecutionPolicy Bypass -File scripts/package.ps1
    RM := Remove-Item -Force
    RMDIR := Remove-Item -Recurse -Force
    DETECT_OS := Windows
else
    BUILD_SCRIPT := ./scripts/build.sh
    PACKAGE_SCRIPT := ./scripts/package.sh
    RM := rm -f
    RMDIR := rm -rf
    DETECT_OS := $(shell uname -s)
endif

export DETECT_OS

.PHONY: all report beamer poster letter note clean test lint format doc preview dist overleaf ctan release-check help

# ---- Build all ----
all: report beamer poster letter note

# ---- Individual template targets ----
report:
	@$(BUILD_SCRIPT) report

beamer:
	@$(BUILD_SCRIPT) beamer

poster:
	@$(BUILD_SCRIPT) poster

letter:
	@$(BUILD_SCRIPT) letter

note:
	@$(BUILD_SCRIPT) note

# ---- Clean ----
clean:
	@$(BUILD_SCRIPT) clean

test:
	@$(BUILD_SCRIPT) clean
	@$(BUILD_SCRIPT) all
	@powershell -ExecutionPolicy Bypass -File tests/integration/test.ps1 -Engine xelatex -Template all -Output .build

lint:
	@command -v chktex >/dev/null && find src style -name '*.tex' -o -name '*.sty' -o -name '*.cls' | xargs chktex -q || true
	@command -v lacheck >/dev/null && find src -name '*.tex' | xargs lacheck || true
	@command -v typos >/dev/null && typos || true

format:
	@latexindent_cmd="$$(command -v latexindent || command -v latexindent.pl)" || { echo 'latexindent is required. Install texlive-extra-utils.'; exit 1; }; \
	find src style -type f \( -name '*.tex' -o -name '*.sty' -o -name '*.cls' \) -print0 | xargs -0 "$$latexindent_cmd" -w -l

doc:
	@echo 'Documentation is maintained under docs/. See docs/config.md, docs/testing.md, and docs/packaging.md.'

preview: all
	@bash scripts/preview.sh

dist:
	@$(PACKAGE_SCRIPT)

overleaf:
	@powershell -ExecutionPolicy Bypass -File scripts/package.ps1 -OverleafOnly

ctan:
	@powershell -ExecutionPolicy Bypass -File scripts/package.ps1 -Ctan

release-check:
	@$(PACKAGE_SCRIPT)
	@test -s dist/checksums-sha256.txt
	@grep -q 'westlakeu-latex-v' dist/checksums-sha256.txt

# ---- Help ----
help:
	@echo "Usage: make [target]"
	@echo ""
	@echo "Targets:"
	@echo "  all       Build all templates (default)"
	@echo "  report    Build report template"
	@echo "  beamer    Build beamer presentation"
	@echo "  poster    Build poster"
	@echo "  letter    Build letter"
	@echo "  note      Build the academic note"
	@echo "  clean     Remove auxiliary files and build artifacts"
	@echo "  help      Show this usage message"
