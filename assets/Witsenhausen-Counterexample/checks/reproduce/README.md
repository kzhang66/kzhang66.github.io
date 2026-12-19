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

## The other commands of the package README

The remaining commands of the Reproduction section of the package README were run on the same day in a fresh working copy of this revision.

| File | Command | Seconds | Comparison with the archived transcript |
|---|---|---|---|
| `identities.txt` | `python3 -B code/check_identities.py` | 0.1 | All checks pass. The counts of indexed expectations (264) and of distinct labels and referenced targets (352 and 297) are those of the current 187-page manuscript, whereas `checks/v14/identities.txt` records the earlier 182-page build (263, 348 and 289) |
| `fits.txt` | `python3 -B code/fit_costs/replay.py --regenerate` | 44.8 | Identical to `checks/v14/fits.txt` apart from the timing values: ten fits, ten rounded tables, 5395 selected entries, twenty raw and two reallocated tables all match |
| `integrations.txt` | `python3 -B code/fit_costs/replay.py --full --jobs 4` | 2537.7 | All 52 cost checks pass, and the lines agree with `checks/v14/integrations.txt` up to the order in which the parallel jobs finish |
| `trace.txt` | `python3 -B audit/check_trace.py --entry` | 148.8 | Identical to `checks/v14/trace.txt`, with standard output and standard error recorded together |

The regeneration of the fits compares the floating-point output bit for bit. It was run with Python 3.12.3, NumPy 2.3.5 and SciPy 1.17.0, the versions listed in `code/README.md`, and with `OPENBLAS_CORETYPE=SkylakeX`. With the kernels that OpenBLAS selects by default on this machine, the regenerated fits differ from the archived inputs by at most 2·10⁻¹², and the script stops as designed. The certified cost checks use the archived inputs and do not depend on this step. The other commands used Python 3.13.18.
