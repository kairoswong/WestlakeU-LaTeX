#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VERSION="${VERSION:-$(sed -n 's/^## \[v\([^]]*\)\].*/\1/p' "$ROOT/CHANGELOG.md" | head -n 1)}"
[[ -n "$VERSION" ]] || { echo 'Cannot determine version from CHANGELOG.md' >&2; exit 1; }
DIST="$ROOT/dist"
rm -rf "$DIST"
mkdir -p "$DIST/overleaf" "$DIST/ctan"

python3 - "$ROOT" "$DIST" "$VERSION" <<'PY'
from pathlib import Path
import shutil, sys, zipfile

root, dist, version = map(Path, sys.argv[1:])
excluded = {'.git', '.build', '.lua-test', 'dist', 'output', '__pycache__'}

def zip_tree(source: Path, target: Path):
    with zipfile.ZipFile(target, 'w', zipfile.ZIP_DEFLATED) as archive:
        for path in source.rglob('*'):
            if path.is_file() and not any(part in excluded for part in path.relative_to(source).parts):
                archive.write(path, path.relative_to(source).as_posix())

zip_tree(root, dist / f'westlakeu-latex-v{version}.zip')

for template in ('report', 'beamer', 'poster', 'letter', 'note'):
    template_dir = root / 'src' / template
    staging = dist / '_overleaf' / template
    staging.mkdir(parents=True)
    shutil.copytree(root / 'assets', staging / 'assets',
                    ignore=shutil.ignore_patterns('preview', '__pycache__', '*.pyc'))
    figures = template_dir / 'figures'
    if figures.is_dir():
        shutil.copytree(figures, staging / 'figures')
    for style in (root / 'style').iterdir():
        if style.is_file() and style.suffix in {'.sty', '.cls'}:
            shutil.copy2(style, staging / style.name)
    for source in template_dir.iterdir():
        if source.is_file() and source.suffix in {'.tex', '.bib'}:
            text = source.read_text(encoding='utf-8')
            text = text.replace('../../style/', '').replace('../../assets', 'assets')
            (staging / source.name).write_text(text, encoding='utf-8')
    zip_tree(staging, dist / 'overleaf' / f'{template}.zip')

zip_tree(root, dist / 'ctan' / 'westlakeu.zip')
PY
(cd "$DIST" && sha256sum westlakeu-latex-v"$VERSION".zip overleaf/*.zip ctan/westlakeu.zip > checksums-sha256.txt)
rm -rf "$DIST/_overleaf"
echo "Created $DIST"
