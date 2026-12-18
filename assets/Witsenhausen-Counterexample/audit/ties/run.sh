#!/usr/bin/env bash
set -eu
here=$(cd -- "$(dirname -- "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
g++ -O3 -std=c++20 -ffp-contract=off -fno-fast-math -frounding-math "$here/slopes.cpp" -o "$tmp/slopes"
"$tmp/slopes"
