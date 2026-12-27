# Continuous integration

GitHub Actions validates the project at three levels.

- `build.yml` builds the four templates with XeLaTeX across TeX Live 2023, 2024, 2025, and `latest`. LuaLaTeX runs for report and letter first.
- `test.yml` runs the l3build unit suite and the PDF integration checks.
- `lint.yml` runs chktex, lacheck, latexindent, typos, and lychee.

Pull requests use the same workflow definitions as pushes. The build matrix is intentionally broad so TeX Live compatibility problems are visible before a release. Release tags are handled by `release.yml`.

## Local checks

```sh
make test
make lint
make release-check
```

The integration checks require `pdfinfo` and `pdftotext` from Poppler. LuaLaTeX can be selected with `scripts/test.sh` or `scripts/test.ps1` where the local font setup supports it.
