#!/usr/bin/env bash
# Copy the saaspro-aegis skill into a project as a full, self-contained copy.
# Usage: ./install.sh <project-dir>
# The target becomes an exact mirror: local edits in the installed copy are overwritten.
set -euo pipefail

[ $# -eq 1 ] || { echo "usage: $0 <project-dir>" >&2; exit 1; }
[ -d "$1" ] || { echo "not a folder: $1" >&2; exit 1; }

src="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/saaspro-aegis"
dest="$(cd "$1" && pwd)/.claude/skills/saaspro-aegis"

mkdir -p "$dest"
rsync -a --delete --exclude .DS_Store "$src/" "$dest/"
diff -rq -x .DS_Store "$src" "$dest"
echo "installed: $dest"
