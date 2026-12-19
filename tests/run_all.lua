#!/usr/bin/env bash
# Uruchamia wszystkie testy jednostkowe edytora (h# test).
set -uo pipefail
cd "$(dirname "$0")/.."
fail=0
for t in utf doc edit syntax search lineinput skin ed; do
  out="$(h# test "src/tests/${t}_test.h#" 2>&1 | sed 's/\x1b\[[0-9;]*m//g')"
  line="$(grep -E '^test result' <<<"$out" | head -1)"
  printf '%-10s %s\n' "$t" "${line:-BŁĄD KOMPILACJI}"
  grep -q 'FAILED\|error' <<<"$line$(grep -E 'x error' <<<"$out")" && fail=1
  [[ -z "$line" ]] && fail=1
done
exit $fail
