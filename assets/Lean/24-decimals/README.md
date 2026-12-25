# Theorem 6.1 with 24 decimals, verified in Lean

This folder proves Theorem 6.1 of the paper in Lean 4 for k = 0.2 and σ = 5, for every optimal pair and without additional hypotheses. Lean's kernel also checks the computer-assisted estimates in the proof. Together with the [December 18 archive](../README.md#scope-of-the-source-archives), it verifies the theoretical results in Sections 2–6.

[Main theorem](../selected/W61Final.lean) · [Index](results.tsv) · [Lean output](Inspect.out) · [Modules and hashes](modules.tsv) · [Build script](build.py) · [Generator](generate.py)

## Statements

Prefix each declaration with `Wits.Gaussian.V14.`. Every declaration in the two tables of declarations depends only on propext, Classical.choice and Quot.sound. [Inspect.out](Inspect.out) and [InspectLedger.out](InspectLedger.out) contain the types and the axiom reports printed by Lean, except for `Final.fold_general`, from which `Final.E21_printed` is derived. `build.py` prints the types and axioms again for each label, including this declaration.

| Theorem 6.1 | Declaration (module) |
| --- | --- |
| Cost, action and receiver bounds for every optimal pair, six jumps on each side | `Final.theorem61` ([W61Final](../selected/W61Final.lean#L26)) |
| 0.166922310095540647682618169 < J* < 0.166922310095540647682618269, and J* rounds to 0.166922310095540647682618 | `Final.optimum_digits` ([W61Final](../selected/W61Final.lean#L46)) |
| Exactly twelve jumps on [−49.4, 49.4], the table of cost and action bounds, the diameter of the set of optimal pairs | `Final.closing` ([W61Final](../selected/W61Final.lean#L53)), fields in [W61Closing](../selected/W61Closing.lean) |
| Locations and heights of the jumps, comparison with the reference signal | `Final.jumps` ([W61Final](../selected/W61Final.lean#L62)), fields in [CJPrinted](../selected/CJPrinted.lean#L24) |
| The bound 4.32162·10⁻²³ for the central part and Eq. (centraldebit) in the printed proof | `Final.central_gain`, `Final.central_debit` ([W61Central](../selected/W61Central.lean)) |
| The bound 2.15590·10⁻²³ for each tail after three iterations, and the subtraction that gives 9.82·10⁻²⁶ | `Final.third_pass`, `Final.printed_subtraction` ([W61Third](../selected/W61Third.lean)) |
| The localization, the bounds on both tails and the final subtraction in the printed proof, and the table of its three iterations | `Final.local_sentences`, `Final.tail_sentences` ([W61ProofDone](../selected/W61ProofDone.lean)), fields in [W61ProofSentences](../selected/W61ProofSentences.lean) and [S61rTable](../selected/S61rTable.lean) |
| Numbers elsewhere in the paper that use the theorem, such as the reduction of the excess cost by more than 58% | `Final.locating`, `Final.reduction`, `Final.selected`, `Final.numbers` ([W61FinalInline](../selected/W61FinalInline.lean)), `Final.excess` ([W61Paragraph](../selected/W61Paragraph.lean)) |

Two remarks on the printed proof. In the table of the three iterations, `local_sentences` proves the columns for the means, the posterior bounds and the error with the radii printed in the paper. In this theorem, the bounds on the tail cost in the first two rows follow from the stronger bound of the third row. The theorem `Steps.steps_inner` in the [third archive](../appendix/COVERAGE.tsv) proves them iteration by iteration. The Lean proof of Theorem 6.1 itself needs only two iterations, since it uses a sharper bound for the central part.

The following statements of Appendix E belong to the argument for Theorem 6.1 in the paper. The Lean proof of the theorem does not use E.24 and E.25, and E.30 is a consequence of the theorem. Together with the [29 statements](../audit/appendix-statements.md) compared earlier, they cover all numbered statements of that appendix.

| Paper | Declaration (module) | Reading |
| --- | --- | --- |
| E.10 Theorem (continuation through source magnitude 41) | `Adjacent.OneSided.E10_closed` (`W61Arcs`) | |
| E.13 Lemma (continuation from a trace) | `lemma_S4_4`, with the prefix `Wits.Gaussian.Local.Low.Incoming.` (`PracInFinal`) | The three rows of the table with all endpoints. |
| E.16 Proposition (slope and variance on complete branches) | `Adjacent.OneSided.Literal.E16_literal`, `E16_branch` ([E16Literal](../selected/E16Literal.lean#L342)), derived from `Adjacent.OneSided.E16_closed` (`W61Arcs`) | For every right-continuous optimal signal. `E16_literal` states all bounds for the signal itself on both sides of zero. A complete branch is an interval between two consecutive jumps, and Lean proves that each center in [−41, 41] lies in exactly one of them. |
| E.17 Proposition (enclosures at every cut) | `Final.E17_printed` (`E17Printed`), and a second transcription `Final.prop_press6` (`E17PropositionDone`) | The proof uses a new certificate with its own table. It does not use the published intermediate table, of which 59 rows could not be reproduced. The bound 8.35 on the preceding spacing is stated for cuts in [0, 34.5], the range of the tables. It does not hold at the last jump, near 40.37, which is about 8.40 away from the preceding one. The second half of the proposition is derived with E.18 and E.19, which use only the table part of E.17. |
| E.18 Proposition (fitted cost along the three families) | `Printed.Joined.E18_as_printed` (`E1819Done`) | |
| E.19 Proposition (moving the cuts) | `Printed.Joined.E19_as_printed` (`E1819Done`) | |
| E.20 Theorem (the gap in the tail) | `Adjacent.OneSided.E20_closed` (`W61TailGap`) | |
| E.21 Theorem (changing the branches) | `Final.E21_printed`, more generally `Final.fold_general` (`W61FoldFinal`) | |
| E.22 Proposition (location of every optimum) | field `nearest` of `Final.closing` (`W61Final`) | |
| E.23 Proposition (no seventh switch through 49.4) | `E23.E23_printed` (`E23Printed`) | The slope bound is the bound on the derivative inside the open cells, for the right-continuous increasing version. |
| E.24 Proposition and E.25 Corollary (inner comparison) | `FiveNodes.Literal.E24_literal`, `FiveNodes.Literal.E25_literal` ([E24Literal](../selected/E24Literal.lean#L80)), derived from `FiveNodes.E24_closed`, `FiveNodes.E25_closed` (`V14InnerDone`) | The literal forms state the essential diameter for almost every pair of points and J_D as an integral over D with the receiver fitted on D. `FiveNodes.Literal.admissible_minimum` ([E24LiteralOrder](../selected/E24LiteralOrder.lean#L290)) proves that J_D(t) is the least cost over all measurable receivers. The earlier forms write the essential diameter .66 as a center with radius .33, which Lean proves to be equivalent, and J_D as a sum over the cells. |
| E.30 Corollary (the actual fits) | `Final.closing` (`W61Final`) | |

For some of these statements, the type printed by Lean only names a definition. The definitions are in the following modules, in `src/` of the archive unless noted otherwise.

| Paper | Definition (module) |
| --- | --- |
| E.10 | `Passage` (`CP48Direct`) |
| E.17 | `FirstHalf` (`CutsFirst`), `HalfAt` (`PhHalf`), `AtOptimizer` (`E17Proposition`) |
| E.18, E.19 | `Full18`, `Full19` (`E1819Join`) |
| E.20 | `Conclusion` (`V14OuterGapAll` in the December 18 archive) |
| E.21 | `Printed`, `Fold` (`W61Fold`) |
| E.23 | `Switches`, `Supposed`, `Conditions` (`E23Core`) |

[results.tsv](results.tsv) gives the labels for the build script. The scripts, the index and the inspection files in this folder are copies of those in the archive.

The scope of the verification is as follows. The C++ and Python programs mentioned in the paper and the rounding in their arithmetic are not verified. In the verified proofs, certificates checked by the kernel replace them. Further numbers, tables and estimates of the paper, mainly in the appendices, are proved in the folder [appendix/](../appendix/README.md). They include the comparison of the stored tables with the best projections, the cost of extending the last line, and the agreement of the computed projection losses with the prediction within 0.7% for all five values of k. Two theorems of other authors, Theorem 1 of Grover and Sahai and Proposition 3 of Jiang and Zhang, are not proved in Lean. They are named hypotheses of the few statements in that folder that use them, and Theorem 6.1 does not depend on them. Most other statements that the paper quotes from the literature are not proved in Lean either. Some intermediate estimates in the printed proofs have no separate Lean theorem, since Lean proves the results by a different route. Counts and margins that only describe the run of a program have none either.

## The archive

The archive supplies 15,471 modules beyond the December 18 archive. The statements above need 15,324 of them, and the other 147 contain further checks and intermediate statements. The modules come in two forms.

| Modules | Form |
| --- | --- |
| 11,121 | Lean sources in `src/` |
| 1,678 `E19S*` for E.19, 2.5 GB | written by `generate.py e19` from 6 MB of data |
| 2,672 `L12*` for E.24 and E.25, 4.7 GB | written by `generate.py l12` from the sources of the December 18 archive |

The generator uses only integer arithmetic and the Python standard library, and it compares every file with the hash in `modules.json`. Nothing depends on the correctness of the generator, since each generated module is proved by the kernel. See [below](#how-the-update-was-checked) for the check of the generator itself. Some comments in the sources mention scripts and folders of the development, such as `e19run/tools/gen.py` or `par/`. These are not needed for the build and are not part of the archive.

A further 6,350 modules are used unchanged from the December 18 archive and are not repeated here. The build script reads them from there. For two modules, `V14BridgeBranchHull` and `V14BridgeStripInverse`, this archive has a newer version, which takes precedence. The script writes to its own directory and leaves the December 18 archive as it is.

[modules.tsv](modules.tsv) lists all 21,821 modules with the place of the source, the SHA-256 of the source and the SHA-256 of the object file. The object hash is missing for 1,761 of the 1,793 tables `L12Part*`, since their objects contain the name of the source directory. For 2,697 other modules, the listed hash is that of a second compilation or of the December 18 module list, and the object file imported by the inspection files below has different bytes. The listed hash is the one to compare with after a rebuild with `build.py`.

## Download and build

First follow the [download steps](../README.md#download-and-check) up to the extraction of `Witsenhausen-v14`. Then run, in `assets/Lean`,

```sh
(cd 24-decimals && sha256sum -c SHA256SUMS)
cat 24-decimals/parts/v14-24.part?? > Witsenhausen-v14-Lean-24-decimals.tar.xz
echo '7a4c5516df6f7e49f158b0ed308d24f2ef76651841ab7d599be7e127b5031d05  Witsenhausen-v14-Lean-24-decimals.tar.xz' | sha256sum -c -
tar -xJf Witsenhausen-v14-Lean-24-decimals.tar.xz
python3 Witsenhausen-v14-24-decimals/generate.py e19
cd Witsenhausen-v14
lake update
lake exe cache get
lake env python3 ../Witsenhausen-v14-24-decimals/build.py inventory 6.1
lake env python3 ../Witsenhausen-v14-24-decimals/build.py 8 6.1
```

The first argument of `build.py` is the number of workers, and the others are labels of [results.tsv](results.tsv). The script checks the source hashes, compiles the modules in dependency order into an empty directory `build`, and prints the types and axioms of the declarations of each label. It stops if an axiom other than the three standard ones appears. Repeating the command resumes from finished modules. The labels E.24 and E.25 also need `generate.py l12`.

The generator uses all cores unless a number of processes is given, as in `generate.py e19 8`. With 8 processes, `generate.py e19` took 34 minutes here, and `generate.py l12 8 --check`, which keeps no files, took 10 minutes.

| Scope | Modules | Compile time on one core | Object files |
| --- | --- | --- | --- |
| Label E.16 | 7,181 | about 26 hours | 3.5 GB |
| Label 6.1 | 15,899 | about 240 hours | 17 GB |
| All labels except E.24 and E.25 | 18,713 | about 280 hours | 21 GB |
| Labels E.24 and E.25 | 6,738 | about 620 hours | 39 GB |

The times are sums over all modules. In the [complete build](#how-the-update-was-checked), on fully loaded machines with hyper-threading, label 6.1 took about 308 hours and the labels E.24 and E.25 about 630 hours.

Most modules need a few gigabytes of memory. `CP81ArcLedger`, which label 6.1 requires, needs more than 60 GB and about half an hour. The four modules `E24Literal*` import `V14InnerDone`, and this import needs about 40 GB. The script compiles all these modules, as well as `V14InnerDone` and `AuD`, alone. It does not do so for some other large modules, so the number of workers has to fit the memory. The modules `E17CertP000` to `E17CertP050` need 7 GB or more each, and `E19PrintedArc` needs about 37 GB. For E.24 and E.25, `L12Cell*` and some of the modules `L12Merge*` need up to 18 GB each, and `L12Paid` needs about 36 GB. With 32 workers, the build of label 6.1 ran out of memory at 200 GB while compiling `E17CertP*`. It was completed with 10 workers.

For a quick test of the setup, a module can be given instead of a label. The command

```sh
lake env python3 ../Witsenhausen-v14-24-decimals/build.py 3 +TblFees +LssExt +E19SS0_0 +S61ThirdFast
```

compiles 89 modules from all three kinds of sources needed for label 6.1. Started from an empty directory with three workers, it took 11 minutes here, and all 89 object files had the hashes in [modules.tsv](modules.tsv).

## How the update was checked

The builds and comparisons were run by Claude, an AI model made by Anthropic, at the author's request, on Linux x86-64 machines with Lean 4.19.0 and the pinned Mathlib revision.

- **Types and axioms.** [Inspect.lean](Inspect.lean) and [InspectLedger.lean](InspectLedger.lean) import the finished modules and print the declarations of the two tables under [Statements](#statements), except for `Final.fold_general`, whose axioms were printed separately. The only axioms are the three standard ones.
- **Sources and object files.** For each of the 21,821 modules, the source listed here was matched with the object file of the finished project, which is also the one that these two files import. For 21,665 modules, a build record or the module list of the December 18 archive names both this source and this object file. The other 156 were compiled again from the listed source. The object file is identical for 155 of them. The remaining one is `E18Core`, in which a comment was changed as described below, and its declarations are the same as before.
- **Second compilation.** Apart from E.24 and E.25, the statements need 12,638 modules beyond the December 18 archive. Of these, 10,684 were compiled twice from the same sources, in separate directories. The object files of 10,113 have the same bytes. The others were compared declaration by declaration, after removing the name of the source directory from automatically generated names. Types, values and proofs agree, except that in 14 modules some auxiliary definitions of compiled code differ, which the proofs do not use.
- **Earlier modules.** The other 1,954 modules were first compiled at an earlier stage of the project. All of them were compiled again from the sources published here, and every object file is identical to the first one.
- **E.24 and E.25.** These need 2,686 further modules, of which 925 were compiled twice in the same way, with agreeing declarations. The remaining 1,761 are generated tables `L12Part*`. They were compiled a second time in the complete build described next.
- **Complete build.** On December 23 and 24, all 21,821 modules were compiled from the packaged and generated sources into one directory that was empty at the start ([log](BUILD-LOG.txt)). Only Lean and Mathlib were already installed. All 20,060 object files with a hash in [modules.tsv](modules.tsv) have exactly this hash. All 1,793 tables `L12Part*`, including the 1,761 without a listed hash, were compared with the first compilation in the way described above, and all declarations agree. The outputs of `Inspect.lean` and `InspectLedger.lean` are identical to the files published here, and the 35 declarations printed by `build.py` for all labels, which fill the 37 rows of [results.tsv](results.tsv), depend only on the three standard axioms. The build took about 940 hours of process time, or 12 hours on up to nine machines.
- **Generated sources.** The generator in this archive reproduced all 1,678 modules for E.19 and all 2,672 modules for E.24 and E.25 with the recorded hashes ([log](generate.log)).
- **Source scan.** The [program](../source-scan/) used for the December 18 archive was also run on the 11,121 files in `src/`. It found no axiom declarations, no `sorry`, no `native_decide` and no options that skip the kernel. All `notation` declarations are local abbreviations, namely `ℕ` for `Nat` and short names for definitions of the project. The scan also lists 4,233 term elaborators. Each of them returns a natural-number literal and is used once, as the body of a definition, and the kernel checks every proof that uses these numbers. Further entries are 14 options that only concern printing and two local instance attributes for the fact 0 < 2π in `CP51Narrow` ([output](scan.out)). The 450 instances are decision procedures and proofs of Prop-valued classes. The one in `W19BridgeSum` that the scan lists separately is a decision procedure for the proposition `Chain` of the project. One module, `E18Tab`, computes tables with `run_cmd`, and the kernel then proves that they equal the defined values (`tab_eq`, `arcPts_eq`, `widePts_eq`).
- **Comparison with the paper.** The statements in the tables were compared with the text of the paper sentence by sentence, in the same way as in [audit/](../audit/). The column "Reading" records the conventions.

For the publication, only comments were changed in two modules, `E17FeeCards` and `E18Core`, and both were compiled again. The packaged build script was first tested on the 89 modules named above. In the complete build, it did not compile all modules by itself. Of the 15,899 modules of label 6.1, `build.py` compiled 10,992. The other 4,907 were compiled on further machines by a second program, with the same Lean command and the same sources, and placed in the same directory. `build.py` was interrupted and resumed during this run. At the end it accepted all finished modules, compiled the remaining ones, including `W61Final`, and printed the types and axioms. Of the 5,922 modules outside label 6.1, `build.py` compiled 148, and a program that calls its compile function compiled 5,774. A run in which `build.py` alone compiles all modules of label 6.1 has not been made. The commands `lake update`, `lake exe cache get` and `lake env` were not part of the complete build, which used an installed copy of Mathlib.
