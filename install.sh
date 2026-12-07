#!/usr/bin/env bash
# User-local isolated install. No sudo; no session files are modified.
set -euo pipefail
PYTHON="${PYTHON:-python3}"
"$PYTHON" -c 'import sys; sys.exit(0 if sys.version_info >= (3,10) else 1)' || { echo "Python 3.10+ is required (with venv support)." >&2; exit 1; }
ROOT="${HOME}/.local/share/deepclean/venv"
BIN="${HOME}/.local/bin"
"$PYTHON" -m venv "$ROOT"
"$ROOT/bin/python" -m pip install --upgrade "${DEEPCLEAN_SOURCE:-git+https://github.com/Shruthi423/Deepclean.git@main}"
mkdir -p "$BIN"
LINK="$BIN/deepclean"
if [ -e "$LINK" ] || [ -L "$LINK" ]; then
  if [ ! -L "$LINK" ] || [ "$(readlink "$LINK")" != "$ROOT/bin/deepclean" ]; then
    echo "Existing $LINK preserved. Use $ROOT/bin/deepclean or remove the conflicting entry yourself." >&2
    exit 1
  fi
else
  ln -s "$ROOT/bin/deepclean" "$LINK"
fi
"$ROOT/bin/deepclean" --version
"$ROOT/bin/deepclean" setup
case ":$PATH:" in
  *":$BIN:"*) ;;
  *) echo "Add $BIN to PATH, then restart your terminal and coding agent." ;;
esac
echo "Ready. Run deepclean doctor to check your setup."
