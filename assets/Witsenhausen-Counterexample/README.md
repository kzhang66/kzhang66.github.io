# A Constructive Solution to Witsenhausen’s Counterexample


How can we construct a pair of globally optimal control laws when the first controller can use its action to communicate with the second? We study the original scalar Gaussian problem, where k² is the weight on the squared displacement and σ² is the source variance. For all k, σ > 0, the paper constructs a globally optimal pair and characterizes all such pairs. It then studies the jumps of optimal signals and the optimal cost for small k. We also ask how the geometry of an optimal signal determines the cost of implementing it with finitely many signal values, bounded gain or a fixed number of affine pieces. At k = 0.2 and σ = 5, we design numerical control laws and bound their excess cost and the errors in both control actions relative to every optimal pair.

[Full paper with appendices](main.pdf) · [LaTeX source](main.tex) · [Numerical code](code/) · [Certificate checks](audit/) · [Logs](checks/)

## How to cite this paper

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25402366.svg)](https://doi.org/10.5281/zenodo.25402366)

[Zenodo record (v14)](https://zenodo.org/records/25402366) · [Download both BibTeX entries](citation.bib)

The December 18, 2026 manuscript is archived on Zenodo as an open-access preprint. The [version-specific DOI](https://doi.org/10.5281/zenodo.25402366) identifies the exact v14 PDF. The [all-versions DOI](https://doi.org/10.5281/zenodo.25402365) resolves to the latest archived version. The Zenodo record is licensed under CC BY 4.0.

The two citations below refer to the same manuscript. The original manuscript citation reflects the byline of the paper, which credits GPT-6.3 Astra (OpenAI) and Kaiqing Zhang. The Zenodo citation follows the deposit metadata, which lists Kaiqing Zhang as the human creator. The AI attribution and disclosure in the archived PDF are unchanged.

**Original manuscript citation**

```bibtex
@misc{astraZhang2026witsenhausen,
  author = { {GPT-6.3 Astra (OpenAI)} and Zhang, Kaiqing},
  title  = {A Constructive Solution to {Witsenhausen's} Counterexample},
  year   = {2026},
  month  = dec,
  date   = {2026-12-18},
  url    = {https://github.com/kzhang66/kzhang66.github.io/tree/master/assets/Witsenhausen-Counterexample}
}
```

**Zenodo citation (DOI)**

```bibtex
@misc{zhang_2026_25402366,
  author    = {Zhang, Kaiqing},
  title     = {A Constructive Solution to {Witsenhausen's} Counterexample},
  year      = {2026},
  month     = dec,
  publisher = {Zenodo},
  version   = {v14},
  doi       = {10.5281/zenodo.25402366},
  url       = {https://doi.org/10.5281/zenodo.25402366}
}
```

## Verification and research records

- [Lean 4 sources, theorem index and build instructions](../Lean/) cover the theoretical results in Sections 2–6, including Theorem 6.1, and many numbers, tables and estimates from the appendices. The December 18 archive was also [rebuilt on a second machine](../Lean/reproduction/).
- [Previous versions](Previous%20versions/Index.md) include a [research timeline](Previous%20versions/Timeline.md) and [file records](Previous%20versions/File-records.csv) with dates and SHA-256 digests.
- [OpenTimestamps records](../timestamps/) identify earlier versions by their SHA-256 digests.
- [Witsenhausen leaderboard](https://witsenhausen.org/leaderboard.html) reports the performance of submitted numerical controllers.
- [Interactive illustration](https://kzhang66.github.io/assets/Witsenhausen-Counterexample/illustration.html) shows the cost landscape of the first controller for different k and σ.

The theoretical results in Sections 2–6, including the high-precision result in Theorem 6.1, are verified in Lean. At k = 0.2 and σ = 5, the Lean theorems give the optimal cost to 24 decimals, the twelve jumps of every optimal signal on [−49.4, 49.4] and the bounds on both control actions. They hold for every optimal pair and need no additional hypotheses. The C++ and Python programs in this folder are not verified in Lean. The remarks on Lean in manuscript v14 describe the release of December 18, 2026. See the [Lean folder](../Lean/) for the statements and the scope of verification.


## Compiling the manuscript

Run `latexmk -pdf main.tex` from this directory with pdfLaTeX. Keep the ten PDF files in [figures](figures/). The bibliography is included in the source.

## Reproduction

Run the following from the top level of a clean extracted copy. Keep Python assertions enabled. The first command checks the archive before the other commands create any outputs.

    sha256sum -c SHA256SUMS
    sh quick.sh
    python3 -B code/check_identities.py
    python3 -B code/fit_costs/replay.py --regenerate
    python3 -B code/fit_costs/replay.py --full --jobs 4
    python3 -B audit/check_trace.py --entry
    python3 -B audit/geom99/run.py

The two replay commands regenerate the ten fits and recompute the 52 cost enclosures, respectively. The final two commands check the weights used for Lemma E.14 and repeat the entry and continuation calculations. They require GNU C++17. Run python3 -B audit/check_trace.py without --entry for just the weight check. The calculations of Appendix E.6 and the localization proof in E.8 through E.19 have separate requirements. See [classical computations](code/README.md), [fitted policies](code/fit_costs/README.md) and [interval calculations](audit/README.md). Run the longer checks in a working copy with

    bash audit/reproduce.sh

The checks/ directory includes archived transcripts for the calculations used by the paper. See [verification notes](VERIFICATION.md) for the scope of earlier and current checks. The scripts use some historical filenames for inputs. In particular I94.json is the reference signal denoted by iota. The labels submitted and other in the integration scripts identify the two tables computed from the two initializations in Section 6.

## Comments and corrections

We welcome questions, comments, and corrections. Please feel free to contact Kaiqing Zhang at <zkq1993armand@gmail.com>.
