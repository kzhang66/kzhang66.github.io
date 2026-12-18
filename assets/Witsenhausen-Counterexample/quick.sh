#!/bin/sh
set -eu
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE C100
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
python3 audit/inputs.py
python3 -B code/small_effort.py --test
python3 code/check_jumps.py
python3 code/series.py --test --plan 1
python3 code/action_plan.py 8
python3 code/action_changes.py 8
python3 code/affine_rate.py --error 1e-4
python3 code/affine_dp.py
python3 code/transfer_bounds.py
python3 code/cross_receivers.py
python3 -B code/fit_costs/replay.py
python3 code/affine_actions.py
python3 -B code/evaluate_table.py --k 0.2 --x 4 --y 6.5

python3 -B code/check_public_tables.py
