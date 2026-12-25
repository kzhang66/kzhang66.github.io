# Reproducing the bounds at k = 1/5 and σ = 5

The complete proof is in Appendices E.6–E.19 of the paper. The labels S1–S14 on this page and in `reproduce.sh` denote these appendices in order, from S1 for E.6 to S14 for E.19. Each step starts with inequalities established in the preceding steps. The first two checks also give a separate, less precise bound without using the localization argument. The figure fitting routines are independent of all these checks.

Run the commands from the directory containing the TeX source, in a working copy. Some programs regenerate their output files. Use a 64-bit x86 Linux system with Python 3.12, NumPy, GNU g++ with C++20 support, the GNU binary128 extension, 80-bit long double and 128-bit integers. Keep Python and C++ assertions enabled. The proofs specify where IEEE arithmetic, directed rounding or a bound on the errors of individual operations is used. Use gradual underflow and the supplied compiler flags. The shortest path alone requires about 700 MB of available memory.

## Run the calculations together

Run `bash audit/reproduce.sh` from a fresh extraction of the project archive. It checks the shared inputs, reruns the two finite policy costs and the jump inequalities, and executes the commands below. To run just one part, use the corresponding commands directly. The checks cover the finite calculations in the proofs. They do not verify the mathematical arguments or execute the exhaustive search of Section 3.

## Independent bounds in S1 and S2

```sh
set -eu
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
python3 audit/inputs.py
python3 code/bounds/verify.py
python3 code/reference/reference.py
```

The first command checks that the copies of the shared inputs are identical. The second checks the risk table and computes the integer shortest path. Subtracting the integration and rounding errors gives the lower bound 49731480592 / 300000000000. The third encloses the full Gaussian cost of the reference signal ι and its difference from the fitted cost on the central interval at the nominal phase. The last two tests have different inputs.

## Branch geometry in S3–S6

```sh
python3 audit/previous_grid/verify.py
cmp audit/previous_grid/build/grid.in audit/geom98/grid.in
python3 audit/geom98/verify.py
python3 audit/geom99/run.py
bash audit/ties/run.sh
sh audit/pressure/run.sh
```

The marked paths in S3 use a separate lower table. The first two commands regenerate it and check that it agrees byte for byte with the input to the marked paths. S4 continues the estimates on either ray. S5 and S6 use stationarity and equal costs at neighboring traces to constrain the branch slopes, means and cut locations. Reflection fixes an orientation. Each side is still free to vary.

## Varying the phase and moving the other cuts in S7–S11

```sh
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
```

The long run of replay.py includes the continuous parameter panels. The option --quick checks the centers and transfers only. The panel log records the values used in the estimates. The moving-cut calculation regenerates 37 records. The two subsequent checks use these records. In S9–S11 the gap and extension tests bound possible additional jumps and the cost of continuing the signal to source magnitude 49.4. The programs can be run independently. The order of the implications is given in the proof.

## Cost and action errors in S12–S14

```sh
python3 code/inner/run.py
python3 code/exterior/transfer.py
python3 code/exterior/bootstrap.py
python3 code/exterior/action.py
```

The first calculation proves the local estimates in S13 used by S12. The next two transfer the reference data and restore the contributions of the two omitted tails. The last calculation bounds the twelve cut displacements, the probability between displaced cuts, and the errors of the actions. These bounds concern the exact signal and its conditional mean receiver. Floating-point evaluation of individual actions is provided separately in code/reference/policy.py.

See checks/ for representative output. Some programs include earlier diagnostic bounds or local notation. The statements, notation and cross-references in the combined manuscript govern the use of these checks.
