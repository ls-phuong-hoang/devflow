#!/bin/bash
# Downloads devflow_sdk wheel from GitHub and updates vendor/.
# Usage: bash scripts/update-vendor.sh [tag]
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TAG="${1:-v0.1.0}"
VENDOR="$REPO_ROOT/vendor"

echo "Building devflow_sdk wheel for tag $TAG..."
VENV_DIR="$(mktemp -d)"
trap 'rm -rf "$VENV_DIR"' EXIT
python3 -m venv "$VENV_DIR" --quiet
"$VENV_DIR/bin/pip" install --quiet setuptools wheel
rm -f "$VENDOR"/devflow_sdk-*.whl
"$VENV_DIR/bin/pip" wheel "git+https://github.com/captainwonderwall/devflow-sdk.git@$TAG" \
  --no-deps -w "$VENDOR" --quiet
echo "devflow_sdk wheel updated in $VENDOR"
