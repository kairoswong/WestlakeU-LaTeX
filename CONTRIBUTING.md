# Contributing to WestlakeU-LaTeX

Thank you for your interest in improving these templates. Bug reports, documentation fixes, and template enhancements are welcome.

## Before you start

- Search the existing issues and pull requests before opening a new one.
- Open an issue to discuss substantial template or interface changes before investing in an implementation.
- Report security concerns privately to [kairoswong@westlake.edu.cn](mailto:kairoswong@westlake.edu.cn) rather than in a public issue.

## Development setup

You need a TeX distribution that provides XeLaTeX, `latexmk`, and Biber. The smoke tests also require `pdfinfo` from Poppler. GNU Make is optional.

From the repository root, the main build entry points are:

```bash
make
make report
./scripts/build.sh report
```

```powershell
.\scripts\build.ps1 report
```

The build scripts place intermediate files in `.build/<template>/` and copy the final PDFs to `output/`. You can also compile a template directly with `latexmk src/<template>/main.tex`; the repository-level `.latexmkrc` selects XeLaTeX, enables SyncTeX, stops on errors, and writes the result to `.build/main.pdf`.

## Smoke tests

Run the smoke test before submitting a pull request. It builds all four templates and checks that each PDF exists and has at least one page, and that its log contains neither `LaTeX Error` nor `Undefined control sequence`.

```bash
bash tests/smoke.sh
```

```powershell
powershell -ExecutionPolicy Bypass -File tests/smoke.ps1
```

The tests require `pdfinfo` to be available on `PATH`.

## Repository conventions

- Keep shared formatting and font logic in `style/`, and keep template-specific settings under `src/<template>/`.
- Keep editable document content in `content.tex` and project configuration in `main.tex`.
- When adding or changing a TeX package, update `.github/tl_packages` in the same change.
- Keep `.latexmkrc`, the build scripts, and editor build settings aligned on the same engine and failure behavior.
- Do not commit generated PDFs or temporary LaTeX build artifacts.

## Pull requests

1. Make focused changes that preserve the existing public commands and paths.
2. Update the relevant documentation, including `README.md` and `README.zh.md` when user-facing behavior changes.
3. Add a concise entry under `## [Unreleased]` in `CHANGELOG.md`.
4. Run the smoke test and describe the environment and result in the pull request.
5. Use a Conventional Commit subject, such as `fix: correct beamer footer alignment` or `docs: clarify font fallback`.

## License

By contributing to this repository, you agree that your contributions will be licensed under the LPPL-1.3c License. See [LICENSE](LICENSE).
