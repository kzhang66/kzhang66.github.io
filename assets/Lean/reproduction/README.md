# Reproduction on a second machine

This folder records clean builds of the v14 archive on a second machine. They were run on 2026-12-18 and 2026-12-19 by Claude, an AI model made by Anthropic, at the author's request, in a Linux x86-64 cloud sandbox with two cores and 15 GB of memory. This is not a third-party review, and it does not address whether the Lean statements match the statements in the manuscript.

[First log](rebuild.log) · [Second log](interval.log) · [Module times](times.tsv) · [Build driver](pbuild.py) · [Output of check.py](check-expanded-index.out) · [Six object hashes](six-objects.tsv)

Inspection files: [Inspect.lean](Inspect.lean) · [InspectInterval.lean](InspectInterval.lean) · [InspectCoarse.lean](InspectCoarse.lean)

## What was built

The prebuilt Mathlib cache was not reachable from the sandbox. Mathlib and its dependencies were therefore compiled from source at the pinned revisions. The project modules were then compiled from an empty build directory with the command that `check.py` and `clean.py` use.

| Scope | Modules | Result | Log |
| --- | --- | --- | --- |
| Mathlib and its dependencies, from source | 2,539 | no warnings or errors | both |
| Sections 2 through 5 and the receiver declarations | 983 | no errors | first |
| Import closures of `V14RefPrice` and `V11Wasserstein` | 444 further | no errors | first |
| Label 6.1-coarse, the import closure of `V14EightResult` | 5,733 further | no errors | second |

These 7,160 project modules are exactly the ones required by the 24 declarations that [all-pairs/results.tsv](../all-pairs/results.tsv) lists under labels 2.1 to 5.4, 6.1-coarse and receiver. The build was interrupted several times and resumed from the stamp files of finished modules, as `check.py` does. The second log lists the interruptions.

## Cost bounds at the classical parameters

The archive's own `check.py 6.1-coarse` validated the source hashes of 6,609 modules and printed the following type, which depends only on propext, Classical.choice and Quot.sound.

    FineGate.classical_interval :
      0.165771925745309 < classical.optimum ∧
      classical.optimum < 0.166922310095540647682618269

With the expanded index of `all-pairs`, the same `check.py` printed the types of all 24 declarations under labels 2.1 to 5.4, 6.1-coarse and receiver. Each of them depends only on the three axioms above. The [output](check-expanded-index.out) is in this folder.

The interval can be checked with fewer modules. Its proof combines `V14.E5.sharpened` in `V14E5InlinePrices` with `Reference.Rule.Block.Half.eq_6_6_right` in `V14RefPrice`. These two modules require 4,556 modules instead of 6,609. `InspectInterval.lean` imports only these two and proves the same interval with the same term. In this build the 4,556 modules took 5.3 hours of compile time on one core, and the four of them that were measured had a peak resident memory of at most 3.2 GiB.

`V14EightResult` also imports modules that serve the conditional results. One of them is `V14EachCard`, the module at which the author's rebuild stopped. Here it compiled in 116 seconds with a peak resident memory of 10.8 GiB.

## What agrees with the published records

- 7,154 of the 7,160 fresh object files have the hash recorded as `object_sha256` in `modules.json`. The 983 hashes listed in `all-pairs/sections2-5.log` are among them.
- The other six are `V14NextUpper`, `V14SixTest`, `V14SixPrefix`, `V14SixScales`, `V14SixBill` and `V14SixUpper`. The author's rebuild reports the same six modules, and its logs give the same six new hashes as the files built here. [six-objects.tsv](six-objects.tsv) lists the recorded and the rebuilt values. `check.py` does not read `object_sha256`.
- The logs of the author's rebuild in `Witsenhausen_v14_Lean_Checkpoint_5603.zip` contain object hashes for 5,603 modules. 5,595 of these modules were built here, and each of them has the same object hash on both machines.
- `all-pairs/Sections2-5.lean` printed the same types and the same axiom reports as in `all-pairs/sections2-5.log`. All 19 declarations depend only on the three axioms above. The same holds for the two receiver declarations.
- `all-pairs/verify.py` printed output identical to `all-pairs/verification.log`, ending in `PASS 4 declarations`.

## Declarations printed by the inspection files

`Inspect.lean` prints the types and axioms of declarations that the logs in `all-pairs` do not cover. At the classical parameters these are the following, where benchmark denotes the cost of the reference signal `I94` with its fitted receiver. Each of them depends only on the three axioms above.

| Declaration | Statement |
| --- | --- |
| `Reference.Rule.Block.Half.eq_6_3` | 0.16692231009554064768261826809 < benchmark < 0.16692231009554064768261826810 |
| `Reference.eq_6_4_left` | benchmark exceeds the optimal cost |
| `Reference.Rule.Block.Half.eq_6_6_right` | the optimal cost is below 0.166922310095540647682618269 |
| `Reference.Rule.Block.Half.full_scaled` | benchmark lies between 0.166922310095540647682618268095939 and 0.166922310095540647682618268095960 |

The file also reports the axioms of fourteen further declarations, including those for results stated in the appendices. They likewise depend only on the three axioms above.

`InspectInterval.lean` prints `V14.E5.sharpened`, which states that the optimal cost exceeds 0.165771925745309 whenever k = 0.2 and σ = 5, and the interval derived from it. `InspectCoarse.lean` prints `FineGate.classical_interval` and `FineGate.cost_bracket` from `V14EightResult`. The second log contains both outputs.

## Scope

Label 6.1-conditional and the modules outside the closures above are not covered by these two logs. A check of axioms does not discharge the hypotheses of a conditional theorem.

## Reproduction

Copy `pbuild.py` and the three inspection files into the extracted Witsenhausen-v14 directory. After `lake update` and either `lake exe cache get` or a source build of Mathlib, run the following commands while no `build` directory exists.

```sh
lake env python3 pbuild.py . 2 3.1 4.1 4.2 4.3 5.1 5.2 5.3 5.4 receiver +V14RefPrice +V11Wasserstein
lake env python3 pbuild.py . inspect Inspect.lean
lake env python3 pbuild.py . 2 +V14E5InlinePrices
lake env python3 pbuild.py . inspect InspectInterval.lean
lake env python3 pbuild.py . 2 6.1-coarse
lake env python3 pbuild.py . inspect InspectCoarse.lean
```

The second argument is the number of workers. The first four commands suffice for the interval. `pbuild.py` resumes from an existing `build` directory in the same way as `check.py`, which is why a clean check requires that the directory does not exist beforehand.
