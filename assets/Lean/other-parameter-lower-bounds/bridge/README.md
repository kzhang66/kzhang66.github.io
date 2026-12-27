# Gaussian contact bounds at σ = 5

Kaiqing Zhang · AI-assisted · based on our paper *A Constructive Solution to Witsenhausen’s Counterexample*.

This source component links 24 finite row proofs to three strict bounds on
the infimum over measurable controller pairs. The source and noise are
independent centered Gaussians of variances 25 and 1. See `LBExpected.lean`
for `Four.expected` and `Four.optimum`. The endpoints in `C3Closed.lean` are

| Coefficient | Strict lower bound | Lean declaration |
| --- | --- | --- |
| 0.3 | 0.3127834805198 | `ContactsV3.lower3` |
| 0.4 | 0.4739682537791 | `ContactsV3.lower4` |
| 0.5 | 0.6353741076769 | `ContactsV3.lower5` |

The declarations in this component require the separate row sources and
classical dependencies listed below. A successful inventory verifies the
source files only. To verify the mathematics, complete the Lean build and
independent import. This component does not include a build certificate.

## How the pieces fit

* `C3Sites3`, `C3Sites4` and `C3Sites5` apply the actual site-zero theorems for
  two source mixtures and four grid phases per coefficient.
* `C3LinkRoots3`, `C3LinkRoots4` and `C3LinkRoots5` turn the resulting eight
  integer inequalities per coefficient into lower bounds on the Gaussian
  average. The row and observation corrections are included.
* `C3UpperFinal` and `C3Chain` compare the same feasible policies across
  successive coefficients. The import of `W61Final` in `C3Classic` supplies
  only the lower bound from `Wits.Gaussian.V14.Final.optimum_digits.1` at
  its original k = 0.2 and σ = 5. Each later coefficient has its own
  row proof and its own optimal-policy argument.

## Source dependencies

Use Linux x86-64, Python 3.10 or newer, Lean 4.19.0 (commit 6caaee842e94)
and the Mathlib revision in `lakefile.toml`. This package has 176 bridge
modules, including the row library, the 24 grid definitions and the 24
lemmas matching the definitions to their numerical inputs.

1. Obtain the author's v14 source archive and the
   [24-decimal update](https://github.com/kzhang66/kzhang66.github.io/tree/master/assets/Lean/24-decimals).
   Extract `Witsenhausen-v14` and `Witsenhausen-v14-24-decimals` beside one
   another under a directory called `PUBLIC` in the commands below. The
   earlier archive by itself lacks the sharp classical theorem. The
   update's `modules.json` is pinned in `classic.json`. The required
   dependency graph contains 15,899 modules. It uses 5,770 sources from
   the first archive, 8,451 from the update and 1,678 generated E.19
   sources. No E.24 ledger generation is needed.
2. Use the companion row generator to produce the 24 row source
   directories under `ROWS`. Each key, for instance `k3g0p0`, contains
   its V page modules, W wire modules and Root source. Any second copy
   of a Base file must agree with this package's copy.

## Reproduction

Run from this directory. Substitute actual directory names for the
uppercase placeholders. Generate the public E.19 sources in a working
copy of the update. The generator checks them against its source manifest.

    python3 -B rebuild.py
    python3 -B PUBLIC/Witsenhausen-v14-24-decimals/generate.py e19 2
    python3 -B rebuild.py --classical PUBLIC --rows ROWS

Set up the pinned Mathlib dependencies through Lake if needed. The
following command builds the entire graph from source, starting from an
empty project object directory. Use only Mathlib, its matching packages
and the Lean toolchain on the initial search path. Choose a new path
for BUILD. Some classical modules require tens of gigabytes of memory.
A full build of the row certificates also requires substantial storage
and CPU time. Start with a single worker.

    lake env python3 -B rebuild.py --classical PUBLIC --rows ROWS --build BUILD -j 1

The script records each source and object digest in `BUILD/verified.tsv`.
A separate Lean process imports `C3Closed` and prints the endpoint types,
axioms and definitions. Check `BUILD/logs/Audit.log`. Only the standard
axioms `propext`, `Classical.choice` and `Quot.sound` are accepted.

For a staged build, first compile the public update's 6.1 target and
the row package following their respective instructions. The public
directory must also include DensityLimits, SmallLoss, SharedObservation
and JointCost. Pass the object directories explicitly. ROWBUILD must
contain one subdirectory per key. Keep these directories in place because
the staged build uses symbolic links to the imported objects.

    lake env python3 -B rebuild.py --classical PUBLIC --rows ROWS --build NEWBUILD --classical-objects PUBLIC/Witsenhausen-v14-24-decimals/build --row-objects ROWBUILD -j 1

This mode records reused objects in `NEWBUILD/staged.tsv` and compiles
the remaining sources. For independent source verification use the full
build above. The k = 0.1 proof has a separate dependency graph.
