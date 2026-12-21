# A Constructive Solution to Witsenhausen’s Counterexample

Kaiqing Zhang · Lean 4 formalization · v14

Theorem 3.1 constructs a globally optimal pair for every positive choice of the two parameters. The sequence of finite designs converges in both actions in mean square, even if several pairs are optimal. The formal development also covers the structure of optimal signals and the leading cost of finite implementations.

## Clean builds of Sections 2–5

We rebuilt all 977 project modules required by the [19 indexed declarations in Sections 2–5](all-pairs/results.tsv) from an empty project build directory. Six additional modules cover two receiver results. The [build log](all-pairs/sections2-5.log) records the checks of all 21 declarations. The [four declarations for the corollary after Theorem 3.1](all-pairs/verification.log) passed separately.

A [second machine](reproduction/) reproduced the 983 module hashes, the declaration types and the axiom reports, as well as the corollary checks. The [reproduction instructions](all-pairs/#reproduction) give the commands for this build.

## Cost bounds at the classical parameters

**The proof of the 24-decimal result is partially formalized.** For k = 0.2 and σ = 5, [FineGate.classical_interval](selected/V14EightResult.lean#L15) gives the following unconditional bounds.

    0.165771925745309 < J* < 0.166922310095540647682618269

A [second machine](reproduction/) rebuilt all 6,609 project modules required by this declaration from an empty build directory, and `check.py 6.1-coarse` passed there. The lower bound is [E5.sharpened](selected/V14E5InlinePrices.lean#L39) and the upper bound is [eq_6_6_right](selected/V14RefPrice.lean#L93). These two modules require 4,556 modules, and [InspectInterval.lean](reproduction/InspectInterval.lean) derives the same interval from them alone.

This proves the upper bound in Eq. (6.6). The gap that remains in Lean concerns the lower bound. In the paper we use computer-assisted estimates to rule out improvements from changing the branches of the signal, moving their switches and refitting the receiver.

The following files show exactly where the additional hypotheses enter.

1. [ReducedFive](selected/V14ThirteenReduced.lean#L12) collects the outstanding phase, anchor, coverage and panel hypotheses.
2. [ReducedFive.exit_tables](selected/V14FifteenJointExit.lean) takes these hypotheses, further finite checks and `ExitTests` as inputs. The hypothesis `ExitTests` requires estimates for arbitrary optimal signals. The conclusion of `exit_tables` includes `Statement`. [ReducedFive.with_mesh](selected/V14FifteenResult.lean) gives another formulation of the assumptions.
3. [Statement.price](selected/V14ThirteenTotal.lean#L28) converts that statement into the following **conditional** interval, whose endpoints agree when rounded to 24 decimal places.

        0.16692231009554064768261817015904756 < J*
        J* < 0.166922310095540647682618268095960

The [action estimates](selected/V14ThirteenFour.lean) also depend on additional hypotheses. These include bounds on the branches and switches of every optimal signal. The formalization does not yet give an unconditional proof of the 24-decimal result or of all the bounds in Theorem 6.1.

## Characterization of all optimal pairs

The [unnumbered corollary after Theorem 3.1](all-pairs/) characterizes all globally optimal pairs up to null sets. The [supplement](Witsenhausen_v14_All_Optimal_Pairs_Lean.zip) includes the Lean source, an expanded index, clean build scripts and the verification logs for Sections 2 through 5 and the corollary. It uses the original archive below.

## Where to start

| Paper | Lean source |
| --- | --- |
| Theorem 3.1, construction | [Real and rational parameters](selected/V14Theorem31.lean) and [a second derivation](selected/V14BridgeCoreV14Direct.lean) |
| Theorem 3.4, approximation of all optimal pairs | [Finite cover](selected/CoverStop.lean#L122) and [bit complexity for rational parameters](selected/BitConclusion.lean#L39) |
| Theorem 3.5, testing a proposed control law | [Error bound, convergence criterion, regular branches and switches](selected/V11ProposedLaw.lean#L25) |
| Theorems 4.1 and 4.2 | [Central jumps](selected/SecondTheorem.lean) and [tail jumps](selected/RemoteTheorem.lean) |
| Theorem 4.3 | [Uniform cost and jump count](selected/V13PackTheorem.lean) |
| Theorems 5.1 and 5.2 | [Finite signals](selected/FineTheorem.lean) and [gain constraints](selected/BoxConclusions.lean) |
| Proposition 5.3 and Theorem 5.4 | [One regular branch](selected/CurveTheorem.lean) and [global allocation](selected/V14Theorem54.lean) |

[results.tsv](results.tsv) maps paper labels to modules and declarations. Prefix the last column with `Wits.Gaussian.`. The source names retain some earlier numbering. The selected files are copies for browsing. The archive includes their dependencies.

## Paper and Lean statements side by side

[audit/](audit/) compares the paper with the Lean statements by reading. One table lists [29 statements of Appendices A to E](audit/appendix-statements.md) with the theorems that state them, and another gives the sentence of the paper behind each of the [385 `Inline` modules](audit/inline-results.md).

## Download and check

Download this directory, or use the following commands in a fresh directory with Git.

```sh
git clone --filter=blob:none --sparse --depth 1 https://github.com/kzhang66/kzhang66.github.io.git
cd kzhang66.github.io
git sparse-checkout set assets/Lean
cd assets/Lean
sha256sum -c SHA256SUMS
cat parts/v14.part?? > Witsenhausen-v14-Lean-v1.tar.xz
echo 'a0486243493388b80d0d0a237aa92a02f48c503c7032af2945f10a1b87ff5a1b  Witsenhausen-v14-Lean-v1.tar.xz' | sha256sum -c -
tar -xJf Witsenhausen-v14-Lean-v1.tar.xz
cd Witsenhausen-v14
```

The original archive uses earlier theorem numbers. Its source files already contain the proofs listed here for Theorems 3.4 and 3.5. The updated [index](results.tsv) points to the declarations numbered 4.5 and 3.8 in the source. To check these results by their current labels, copy the index into the extracted directory after the commands above.

```sh
cp ../results.tsv ./results.tsv
```

## Rebuilding

Use Linux x86-64 with elan, Git and Python 3.10 or newer. From the extracted `Witsenhausen-v14` directory, run

```sh
python3 check.py inventory
lake update
lake exe cache get
lake env python3 check.py 3.1
lake env python3 check.py 3.4 3.5  # with the updated index
lake env python3 check.py 6.1-coarse
```

The inventory check uses only Python. The Lake commands obtain the dependencies. The project pins Lean 4.19.0 and Mathlib commit c44e0c8ee63ca166450922a373c7409c5d26b00b. Pass any label in the first column of `results.tsv` to select a result. Run `lake env python3 check.py all` to build all the sources. This can take days. Repeating the command resumes from local build files. Use an empty build directory for a clean check or after changing the toolchain or dependencies. The label 6.1-coarse requires 6,609 modules, and compiling one of them, `V14EachCard`, takes about 11 GiB of memory. The [reproduction notes](reproduction/) describe a check of the same interval that does not need this module.

The script checks the source hashes, builds the dependency closure, and prints the types and axiom dependencies of selected declarations. The expected standard axioms are propext, Classical.choice and Quot.sound. Read the types alongside the paper, since some proofs use different approximations or intermediate results.

## Scope of the source archive

The v14 archive contains 12,166 project modules, including intermediate lemmas and conditional results. A [second machine](reproduction/) compiled all of them from source in an empty build directory, and `check.py all` passed there for the 28 indexed declarations.

## Double check by kernel replay

The clean build is a complete check on its own, since compiling a module has Lean's kernel check every declaration in it. As a double check, kept separate from that build, the kernel checked 9,080 modules a second time directly from the compiled object files. They include every module required by the 24 indexed declarations that take no hypotheses and by the declarations compared in [audit/](audit/). All of them passed. The [double-check folder](double-check/) gives the scope, the results for each module and the program.

## Second double check by source scan

As a further double check, a scan of the source text of all 12,166 modules found no axiom declarations, no `sorry`, no calls that trust compiled code and no options that skip the kernel. It also found no notation, macros or instances that change the meaning of arithmetic, order or numerals on ℕ, ℤ, ℚ or ℝ. The [source-scan folder](source-scan/) gives the program, the full list of checks and the output.
