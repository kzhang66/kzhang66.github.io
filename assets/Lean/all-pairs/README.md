# Characterization of all optimal pairs

This supplement to Theorem 3.1 uses the existing search for every positive effort weight and source standard deviation. The set of streams passing the test at every stage equals the set minimizing the encoded objective. Decoding all these streams gives exactly the globally optimal signal and receiver pairs up to null sets. The result does not require uniqueness or a one-to-one encoding.

[Proof source](V14AllOptimalPairs.lean) · [Lean output](verification.log) · [Manuscript excerpt](Corollary.tex) · [Clean build log](sections2-5.log)

The Lean namespace is `Wits.Gaussian.V14.AllPairs`. Stage n corresponds to q = n + 1. A retained prefix is represented by padding it with zeros. The function `policyClass` identifies signals almost everywhere under the source law and receivers almost everywhere under Lebesgue measure. Every observation density is positive.

| Declaration | Result |
| --- | --- |
| `prefix_identity` | The intersection over stages of the unions of retained cylinders equals the set of minimizing streams. |
| `pair_identity` | The image of that set under decoding equals the set of optimal pairs modulo null sets. |
| `characterization` | Both identities hold for the actual output of the search with any matching parameter oracle. |
| `all_parameters` | For every positive parameter pair, there exists such an oracle and both identities hold. |

The source uses the existing prefix tests and representation lemmas. In particular, recovering an arbitrary optimum requires representing its fitted receiver and identifying the first control law almost everywhere. A cost comparison alone would not establish recovery.

## Reproduction

From the parent Lean directory, follow its archive verification and extraction instructions. The original archive remains unchanged. Run the following commands from the extracted Witsenhausen-v14 directory with Lean 4.19.0 and the pinned Mathlib revision.

```sh
(cd ../all-pairs && sha256sum -c SHA256SUMS)
cp ../all-pairs/clean.py ../all-pairs/results.tsv .
python3 clean.py inventory
lake update
lake exe cache get
lake env python3 clean.py 2.1 2.2 3.1 3.2 3.3 3.4 3.5 4.1 4.2 4.3 5.1 5.2 5.3 5.4 receiver
lake env python3 ../all-pairs/verify.py
```

For the corollary alone, use `lake env python3 clean.py 3.1` in place of the long build command. The build refuses to reuse an existing output directory. Set WITS_OUT to a fresh directory for both scripts on each subsequent run. WITS_JOBS controls parallelism. The scripts fail if the reported axioms include anything beyond propext, Classical.choice and Quot.sound.

## Evidence and scope

The supplied log is the initial segment of a clean project build through the receiver checks, using seven workers and offline external dependencies. All 977 project modules needed by the 19 indexed declarations in Sections 2 through 5 compiled from source. Two receiver declarations required six further modules. All 983 object hashes matched the original manifest. The separate verification log records the corollary compiled against those fresh dependencies. The corollary disables autoImplicit. The original modules retain their previous settings. The excerpt uses the manuscript's environments and references.

The cost accounting in Theorems 3.1 and 3.4 uses the project's BitCost model. The conditional results for Theorem 6.1 in the December 18 archive require numerical estimates and statements about every optimal signal. In particular, FrontCoverage concerns localization of optimal switches and branches. TailEstimate and ExitTests also quantify over optimal signals in their respective arguments. Neither a clean build nor a check of axioms proves these premises. The update of December 23, 2026 in [24-decimals/](../24-decimals/) proves Theorem 6.1 without them.
