#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VERSION="${1:-}"
[[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "Usage: $0 X.Y.Z" >&2; exit 2; }
TODAY="$(date +%Y-%m-%d)"
python3 - "$ROOT" "$VERSION" "$TODAY" <<'PY'
from pathlib import Path
import re, sys

root, version, today = map(Path, sys.argv[1:])
citation = root / 'CITATION.cff'
text = citation.read_text(encoding='utf-8')
text = re.sub(r'^version: .*$', f'version: {version}', text, flags=re.MULTILINE)
text = re.sub(r'^date-released: .*$', f'date-released: {today}', text, flags=re.MULTILINE)
citation.write_text(text, encoding='utf-8')

for path in (root / 'style').glob('*.sty'):
    text = path.read_text(encoding='utf-8')
    def update(match):
        prefix, metadata = match.groups()
        metadata = re.sub(r'^\d{4}/\d{2}/\d{2}\s*', '', metadata)
        metadata = re.sub(r'v\d+\.\d+(?:\.\d+)?', f'v{version}', metadata)
        if f'v{version}' not in metadata:
            metadata = f'{metadata} v{version}'
        return f'{prefix}[{today} {metadata.strip()}]'
    text = re.sub(r'(\\Provides(?:Package|Class)\{[^}]+\})\[([^]]*)\]',
                  update, text)
    path.write_text(text, encoding='utf-8')
PY
echo "Updated CITATION.cff and style metadata to $VERSION. Review CHANGELOG.md and README badges before tagging."
