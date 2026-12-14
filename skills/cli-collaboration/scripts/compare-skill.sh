#!/usr/bin/env bash
# Shared by the read-only drift check and the installer's unchanged fast path.
skill_trees_match() {
  diff -qr "$1" "$2" >/dev/null 2>&1 || return 1
  # diff compares contents only. Check the same effective +x used by CI,
  # allowing installations with a more restrictive umask.
  python3 - "$1" "$2" <<'PY'
import os
import sys
from pathlib import Path

source, target = map(Path, sys.argv[1:])
for path in source.rglob("*"):
    if path.is_file() and os.access(path, os.X_OK) != os.access(target / path.relative_to(source), os.X_OK):
        sys.exit(1)
PY
}
