#!/usr/bin/env bash
# Test dymny w trybie headless: otwiera projekt, wpisuje tekst, robi zrzut ekranu i kończy.
set -euo pipefail
cd "$(dirname "$0")/.."
OUT="${1:-/tmp/legendaryedit-smoke.png}"
export HOME="$(mktemp -d)" GUI_BACKEND=headless LEGENDARY_TICK=5
LEGENDARY_SCRIPT="key:p:p:3;text:save;wait:1;key:Escape;key:f:f:2;text:fn;wait:1;wait:1;shot:$OUT;quit" \
  ./bin/legendaryedit "$PWD" src/ed.h# >/dev/null
[[ -s "$OUT" ]] && echo "OK: $OUT" || { echo "BRAK zrzutu"; exit 1; }
