# Changelog

All notable changes to the WestlakeU-LaTeX templates are documented here.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Added the `westlakeu-note` document class for academic notes
- Added Note cover and back-cover artwork
- Added updated preview images

### Changed

- Simplified the shared WestlakeU configuration and font handling
- Updated the Report table examples and caption placement
- Updated build, packaging, preview, and integration-test scripts
- Updated the project homepage (webUI)
- Updated GitHub Actions workflows

### Removed
- Removed the Dependabot configuration

## [v1.0.4] — 2026-12-27

### Added
- Added dual-engine l3build configuration and unit fixtures
- Added configurable build script options
- Added integration checks
- Added distribution and Overleaf packages
- Added preview generation and checksums
- Added Makefile engineering targets
- Added CI matrices, lint workflows, Dependabot, and release assets
- Added CI, testing, and packaging documentation
- Added Westlake University visual language documentation based on the visual identity guidelines

### Changed
- Synchronized style metadata, citation metadata, and README version badges

### Fixed
- Fixed Makefile packaging targets to select platform-specific commands


## [v1.0.3] — 2026-12-25

### Added
- Added a shared palette with light, dark, and print themes for presentation styles
- Added structured configuration core with validation, asset helpers, and compatibility conditions
- Migrated all templates to the structured configuration API and consolidated migration guidance in the configuration reference
- Added l3build unit fixtures for the configuration API
- Added structured configuration keys with defaults, validation, and a documented value accessor
- Added an independent font package with platform presets, per-axis options, and font selection reporting

### Removed
- Removed superseded configuration documentation and the old Python configuration test


## [v1.0.2] — 2026-12-25

### Added
- Added a repository-level `.latexmkrc` with XeLaTeX, output directory, SyncTeX, and fail-fast defaults
- Added Bash and PowerShell smoke tests that build all four templates and validate PDFs, page counts, and LaTeX logs
- Added a GitHub Actions build matrix for all four templates with TeX Live latest and a package list in `.github/tl_packages`
- Added a GitHub Actions release workflow that builds all templates, validates PDFs, and publishes source archives with checksums
- Added citation metadata, contribution and conduct guides, issue forms, and a pull request template
- Added a license badge to `README.md` and `README.zh.md`, and smoke-test instructions to `README.zh.md`

### Changed
- Updated the project structure sections in `README.md` and `README.zh.md` to include `tests/`, `.github/`, and `.latexmkrc`
- Normalized the preview table formatting in `README.md`

### Fixed
- Fixed the PowerShell build script path typo in `CONTRIBUTING.md`
- Fixed missing preview images in the `README.zh.md` template table


## [v1.0.1] — 2026-06-01

### Added
- Added `Makefile` with targets for all, report, beamer, poster, letter, clean, and help
- Added `\wl@once` utility macro for once-only command protection
- Added reusable `\wl@package@conflict` macro with expanded conflict detection

### Changed
- Moved build scripts into `scripts/` directory; simplified README build section to prioritize `make`
- Replaced ad-hoc conflict warnings with `\AtBeginDocument`-based generic macro system for reliable detection
- Moved templates to `src/` directory and output PDFs to `output/` directory
- Updated path references, build scripts, and README accordingly
 - Removed `cover` build target alias


## [v1.0.0] — 2026-05-30

### Added
- Refactored font system with OS auto-detection; Western/CJK/Math fonts configured independently with graceful fallbacks
- Added three-tier logging (error/warning/info) for better diagnostics
- Added package conflict warnings (e.g., unicode-math vs. amsfonts)
- Added engine detection (XeLaTeX and LuaLaTeX only)

### Changed
- Deferred font detection to end-of-preamble to avoid interference with user packages
- Removed duplicate font loading from beamer and poster templates; fonts are now managed centrally by the base style package
