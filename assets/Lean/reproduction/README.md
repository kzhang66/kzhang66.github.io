# Reproduction on a second machine

This folder records a clean build of the whole v14 archive on a second machine. It was run by Claude, an AI model made by Anthropic, at the author's request, in a Linux x86-64 cloud sandbox with two cores and 15 GB of memory. This is not a third-party review, and it does not address whether the Lean statements match the statements in the manuscript.

[First log](rebuild.log) · [Second log](interval.log) · [Third log](archive.log) · [Module times](times.tsv) · [Build driver](pbuild.py) · [Output of check.py all](check-all.out) · [Six object hashes](six-objects.tsv)

The second and third logs show UTC clock times without calendar dates. The original dated logs are available for the [cost bounds](https://github.com/kzhang66/kzhang66.github.io/blob/75929eabf0bfa2dd5cda11f250dcb3ccab6c90ed/assets/Lean/reproduction/interval.log) and the [remaining modules](https://github.com/kzhang66/kzhang66.github.io/blob/75929eabf0bfa2dd5cda11f250dcb3ccab6c90ed/assets/Lean/reproduction/archive.log).

Inspection files: [Inspect.lean](Inspect.lean) · [InspectInterval.lean](InspectInterval.lean) · [InspectCoarse.lean](InspectCoarse.lean)

## What was built

The prebuilt Mathlib cache was not reachable from the sandbox. Mathlib and its dependencies were therefore compiled from source at the pinned revisions. The project modules were then compiled from an empty build directory with the command that `check.py` and `clean.py` use.

| Scope | Modules | Result | Log |
| --- | --- | --- | --- |
| Mathlib and its dependencies, from source | 2,589 | no warnings or errors | all three |
| Sections 2 through 5 and the receiver declarations | 983 | no errors | first |
| Import closures of `V14RefPrice` and `V11Wasserstein` | 444 further | no errors | first |
| Label 6.1-coarse, the import closure of `V14EightResult` | 5,733 further | no errors | second |
| Label 6.1-conditional, the import closures of its four declarations | 1,639 further | no errors | third |
| All other modules of the archive | 3,367 further | no errors | third |

These are the 12,166 project modules listed in `modules.json`. The first 8,799 are exactly the ones required by the 28 declarations of the [index](../results.tsv). The build was interrupted several times and resumed from the stamp files of finished modules, as `check.py` does. The second and third logs list the interruptions.

## The indexed declarations

On the finished build directory, the archive's `check.py all`, run with the [index](../results.tsv) of this repository, validated the source hashes of 12,166 modules and printed the types of all 28 indexed declarations. Each of them depends only on propext, Classical.choice and Quot.sound. The [output](check-all.out) is in this folder.

The four declarations under label 6.1-conditional take hypotheses, which the output shows as part of their types. A clean build and a check of axioms do not discharge these hypotheses.

## Cost bounds at the classical parameters

`check.py 6.1-coarse` validated the source hashes of 6,609 modules and printed the following type.

    FineGate.classical_interval :
      0.165771925745309 < classical.optimum ∧
      classical.optimum < 0.166922310095540647682618269

The interval can be checked with fewer modules. Its proof combines `V14.E5.sharpened` in `V14E5InlinePrices` with `Reference.Rule.Block.Half.eq_6_6_right` in `V14RefPrice`. These two modules require 4,556 modules instead of 6,609. `InspectInterval.lean` imports only these two and proves the same interval with the same term. In this build the 4,556 modules took 5.3 hours of compile time on one core, and the four of them that were measured had a peak resident memory of at most 3.2 GiB.

`V14EightResult` also imports modules that serve the conditional results. One of them is `V14EachCard`, the module at which the author's rebuild stopped. Here it compiled in 116 seconds with a peak resident memory of 10.8 GiB.

## What agrees with the published records

- 12,159 of the 12,166 fresh object files have the hash recorded as `object_sha256` in `modules.json`. The 983 hashes listed in `all-pairs/sections2-5.log` are among them.
- Six of the other seven are `V14NextUpper`, `V14SixTest`, `V14SixPrefix`, `V14SixScales`, `V14SixBill` and `V14SixUpper`. The author's rebuild reports the same six modules, and its logs give the same six new hashes as the files built here. [six-objects.tsv](six-objects.tsv) lists the recorded and the rebuilt values.
- The seventh is `V14InlineMidpoints`. Its source has the recorded hash, no other module imports it, and the author's rebuild logs do not cover it. Three further compilations here gave the same object file each time. The third log lists both hashes. `check.py` does not read `object_sha256`.
- The logs of the author's rebuild in `Witsenhausen_v14_Lean_Checkpoint_5603.zip` contain object hashes for 5,603 modules. Each of these modules has the same object hash on both machines.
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

## Reproduction

Copy `pbuild.py` and the three inspection files into the extracted Witsenhausen-v14 directory. After `lake update` and either `lake exe cache get` or a source build of Mathlib, run the following commands while no `build` directory exists.

```sh
lake env python3 pbuild.py . 2 3.1 4.1 4.2 4.3 5.1 5.2 5.3 5.4 receiver +V14RefPrice +V11Wasserstein
lake env python3 pbuild.py . inspect Inspect.lean
lake env python3 pbuild.py . 2 +V14E5InlinePrices
lake env python3 pbuild.py . inspect InspectInterval.lean
lake env python3 pbuild.py . 2 6.1-coarse
lake env python3 pbuild.py . inspect InspectCoarse.lean
cp ../results.tsv ./results.tsv
lake env python3 check.py all
```

The second argument of `pbuild.py` is the number of workers. The first four commands suffice for the interval. The last command compiles every remaining module on one core and then prints the 28 declarations. In this build the compile times of the 12,166 modules add up to 22.5 hours. `pbuild.py` resumes from an existing `build` directory in the same way as `check.py`, which is why a clean check requires that the directory does not exist beforehand.
