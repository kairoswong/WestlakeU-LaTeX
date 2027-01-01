# Continuous integration

GitHub Actions validates the project at three levels.

- `build.yml` builds all five templates with XeLaTeX on the current TeX Live `latest` image. LuaLaTeX also runs for `report`, `letter`, and `note`.
- `test.yml` runs the l3build unit suite and the PDF integration checks.
- `lint.yml` runs chktex, lacheck, latexindent, typos, and lychee.

Pull requests use the same workflow definitions as pushes. The build matrix prioritizes the current TeX Live image to keep feedback fast. Release tags are handled by `release.yml`.

## Local checks

```sh
make test
make lint
make release-check
```

The integration checks require `pdfinfo` and `pdftotext` from Poppler. LuaLaTeX can be selected with `scripts/test.sh` or `scripts/test.ps1` where the local font setup supports it.
