# Reproduction on a second machine

This folder records a reproduction of the clean build in [all-pairs](../all-pairs/) on a second machine, extended to the cost of the reference signal at the classical parameters. It was run on 2026-12-18 by Claude, an AI model made by Anthropic, at the author's request, in a fresh Linux x86-64 cloud sandbox with two cores. It is not a third-party review, and it does not address whether the Lean statements match the statements in the manuscript.

[Log](rebuild.log) · [Module times](times.tsv) · [Build driver](pbuild.py) · [Inspection file](Inspect.lean)

## What was built

The prebuilt Mathlib cache was not reachable from the sandbox. Mathlib and its dependencies were therefore compiled from source at the pinned revisions. The project modules were then compiled from an empty build directory with the command that `check.py` and `clean.py` use.

| Scope | Modules | Result |
| --- | --- | --- |
| Mathlib and its dependencies, from source | 2,529 | no warnings or errors |
| Sections 2 through 5 and the receiver declarations | 983 | no errors |
| Import closures of `V14RefPrice` and `V11Wasserstein` | 444 further | no errors |

## What agrees with the published build

- Each of the 1,427 fresh object files has the hash recorded as `object_sha256` in `modules.json`. The 983 hashes listed in `all-pairs/sections2-5.log` are among them.
- `all-pairs/Sections2-5.lean` printed the same types and the same axiom reports as in that log. All 19 declarations depend only on propext, Classical.choice and Quot.sound. The same holds for the two receiver declarations.
- `all-pairs/verify.py` printed output identical to `all-pairs/verification.log`, ending in `PASS 4 declarations`.

## What this folder adds

`Inspect.lean` prints the types and axioms of declarations that the logs in `all-pairs` do not cover. At the classical parameters these are the following, where benchmark denotes the cost of the reference signal `I94` with its fitted receiver. Each of them depends only on the three axioms above.

| Declaration | Statement |
| --- | --- |
| `Reference.Rule.Block.Half.eq_6_3` | 0.16692231009554064768261826809 < benchmark < 0.16692231009554064768261826810 |
| `Reference.eq_6_4_left` | benchmark exceeds the optimal cost |
| `Reference.Rule.Block.Half.eq_6_6_right` | the optimal cost is below 0.166922310095540647682618269 |
| `Reference.Rule.Block.Half.full_scaled` | benchmark lies between 0.166922310095540647682618268095939 and 0.166922310095540647682618268095960 |

The file also reports the axioms of fourteen further declarations, including those for results stated in the appendices. They likewise depend only on the three axioms above.

## Scope

Labels 6.1-coarse and 6.1-conditional were not built here. In particular, `FineGate.classical_interval` and its lower bound on the optimal cost were not rebuilt, and neither were the conditional results for Theorem 6.1. A check of axioms does not discharge the hypotheses of a conditional theorem.

## Reproduction

Copy `pbuild.py` and `Inspect.lean` into the extracted Witsenhausen-v14 directory. After `lake update` and either `lake exe cache get` or a source build of Mathlib, run the following commands while no `build` directory exists.

```sh
lake env python3 pbuild.py . 2 3.1 4.1 4.2 4.3 5.1 5.2 5.3 5.4 receiver +V14RefPrice +V11Wasserstein
lake env python3 pbuild.py . inspect Inspect.lean
```

The second argument is the number of workers. `pbuild.py` resumes from an existing `build` directory in the same way as `check.py`, which is why a clean check requires that the directory does not exist beforehand.
