# Testing

Unit tests live in `tests/unit/` and use l3build. They cover configuration defaults and validation, fonts, colors, package conflicts, version reporting, and deprecated wrappers.

Smoke tests build all templates and check each PDF, its page count, and its build log. Install Poppler for `pdfinfo`, then run `bash tests/smoke.sh` or `.\tests\smoke.ps1`.

Integration tests build `report`, `letter`, `beamer`, `poster`, and `note`. Each result is checked for a non-empty PDF, a positive page count, expected extracted text, and common LaTeX error messages. `tests/baseline.txt` stores one `template|pages|text` entry per line.

Run the checks locally with:

```sh
l3build check
make test
ENGINE=lualatex TEMPLATE=report bash tests/integration/test.sh
```

The PowerShell equivalent is:

```powershell
.\tests\integration\test.ps1 -Engine xelatex -Template all
```

When a template intentionally changes its pagination or visible text, update the matching baseline entry and review the generated PDF before committing it.
