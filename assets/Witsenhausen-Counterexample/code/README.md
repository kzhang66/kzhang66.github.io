# Reproducing the classical calculations

Use a working copy of the extracted archive. The commands below start in the directory containing `code/`, `audit/` and `checks/`. The classical setting has source standard deviation 5, standard normal observation noise and k = 1/5. An encoder table describes the signal map s. The first action is s(x) − x and the second action is the conditional mean for that signal.

For the numerical programs we used Python 3.12 with NumPy 2.3.5, SciPy 1.17.0 and Matplotlib 3.10.8. The compiled checks use GNU g++ on x86-64 Linux. For the full suite see [the audit instructions](../audit/README.md) for the arithmetic assumptions and compiler requirements. Leave assertions enabled. A convenient environment is

```sh
unset PYTHONOPTIMIZE C100
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
```

## General construction and structural checks

```sh
python3 code/series.py --test --plan 1
python3 code/action_plan.py 8
python3 code/check_jumps.py
```

The first two commands calculate finite search sizes. The tests exercise the arithmetic, encoding and tie rule on small problems. No exhaustive search for the classical problem was run. For other positive rational parameters, the first two commands accept `--k` and `--sigma` as fractions. The action plan concerns coverage by a list. It gives no stopping rule for evaluating a particular limiting policy. The last command checks the rational inequalities for the jump result.

## Finite signal alphabets

```sh
python3 code/numerics/reproduce.py --solve --refine
python3 code/policy400.py
python3 code/check_costs.py --both
```

The first command solves a local system and constructs the 400- and 16,000-level policies. It compares their thresholds and levels with the stored files. The second evaluates one example of the two actions. The third encloses the cost of each stored table with its own Bayes receiver. This last computation can take several minutes. See [the numerical example](numerics/README.md) for figures and allocation details.

## A lower bound and a feasible polynomial signal

```sh
python3 code/bounds/verify.py
python3 code/reference/reference.py
python3 code/reference/policy.py --x 4 --y 6.5
```

The first calculation gives a global lower bound of 49731480592 / 300000000000 independently of the localization argument. It builds two programs and generates an integer path input under `code/bounds/build/`. The second encloses the cost of the signal iota in `reference/I94.json`, taking its decimal entries exactly. It also checks the comparison with the nominal center on the truncated source interval. The third evaluates actions in floating point.

The much tighter classical bounds require the localization proof in Appendix E. Run `bash audit/reproduce.sh` to replay its finite computations, including the inner and exterior checks. See [the audit instructions](../audit/README.md) for each step and `checks/` for selected transcripts. The local inequalities in `inner/` and `exterior/` rely on hypotheses established earlier in that proof. A successful run checks the numerical inequalities. The implications for arbitrary admissible policies require the mathematical arguments in the paper.
