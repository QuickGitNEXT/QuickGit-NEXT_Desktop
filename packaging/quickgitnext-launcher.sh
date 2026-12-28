#!/bin/sh
# Desktop launcher for the CLI: show a short intro, keep the terminal open.
set -eu

BIN="quickgitnext"
if [ -x /usr/bin/quickgitnext ]; then
  BIN=/usr/bin/quickgitnext
elif command -v quickgitnext >/dev/null 2>&1; then
  BIN="$(command -v quickgitnext)"
fi

echo "QuickGitNext — native Git CLI (not a graphical window yet)"
echo "=========================================================="
echo

if ! "$BIN" about 2>&1; then
  echo
  echo "ERROR: quickgitnext failed to start."
  echo "Try in a terminal:  quickgitnext about"
  echo "If you see missing libraries, install openssl/libssl."
fi

echo
echo "Examples:"
echo "  quickgitnext status ."
echo "  quickgitnext log . 20"
echo "  quickgitnext --help"
echo
printf "Press Enter to close…"
# read may fail if stdin is not a tty; ignore
read -r _ || true
