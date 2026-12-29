# Independent cross-check by Lean kernel replay

**Both rounds passed for all 30,600 modules of the three v14 archives.** For every module, the two records agree on the SHA-256 of the compiled object, the number of declarations checked, the number of theorems and the number of unsafe or partial constants skipped.

| Completed | Environment | Archive modules passed | Records |
| --- | --- | ---: | --- |
| December 25, 2026 | Claude Linux environment for the [original driver](replay.py#L12-L13), with further runs on Linux x86-64 machines | 30,600 / 30,600 | [First 9,096](results.tsv) · [Remaining 21,504](further.tsv) |
| December 29, 2026 | OpenAI Codex on a local machine and the UMIACS cluster | 30,600 / 30,600 | [Replay records](replay-2026-12-29.tsv) · [Coverage by result](coverage-2026-12-29.tsv) |

The two rounds ran separately and produced their own replay records. Both used the Lean 4.19.0 kernel and the same pinned Mathlib revision. The cross-check concerns the stored proof terms under their formal hypotheses. It uses the same mathematical proofs in both environments.

Run `python3 compare.py` in this folder to [compare the records](compare.py). The script checks the tables without running Lean. For a kernel replay, see [Reproduction](#reproduction).

## First round

The first round began on December 19, 2026, in the Linux x86-64 sandbox used for the [clean build](../reproduction/). In a separate step, [Replay.lean](Replay.lean) read each compiled object, built the environment from its imports and submitted its safe, nonpartial declarations to `Lean.Environment.replay`. This checks the stored proof terms independently of the elaborator and tactics that produced them. The [driver](replay.py) processed the [module list](modules.txt) in batches.

### December 19 scope

The check of December 19 covers 9,080 modules, the first 9,080 entries of [modules.txt](modules.txt) in build order. They form the import closure of the following.

- The 24 declarations of the [index](../results.tsv) outside label 6.1-conditional, which need no additional hypotheses. Their closure has 7,160 modules.
- All 385 modules whose names contain `Inline`, which [audit/inline-results.md](../audit/inline-results.md) compares with the paper.
- The modules named in [audit/appendix-statements.md](../audit/appendix-statements.md).
- Ten further modules with declarations for sentences of the main text.

### December 19 result

All 9,080 modules passed. Together they contain 95,132 declarations checked by the kernel, among them 76,359 theorems, and none of them is an `axiom`. The wall-clock times for the single modules add up to 10.9 hours.

| Column of [results.tsv](results.tsv) | Meaning |
| --- | --- |
| `object_sha256` | SHA-256 of the object file that was replayed |
| `constants` | declarations sent to the kernel |
| `theorems` | theorems among them |
| `axioms` | `axiom` declarations among them |
| `skipped` | compiler artifacts that are not sent to the kernel |
| `ms` | wall-clock time of the replay |

The replayed object files are those of the clean build. For 9,073 of them the hash agrees with `object_sha256` in `modules.json`. The other seven are the six modules listed in [six-objects.tsv](../reproduction/six-objects.tsv) and `V14InlineMidpoints`, which [reproduction/README.md](../reproduction/README.md) discusses.

The program skips unsafe and partial constants. In these modules all of them are artifacts of code generation: 1,595,162 `_cstage` definitions, 437 `_spec` specializations, 280 `_unsafe_rec` implementations and 83 `_elambda` definitions. The kernel does not allow a safe declaration to refer to an unsafe one. Mathlib and the Lean core library are outside this replay. The clean build compiled the required modules of Mathlib and its dependencies from source and used the core library of the Lean 4.19.0 release.

### Extension to all three archives on December 25

The last 16 entries of [modules.txt](modules.txt) and [results.tsv](results.tsv), `V13AlgoLevels` to `V13AlgoGuarantee`, contain the proof of Theorem B.1. With them, the two files list 9,096 modules with 95,227 declarations, among them 76,423 theorems. The hashes of these 16 object files agree with `modules.json`.

The other 21,504 modules were replayed in the same way on Linux x86-64 machines. These are the other modules of the December 18 archive and all further modules of the archives for [Theorem 6.1](../24-decimals/README.md) and for the [appendices](../appendix/README.md). `Replay.lean` passed on all of them. [further.tsv](further.tsv) lists them in the format of [results.tsv](results.tsv). They contain 4,137,444 declarations checked by the kernel, among them 3,860,130 theorems, and none of them is an `axiom`. The program again skips unsafe and partial constants. In `LcMeta` they include the two `unsafe` definitions that belong to its short forms (see the [source scan](../appendix/README.md#how-the-modules-were-checked)). The wall-clock times for the single modules add up to 795 hours.

Together, the two lists contain each of the 30,600 modules of the three archives exactly once, with 3,936,553 theorems. Where the archive provides an object hash, it agrees with [further.tsv](further.tsv). For 1,761 `L12Part*` tables, the archive omits the object hash because the object embeds the source directory. The replay tables record the hashes used for the cross-check.

The archive for Theorem 6.1 contains its own versions of two modules of the December 18 archive, `V14BridgeBranchHull` and `V14BridgeStripInverse`, with the constant 0.92 instead of 0.9294 in one definition each, and [further.tsv](further.tsv) lists these. The versions in the December 18 archive and the 113 modules of that archive that depend on them were replayed separately, with the same result ([december-18.tsv](december-18.tsv)).

## Second round

The second round resumed a separate check with 3,441 successful replay records already in its checkpoint. The continuation added 27,161 records, including the two separate files `V14AllOptimalPairs` and `RdEDebit`. Both files passed and are outside the archive total. The `stage` column identifies which records came from the checkpoint. Each row reports one successful replay, with elapsed time in milliseconds.

The continuation reused compiled objects after checking their hashes and dependencies. The [single-module checker](Isolated.lean) imports a module’s dependencies in a fresh Lean process and replays its declarations. Across the second round, no theorem was skipped. The axiom checks found no dependencies outside `propext`, `Classical.choice` and `Quot.sound`. Lean core and Mathlib are outside the project counts.

The [coverage table](coverage-2026-12-29.tsv) lists 57 numbered results and the unnumbered corollary after Theorem 3.1. Each count includes the entry modules and their transitive project dependencies, so the rows overlap. The replay also covered the dependencies of all [402 supplementary claims](../appendix/COVERAGE.tsv) and all 387 modules with `Inline` in their names across the three archives.

## Reproduction

After a clean build as described in [reproduction/](../reproduction/), copy `Replay.lean` into the extracted `Witsenhausen-v14` directory and run

```sh
lake env sh -c 'LEAN_PATH=build:$LEAN_PATH lean -s262144 --run Replay.lean Base Search'
```

with any list of modules in place of `Base Search`. Each module gives one line with the counts above, starting with `OK` or `FAIL`. [replay.py](replay.py) is the driver used here. It runs batches of modules in parallel and resumes from its results file. The paths at its top are those of the sandbox.

The second round used Mathlib commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. In the matching build environment, with the project objects and pinned libraries on `LEAN_PATH`, run `lean -s524288 --run Isolated.lean Base` from this folder. Replace `Base` with the module to check.
