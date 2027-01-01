# Packaging and release

`make dist` creates the complete project archive, five flat Overleaf archives, a CTAN archive, and `dist/checksums-sha256.txt`.

```sh
make dist
make overleaf
make ctan
```

Each Overleaf archive contains `main.tex`, its content files, shared packages and the notes class at the archive root, and an `assets/` directory. The package script rewrites repository-relative style and asset paths for that flat layout.

Release automation runs when a tag matching `v*.*.*` is pushed. It builds the templates, creates the packages, copies the PDFs, calculates SHA-256 checksums, extracts the matching section from `CHANGELOG.md`, and publishes the files with `softprops/action-gh-release`.

The version helper updates `CITATION.cff`:

```sh
scripts/version.sh 1.2.0
```

Review the style metadata, changelog, citation version, and generated archives together before creating the tag.
