#!/usr/bin/env bash
# Checks that need no Samsung files (used by CI): compile the shim against the Android SDK and
# syntax-check the patch and helper scripts.
set -euo pipefail
cd "$(dirname "$0")/.."

SDK=${ANDROID_HOME:-$HOME/Android/Sdk}
if [ -n "${PLATFORM:-}" ]; then
  AJ=$SDK/platforms/$PLATFORM/android.jar
else  # newest installed platform
  AJ=$(ls -d "$SDK"/platforms/android-*/android.jar 2>/dev/null | sort -V | tail -1)
fi
[ -f "$AJ" ] || { echo "no android.jar under $SDK/platforms (set ANDROID_HOME / PLATFORM)" >&2; exit 1; }

echo "== shim (against $AJ)"
out=$(mktemp -d); trap 'rm -rf "$out"' EXIT
javac -source 8 -target 8 -bootclasspath "$AJ" -Xlint:-options -nowarn -d "$out" $(find shim/src -name '*.java')

echo "== python"
python3 -m py_compile scripts/*.py scripts/patch/*.py scripts/dev/*.py features/*/patch.py

echo "== shell"
for f in scripts/*.sh scripts/dev/*.sh; do bash -n "$f"; done
command -v shellcheck >/dev/null && shellcheck -S error scripts/*.sh scripts/dev/*.sh

echo "ok"
