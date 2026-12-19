#!/usr/bin/env bash
# LegendaryEdit — budowanie.
#   ./build.sh            release przez h# z gotowym hlibs/gui.hlib (bez Rusta)
#   ./build.sh debug      kompilacja debug (-O0)
#   ./build.sh --bit      przez `bit build --release` (buduje gui z libs/gui — wymaga Rusta >= 1.86)
set -euo pipefail
cd "$(dirname "$0")"

if [[ "${1:-}" == "--bit" ]]; then
  command -v bit >/dev/null || { echo "brak polecenia 'bit' (https://github.com/HackerOS-Linux-System/bit)"; exit 1; }
  exec bit build --release
fi

command -v 'h#' >/dev/null || { echo "brak kompilatora 'h#' w PATH"; exit 1; }
command -v g++  >/dev/null || { echo "brak g++ (H# transpiluje do C++)"; exit 1; }
[[ -d "/usr/lib/HackerOS/H#/std" ]] || echo "uwaga: nie znaleziono /usr/lib/HackerOS/H#/std (biblioteka standardowa H#) — kompilacja może się nie udać"

# Cel linux-x86_64-gnu (glibc) wymaga w PATH clang/clang++. Na systemach z samym gcc podstawiamy cienkie nakładki.
if ! command -v clang++ >/dev/null; then
  WR="$(mktemp -d)"; trap 'rm -rf "$WR"' EXIT
  cp tools/clang-wrapper.sh "$WR/clang";   sed -i 's#@CC@#/usr/bin/gcc#' "$WR/clang"
  cp tools/clang-wrapper.sh "$WR/clang++"; sed -i 's#@CC@#/usr/bin/g++#' "$WR/clang++"
  chmod +x "$WR/clang" "$WR/clang++"
  export PATH="$WR:$PATH"
  echo "(clang nie znaleziony — używam nakładek na gcc/g++)"
fi

mkdir -p bin
FLAGS=(--target linux-x86_64-gnu)
[[ "${1:-release}" == "debug" ]] || FLAGS+=(--release)
h# compile src/main.h# -o bin/legendaryedit "${FLAGS[@]}"
echo "OK: bin/legendaryedit"
