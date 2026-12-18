#!/usr/bin/env bash
# Usage from the root of the unpacked archive: bash audit/reproduce.sh
set -eu
cd "$(dirname "$0")/.."
unset PYTHONOPTIMIZE C100
export PYTHONUNBUFFERED=1
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
echo 'Shared data, jump inequalities and evaluated finite policies'
python3 audit/inputs.py
python3 code/check_jumps.py
python3 code/check_costs.py --both
echo 'Independent bounds in S1 and S2'
python3 code/bounds/verify.py
python3 code/reference/reference.py
echo 'Branch geometry in S3 to S6'
python3 audit/previous_grid/verify.py
cmp audit/previous_grid/build/grid.in audit/geom98/grid.in
python3 audit/geom98/verify.py
python3 audit/geom99/run.py
bash audit/ties/run.sh
sh audit/pressure/run.sh
echo 'Moving cuts in S7 to S11'
python3 audit/path99/replay.py
python3 audit/path99/budgets.py
(
  cd audit/moving
  PHASE_JOBS=2 python3 repeat.py
  python3 audit.py
  python3 local_matrix.py
)
(
  cd audit/extension
  python3 ext/gaps.py
  python3 route.py
  for test in gaps folded seven
  do
    exe=$(mktemp)
    g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math \
        -fsanitize=undefined,float-cast-overflow -fno-sanitize-recover=all \
        "$test.cpp" -o "$exe"
    "$exe"
    rm -f "$exe"
  done
)
python3 audit/jump/verify.py
echo 'Cost and action errors in S12 to S14'
python3 code/inner/run.py
python3 code/exterior/transfer.py
python3 code/exterior/bootstrap.py
python3 code/exterior/action.py
echo 'All commands completed.'
