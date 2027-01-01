# Packaging and release

`make dist` creates the complete project archive, five flat Overleaf archives, a CTAN archive, and `dist/checksums-sha256.txt`.

```sh
make dist
make overleaf
make ctan
```

Each Overleaf archive contains `main.tex`, its content files, shared packages and the notes class at the archive root, and an `assets/` directory. The package script rewrites repository-relative style and asset paths for that flat layout.

Pushing a tag matching `v*.*.*` builds and validates the template PDFs, then publishes the matching section from `CHANGELOG.md` as the GitHub Release notes. GitHub provides the source archives automatically. The workflow uploads no additional assets. Use the commands above to generate packages locally.

The version helper updates `CITATION.cff`:

```sh
scripts/version.sh 1.2.0
```

Review the style metadata, changelog, citation version, and generated archives together before creating the tag.
