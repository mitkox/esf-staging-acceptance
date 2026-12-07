#!/bin/sh
# Deterministic conformance agent for the ESF live staging acceptance. It
# updates a docs-only file so the operator policy classifies the change as
# low-risk and exercises the unattended merge and deploy path.
set -eu
TASK="$(cat)"
if [ -z "${TASK}" ]; then
  echo "conformance agent: no task provided on stdin" >&2
  exit 2
fi
if [ ! -f docs/hello.md ]; then
  echo "conformance agent: docs/hello.md not found in $(pwd)" >&2
  exit 3
fi
python3 - <<'PY'
from pathlib import Path

path = Path("docs/hello.md")
source = path.read_text()
updated = source.replace(
    "Hello from the staging acceptance target.",
    "Hello from the deployed change factory.",
)
if updated == source:
    raise SystemExit("conformance agent: expected staging greeting not found")
path.write_text(updated)
print("conformance agent: updated docs/hello.md")
PY
echo "conformance agent: done"
exit 0
