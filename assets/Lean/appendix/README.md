# Further statements of the paper, verified in Lean

This folder contains Lean 4 proofs of statements that the [December 18 archive](../README.md#scope-of-the-source-archives) and the [archive for Theorem 6.1](../24-decimals/README.md) do not contain. Most of them are numbers, tables and estimates in the appendices, in particular in Appendix E. The table of statements also lists sentences of Section 6 and Appendix E that are proved in the two earlier archives. The theorems of Sections 2–5, the cost bounds at the classical parameters, Theorem 6.1 and the numbered statements of Appendix E were proved in the two earlier archives.

[Table of statements](COVERAGE.tsv) · [Hypotheses](HYPOTHESES.tsv) · [Separate file for E.25](RdEDebit.lean) · [Index for the build](results.tsv) · [Lean output](Inspect.out) · [Modules and hashes](modules.tsv) · [Build script](build.py)

## Statements

[COVERAGE.tsv](COVERAGE.tsv) lists 402 claims of the paper with the section, the place in the paper, the claim, the theorems, their modules and a remark where the Lean statement needs one. The place is given by a numbered item nearby and a few words of the text. The column with the lines of the TeX source only serves as an index. It refers to the current `main.tex` of v14, while the comments in the Lean files, except in `LcCaption`, use the line numbers of an earlier copy, which are up to 26 lower. Together the rows name 704 declarations. [Inspect.out](Inspect.out) contains the types and axioms of 702 of them as printed by Lean. The other two are in [RdEDebit.lean](RdEDebit.lean), see [below](#a-separate-file), with the [output](RdEDebit.out). Every declaration depends at most on propext, Classical.choice and Quot.sound.

The table below names some of the main statements. Prefix each declaration with `Wits.Gaussian.V14.`, except those that begin with `V14Printed`.

| Paper | Statement | Declaration (module) |
| --- | --- | --- |
| Section 1 | The last two coefficients can vanish: for every σ in (0, 1/8] and all large k, the optimal signal is linear and both coefficients are 0 | `Linear.last_two_coefficients_can_vanish`, `Linear.vanishing_range` (`L3Vanish`) |
| Section 1.1 | The optimal costs with at most N signal levels do not increase with N and tend to the optimal cost | `LevelCosts.costs_decrease` (`V14LevelCosts`) |
| Section 1.1 | Weak convergence of the entire sequence of minimizing distributions when the optimal signal distribution is unique. The existence of the minimizers for each N is a hypothesis | `FinitePoints.entire_sequence` (`L3Weak`) |
| Lemma 2.2, Lemma 3.3 | All clauses of the lemma in one theorem | `Reading.lemma_2_2_printed` (`RdLemma22`), `Reading.lemma_3_3` (`RdLemma33`) |
| Theorems 3.4, 4.2, 5.2 | All clauses of the theorem in one theorem. The December 18 archive proves them in several declarations | `Reading.theorem_3_4_tables` (`RdTheorem34`), `Reading.theorem_4_2` (`RdTheorem42`), `Reading.theorem_5_2` (`RdTheorem52`) |
| Section 6.2 | At k = 0.4, the costs of the two fits in Figure 3 differ by less than 8·10⁻¹⁰ | `Lc.caption_fits` (`LcCaption`) |
| Section 6.3, Appendix E.21 | The projection losses of the five designs, and their agreement with the prediction within 0.7% at 360 pieces per side | `Lc.below_seven_tenths` (`LcMain`), `Lc.row1_360` and the other rows (`LcM2_*`) |
| Appendix E.21 | The stored tables with 360 pieces per side agree with the weighted best approximations of the fitted branches, up to stated small errors | `Projection.best_P1_360` to `Projection.best_P5_360` (`PrjBP1_360` to `PrjBP5_360`) |
| Appendix E.21 | At k = 0.2 and 0.4, extending the last line costs more than approximating all retained branches | `Lc.last_line_costs_more` (`LcMain`) |
| Appendix E.21 | The total error of the source quadrature, for all signals whose costs `cert.py`, `layers.py` and `extra_cell.py` compute | `Reading.Quadrature.total_quadrature_error` (`RdQuadTotal`) |
| Appendix A.4 | The number of functions needed to approximate the fitted receivers | `Early.Entropy.number_bound` (`EaEntropy`), with a cited theorem as a hypothesis, see below |
| Appendix C.3 | The comparison with the vector problem | `Early.Vector.vector_equiv`, `Early.Vector.scalar_over_vector` (`EaVector`), with a cited theorem as a hypothesis, see below |
| Appendix E.6, E.8 | The minimum costs in the path calculations | `Midb.path_minimum` (`MidbMinimum`), `Midb.marked_minima`, `Midb.row_four`, `Midb.row_five`, `Midb.outward_minima` (`MidbMinima`) |
| Appendix E.8 | The bounds on the risk between neighboring centers | `Mid.tex3230_gap_located` (`MdLocated`) |
| Appendix E.9 | The refined radii and curvatures of the central and first exterior branches, for every optimal pair | `Reading.Branch.actual_branches` (`RdBranchActual`) |
| Appendix E.11 | The fixed partition and the terminal switch, for every optimal signal | `V14Printed.Rank.fixed_partition` (`LaEnv`), `V14Printed.Rank.terminal_switch` (`GpSwitch`) |
| Appendix E.13 | The rows that are left out in the finite sums, for all three families | `Nums.Skip.omissions12`, `Nums.Skip.omissionsWide`, `Nums.Skip.omissionsLocal` (`FnSkip`) |
| Appendix E.13.3 | The errors of the exponential function and of the scalar functions, for all values that obey the rounding law | `Reading.Exponential.initial_error` (`RdExpTaylor`), `Reading.Exponential.routine_strict` (`RdExpStrict`), `Reading.Exponential.mesh_scalar_errors` (`RdExpScalar`) |
| Appendix E.15 | The observations used on the two filled sides do not overlap, and the position of the single replacement signal used to exclude a late sixth switch, for every optimal pair | `Inward.Jumps.Claims.optimum_apart` (`GpFill`), `Press6.single_signal_optimum` (`GpLate`) |
| Appendix E.15 | The two stopped comparisons with their table and the passage between its two rows, for every optimal pair | `Reading.Reach.stopped_comparisons` (`RdEReach`), `Reading.Chain.terminal_passage` (`RdEChainEnd`) |
| Appendix E.16 | The lower bounds in the table for the seventh switch | `Tables.Band.lower_bounds` and the other theorems of this namespace |
| Appendix E.16 | The bounds that Proposition E.23 supposes, and the statements on packets 5 and 6, for every optimal pair | `Reading.Prior.packets_at_exit` (`RdSupposedBounds`) |
| Appendix E.17 | The steps from the localization to the three passes, for every optimal pair | `Steps.steps_inner` (`StepsInner`) |
| Appendix E.18 | The interpolation in the phase, the sums of the squared residuals and the derivatives of j | `Reading.PhasePath.interpolation`, `Reading.PhasePath.residual_sums`, `Reading.PhasePath.phase_derivatives` (`RdEPhase`) |
| Appendix E.18, proof of Corollary E.25 | The lower bound for the cost on D with the phase term and both norms | `Reading.Debit.core_debit` (separate file) |
| Appendix E.19 | The displacements of the switches, the exceptional states, the difference of the signals outside them and both action errors, for every optimal pair | `Reading.Displacement.displacements` (`RdEDisplace`), `Reading.Switching.accuracy` (`RdEActions`), `Reading.Chain.off_exceptional` (`RdEChainOff`) |

### Named hypotheses

Many theorems have a hypothesis with a name, for example `Compared` or `Front`. Such a name stands for the assumptions of a sentence in the paper, for conclusions of earlier steps, for properties of stored numbers or for the rounding law of a program. [HYPOTHESES.tsv](HYPOTHESES.tsv) lists the 135 names that occur in the theorems of the table. For each of them it gives the meaning, the lines of the paper where it is used, the theorems that prove it for the objects of the paper, and what is still assumed. Most of the names that only describe a range of points or indices, or a type of data, are not listed.

### Two cited theorems

Two results of other authors are not proved here. They appear as named hypotheses, so that the type of each theorem that uses them shows this.

- `Early.Vector.GroverSahaiTheorem1` states Theorem 1 of Grover and Sahai, as quoted in the paper. It is a hypothesis of `ceiling_every`, `vector_equiv` and `scalar_over_vector`.
- `Early.Entropy.JiangZhangProposition3` states Proposition 3 of Jiang and Zhang, as quoted in the paper. It is a hypothesis of `one_scale`, `fitted_entropy` and `number_bound`.

No other theorem of this folder uses these two hypotheses.

### What is not in Lean

- The C++ and Python programs and their rounding, in binary64, binary128 or integer arithmetic, are not verified. Where a proof in the paper uses the result of a program, Lean proves the mathematical statement by its own certificate, or it proves the stated error bound for a model of the rounding. The remarks in the table say which. Estimates of rounding errors that are not in the table, for example those for the binary128 calculations in Appendix E.12, have no Lean theorem. For the quotient of two polynomials in Appendix E.13.3 and for the observation contours in Appendix E.13.2, the conditions that the program checks while it runs are hypotheses of the theorems.
- Counts and margins that only describe the run of a program have no Lean theorem. Examples are the largest residual of the solver and the number of candidate phase bins.
- Most other statements that the paper quotes from the literature are not proved here. The table lists the ones that are, for example in Section 1.1. The two results above are the only cited theorems that appear as hypotheses. The theorems of Section 1.1 on the minimizing distributions also assume that a minimizer exists for every N.
- Lean does not read figures or data files. The modules contain the numbers of the stored fits and tables, and the comparison with the published files was made outside Lean. Some qualitative remarks have no theorem, for example that jumps created by rounding a continuous signal can vanish as the resolution increases.
- For some steps of the printed proofs, Lean proves the result by a different route. An intermediate estimate that this route does not need may then have no theorem of its own.

## The archive

The archive contains 2,965 Lean modules in `src/`. The module `V14Appendix` imports all of them, so Lean accepts them together. They use 18,450 modules of the archive for Theorem 6.1 and 246 further modules of the December 18 archive. Neither is repeated here. [modules.tsv](modules.tsv) lists all of them with the place of the source, the SHA-256 of the source and the SHA-256 of the object file. The source is in `src/` of this archive for `src`, in the December 18 archive for `v14`, and in the archive for Theorem 6.1 for `24`.

### A separate file

[RdEDebit.lean](RdEDebit.lean) proves the lower bound for J_D(t) − j(d) displayed in the proof of Corollary E.25. It imports `E24Literal`, the module of the archive for Theorem 6.1 with Proposition E.24 and Corollary E.25. It depends on `V14FifteenBand`, and `W61Final`, the module with Theorem 6.1, depends on `CP48BandResult`. These two modules both define `EndpointGrid.NoiseMesh.leastTilt`, so Lean cannot import `E24Literal` and `W61Final` together. For this reason `V14Appendix` does not import this file, and it is checked on its own.

## Download and build

First follow the [steps for the archive for Theorem 6.1](../24-decimals/README.md#download-and-build) up to `lake exe cache get`. Then run, in `assets/Lean`,

```sh
(cd appendix && sha256sum -c SHA256SUMS)
cat appendix/parts/v14-appendix.part?? > Witsenhausen-v14-Lean-appendix.tar.xz
tar -xJf Witsenhausen-v14-Lean-appendix.tar.xz
cd Witsenhausen-v14
lake env python3 ../Witsenhausen-v14-24-decimals/build.py 8 $(cat ../Witsenhausen-v14-appendix/base.txt)
lake env python3 ../Witsenhausen-v14-appendix/build.py inventory all
lake env python3 ../Witsenhausen-v14-appendix/build.py 8 all
```

The first call of `build.py` compiles the modules of the earlier archive that are needed here. It includes Theorem 6.1 and takes most of the time. The other script reads these objects, compares them with the listed hashes, and compiles the modules of this folder into its own directory `build`. It prints the types and axioms of the declarations in [results.tsv](results.tsv) and stops if an axiom other than the three standard ones appears. Instead of `all`, one or more labels can be given, such as `App-A` or `App-E`.

The separate file needs the labels E.24 and E.25 of the archive for Theorem 6.1, which take about 620 hours of compile time, and about 40 GB of memory. These labels also need the sources written by `generate.py l12`, see the [build instructions](../24-decimals/README.md#download-and-build). After their build, the file is checked with

```sh
lake env python3 ../Witsenhausen-v14-appendix/build.py inspect ../Witsenhausen-v14-appendix/RdEDebit.lean
```

The 3,120 modules of the first version, 237 of them from the December 18 archive, took about 62 hours of compile time in total, with several modules compiled at the same time. The modules compiled on December 25 took about 1.3 more hours. The object files of the modules of this folder and of the 246 modules of the December 18 archive take 5.3 GB. The modules `MidbUEdge*` need up to 27 GB of memory each, `MidbEdge*` up to 23 GB and `MidbTab*` up to 13 GB. The script keeps the sum of these amounts below 90 GB. Another limit can be set, for example with `MEMORY=60`.

## How the modules were checked

The builds and comparisons were run by Claude, an AI model made by Anthropic, at the author's request, on Linux x86-64 machines with Lean 4.19.0 and the pinned Mathlib revision.

- **Build.** The first version of this archive had 2,883 modules. All of them, and 237 modules of the December 18 archive, were compiled from the packaged sources into a directory that was empty at the start. The 18,309 modules of the archive for Theorem 6.1 were taken from its [complete build](../24-decimals/README.md#how-the-update-was-checked), and the hash of each object file was compared. To shorten the run, a second program compiled 2,689 of the 3,120 modules on six further machines, with the same Lean command and the same sources. `build.py` compiled the other 431. Another run of `build.py` after the build checked the 3,120 modules again. It compared the hash of each source with the listed one, and the hash of each object file with the one recorded when it was compiled. All of them agreed. The object files of the 237 modules of the December 18 archive also have the hashes listed in that archive.
- **Additions.** On December 25, 63 modules (`Rd*`) and nine more modules of the December 18 archive were added, and `V14Appendix` imports them. They use 141 further modules of the archive for Theorem 6.1. `build.py` compiled the added modules and `V14Appendix` on top of the finished build, after it had checked the hashes of all sources and object files again. On the same day, 19 modules for the sentence on Figure 3 were added in the same way (`LcCaption` and the modules `Lc*4Z*` that it uses). In `CaText` and `CcArcMean` one comment was corrected in each. These two modules and `CaAll` and `CcAll`, which depend on them, were compiled again. No other module was changed.
- **Comparison with the first compilation.** For 3,014 of the 3,120 modules of the first version, the object files of an earlier compilation in other directories were available. Of these, 720 are identical byte for byte. In the other 2,294, a program compared the names, types and values of all declarations. The statements of all theorems agree. Differences remain only in helper declarations for compiled code and notation, and in the proof terms of 154 theorems in `TbTvMF` and `TbTvMN`, which refer to automatically generated lemmas whose private names contain the directory of the earlier compilation. Without this directory in the names, these proof terms agree as well. The other 106 modules were not part of this comparison. 104 of them belong to the December 18 archive.
- **Axioms.** A program followed every constant that the modules use, down to Mathlib and Lean. The only axioms are the three standard ones. This covers all 21,661 modules, those of the earlier archives included, with 696,148 theorems (auxiliary ones included). The axioms of the two theorems in the separate file are in its [output](RdEDebit.out).
- **Source scan.** The [program](../source-scan/) used for the December 18 archive was run on the 2,965 files. It found no axiom declarations, no `sorry`, no `native_decide` and no options that skip the kernel ([output](scan.out)). The module `LcMeta` defines the short forms `lit%`, `raw%`, `prod%` and `fees%`, which compute numbers with compiled code and insert them as literals. Nothing depends on the correctness of this step, since the kernel then proves every statement about these literals. For this purpose the module uses two `unsafe` definitions, two `opaque` constants with the attribute `implemented_by`, two `syntax` declarations with the attribute `term_elab`, and two `elab` declarations. The scan lists all of them. Two other modules, `RdTravelRow` and `TbTravelMult`, define the short forms `tight%` and `reuse%` with one `elab` declaration each. They read the proof term of a finished theorem and apply other theorems to its arguments. The kernel checks the resulting proof terms. The three `notation` declarations are local abbreviations.
- **Comparison with the paper.** The statements were compared with the sentences of the paper in the same way as in [audit/](../audit/). The remarks in [COVERAGE.tsv](COVERAGE.tsv) record the differences in form.
