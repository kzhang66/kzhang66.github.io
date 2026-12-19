# Complete rerun of audit/reproduce.sh

These transcripts come from a complete run of `sh quick.sh` and `bash audit/reproduce.sh` on this revision of the package (`main.tex` with SHA-256 beginning `b9de004b`, 187 pages). The run took place on December 19, 2026 in a working copy on 64-bit x86 Linux with Python 3.13.18, NumPy 2.5.3 and GNU g++ 13.3.0. Each command of `audit/reproduce.sh` was run separately, in the original order and with the original arguments and environment variables, so that its standard output and standard error could be stored in a file of its own. All 26 commands completed with exit status 0 in about 41 minutes. The run created only the build directories `audit/previous_grid/build` and `code/bounds/build`.

The output of `sh quick.sh`, in `quick.txt`, is identical to `checks/packaged/quick.txt`.

| File | Command | Seconds | Comparison with the archived transcript |
|---|---|---|---|
| `01_inputs.txt` | `python3 audit/inputs.py` | 0.0 | Identical to the first eight lines of `checks/packaged/quick.txt` |
| `02_jumps.txt` | `python3 code/check_jumps.py` | 0.9 | Identical to `checks/central.txt` |
| `03_costs.txt` | `python3 code/check_costs.py --both` | 116.9 | The same enclosures for 400 and 16000 levels as `checks/finite.txt`, which uses an earlier output format |
| `04_bounds.txt` | `python3 code/bounds/verify.py` | 109.8 | The lower bound 3108217537/18750000000 equals 49731480592/300000000000 in `audit/README.md` |
| `05_reference.txt` | `python3 code/reference/reference.py` | 27.7 | Identical to `checks/ref-final.log` |
| `06_previous_grid.txt` | `python3 audit/previous_grid/verify.py` | 95.4 | All scalar inequalities verified |
| (no output) | `cmp audit/previous_grid/build/grid.in audit/geom98/grid.in` | 0.0 | The regenerated table is identical to the input of `audit/geom98` |
| `08_geom98.txt` | `python3 audit/geom98/verify.py` | 334.4 | Identical to `checks/geom98-new.log` |
| `09_geom99.txt` | `python3 audit/geom99/run.py` | 543.4 | Identical to `checks/geom99-new.log` |
| `10_ties.txt` | `bash audit/ties/run.sh` | 94.4 | Identical to `checks/ties-final.log` |
| `11_pressure.txt` | `sh audit/pressure/run.sh` | 92.1 | The standard output is identical to `checks/pressure-final.log`; the lines `pass 1` to `pass 20` are progress messages on standard error |
| `12_path99_replay.txt` | `python3 audit/path99/replay.py` | 344.4 | Every numerical line agrees with `audit/path99/panels.log`, and the leading JSON block agrees with `audit/path99/centers.json` |
| `13_path99_budget.txt` | `python3 audit/path99/budgets.py` | 0.1 | Identical to `checks/phase-final.log` |
| `14_moving_repeat.txt` | `PHASE_JOBS=2 python3 repeat.py` in `audit/moving` | 452.7 | All 37 panels pass |
| `15_moving_audit.txt`, `16_moving_local.txt` | `python3 audit.py`, `python3 local_matrix.py` in `audit/moving` | 1.8 | Together identical to `checks/movement-final.log` |
| `17_ext_gaps_py.txt` | `python3 ext/gaps.py` in `audit/extension` | 3.1 | Identical to `audit/extension/gaps.log` |
| `18_ext_route.txt` | `python3 route.py` in `audit/extension` | 0.5 | Identical to `audit/extension/route.log` |
| `19_ext_gaps.txt` | `gaps.cpp` in `audit/extension`, compiled with the flags in the script | 35.3 | Identical to `audit/extension/gaps-interval.log` |
| `20_ext_folded.txt` | `folded.cpp`, likewise | 11.2 | Identical to `audit/extension/folded.log` |
| `21_ext_seven.txt` | `seven.cpp`, likewise | 45.9 | Identical to `audit/extension/seven.log` |
| `22_jump.txt` | `python3 audit/jump/verify.py` | 3.5 | Identical to `checks/jump-new.log` |
| `23_inner.txt` | `python3 code/inner/run.py` | 102.0 | Identical to `checks/inner-new.log` |
| `24_transfer.txt` | `python3 code/exterior/transfer.py` | 0.5 | Identical to `checks/transfer.txt` |
| `25_bootstrap.txt` | `python3 code/exterior/bootstrap.py` | 20.4 | Identical to `checks/bootstrap.txt` and `checks/exterior-new.log` |
| `26_action.txt` | `python3 code/exterior/action.py` | 1.4 | The first 19 lines are identical to `checks/action.txt`; the last seven lines report the check of the six jump heights in Section 6.3, which that transcript does not include |
