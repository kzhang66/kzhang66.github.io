# Double check: kernel replay of the compiled modules

This folder records a double check, kept separate from the clean build in [reproduction/](../reproduction/). The clean build is a complete check on its own, because compiling a module already has Lean's kernel check every declaration in it. The double check reads the object files produced by that build back in, rebuilds the environment of each module from its imports, and sends every declaration of the module to the kernel a second time with `Lean.Environment.replay`. It thus checks the stored proof terms themselves, independently of the elaborator and the tactics that produced them. It was run by Claude, an AI model made by Anthropic, at the author's request, on December 19, 2026, in the same Linux x86-64 sandbox as the clean build, with Lean 4.19.0 and the pinned Mathlib revision.

[Modules](modules.txt) · [Results](results.tsv) · [Replay program](Replay.lean) · [Driver](replay.py)

## Scope

The check covers 9,080 modules, listed in build order in [modules.txt](modules.txt). They form the import closure of the following.

- The 24 declarations of the [index](../results.tsv) outside label 6.1-conditional, which take no hypotheses. Their closure has 7,160 modules.
- All 385 modules whose names contain `Inline`, which [audit/inline-results.md](../audit/inline-results.md) compares with the paper.
- The modules named in [audit/appendix-statements.md](../audit/appendix-statements.md).
- Ten further modules with declarations for sentences of the main text.

## Result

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

## Addition of December 25, 2026

The three declarations for Theorem B.1 in [audit/appendix-statements.md](../audit/appendix-statements.md) were added to that table after December 19. They need 16 further modules, `V13AlgoLevels` to `V13AlgoGuarantee`, which are now the last 16 entries of [modules.txt](modules.txt) and [results.tsv](results.tsv). They were compiled from this archive on another Linux x86-64 machine with the same versions of Lean and Mathlib. The hashes of their object files, and of the object files of all project modules they import, agree with `modules.json`. `Replay.lean` passed on all 16. Together with these, the two files list 9,096 modules with 95,227 declarations, among them 76,423 theorems. The other numbers on this page are those of the check of December 19.

### All three archives

On December 25, the 21,504 modules of the three archives that are not in [results.tsv](results.tsv) were replayed in the same way on Linux x86-64 machines. These are the other modules of the December 18 archive and all further modules of the archives for [Theorem 6.1](../24-decimals/README.md) and for the [appendices](../appendix/README.md). `Replay.lean` passed on all of them. [further.tsv](further.tsv) lists them in the format of [results.tsv](results.tsv). They contain 4,137,444 declarations checked by the kernel, among them 3,860,130 theorems, and none of them is an `axiom`. The program again skips unsafe and partial constants. In `LcMeta` they include the two `unsafe` definitions that belong to its short forms (see the [source scan](../appendix/README.md#how-the-modules-were-checked)). The wall-clock times for the single modules add up to 795 hours.

Together, the two lists contain each of the 30,600 modules of the three archives exactly once, with 3,936,553 theorems. The object hashes in [further.tsv](further.tsv) agree with those listed in the archives. No hash is listed for 1,761 of the tables `L12Part*`, whose object files contain the name of the source directory.

The archive for Theorem 6.1 contains newer versions of two modules of the December 18 archive, `V14BridgeBranchHull` and `V14BridgeStripInverse`, and [further.tsv](further.tsv) lists these. The versions in the December 18 archive and the 113 modules of that archive that depend on them were replayed separately, with the same result ([december-18.tsv](december-18.tsv)).

## Reproduction

After a clean build as described in [reproduction/](../reproduction/), copy `Replay.lean` into the extracted `Witsenhausen-v14` directory and run

```sh
lake env sh -c 'LEAN_PATH=build:$LEAN_PATH lean -s262144 --run Replay.lean Base Search'
```

with any list of modules in place of `Base Search`. Each module gives one line with the counts above, starting with `OK` or `FAIL`. [replay.py](replay.py) is the driver used here. It runs batches of modules in parallel and resumes from its results file. The paths at its top are those of the sandbox.
