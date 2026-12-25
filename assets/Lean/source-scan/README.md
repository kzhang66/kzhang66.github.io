# Second double check: scan of the Lean sources

This folder records a second double check, kept separate from the clean build in [reproduction/](../reproduction/) and from the kernel replay in [double-check/](../double-check/). It complements these checks by reading the source text of all 12,166 modules of the v14 archive. The scan looks for constructs that could bypass the kernel, such as new axioms, and for constructs that could make a statement read differently from what it means, such as notation, macros or instances that redefine arithmetic on the real numbers. It was run by Claude, an AI model made by Anthropic, at the author's request, on December 20, 2026.

[Program](scan.py) · [Output](scan.out)

## Result

All 12,166 source files have the SHA-256 recorded in `modules.json`, and none of them contains any of the following constructs.

- Axiom declarations, `sorry` or `admit`.
- Calls that trust compiled code, such as `native_decide`, `implemented_by` or `extern`, as well as `unsafe` declarations and options that skip the kernel.
- Commands that run code during elaboration, such as `run_cmd`, `#eval` or `initialize`.
- `notation`, `syntax` or `macro` declarations, delaborators, or options of the pretty printer.
- Changes to instance attributes, unification hints, `export` or renaming.
- `opaque` declarations, `Float`, or type aliases of ℕ, ℤ, ℚ or ℝ.

None of the 231 instances in the archive is declared on ℕ, ℤ, ℚ or ℝ. They consist of 201 decision procedures (`Decidable`), 23 proofs of Prop-valued classes such as `IsProbabilityMeasure`, and 7 definitions of addition, subtraction, multiplication and negation on two structures of the project, namely `Q` in PracBoundCore.lean and `F` in V14SavingOuterBinary.lean.

The only new syntax in the archive consists of 515 term elaborators that store large precomputed numbers. Each of them returns a natural-number literal and is used exactly once, as the body of a definition in the same file, and the kernel checks every proof that uses these numbers. Apart from these, the sources set only resource options (`maxHeartbeats`, `maxRecDepth`, `Elab.async`, `exponentiation.threshold` and `profiler`) and import only Mathlib, the Lean core library and modules of the project.

## Reproduction

After the download and extraction steps in the [overview](../README.md#download-and-check), run the following command in `assets/Lean`, the directory that contains `Witsenhausen-v14`.

```sh
python3 source-scan/scan.py Witsenhausen-v14 > source-scan/scan.out
```

The program uses only the Python standard library, does not need Lean and took about one minute here. [scan.out](scan.out) is its output for the published archive and ends with `Result: PASS`. On December 25, the program was extended so that it can also be run on the two later archives. For the archive of this page, the findings did not change. The outputs for the other two are [24-decimals/scan.out](../24-decimals/scan.out) and [appendix/scan.out](../appendix/scan.out). They are discussed in the [description of the archive for Theorem 6.1](../24-decimals/README.md#how-the-update-was-checked) and in the [description of the archive for the appendices](../appendix/README.md#how-the-modules-were-checked).
