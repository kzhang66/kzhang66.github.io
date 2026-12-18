#!/bin/sh
set -eu
cd "$(dirname "$0")"
python3 sidechecks.py
exe="$(mktemp)"
trap 'rm -f "$exe"' EXIT
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math -frounding-math -D_GLIBCXX_ASSERTIONS -fsanitize=float-cast-overflow -fno-sanitize-recover=all src/pressure.cpp -o "$exe"
"$exe"
