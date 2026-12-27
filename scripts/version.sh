#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VERSION="${1:-}"
[[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "Usage: $0 X.Y.Z" >&2; exit 2; }
TODAY="$(date +%Y-%m-%d)"
sed -i -E "s/^version: .*/version: $VERSION/; s/^date-released: .*/date-released: $TODAY/" "$ROOT/CITATION.cff"
echo "Updated CITATION.cff to $VERSION. Update CHANGELOG.md and style metadata together."
