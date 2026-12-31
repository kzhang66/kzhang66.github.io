# Research timeline

The classical problem has a Gaussian initial state with standard deviation 5, unit observation noise variance and a weight of 0.04 on the squared first action. The table from C27 onward gives the lower endpoint for the unrestricted problem as reported in each document.

[Earlier work](#earlier-work) · [Two-sided bounds](#two-sided-bounds-september-to-november) · [Global bounds from C27](#global-bounds-from-c27-onward) · [Manuscript revisions](#manuscript-revisions) · [Lean verification](#lean-verification)

[All 393 timestamps](#all-file-timestamps) · [All previous versions](Index.md) · [File records](File-records.csv) · [SHA-256 checksums](SHA256SUMS) · [Current paper](https://kzhang66.github.io/witsenhausen.pdf)

## Earlier work

Dates below use the last saved time in New York. The [file notes](Verification.md) describe the timestamps.

| Saved in New York | Source | Result or scope |
|---|---|---|
| 2026-04-11 | [Numerical experiment](Research-notes/Early_003_wits_step3_results.json) | The uploaded five-well calculation records a cost of 0.16692231226648602. Its relation to the benchmark is inferred from the code and values. |
| 2026-07-31 | [Research memorandum](Manuscripts/Early_006_witsenhausen_global_structure.pdf) | The manuscript studies global variational certificates, the exact affine phase and dual potentials. It leaves the canonical nonlinear optimizer open. |
| 2026-07-31 | [Finite programs and selection](Research-notes/Early_007_exact_policy_recovery_theorem.md), Theorems 2.1 and 3.1 | For all positive k and σ, finite searches with explicit error bounds enclose the optimal cost, and their near-minimizers converge to the set of all optimal signals. A fixed sequence of scalar minimizations singles out one optimal signal, and policies from the finite searches converge to it. |
| 2026-08-03 | [Finite-source bound](Manuscripts/Early_028_certified_integrated_m4_pair_lower_bound_witsenhausen.pdf) | The analysis develops an integrated pair bound for four source points. |
| 2026-08-07 | [Prefix selection](Manuscripts/Early_102_52_new_advances_of_witsenhausens_counterexample.pdf#page=42), pp. 42–43, Theorem 6.5 | At the classical parameters, an algorithm outputs a sequence of staircase signals with rational values. Stage s returns the endpoint of the lexicographically first path of length s through finite covers in which no prefix has been excluded. The whole sequence converges in mean square to one optimal signal, without assuming uniqueness. The conditional mean for this signal completes an optimal pair. |
| 2026-08-10 | [Discontinuity](Research-notes/Early_109_canonical_continuity_no_go_proof.md) | At the classical parameters, no optimal signal agrees almost everywhere with a continuous function. |
| 2026-08-11 | [Parameter region](Research-notes/Early_112_general_parameter_continuity_region.md), Eq. (T) | For σ > 1/2 and 0 < k² < min{(2σ − 1)/(4σ), κ(σ)}, with an explicit function κ, no optimal signal agrees almost everywhere with a continuous function. The range is 0 < k < 0.5 at σ = 1 and contains 0 < k ≤ 0.393 at σ = 5. |
| 2026-09-05 | [Macroscopic jumps](Research-notes/Early_118_Witsenhausen_Macroscopic_Jumps_2026-09-05.md) | For σ > 1 and 0 < k ≤ 1 − 1/σ, the tail-jump theorem gives infinitely many jumps in each tail of every optimal signal. At every sufficiently large scale R, some jump at a state of order R has height at least a fixed fraction of R. |
| 2026-09-13 | [Reconstruction](Research-notes/Early_124_Witsenhausen_All_Band_Reconstruction_and_Global_Search_2026-09-14.md) | The note studies reconstruction across bands and the remaining global search. |
| 2026-09-15 | [Round 24](Continuations/Early_127_Witsenhausen_Round24_Report.md), §3 | At the classical parameters, an exhaustive search returns a pair of rational step functions whose cost is within ε of the optimum. It takes time exp(O(log²(1/ε))). The search runs over the coefficients of a polynomial that approximates Kv² + R(v), where K = k² and R(v) is the estimation cost of signal v for a fixed receiver. Minimizing the polynomial minus 2Kxv gives the signal at state x. |
| 2026-09-16 | [Round 28](Continuations/Early_128_Witsenhausen_Round28_Report.md), §3 | At the classical parameters, no optimal signal T satisfies a nonzero polynomial equation P(x, T(x)) = 0 on a set of states of positive probability. |
| 2026-09-17 | [Round 32](Continuations/Early_132_Witsenhausen_Round32_Report.md) | The report describes analytic inverse branches and common tangents at jumps. It records finiteness on bounded source intervals and a uniform bound on the number of pieces on bounded action intervals. |
| 2026-09-19 | [Round 38](Continuations/Early_135_Witsenhausen_Round38_Report.md), §8 | Jensen’s formula bounds the number of critical zeros. On the action interval [−36.1, 36.1], the report bounds the number of active analytic inverse branches by 2,952, up to boundary values. |
| 2026-09-20 | [Round 40](Continuations/Early_137_Witsenhausen_Round40_Report.md), §1 | At the classical parameters, every optimal signal skips a closed interval of length 1 inside [−12.75, 12.75]. Hence, it has a jump of height at least 1 across that interval. |
| 2026-09-20 | [Round 43](Continuations/Early_139_Witsenhausen_Round43_Report.md), §§1–2, with proofs for the [first](Research-notes/Early_282_No_Asymptotically_Linear_Optimal_Tails.md) and [second](Research-notes/Early_284_Nonconvergent_Posterior_and_Density_Tails.md) control laws, the [formulas](Research-notes/Early_283_No_Ominimal_Optimal_Tail_Formula.md) and the [parameter range](Research-notes/Early_286_General_Parameter_No_Slope_Regime.md) | At the classical parameters, the ratio of an optimal signal to the state oscillates without a limit in each tail. No optimal signal is therefore definable in an o-minimal structure, which rules out formulas built from finitely many field operations, exponentials, logarithms and real powers. The same holds for the optimal receiver on each tail. For σ > 1/2 and 0 < k ≤ √(4σ² − 1)/(1 + σ²), both conclusions about the signal remain true. |
| 2026-09-25 | [Round 48](Continuations/Early_143_Witsenhausen_Round48_Report.md) | For a fixed decoder, a curvature estimate and Jensen’s formula give a quadratic bound on the number of curvature zeros and contact components as the interval grows. |
| 2026-10-02 | [Round 74](Continuations/Early_187_Witsenhausen_Round74_Report.pdf) | The report studies contractive reconstruction and encoder rigidity under geometric conditions. |
| 2026-10-09 | [Round 101](Continuations/Early_227_Witsenhausen_Round101_Report.pdf#page=1), pp. 1–4 | For σ ≤ 1/2, the optimal pair is affine for every k > 0. For σ > 1/2, an affine pair is optimal exactly when k ≥ (2 − t)√(1 − t²), where t in (0, 1) solves σ²t(2 − t)(1 + t)² = 1. At σ = 5 the threshold is k ≈ 1.980192. The affine optimum is unique, including at the threshold. |
| 2026-10-13 | [Continuation, Round 20](Continuations/Early_243_README_Round20.md), §2 | At the classical parameters, finite rational comparisons at level n retain candidate signals whose cost is at most 20·2⁻ⁿ⁻⁴ above the optimum. Candidates at successive levels are linked when their distributions are close. Stage N returns the endpoint of the lexicographically first linked chain through N levels. The distributions of the selected signals converge along the whole sequence to that of one optimal signal. The pointwise lower limit of the signals and the limit of the receivers give an optimal pair. |
| 2026-11-02 | [November checkpoint](Continuations/Early_260_Witsenhausen_Round92_20261102_Technical_Checkpoint.txt) | At the classical parameters, consider changes to the distribution of an optimal signal inside a bounded interval, with both tails fixed. Refitting the receiver recovers at most a fraction 1 − δ of the second-order increase in the effort cost, for some δ > 0 that depends on the interval. Every sufficiently small change of this kind costs at least δ/4 times that increase more than the optimum, including changes that introduce new signal values. |
| 2026-11-14 | [Continuation 25](Continuations/Early_267_Witsenhausen_Continuation25_20261114_Technical_Checkpoint.md) | The reported interval for the optimum is approximately [0.163197, 0.166922]. |
| 2026-11-20 | [Lower-bound note](Research-notes/Early_269_LOWER_BOUND_CERTIFICATE_0_163200397.md) | This calculation gives 0.163200397… as the lower endpoint. The C27 series below starts from a different bound. |
| 2026-11-24 | [C028](Continuations/C028.pdf#page=2), pp. 2–3, Theorem 2 | At the classical parameters, for every sufficiently small ε > 0, an explicit finite list of signals contains one within root mean square distance ε of each optimal signal. Pointwise minimization recovers each listed signal from a polynomial with O(log(1/ε)) coefficients and O(log²(1/ε)) bits in total. The smallest cost in the list bounds the optimal cost from both sides with an explicit error. |
| 2026-11-24 | [C029](Continuations/C029.pdf#page=1), pp. 1–3, Theorem 1 | At the classical parameters, a finite rational search at stage j returns a staircase signal whose cost is less than 3·2⁻ᵇ above the optimum, with b = 2ʲ⁻¹. The whole sequence converges in mean square to one optimal signal, even if several pairs are optimal, and the receivers converge uniformly on bounded intervals. The finite lists produced by the search converge to the set of all optimal signals. |
| 2026-11-25 | [C031](Continuations/C031.pdf#page=1), pp. 1–2 and 4, Theorems 1 and 4 | At the classical parameters, every signal with at most n values costs at least 0.0123/n² more than the optimum, for every n ≥ 1. Theorem 4 identifies the limit of n² times the smallest extra cost. |
| 2026-11-25 | [C033](Continuations/C033.pdf#page=1), p. 1, Theorem 1 | At the classical parameters, every optimal signal has at least three jumps of height greater than 1 in (−18, 18). If the signal must be L-Lipschitz, the extra cost is at least 1/(20 max{4, L}) for every L > 0 and equals B/L + o(1/L), where the coefficient B is a minimum over the unrestricted optimal signals. |
| 2026-11-25 | [C034](Continuations/C034.pdf#page=1), p. 1, Theorem 1 and [C035](Continuations/C035.pdf#page=3), pp. 3–4, Theorems 2–3 | At the classical parameters, the locations of successive jumps in each tail of an optimal signal grow by a factor that converges to ρ ≈ 1.07729338968. The signal just after a jump, divided by the location of the jump, converges to about 1.03683043853. The height of a jump, divided by its location, converges to about 0.0729456548. Two optimal signals that agree at infinitely many states in a bounded interval agree almost everywhere. |
| 2026-11-25 | [C036](Continuations/C036.pdf#page=1), p. 1, Theorem 1 | At the classical parameters, if the signal takes at most n values, the extra cost lies between 10⁻⁶/n² and 23/(n − 2)² for every n ≥ 3. The theorem also gives the sharp limit of n² times the extra cost and the limiting density of the optimal cells, which is proportional to the cube root of p(x)T′(x) for the state density p and an optimal signal T. |
| 2026-11-26 | [C047](Continuations/C047.pdf#page=4), pp. 4–5, Theorem 3 | At the classical parameters, a finite calculation at stage n returns a staircase signal whose cost is at most 22·2⁻ⁿ⁻⁴ above the optimum. The distribution of a signal is encoded by the binary digits of countably many expectations, arranged in one sequence. Stage n selects the lexicographically first string of n digits that matches a near-optimal candidate. The whole sequence converges in mean square to one optimal signal, and Eq. (6) writes both laws of the optimal pair as limits. |
| 2026-11-27 | [C050](Continuations/C050.pdf#page=6), p. 6, Eq. (8) | Each jump encloses a distinct zero of the derivative of the inverse map. Rolle’s theorem and Jensen’s formula give a bound on the number of jumps on [−R, R] that grows at most quadratically in R, uniformly over classical optimizers. |
| 2026-11-27 | [C050](Continuations/C050.pdf#page=11), pp. 11–12 | At the classical parameters, a finite search over receivers bounds the optimal cost from both sides to within any prescribed ε > 0. Each receiver is described by finitely many candidate zeros of the observation density and polynomial coefficients, with O(log²(1/ε)) bits in total. Its cost is computed by minimizing over the signal at each state. |
| 2026-11-27 | [C055](Continuations/C055.pdf#page=2), pp. 2–3, Theorem 1 | At the classical parameters, (p + 2)<sup>O(p + 1)</sup> bit operations give an interval of width at most 2⁻ᵖ for the optimal cost and a signal whose cost is within 2⁻ᵖ of it. |
| 2026-11-29 | [C067](Continuations/C067.pdf#page=3), p. 3 | The disjoint intervals skipped by the signal contain distinct zeros of the second derivative of the potential. Analyticity then gives finitely many jumps on each compact source interval. At the classical parameters, take signals at root mean square distance at least e from an optimal one and hold the receiver fixed. Their least extra cost is asymptotic to 0.02e⁴/Σ f(r)g(r)³ as e tends to zero. The sum runs over the jumps r of the optimal signal, g(r) is the height of the jump and f is the density of the state. The limit is the same among signals with the distribution of the optimal one (Theorem 2, p. 4). |
| 2026-12-03 | [C075](Continuations/C075.pdf#page=1), pp. 1–2, Theorem 1 and Eq. (2) | At the classical parameters, for every A > 0 there is a constant c > 0, common to all optimal signals. Suppose that a signal distribution F agrees with the distribution F₀ of an optimal signal outside [−A, A]. Then even the best pair of control laws for F costs at least c ∫ (F − F₀)²/λ more than the optimum. The integral runs over [−A, A], and λ(u) is the density of the state at the point where the optimal signal passes u. The change can be large and can introduce new signal values. Eq. (2) gives the exact change in cost as the increase with the receiver held fixed minus the saving from refitting it. |
| 2026-12-03 | [C078](Continuations/C078.pdf#page=1), pp. 1–2, Theorems 1–2 | As k tends to zero, the optimal cost is asymptotic to k² times the mean squared distance from the state to a lattice of spacing 4√log(1/k), uniformly over all σ > 0. When σ divided by the spacing tends to a positive finite limit, asymptotically optimal pairs converge after scaling to rounding to the nearest lattice point. For every fixed σ > (1 + √2)/2, as k tends to zero, signals larger than 1 in absolute value first appear near \|x\| = 2t√log(1/k) with t = 4σ²/(4σ² − 1), where the signal is about twice the state (Theorem 5, p. 6). |
| 2026-12-05 | [C086](Continuations/C086.pdf#page=58), §26, p. 58 | At each depth, the algorithm chooses the lexicographically first path through finite covers of candidate signals. Each fixed-length prefix is nondecreasing and eventually stabilizes. This selects one optimizing pair even when several pairs minimize the cost. |
| 2026-12-05 | [C087](Continuations/C087.pdf#page=28), p. 28, Theorem 1 | At the classical parameters, a finite search returns an interval for the optimal cost, a near-optimal pair and a finite list of pairs. For every optimal pair, the list contains a pair whose two actions are both close to it in root mean square, with explicit error bounds that tend to zero as the accuracy increases. |
| 2026-12-10 | [C089](Continuations/C089.pdf#page=8), p. 8 | At the classical parameters, the optimal receiver is the logarithmic derivative of F(y) = p(y)e<sup>y²/2</sup>/p(0), where p is the observation density. Section 2 describes F by its Taylor coefficients, scaled to lie in [−1, 1]. With a lower bound on the denominator and clipping, every choice of these coefficients gives an admissible pair. The minimum cost over all choices equals the optimal cost, and every minimum gives an optimal pair. |
| 2026-12-10 | [C089](Continuations/C089.pdf#page=20), pp. 20–21 | A single quadratic bound counts both jumps and continuous inverse singularities on a bounded source interval, uniformly over classical optimizers. |
| 2026-12-10 | [C089](Continuations/C089.pdf#page=44), pp. 44–45 | A separate construction selects the lexicographically first feasible tuple of observation cells. Stabilization of every finite prefix gives convergence of the whole sequence to one optimal pair in both actions. |

## Two-sided bounds, September to November

Each upper endpoint bounds the full Gaussian cost of an explicit pair.

| Saved in New York, 2026 | Source | Lower endpoint | Upper endpoint |
|---|---|---:|---:|
| Sep 16 | [E128, Round 28](Continuations/Early_128_Witsenhausen_Round28_Report.md) | 0.15339887587420 | 0.16692231011399 |
| Sep 17 | [E132, Round 32](Continuations/Early_132_Witsenhausen_Round32_Report.md) | 0.15948078207220 | 0.16692231009610 |
| Sep 20 | [E139, Round 43](Continuations/Early_139_Witsenhausen_Round43_Report.md) | 0.16180769296336 | 0.166922310095798897 |
| Sep 30 | [E163, Round 63](Continuations/Early_163_Witsenhausen_Round63_Report.md) | 0.16228687615541 | 0.166922310095630982 |
| Oct 10 | [E235, Round 109](Continuations/Early_235_Witsenhausen_Round109_Report.pdf) | 0.16289794950450 | 0.166922310095540647684 |
| Oct 18 | [E244, Round 41](Continuations/Early_244_Witsenhausen_Round41_Research_Summary.txt) | 0.16303307367063 | 0.166922310095540647682618268096606 |
| Oct 22 | [E246, Round 56](Continuations/Early_246_Witsenhausen_Round56_Research_Checkpoint.txt) | 0.16317461467041 | 0.166922310095540647682618268095973 |
| Oct 27 | [E256, Round 77](Continuations/Early_256_Witsenhausen_Round77_20261027_Technical_Checkpoint.txt) | 0.16319460579294 | 0.166922310095540647682618268095949386 |
| Nov 26 | [C46](Continuations/C046.pdf), pp. 1 and 16 | 0.16335801022722 | 0.16692231009554064768261826809594938525667359619611 |

## Global bounds from C27 onward

| Saved in New York, 2026 | Source | Reported global lower endpoint | Development |
|---|---|---:|---|
| Nov 24 | [C27](Continuations/C027.txt), notes and [C28](Continuations/C028.pdf), p. 1 | 0.163196167383… | C27 records the existing bounds and studies a path between two candidate designs. C28 improves the feasible upper bound. |
| Nov 25 | [C33](Continuations/C033.pdf), p. 1 | 0.163315036821818761 | Theorem 1 gives lower bounds on the heights of jumps of every optimal signal. |
| Dec 5 | [C86](Continuations/C086.pdf), p. 1 | 0.163411702766064613 | The calculation compares a finite source with the Gaussian source and distinguishes accuracy in cost from accuracy in the two actions. |
| Dec 10 | [C92](Continuations/C092.pdf), p. 1 | 0.163412426036923402 | A score identity sharpens the lower bound. |
| Dec 12 | [C94](Continuations/C094.pdf), p. 1 and [C95](Continuations/C095.pdf), p. 5 | 0.163412426036923402 | C94 establishes local optimality on the full line. C95 studies stability under finitely many measurements. The global lower bound is unchanged. |
| Dec 12, 2:59 p.m. | [C96](Continuations/C096.pdf), p. 1 | 0.16509266917 | Theorem 1 uses ordered minima of the estimation risk to locate central jumps of every optimal signal. Around the origin, neighboring minima are between 6.076 and 7.396 apart, with exactly one jump between them, of height greater than 5.38. |
| Dec 12–13 | [C98](Continuations/C098.pdf) and [C99](Continuations/C099.pdf), p. 1 | 0.16576594174 | C98 restricts the central branches. C99 gives a sequence converging to one global optimum in both actions. Whether it recovers the C94 pair remains open in C99. |
| Dec 13, 12:54 p.m. | [C100](Continuations/C100.pdf), p. 1 | 0.16692231009554064768250026 | Theorem 1 places every unrestricted optimum in the class studied in C94. This connects the local analysis to a global lower bound. Every optimal signal has exactly twelve jumps in [−48.5, 48.5], near ±3.294625, ±9.963610, ±16.872317, ±24.168841, ±31.972097 and ±40.3717. |
| Dec 13, 2:00 p.m. | [C101](Continuations/C101.pdf), p. 1 | 0.166922310095540647682618158 | Theorem 1 tightens the interval further and gives a selection rule and an implementation. The implemented pair costs less than 1.1 × 10⁻²⁵ above the optimum, and both of its actions are within 10⁻³ of those of every optimal pair in root mean square. |

Later on December 13, [Note 103](Research-notes/Universal103.pdf) extended the results on finite signal resolution in C036 and bounded gain in C033 from the classical parameters to all positive k and σ. The 123-page manuscript [Constructing Globally Optimal Control Laws for Witsenhausen’s Counterexample](Research-notes/Global_Control_Laws.pdf) states the construction in Theorem 3.1 (p. 8), the result on tail jumps in Theorem 4.4 (p. 17) and the leading cost under a gain constraint in Theorem 5.3 (p. 19).

## Manuscript revisions

The December drafts bring together two ideas that appear separately in C089. The receiver is encoded by a power series, and a selection rule makes the finite approximations converge to one optimal pair.

| Saved in New York, 2026 | Draft | Development |
|---|---|---|
| Dec 13, 4:49 p.m. | [Evaluation and Algorithms](Research-notes/Evaluation_and_Algorithms.pdf#page=6), p. 6, Theorem 5 | For fixed positive rational k and σ, the search runs over rounded values of two entire functions at finitely many points. These functions are the observation density and the numerator of the posterior mean. For each integer q ≥ 1, exp(O(q²)) bit operations give an interval of width at most 2<sup>−q</sup> for the optimal cost and a finite list of pairs that cost at most 2<sup>−q</sup> more than the optimum. For every optimal pair, the two actions of some listed pair each differ from the optimal ones by at most 2<sup>−q</sup> in root mean square. |
| Dec 13, 6:28 p.m. | [Global Control Laws](Research-notes/Global_Control_Laws.pdf#page=7), pp. 7–8 | The construction uses Taylor coefficients of the observation density normalized at zero. Among near-minimizers no smaller than the previous choice, Eq. (3.5) selects the smallest grid point. Theorem 3.1 gives convergence to one optimal pair for every positive choice of the two parameters. |
| Dec 14, 2:32 a.m. | [Structure and Construction v3](Manuscripts/Structure_and_Construction_v3.pdf#page=8), pp. 8–10 | Eq. (3.7) orders binary prefixes lexicographically after extending them by zeros. The proof shows that the selected streams converge monotonically to the least minimizing stream, with each finite prefix eventually constant. |
| Dec 15, 2:20 a.m. | [A Solution v10](Manuscripts/A_Solution_v10.pdf#page=154), p. 154 | The appendix paragraph “Counting the pieces on a bounded interval” gives the uniform quadratic jump bound. A second difference of the potential supplies the real point needed for Jensen’s formula. The earlier classical estimates appear in C050 and C089. |
| Dec 15, 10:11 p.m. | [A Solution v12](Manuscripts/A_Solution_v12.pdf#page=14), p. 14 | Theorem 3.11 covers all positive k and σ. Suppose that a pair costs at most 1 more than the optimum and that its ordered signal agrees with an optimal one outside a bounded interval. Then a fixed positive fraction of the extra cost with the original receiver remains after refitting. In root mean square, both actions differ from the optimal ones by at most a constant times the fourth root of the extra cost. The exponent is sharp when the optimal signal jumps. C075 gives the result at the classical parameters. |

The December drafts include [Structure and Construction v2](Manuscripts/Structure_and_Construction_v2.pdf), [A Solution v13](Manuscripts/A_Solution_v13.pdf) and the [December 18 full manuscript](Manuscripts/v14/2026-12-18-1851Z-full.pdf). The [version index](Index.md#manuscript-versions) lists the intermediate drafts.

## Lean verification

The theoretical results in Sections 2–6, including the high-precision result in Theorem 6.1, are [verified in Lean](../../Lean/README.md). At k = 0.2 and σ = 5, [Theorem 6.1](../../Lean/24-decimals/README.md) gives the optimal cost to 24 decimals, the twelve jumps of every optimal signal on [−49.4, 49.4] and the bounds on both control actions. It holds for every optimal pair and needs no additional hypotheses. The [third archive](../../Lean/appendix/README.md) adds Lean proofs of further numbers, tables and estimates, most of them in the appendices, and its table lists 402 claims of the paper.

All 30,600 project modules of the three archives passed [two rounds of Lean kernel replay](../../Lean/double-check/README.md). The [comparison tables](../../Lean/audit/README.md) relate the Lean statements to the corresponding passages in the paper.

## File dates and timestamp receipts

The dates above refer to the last modification recorded by ChatGPT Library, converted to America/New_York and displayed to the minute. The [file records](File-records.csv) preserve both creation and modification times in UTC. For example, the 123-page manuscript has a creation time of 22:30:56 UTC on December 13 and a last modification time of 23:28:58 UTC that day. The earlier time refers to the file entry, which may have changed since its creation. The PDF creation fields are embedded metadata.

The checksum list identifies the published files. The file records also give the original digests for C69 and C72, whose private project links have been removed.

The [signature records](Credentials.csv) for Round 101, C028, C029, C031, C033–C036, C046, C047, C050, C055, C067, C075, C078, C086, C087, C089, C096, C100 and C101 report valid OpenAI Media Service signatures and matching document hashes. The [verification notes](Verification.md) distinguish the signed creation times from Library dates. The earliest [OpenTimestamps receipts in this archive](../../timestamps/README.md) date from December 14.

Two archived PDFs match the SHA-256 digests in the following public OpenTimestamps receipts.

| Document | Original receipt | Git commit on Dec 14, 2026 (UTC) | Upgraded receipt |
|---|---|---|---|
| [v2](Manuscripts/Structure_and_Construction_v2.pdf) | [PDF receipt](../../timestamps/2026-12-14_manuscript.pdf.ots) | [07:21:26](https://github.com/kzhang66/kzhang66.github.io/commit/17f4d4a18da2026b10ada6cfd31c42e1c610619f) | [v2 receipt](../../timestamps/2026-12-14_manuscript_upgraded.pdf.ots) |
| [v3](Manuscripts/Structure_and_Construction_v3.pdf) | [PDF receipt](../../timestamps/2026-12-14_manuscript_v3.pdf.ots) | [15:45:10](https://github.com/kzhang66/kzhang66.github.io/commit/ae6d88f621ffeded9715b1b2a2183e7c77611942) | [v3 receipt](../../timestamps/2026-12-14_manuscript_v3_upgraded.pdf.ots) |

The times in this table are Git commit times. Checking the document digest and verifying the time attestation are separate operations. From this directory in a checkout of the repository, run the following commands to check the archive and verify the upgraded receipts with the OpenTimestamps client.

    sha256sum -c SHA256SUMS
    ots verify -f Manuscripts/Structure_and_Construction_v2.pdf ../../timestamps/2026-12-14_manuscript_upgraded.pdf.ots
    ots verify -f Manuscripts/Structure_and_Construction_v3.pdf ../../timestamps/2026-12-14_manuscript_v3_upgraded.pdf.ots

## All file timestamps

The two series are interleaved by last modification in UTC. Dates refer to the original Library records. For extracted items, both dates belong to the source archive. The [signed PDF table](Verification.md#signed-research-reports) also shows each signed action and timestamp token. The [CSV](File-records.csv) includes New York times, PDF metadata and hashes.

[April](#april-2026) · [July](#july-2026) · [August](#august-2026) · [September](#september-2026) · [October](#october-2026) · [November](#november-2026) · [December](#december-2026)

### April 2026

| File | Created (UTC) | Modified (UTC) | Record |
|---|---|---|---|
| [E001 · wits step3 inverse slope mode.py](Research-notes/Early_001_wits_step3_inverse_slope_mode.py) | 2026-04-11 20:09:09.214313 | 2026-04-11 20:09:09.214345 | Upload |
| [E002 · wits step3 driver.py](Research-notes/Early_002_wits_step3_driver.py) | 2026-04-11 20:09:11.128581 | 2026-04-11 20:09:11.128634 | Upload |
| [E003 · wits step3 results.json](Research-notes/Early_003_wits_step3_results.json) | 2026-04-11 20:09:12.565787 | 2026-04-11 20:09:12.565811 | Upload |
| [E004 · wits step3 notes.md](Research-notes/Early_004_wits_step3_notes.md) | 2026-04-11 20:09:14.340731 | 2026-04-11 20:09:14.340747 | Upload |

### July 2026

| File | Created (UTC) | Modified (UTC) | Record |
|---|---|---|---|
| [E005 · witsenhausen global structure.tex](Manuscripts/Early_005_witsenhausen_global_structure.tex) | 2026-07-31 19:17:24.383619 | 2026-07-31 19:17:24.383619 | Library |
| [E006 · witsenhausen global structure.pdf](Manuscripts/Early_006_witsenhausen_global_structure.pdf) | 2026-07-31 19:17:24.401346 | 2026-07-31 19:17:24.401346 | Library |
| [E007 · exact policy recovery theorem.md](Research-notes/Early_007_exact_policy_recovery_theorem.md) | 2026-07-31 21:50:15.598225 | 2026-07-31 21:50:15.598225 | Library |
| [E008 · symmetry uniqueness obstruction.md](Research-notes/Early_008_symmetry_uniqueness_obstruction.md) | 2026-07-31 21:50:16.869155 | 2026-07-31 21:50:16.869155 | Source file |

### August 2026

| File | Created (UTC) | Modified (UTC) | Record |
|---|---|---|---|
| [E009 · tseng tang 2017 reproduction audit.md](Research-notes/Early_009_tseng_tang_2017_reproduction_audit.md) | 2026-08-01 02:15:45.509810 | 2026-08-01 02:15:45.509810 | Library |
| [E010 · robust bridge parameter extension.tex](Manuscripts/Early_010_robust_bridge_parameter_extension.tex) | 2026-08-03 04:21:43.259675 | 2026-08-03 04:21:43.259675 | Library |
| [E013 · tail phase modes witsenhausen.tex](Manuscripts/Early_013_tail_phase_modes_witsenhausen.tex) | 2026-08-03 04:21:43.325539 | 2026-08-03 04:21:43.325539 | Library |
| [E014 · tail phase modes witsenhausen.pdf](Manuscripts/Early_014_tail_phase_modes_witsenhausen.pdf) | 2026-08-03 04:21:43.327993 | 2026-08-03 04:21:43.327993 | Library |
| [E015 · fisher bellman double valley witsenhausen.tex](Manuscripts/Early_015_fisher_bellman_double_valley_witsenhausen.tex) | 2026-08-03 04:21:43.343238 | 2026-08-03 04:21:43.343238 | Library |
| [E016 · 22 far tail rigidity witsenhausen.tex](Manuscripts/Early_016_22_far_tail_rigidity_witsenhausen.tex) | 2026-08-03 04:21:43.364486 | 2026-08-03 04:21:43.364486 | Parent archive |
| [E017 · 22 far tail rigidity witsenhausen.pdf](Manuscripts/Early_017_22_far_tail_rigidity_witsenhausen.pdf) | 2026-08-03 04:21:43.364486 | 2026-08-03 04:21:43.364486 | Parent archive |
| [E018 · fisher bellman double valley witsenhausen.pdf](Manuscripts/Early_018_fisher_bellman_double_valley_witsenhausen.pdf) | 2026-08-03 04:21:43.367752 | 2026-08-03 04:21:43.367752 | Library |
| [E020 · global uniqueness geometric rigidity.tex](Manuscripts/Early_020_global_uniqueness_geometric_rigidity.tex) | 2026-08-03 06:23:32.615814 | 2026-08-03 06:25:16.576496 | Library |
| [E019 · global uniqueness geometric rigidity.pdf](Manuscripts/Early_019_global_uniqueness_geometric_rigidity.pdf) | 2026-08-03 06:23:32.462794 | 2026-08-03 06:25:16.622996 | Library |
| [E022 · certified m4 pair lower bound witsenhausen.tex](Manuscripts/Early_022_certified_m4_pair_lower_bound_witsenhausen.tex) | 2026-08-03 07:28:23.126679 | 2026-08-03 07:28:23.126679 | Library |
| [E024 · certified m4 pair lower bound witsenhausen.pdf](Manuscripts/Early_024_certified_m4_pair_lower_bound_witsenhausen.pdf) | 2026-08-03 07:28:23.148921 | 2026-08-03 07:28:23.148921 | Library |
| [E027 · certified integrated m4 pair lower bound witsenhausen.tex](Manuscripts/Early_027_certified_integrated_m4_pair_lower_bound_witsenhausen.tex) | 2026-08-03 08:03:26.279678 | 2026-08-03 08:03:26.279678 | Library |
| [E028 · certified integrated m4 pair lower bound witsenhausen.pdf](Manuscripts/Early_028_certified_integrated_m4_pair_lower_bound_witsenhausen.pdf) | 2026-08-03 08:03:26.282290 | 2026-08-03 08:03:26.282290 | Library |
| [E023 · optimizer recovery from finite source hierarchy.pdf](Manuscripts/Early_023_optimizer_recovery_from_finite_source_hierarchy.pdf) | 2026-08-03 07:28:23.130353 | 2026-08-03 08:03:26.304924 | Library |
| [E021 · optimizer recovery from finite source hierarchy.tex](Manuscripts/Early_021_optimizer_recovery_from_finite_source_hierarchy.tex) | 2026-08-03 07:28:23.124624 | 2026-08-03 08:03:26.357223 | Library |
| [E026 · certified global law space hierarchy.pdf](Manuscripts/Early_026_certified_global_law_space_hierarchy.pdf) | 2026-08-03 07:28:23.965301 | 2026-08-03 08:03:26.375232 | Library |
| [E025 · certified global law space hierarchy.tex](Manuscripts/Early_025_certified_global_law_space_hierarchy.tex) | 2026-08-03 07:28:23.184934 | 2026-08-03 08:03:26.381574 | Library |
| [E029 · law space uniqueness obstructions witsenhausen.tex](Manuscripts/Early_029_law_space_uniqueness_obstructions_witsenhausen.tex) | 2026-08-03 14:36:39.002663 | 2026-08-03 14:36:39.002663 | Library |
| [E030 · law space uniqueness obstructions witsenhausen.pdf](Manuscripts/Early_030_law_space_uniqueness_obstructions_witsenhausen.pdf) | 2026-08-03 14:36:39.018451 | 2026-08-03 14:36:39.018451 | Library |
| [E031 · 37 central connector stokes obstruction witsenhausen.tex](Manuscripts/Early_031_37_central_connector_stokes_obstruction_witsenhausen.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E032 · 37 certified binary partition m4 lower bound witsenhausen.tex](Manuscripts/Early_032_37_certified_binary_partition_m4_lower_bound_witsenhausen.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E033 · 37 certified m128 exact binary matching checkpoint witsenhausen.tex](Manuscripts/Early_033_37_certified_m128_exact_binary_matching_checkpoint_witsenhausen.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E034 · 37 certified m128 exact binary matching lower bound witsenhausen.tex](Manuscripts/Early_034_37_certified_m128_exact_binary_matching_lower_bound_witsenhausen.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E035 · 37 certified m128 piecewise exact binary matching lower bound witsenhausen.tex](Manuscripts/Early_035_37_certified_m128_piecewise_exact_binary_matching_lower_bound_witsenhausen.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E036 · 37 certified m128 piecewise exact binary matching n128 checkpoint witsenhausen.tex](Manuscripts/Early_036_37_certified_m128_piecewise_exact_binary_matching_n128_checkpoint_witsenhausen.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E037 · 37 certified m128 piecewise exact binary matching n256 refined witsenhausen.tex](Manuscripts/Early_037_37_certified_m128_piecewise_exact_binary_matching_n256_refined_witsenhausen.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E038 · 37 certified m128 ternary pairhalf lower bound witsenhausen.tex](Manuscripts/Early_038_37_certified_m128_ternary_pairhalf_lower_bound_witsenhausen.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E039 · 37 certified m16 fixed matching lower bound witsenhausen.tex](Manuscripts/Early_039_37_certified_m16_fixed_matching_lower_bound_witsenhausen.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E040 · 37 certified m64 exact binary matching lower bound witsenhausen.tex](Manuscripts/Early_040_37_certified_m64_exact_binary_matching_lower_bound_witsenhausen.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E041 · 37 conditional fisher bellman ground state closure.tex](Continuations/Early_041_37_conditional_fisher_bellman_ground_state_closure.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E042 · 37 exact law curvature no go.tex](Manuscripts/Early_042_37_exact_law_curvature_no_go.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E043 · 37 exact value dual obstruction and split descent.tex](Manuscripts/Early_043_37_exact_value_dual_obstruction_and_split_descent.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E044 · 37 fisher wasserstein contraction no go.tex](Manuscripts/Early_044_37_fisher_wasserstein_contraction_no_go.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E045 · 37 hostile audit m128 piecewise matching certificates.tex](Manuscripts/Early_045_37_hostile_audit_m128_piecewise_matching_certificates.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E046 · 37 law space uniqueness obstructions witsenhausen.tex](Manuscripts/Early_046_37_law_space_uniqueness_obstructions_witsenhausen.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E047 · 37 low cost linear mixture symmetrization obstruction.tex](Manuscripts/Early_047_37_low_cost_linear_mixture_symmetrization_obstruction.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E048 · 37 low cost reflection stationarity obstruction.tex](Manuscripts/Early_048_37_low_cost_reflection_stationarity_obstruction.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E049 · 37 observation adaptive q4 matching genie.tex](Manuscripts/Early_049_37_observation_adaptive_q4_matching_genie.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E050 · 37 tail skeleton exact germ nonidentification.tex](Manuscripts/Early_050_37_tail_skeleton_exact_germ_nonidentification.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E051 · 37 ternary pairhalf mmse minorant witsenhausen.tex](Manuscripts/Early_051_37_ternary_pairhalf_mmse_minorant_witsenhausen.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E052 · 37 witsenhausen certified status and breakthrough ledger.tex](Manuscripts/Early_052_37_witsenhausen_certified_status_and_breakthrough_ledger.tex) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E053 · 37 central connector stokes obstruction witsenhausen.pdf](Manuscripts/Early_053_37_central_connector_stokes_obstruction_witsenhausen.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E054 · 37 certified m128 exact binary matching checkpoint witsenhausen.pdf](Manuscripts/Early_054_37_certified_m128_exact_binary_matching_checkpoint_witsenhausen.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E055 · 37 certified m128 exact binary matching lower bound witsenhausen.pdf](Manuscripts/Early_055_37_certified_m128_exact_binary_matching_lower_bound_witsenhausen.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E056 · 37 certified m128 piecewise exact binary matching lower bound witsenhausen.pdf](Manuscripts/Early_056_37_certified_m128_piecewise_exact_binary_matching_lower_bound_witsenhausen.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E057 · 37 certified m128 piecewise exact binary matching n128 checkpoint witsenhausen.pdf](Manuscripts/Early_057_37_certified_m128_piecewise_exact_binary_matching_n128_checkpoint_witsenhausen.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E058 · 37 certified m128 piecewise exact binary matching n256 refined witsenhausen.pdf](Manuscripts/Early_058_37_certified_m128_piecewise_exact_binary_matching_n256_refined_witsenhausen.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E059 · 37 certified m128 ternary pairhalf lower bound witsenhausen.pdf](Manuscripts/Early_059_37_certified_m128_ternary_pairhalf_lower_bound_witsenhausen.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E060 · 37 certified m16 fixed matching lower bound witsenhausen.pdf](Manuscripts/Early_060_37_certified_m16_fixed_matching_lower_bound_witsenhausen.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E061 · 37 certified m64 exact binary matching lower bound witsenhausen.pdf](Manuscripts/Early_061_37_certified_m64_exact_binary_matching_lower_bound_witsenhausen.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E062 · 37 conditional fisher bellman ground state closure.pdf](Continuations/Early_062_37_conditional_fisher_bellman_ground_state_closure.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E063 · 37 exact law curvature no go.pdf](Manuscripts/Early_063_37_exact_law_curvature_no_go.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E064 · 37 exact value dual obstruction and split descent.pdf](Manuscripts/Early_064_37_exact_value_dual_obstruction_and_split_descent.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E065 · 37 fisher wasserstein contraction no go.pdf](Manuscripts/Early_065_37_fisher_wasserstein_contraction_no_go.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E066 · 37 hostile audit m128 piecewise matching certificates.pdf](Manuscripts/Early_066_37_hostile_audit_m128_piecewise_matching_certificates.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E067 · 37 law space uniqueness obstructions witsenhausen.pdf](Manuscripts/Early_067_37_law_space_uniqueness_obstructions_witsenhausen.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E068 · 37 low cost linear mixture symmetrization obstruction.pdf](Manuscripts/Early_068_37_low_cost_linear_mixture_symmetrization_obstruction.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E069 · 37 low cost reflection stationarity obstruction.pdf](Manuscripts/Early_069_37_low_cost_reflection_stationarity_obstruction.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E070 · 37 observation adaptive q4 matching genie.pdf](Manuscripts/Early_070_37_observation_adaptive_q4_matching_genie.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E071 · 37 tail skeleton exact germ nonidentification.pdf](Manuscripts/Early_071_37_tail_skeleton_exact_germ_nonidentification.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E072 · 37 ternary pairhalf mmse minorant witsenhausen.pdf](Manuscripts/Early_072_37_ternary_pairhalf_mmse_minorant_witsenhausen.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E073 · 37 witsenhausen certified status and breakthrough ledger.pdf](Manuscripts/Early_073_37_witsenhausen_certified_status_and_breakthrough_ledger.pdf) | 2026-08-03 17:34:22.822618 | 2026-08-03 17:34:22.822618 | Parent archive |
| [E074 · phase synchronization obstruction.tex](Manuscripts/Early_074_phase_synchronization_obstruction.tex) | 2026-08-03 19:02:30.259284 | 2026-08-03 19:02:30.259284 | Library |
| [E012 · far tail rigidity witsenhausen.tex](Manuscripts/Early_012_far_tail_rigidity_witsenhausen.tex) | 2026-08-03 04:21:43.323222 | 2026-08-03 19:02:30.313446 | Library |
| [E011 · far tail rigidity witsenhausen.pdf](Manuscripts/Early_011_far_tail_rigidity_witsenhausen.pdf) | 2026-08-03 04:21:43.320973 | 2026-08-03 19:02:30.321183 | Library |
| [E075 · phase synchronization obstruction.pdf](Manuscripts/Early_075_phase_synchronization_obstruction.pdf) | 2026-08-03 19:02:30.355675 | 2026-08-03 19:02:30.355675 | Library |
| [E076 · 40 witsenhausen exact optimizer class and isolation.tex](Manuscripts/Early_076_40_witsenhausen_exact_optimizer_class_and_isolation.tex) | 2026-08-04 03:17:36.901529 | 2026-08-04 03:17:36.901529 | Parent archive |
| [E077 · 40 witsenhausen exact optimizer class and isolation.pdf](Manuscripts/Early_077_40_witsenhausen_exact_optimizer_class_and_isolation.pdf) | 2026-08-04 03:17:36.901529 | 2026-08-04 03:17:36.901529 | Parent archive |
| [E078 · 40 corrected optimizer set hierarchy witsenhausen.tex](Manuscripts/Early_078_40_corrected_optimizer_set_hierarchy_witsenhausen.tex) | 2026-08-04 03:17:36.901529 | 2026-08-04 03:17:36.901529 | Parent archive |
| [E079 · 40 corrected optimizer set hierarchy witsenhausen.pdf](Manuscripts/Early_079_40_corrected_optimizer_set_hierarchy_witsenhausen.pdf) | 2026-08-04 03:17:36.901529 | 2026-08-04 03:17:36.901529 | Parent archive |
| [E080 · 40 intrinsic diameter compact core isolation.tex](Manuscripts/Early_080_40_intrinsic_diameter_compact_core_isolation.tex) | 2026-08-04 03:17:36.901529 | 2026-08-04 03:17:36.901529 | Parent archive |
| [E081 · 40 intrinsic diameter compact core isolation.pdf](Manuscripts/Early_081_40_intrinsic_diameter_compact_core_isolation.pdf) | 2026-08-04 03:17:36.901529 | 2026-08-04 03:17:36.901529 | Parent archive |
| [E082 · 40 far tail rigidity witsenhausen.tex](Manuscripts/Early_082_40_far_tail_rigidity_witsenhausen.tex) | 2026-08-04 03:17:36.901529 | 2026-08-04 03:17:36.901529 | Parent archive |
| [E083 · 40 far tail rigidity witsenhausen.pdf](Manuscripts/Early_083_40_far_tail_rigidity_witsenhausen.pdf) | 2026-08-04 03:17:36.901529 | 2026-08-04 03:17:36.901529 | Parent archive |
| [E084 · 40 phase synchronization obstruction.tex](Manuscripts/Early_084_40_phase_synchronization_obstruction.tex) | 2026-08-04 03:17:36.901529 | 2026-08-04 03:17:36.901529 | Parent archive |
| [E085 · 40 phase synchronization obstruction.pdf](Manuscripts/Early_085_40_phase_synchronization_obstruction.pdf) | 2026-08-04 03:17:36.901529 | 2026-08-04 03:17:36.901529 | Parent archive |
| [E088 · witsenhausen analytical frontier 2026-08-04.tex](Manuscripts/Early_088_witsenhausen_analytical_frontier_2026-08-04.tex) | 2026-08-04 03:17:36.989106 | 2026-08-04 03:17:36.989106 | Library |
| [E089 · witsenhausen analytical frontier 2026-08-04.pdf](Manuscripts/Early_089_witsenhausen_analytical_frontier_2026-08-04.pdf) | 2026-08-04 03:17:37.021657 | 2026-08-04 03:17:37.021657 | Library |
| [E092 · reflection symmetry breaking nonuniqueness certificate.tex](Manuscripts/Early_092_reflection_symmetry_breaking_nonuniqueness_certificate.tex) | 2026-08-04 23:46:09.080260 | 2026-08-04 23:46:09.080260 | Library |
| [E093 · exact nonuniqueness mechanisms witsenhausen.pdf](Manuscripts/Early_093_exact_nonuniqueness_mechanisms_witsenhausen.pdf) | 2026-08-04 23:46:09.109423 | 2026-08-04 23:46:09.109423 | Library |
| [E094 · exact nonuniqueness mechanisms witsenhausen.tex](Manuscripts/Early_094_exact_nonuniqueness_mechanisms_witsenhausen.tex) | 2026-08-04 23:46:09.111390 | 2026-08-04 23:46:09.111390 | Library |
| [E095 · reflection symmetry breaking nonuniqueness certificate.pdf](Manuscripts/Early_095_reflection_symmetry_breaking_nonuniqueness_certificate.pdf) | 2026-08-04 23:46:09.113017 | 2026-08-04 23:46:09.113017 | Library |
| [E096 · witsenhausen continuation audit 2026-08-07.pdf](Continuations/Early_096_witsenhausen_continuation_audit_2026-08-07.pdf) | 2026-08-07 02:44:50.359244 | 2026-08-07 02:44:50.359244 | Library |
| [E097 · witsenhausen continuation audit 2026-08-07.tex](Continuations/Early_097_witsenhausen_continuation_audit_2026-08-07.tex) | 2026-08-07 02:44:50.362681 | 2026-08-07 02:44:50.362681 | Library |
| [E098 · 52 new advances of witsenhausens counterexample.tex](Manuscripts/Early_098_52_new_advances_of_witsenhausens_counterexample.tex) | 2026-08-07 03:31:45.731864 | 2026-08-07 16:21:15.471828 | Parent archive |
| [E099 · 52 effective selector attack memo.tex](Manuscripts/Early_099_52_effective_selector_attack_memo.tex) | 2026-08-07 03:31:45.731864 | 2026-08-07 16:21:15.471828 | Parent archive |
| [E100 · 52 finite source completion packet.tex](Manuscripts/Early_100_52_finite_source_completion_packet.tex) | 2026-08-07 03:31:45.731864 | 2026-08-07 16:21:15.471828 | Parent archive |
| [E101 · 52 slab completion theorem.tex](Manuscripts/Early_101_52_slab_completion_theorem.tex) | 2026-08-07 03:31:45.731864 | 2026-08-07 16:21:15.471828 | Parent archive |
| [E102 · 52 new advances of witsenhausens counterexample.pdf](Manuscripts/Early_102_52_new_advances_of_witsenhausens_counterexample.pdf) | 2026-08-07 03:31:45.731864 | 2026-08-07 16:21:15.471828 | Parent archive |
| [E090 · new advances of witsenhausens counterexample.tex](Manuscripts/Early_090_new_advances_of_witsenhausens_counterexample.tex) | 2026-08-04 15:15:22.807411 | 2026-08-08 21:05:25.623063 | Library |
| [E103 · new advances of witsenhausens counterexample technical supplement.tex](Manuscripts/Early_103_new_advances_of_witsenhausens_counterexample_technical_supplement.tex) | 2026-08-08 17:58:57.421875 | 2026-08-08 21:05:25.641367 | Library |
| [E104 · new advances of witsenhausens counterexample technical supplement.pdf](Manuscripts/Early_104_new_advances_of_witsenhausens_counterexample_technical_supplement.pdf) | 2026-08-08 17:58:57.511039 | 2026-08-08 21:05:25.645108 | Library |
| [E091 · new advances of witsenhausens counterexample.pdf](Manuscripts/Early_091_new_advances_of_witsenhausens_counterexample.pdf) | 2026-08-04 15:15:23.402289 | 2026-08-08 21:05:25.648093 | Library |
| [E105 · 55 new advances of witsenhausens counterexample technical supplement.pdf](Manuscripts/Early_105_55_new_advances_of_witsenhausens_counterexample_technical_supplement.pdf) | 2026-08-09 21:54:42.023194 | 2026-08-09 21:54:42.023194 | Parent archive |
| [E106 · 55 output inverse fixed point hostile closure.pdf](Manuscripts/Early_106_55_output_inverse_fixed_point_hostile_closure.pdf) | 2026-08-09 21:54:42.023194 | 2026-08-09 21:54:42.023194 | Parent archive |
| [E107 · wits tail continuation selfcontained.py](Continuations/Early_107_wits_tail_continuation_selfcontained.py) | 2026-08-11 03:04:48.505525 | 2026-08-11 03:04:48.505525 | Library |
| [E108 · wits tail continuation results 2026-08-11.json](Continuations/Early_108_wits_tail_continuation_results_2026-08-11.json) | 2026-08-11 03:04:49.277641 | 2026-08-11 03:04:49.277641 | Library |
| [E109 · canonical continuity no go proof.md](Research-notes/Early_109_canonical_continuity_no_go_proof.md) | 2026-08-11 03:09:47.246016 | 2026-08-11 03:09:47.246016 | Library |
| [E110 · witsenhausen symmetry frontier 2026-08-11.pdf](Manuscripts/Early_110_witsenhausen_symmetry_frontier_2026-08-11.pdf) | 2026-08-11 03:31:37.793227 | 2026-08-11 03:31:37.793227 | Library |
| [E111 · witsenhausen symmetry frontier 2026-08-11.tex](Manuscripts/Early_111_witsenhausen_symmetry_frontier_2026-08-11.tex) | 2026-08-11 03:31:38.497865 | 2026-08-11 03:31:38.497865 | Library |
| [E112 · general parameter continuity region.md](Research-notes/Early_112_general_parameter_continuity_region.md) | 2026-08-11 04:52:14.678033 | 2026-08-11 04:52:14.678033 | Library |
| [E113 · LOWER BOUND PROMOTION 2026-08-21.md](Research-notes/Early_113_WITSENHAUSEN_LOWER_BOUND_PROMOTION_2026-08-21.md) | 2026-08-21 16:28:57.200598 | 2026-08-21 16:28:57.200598 | Library |

### September 2026

| File | Created (UTC) | Modified (UTC) | Record |
|---|---|---|---|
| [E114 · A4 INEQUALITY AUDIT.md](Research-notes/Early_114_A4_INEQUALITY_AUDIT.md) | 2026-09-01 22:01:46.874823 | 2026-09-01 22:01:46.874823 | Library |
| [E115 · A4 CERTIFICATE ARCHITECTURE.md](Research-notes/Early_115_A4_CERTIFICATE_ARCHITECTURE.md) | 2026-09-01 22:01:47.383720 | 2026-09-01 22:01:47.383720 | Source file |
| [E116 · a4 pair peeling replay.txt](Research-notes/Early_116_a4_pair_peeling_replay.txt) | 2026-09-01 22:01:51.644729 | 2026-09-01 22:01:51.644729 | Library |
| [E117 · Policy Class Rigidity 2026-09-05.md](Research-notes/Early_117_Witsenhausen_Policy_Class_Rigidity_2026-09-05.md) | 2026-09-05 04:12:37.283006 | 2026-09-05 04:12:37.283006 | Library |
| [E118 · Macroscopic Jumps 2026-09-05.md](Research-notes/Early_118_Witsenhausen_Macroscopic_Jumps_2026-09-05.md) | 2026-09-05 17:36:24.070363 | 2026-09-05 18:44:57.182459 | Library |
| [E119 · Global Selection Certificates Conditional 2026-09-05.md](Research-notes/Early_119_Witsenhausen_Global_Selection_Certificates_Conditional_2026-09-05.md) | 2026-09-05 18:45:05.219524 | 2026-09-05 18:45:05.219524 | Library |
| [E120 · Finite Mass Gap Insertion 2026-09-10.md](Research-notes/Early_120_Witsenhausen_Finite_Mass_Gap_Insertion_2026-09-10.md) | 2026-09-10 19:56:20.196871 | 2026-09-10 19:56:20.196871 | Library |
| [E121 · Analytical Policy Class Continuation 2026-09-10.md](Continuations/Early_121_Witsenhausen_Analytical_Policy_Class_Continuation_2026-09-10.md) | 2026-09-10 21:06:34.791894 | 2026-09-10 21:06:34.791894 | Library |
| [E123 · Uniform Coverage and Global Selection 2026-09-11.md](Research-notes/Early_123_Witsenhausen_Uniform_Coverage_and_Global_Selection_2026-09-11.md) | 2026-09-11 03:16:15.430782 | 2026-09-11 03:16:15.430782 | Library |
| [E124 · All Band Reconstruction and Global Search 2026-09-14.md](Research-notes/Early_124_Witsenhausen_All_Band_Reconstruction_and_Global_Search_2026-09-14.md) | 2026-09-14 01:56:01.137646 | 2026-09-14 01:56:01.137646 | Library |
| [E125 · Convex Reconstruction Outer Bounds and Tails 2026-09-14.md](Research-notes/Early_125_Witsenhausen_Convex_Reconstruction_Outer_Bounds_and_Tails_2026-09-14.md) | 2026-09-14 04:49:56.236356 | 2026-09-14 04:49:56.236356 | Library |
| [E126 · Finite Class and Continuum Certificates Round21 2026-09-14.md](Continuations/Early_126_Witsenhausen_Finite_Class_and_Continuum_Certificates_Round21_2026-09-14.md) | 2026-09-14 05:45:22.918724 | 2026-09-14 05:45:22.918724 | Library |
| [E127 · Round24 Report.md](Continuations/Early_127_Witsenhausen_Round24_Report.md) | 2026-09-15 04:36:16.813229 | 2026-09-15 04:36:16.813229 | Library |
| [E128 · Round28 Report.md](Continuations/Early_128_Witsenhausen_Round28_Report.md) | 2026-09-16 05:03:22.237975 | 2026-09-16 05:03:22.237975 | Library |
| [E129 · Round29 Report.md](Continuations/Early_129_Witsenhausen_Round29_Report.md) | 2026-09-16 23:19:01.337566 | 2026-09-16 23:19:01.337566 | Library |
| [E130 · Round30 Report.md](Continuations/Early_130_Witsenhausen_Round30_Report.md) | 2026-09-17 03:17:04.194272 | 2026-09-17 03:17:04.194272 | Library |
| [E131 · Round31 Report.md](Continuations/Early_131_Witsenhausen_Round31_Report.md) | 2026-09-17 04:59:53.417349 | 2026-09-17 04:59:53.417349 | Library |
| [E132 · Round32 Report.md](Continuations/Early_132_Witsenhausen_Round32_Report.md) | 2026-09-17 16:07:13.636728 | 2026-09-17 16:07:13.636728 | Library |
| [E133 · Round36 Report.md](Continuations/Early_133_Witsenhausen_Round36_Report.md) | 2026-09-19 23:11:00.451752 | 2026-09-19 23:11:00.451752 | Library |
| [E134 · Round37 Report.md](Continuations/Early_134_Witsenhausen_Round37_Report.md) | 2026-09-19 23:11:00.493975 | 2026-09-19 23:11:00.493975 | Library |
| [E135 · Round38 Report.md](Continuations/Early_135_Witsenhausen_Round38_Report.md) | 2026-09-20 03:12:09.550311 | 2026-09-20 03:12:09.550311 | Library |
| [E136 · Round39 Report.md](Continuations/Early_136_Witsenhausen_Round39_Report.md) | 2026-09-20 05:37:47.467550 | 2026-09-20 05:37:47.467550 | Library |
| [E137 · Round40 Report.md](Continuations/Early_137_Witsenhausen_Round40_Report.md) | 2026-09-20 16:27:36.555018 | 2026-09-20 16:27:36.555018 | Library |
| [E138 · Round42 Report.md](Continuations/Early_138_Witsenhausen_Round42_Report.md) | 2026-09-20 21:27:29.775316 | 2026-09-20 21:27:29.775316 | Library |
| [E139 · Round43 Report.md](Continuations/Early_139_Witsenhausen_Round43_Report.md) | 2026-09-20 22:32:02.562210 | 2026-09-20 22:32:02.562210 | Library |
| [E282 · No Asymptotically Linear Optimal Tails.md](Research-notes/Early_282_No_Asymptotically_Linear_Optimal_Tails.md) | N/A | 2026-09-20 22:32:02.566973 | Parent archive |
| [E283 · No Ominimal Optimal Tail Formula.md](Research-notes/Early_283_No_Ominimal_Optimal_Tail_Formula.md) | N/A | 2026-09-20 22:32:02.566973 | Parent archive |
| [E284 · Nonconvergent Posterior and Density Tails.md](Research-notes/Early_284_Nonconvergent_Posterior_and_Density_Tails.md) | N/A | 2026-09-20 22:32:02.566973 | Parent archive |
| [E285 · Unbounded Potential Inflections.md](Research-notes/Early_285_Unbounded_Potential_Inflections.md) | N/A | 2026-09-20 22:32:02.566973 | Parent archive |
| [E286 · General Parameter No Slope Regime.md](Research-notes/Early_286_General_Parameter_No_Slope_Regime.md) | N/A | 2026-09-20 22:32:02.566973 | Parent archive |
| [E140 · Round45 Report.md](Continuations/Early_140_Witsenhausen_Round45_Report.md) | 2026-09-24 21:36:03.378051 | 2026-09-24 21:36:03.378051 | Library |
| [E141 · Round46 Report.md](Continuations/Early_141_Witsenhausen_Round46_Report.md) | 2026-09-25 05:01:04.175065 | 2026-09-25 05:01:04.175065 | Library |
| [E142 · Round47 Report.md](Continuations/Early_142_Witsenhausen_Round47_Report.md) | 2026-09-25 16:11:02.107621 | 2026-09-25 16:11:02.107621 | Library |
| [E143 · Round48 Report.md](Continuations/Early_143_Witsenhausen_Round48_Report.md) | 2026-09-25 21:01:37.172750 | 2026-09-25 21:01:37.172750 | Library |
| [E144 · Round49 Report.md](Continuations/Early_144_Witsenhausen_Round49_Report.md) | 2026-09-26 04:25:42.091081 | 2026-09-26 04:25:42.091081 | Library |
| [E145 · Round50 Report.md](Continuations/Early_145_Witsenhausen_Round50_Report.md) | 2026-09-26 19:22:57.394713 | 2026-09-26 19:22:57.394713 | Library |
| [E146 · Round52 Report.md](Continuations/Early_146_Witsenhausen_Round52_Report.md) | 2026-09-26 22:26:50.150295 | 2026-09-26 22:26:50.150295 | Library |
| [E147 · Round53 Report.md](Continuations/Early_147_Witsenhausen_Round53_Report.md) | 2026-09-27 02:50:45.260559 | 2026-09-27 02:50:45.260559 | Library |
| [E148 · Round54 Explicit Encoder.json](Continuations/Early_148_Witsenhausen_Round54_Explicit_Encoder.json) | 2026-09-27 03:49:27.291564 | 2026-09-27 03:49:27.291564 | Library |
| [E149 · Round54 Report.md](Continuations/Early_149_Witsenhausen_Round54_Report.md) | 2026-09-27 03:49:27.299566 | 2026-09-27 03:49:27.299566 | Library |
| [E150 · Round56 Validation.json](Continuations/Early_150_Witsenhausen_Round56_Validation.json) | 2026-09-28 00:18:03.846724 | 2026-09-28 00:18:03.846724 | Library |
| [E151 · Round56 Report.md](Continuations/Early_151_Witsenhausen_Round56_Report.md) | 2026-09-28 00:18:03.858495 | 2026-09-28 00:18:03.858495 | Library |
| [E152 · Round57 Validation.json](Continuations/Early_152_Witsenhausen_Round57_Validation.json) | 2026-09-28 01:07:04.741948 | 2026-09-28 01:07:04.741948 | Library |
| [E153 · Round58 Validation.json](Continuations/Early_153_Witsenhausen_Round58_Validation.json) | 2026-09-28 05:21:44.397297 | 2026-09-28 05:21:44.397297 | Library |
| [E154 · Round58 Report.md](Continuations/Early_154_Witsenhausen_Round58_Report.md) | 2026-09-28 05:21:44.397847 | 2026-09-28 05:21:44.397847 | Library |
| [E155 · Round59 Validation.json](Continuations/Early_155_Witsenhausen_Round59_Validation.json) | 2026-09-28 22:56:37.833783 | 2026-09-28 22:56:37.833783 | Library |
| [E156 · Round59 Report.md](Continuations/Early_156_Witsenhausen_Round59_Report.md) | 2026-09-28 22:56:37.911719 | 2026-09-28 22:56:37.911719 | Library |
| [E157 · Round60 Report.md](Continuations/Early_157_Witsenhausen_Round60_Report.md) | 2026-09-29 00:32:40.635056 | 2026-09-29 00:32:40.635056 | Library |
| [E158 · Round60 State.json](Continuations/Early_158_Witsenhausen_Round60_State.json) | 2026-09-29 00:32:40.656499 | 2026-09-29 00:32:40.656499 | Library |
| [E159 · Round61 State.json](Continuations/Early_159_Witsenhausen_Round61_State.json) | 2026-09-29 05:20:19.957307 | 2026-09-29 05:20:19.957307 | Library |
| [E160 · Round62 Validation.json](Continuations/Early_160_Witsenhausen_Round62_Validation.json) | 2026-09-29 06:23:54.664988 | 2026-09-29 06:23:54.664988 | Library |
| [E161 · Round62 Report.md](Continuations/Early_161_Witsenhausen_Round62_Report.md) | 2026-09-29 06:23:54.708858 | 2026-09-29 06:23:54.708858 | Library |
| [E162 · Round62 State.json](Continuations/Early_162_Witsenhausen_Round62_State.json) | 2026-09-29 06:23:54.731671 | 2026-09-29 06:23:54.731671 | Library |
| [E163 · Round63 Report.md](Continuations/Early_163_Witsenhausen_Round63_Report.md) | 2026-09-30 14:36:18.292736 | 2026-09-30 14:36:18.292736 | Library |
| [E164 · Round63 State.json](Continuations/Early_164_Witsenhausen_Round63_State.json) | 2026-09-30 14:36:18.298148 | 2026-09-30 14:36:18.298148 | Library |
| [E165 · Round64 Report.md](Continuations/Early_165_Witsenhausen_Round64_Report.md) | 2026-09-30 16:51:49.127849 | 2026-09-30 16:51:49.127849 | Library |
| [E166 · Round64 State.json](Continuations/Early_166_Witsenhausen_Round64_State.json) | 2026-09-30 16:51:49.132733 | 2026-09-30 16:51:49.132733 | Library |
| [E167 · Round65 Report.md](Continuations/Early_167_Witsenhausen_Round65_Report.md) | 2026-09-30 17:41:49.257943 | 2026-09-30 17:41:49.257943 | Library |
| [E168 · Round65 State.json](Continuations/Early_168_Witsenhausen_Round65_State.json) | 2026-09-30 17:41:49.311231 | 2026-09-30 17:41:49.311231 | Library |
| [E169 · Round66 Report.md](Continuations/Early_169_Witsenhausen_Round66_Report.md) | 2026-09-30 19:25:38.360165 | 2026-09-30 19:25:38.360165 | Library |
| [E170 · Round66 Validation.json](Continuations/Early_170_Witsenhausen_Round66_Validation.json) | 2026-09-30 19:25:38.375513 | 2026-09-30 19:25:38.375513 | Library |
| [E171 · Round66 State.json](Continuations/Early_171_Witsenhausen_Round66_State.json) | 2026-09-30 19:25:38.455794 | 2026-09-30 19:25:38.455794 | Library |
| [E172 · Round67 Report.md](Continuations/Early_172_Witsenhausen_Round67_Report.md) | 2026-09-30 23:27:38.320456 | 2026-09-30 23:27:38.320456 | Library |
| [E173 · Round67 Validation.json](Continuations/Early_173_Witsenhausen_Round67_Validation.json) | 2026-09-30 23:27:38.401358 | 2026-09-30 23:27:38.401358 | Library |

### October 2026

| File | Created (UTC) | Modified (UTC) | Record |
|---|---|---|---|
| [E174 · Round68 Validation.json](Continuations/Early_174_Witsenhausen_Round68_Validation.json) | 2026-10-01 05:08:28.688416 | 2026-10-01 05:08:28.688416 | Library |
| [E175 · Round68 Report.md](Continuations/Early_175_Witsenhausen_Round68_Report.md) | 2026-10-01 05:08:28.733866 | 2026-10-01 05:08:28.733866 | Library |
| [E176 · Round69 Report.md](Continuations/Early_176_Witsenhausen_Round69_Report.md) | 2026-10-01 07:49:09.170519 | 2026-10-01 07:49:09.170519 | Library |
| [E177 · Round69 Validation.json](Continuations/Early_177_Witsenhausen_Round69_Validation.json) | 2026-10-01 07:52:30.274019 | 2026-10-01 07:52:30.274019 | Library |
| [E178 · Round69 State.json](Continuations/Early_178_Witsenhausen_Round69_State.json) | 2026-10-01 07:52:30.276203 | 2026-10-01 07:52:30.276203 | Library |
| [E179 · Round70 Validation.json](Continuations/Early_179_Witsenhausen_Round70_Validation.json) | 2026-10-01 17:52:05.879102 | 2026-10-01 17:52:05.879102 | Library |
| [E180 · Round71 Validation.json](Continuations/Early_180_Witsenhausen_Round71_Validation.json) | 2026-10-01 20:00:26.042280 | 2026-10-01 20:00:26.042280 | Library |
| [E181 · Round72 Validation.json](Continuations/Early_181_Witsenhausen_Round72_Validation.json) | 2026-10-01 22:39:13.126335 | 2026-10-01 22:39:13.126335 | Library |
| [E182 · Round73 Validation.json](Continuations/Early_182_Witsenhausen_Round73_Validation.json) | 2026-10-02 03:49:51.668627 | 2026-10-02 03:49:51.668627 | Library |
| [E183 · Round73 Report.md](Continuations/Early_183_Witsenhausen_Round73_Report.md) | 2026-10-02 03:49:51.671337 | 2026-10-02 03:49:51.671337 | Library |
| [E184 · Round73 State.json](Continuations/Early_184_Witsenhausen_Round73_State.json) | 2026-10-02 03:49:51.674705 | 2026-10-02 03:49:51.674705 | Library |
| [E185 · 346 Round74 Report.pdf](Continuations/Early_185_346_Witsenhausen_Round74_Report.pdf) | 2026-10-02 23:25:16.841840 | 2026-10-02 23:25:16.841840 | Parent archive |
| [E186 · 346 Round74 Report.tex](Continuations/Early_186_346_Witsenhausen_Round74_Report.tex) | 2026-10-02 23:25:16.841840 | 2026-10-02 23:25:16.841840 | Parent archive |
| [E187 · Round74 Report.pdf](Continuations/Early_187_Witsenhausen_Round74_Report.pdf) | 2026-10-02 23:25:17.005476 | 2026-10-02 23:25:17.005476 | [Signed PDF](Verification.md#signed-research-reports) |
| [E188 · 348 Round75 Report.pdf](Continuations/Early_188_348_Witsenhausen_Round75_Report.pdf) | 2026-10-03 01:44:06.011250 | 2026-10-03 01:44:06.011250 | Parent archive |
| [E189 · 348 Round75 Report.tex](Continuations/Early_189_348_Witsenhausen_Round75_Report.tex) | 2026-10-03 01:44:06.011250 | 2026-10-03 01:44:06.011250 | Parent archive |
| [E190 · Round75 Report.pdf](Continuations/Early_190_Witsenhausen_Round75_Report.pdf) | 2026-10-03 01:44:06.122671 | 2026-10-03 01:44:06.122671 | [Signed PDF](Verification.md#signed-research-reports) |
| [E191 · Round76 Report.pdf](Continuations/Early_191_Witsenhausen_Round76_Report.pdf) | 2026-10-03 18:43:38.978738 | 2026-10-03 18:43:38.978738 | [Signed PDF](Verification.md#signed-research-reports) |
| [E194 · Round78 Report.pdf](Continuations/Early_194_Witsenhausen_Round78_Report.pdf) | 2026-10-04 02:48:34.504395 | 2026-10-04 02:48:34.504395 | [Signed PDF](Verification.md#signed-research-reports) |
| [E192 · 352 Round78 Report.pdf](Continuations/Early_192_352_Witsenhausen_Round78_Report.pdf) | 2026-10-04 02:27:33.038587 | 2026-10-04 02:48:34.691729 | Parent archive |
| [E193 · 352 Round78 Report.tex](Continuations/Early_193_352_Witsenhausen_Round78_Report.tex) | 2026-10-04 02:27:33.038587 | 2026-10-04 02:48:34.691729 | Parent archive |
| [E197 · Round79 Report.pdf](Continuations/Early_197_Witsenhausen_Round79_Report.pdf) | 2026-10-04 21:26:49.364561 | 2026-10-04 21:26:49.364561 | [Signed PDF](Verification.md#signed-research-reports) |
| [E195 · 354 Round79 Report.pdf](Continuations/Early_195_354_Witsenhausen_Round79_Report.pdf) | 2026-10-04 20:56:00.349997 | 2026-10-04 21:26:49.510231 | Parent archive |
| [E196 · 354 Round79 Report.tex](Continuations/Early_196_354_Witsenhausen_Round79_Report.tex) | 2026-10-04 20:56:00.349997 | 2026-10-04 21:26:49.510231 | Parent archive |
| [E199 · 358 Round81 Report.tex](Continuations/Early_199_358_Witsenhausen_Round81_Report.tex) | 2026-10-05 04:24:45.945583 | 2026-10-05 04:24:45.945583 | Parent archive |
| [E200 · 358 late results.tex](Manuscripts/Early_200_358_late_results.tex) | 2026-10-05 04:24:45.945583 | 2026-10-05 04:24:45.945583 | Parent archive |
| [E201 · 358 upper result.tex](Manuscripts/Early_201_358_upper_result.tex) | 2026-10-05 04:24:45.945583 | 2026-10-05 04:24:45.945583 | Parent archive |
| [E202 · 358 Round81 Report.pdf](Continuations/Early_202_358_Witsenhausen_Round81_Report.pdf) | 2026-10-05 04:24:45.945583 | 2026-10-05 04:24:45.945583 | Parent archive |
| [E203 · Round81 Report.pdf](Continuations/Early_203_Witsenhausen_Round81_Report.pdf) | 2026-10-05 04:24:46.008506 | 2026-10-05 04:24:46.008506 | [Signed PDF](Verification.md#signed-research-reports) |
| [E204 · 360 Round82 Report.pdf](Continuations/Early_204_360_Witsenhausen_Round82_Report.pdf) | 2026-10-05 05:54:45.428368 | 2026-10-05 05:54:45.428368 | Parent archive |
| [E205 · 360 Round82 Report.tex](Continuations/Early_205_360_Witsenhausen_Round82_Report.tex) | 2026-10-05 05:54:45.428368 | 2026-10-05 05:54:45.428368 | Parent archive |
| [E206 · 360 capture result.tex](Manuscripts/Early_206_360_capture_result.tex) | 2026-10-05 05:54:45.428368 | 2026-10-05 05:54:45.428368 | Parent archive |
| [E207 · Round82 Report.pdf](Continuations/Early_207_Witsenhausen_Round82_Report.pdf) | 2026-10-05 05:54:45.473556 | 2026-10-05 05:54:45.473556 | [Signed PDF](Verification.md#signed-research-reports) |
| [E208 · Round83 Report.pdf](Continuations/Early_208_Witsenhausen_Round83_Report.pdf) | 2026-10-05 15:04:36.672498 | 2026-10-05 15:04:36.672498 | [Signed PDF](Verification.md#signed-research-reports) |
| [E209 · 363 Round83 Report.pdf](Continuations/Early_209_363_Witsenhausen_Round83_Report.pdf) | 2026-10-05 15:04:36.932945 | 2026-10-05 15:04:36.932945 | Parent archive |
| [E210 · Round84 Report.pdf](Continuations/Early_210_Witsenhausen_Round84_Report.pdf) | 2026-10-05 21:35:46.205410 | 2026-10-05 21:35:46.205410 | [Signed PDF](Verification.md#signed-research-reports) |
| [E211 · Round85 Report.pdf](Continuations/Early_211_Witsenhausen_Round85_Report.pdf) | 2026-10-06 02:56:11.366022 | 2026-10-06 02:56:11.366022 | [Signed PDF](Verification.md#signed-research-reports) |
| [E212 · Round86 Report.pdf](Continuations/Early_212_Witsenhausen_Round86_Report.pdf) | 2026-10-06 04:28:07.278895 | 2026-10-06 04:28:07.278895 | [Signed PDF](Verification.md#signed-research-reports) |
| [E213 · Round87 Report.pdf](Continuations/Early_213_Witsenhausen_Round87_Report.pdf) | 2026-10-06 15:53:25.664021 | 2026-10-06 15:53:25.664021 | [Signed PDF](Verification.md#signed-research-reports) |
| [E214 · Round88 Report.pdf](Continuations/Early_214_Witsenhausen_Round88_Report.pdf) | 2026-10-06 20:29:22.269747 | 2026-10-06 20:29:22.269747 | [Signed PDF](Verification.md#signed-research-reports) |
| [E215 · Round89 Report.pdf](Continuations/Early_215_Witsenhausen_Round89_Report.pdf) | 2026-10-06 23:37:16.625179 | 2026-10-06 23:37:16.625179 | [Signed PDF](Verification.md#signed-research-reports) |
| [E216 · Round90 Report.pdf](Continuations/Early_216_Witsenhausen_Round90_Report.pdf) | 2026-10-07 04:52:19.145902 | 2026-10-07 04:52:19.145902 | [Signed PDF](Verification.md#signed-research-reports) |
| [E217 · Round91 Report.pdf](Continuations/Early_217_Witsenhausen_Round91_Report.pdf) | 2026-10-08 03:11:51.201759 | 2026-10-08 03:11:51.201759 | [Signed PDF](Verification.md#signed-research-reports) |
| [E218 · Round92 Report.pdf](Continuations/Early_218_Witsenhausen_Round92_Report.pdf) | 2026-10-08 05:55:19.404811 | 2026-10-08 05:55:19.404811 | [Signed PDF](Verification.md#signed-research-reports) |
| [E219 · Round93 Report.pdf](Continuations/Early_219_Witsenhausen_Round93_Report.pdf) | 2026-10-08 17:24:22.589551 | 2026-10-08 17:24:22.589551 | [Signed PDF](Verification.md#signed-research-reports) |
| [E220 · Round94 Report.pdf](Continuations/Early_220_Witsenhausen_Round94_Report.pdf) | 2026-10-08 19:23:23.744648 | 2026-10-08 19:23:23.744648 | [Signed PDF](Verification.md#signed-research-reports) |
| [E221 · Round95 Report.pdf](Continuations/Early_221_Witsenhausen_Round95_Report.pdf) | 2026-10-08 20:15:43.867145 | 2026-10-08 20:15:43.867145 | [Signed PDF](Verification.md#signed-research-reports) |
| [E222 · Round96 Report.pdf](Continuations/Early_222_Witsenhausen_Round96_Report.pdf) | 2026-10-08 21:29:33.992019 | 2026-10-08 21:29:33.992019 | [Signed PDF](Verification.md#signed-research-reports) |
| [E223 · Round97 Report.pdf](Continuations/Early_223_Witsenhausen_Round97_Report.pdf) | 2026-10-08 22:05:44.829247 | 2026-10-08 22:05:44.829247 | [Signed PDF](Verification.md#signed-research-reports) |
| [E224 · Round98 Report.pdf](Continuations/Early_224_Witsenhausen_Round98_Report.pdf) | 2026-10-09 01:09:48.597720 | 2026-10-09 01:09:48.597720 | [Signed PDF](Verification.md#signed-research-reports) |
| [E225 · Round99 Report.pdf](Continuations/Early_225_Witsenhausen_Round99_Report.pdf) | 2026-10-09 04:03:18.566823 | 2026-10-09 04:03:18.566823 | [Signed PDF](Verification.md#signed-research-reports) |
| [E226 · Round100 Report.pdf](Continuations/Early_226_Witsenhausen_Round100_Report.pdf) | 2026-10-09 05:29:54.586773 | 2026-10-09 05:29:54.586773 | [Signed PDF](Verification.md#signed-research-reports) |
| [E227 · Round101 Report.pdf](Continuations/Early_227_Witsenhausen_Round101_Report.pdf) | 2026-10-09 15:34:22.722305 | 2026-10-09 15:34:22.722305 | [Signed PDF](Verification.md#signed-research-reports) |
| [E228 · Round102 Report.pdf](Continuations/Early_228_Witsenhausen_Round102_Report.pdf) | 2026-10-09 16:13:25.696444 | 2026-10-09 16:13:25.696444 | [Signed PDF](Verification.md#signed-research-reports) |
| [E229 · Continuation Checked Report.pdf](Continuations/Early_229_Witsenhausen_Continuation_Checked_Report.pdf) | 2026-10-09 20:08:55.184051 | 2026-10-09 20:08:55.184051 | [Signed PDF](Verification.md#signed-research-reports) |
| [E230 · Round104 Report.pdf](Continuations/Early_230_Witsenhausen_Round104_Report.pdf) | 2026-10-09 20:42:00.559153 | 2026-10-09 20:42:00.559153 | [Signed PDF](Verification.md#signed-research-reports) |
| [E231 · Round105 Report.pdf](Continuations/Early_231_Witsenhausen_Round105_Report.pdf) | 2026-10-09 21:26:54.363985 | 2026-10-09 21:26:54.363985 | [Signed PDF](Verification.md#signed-research-reports) |
| [E232 · Round106 Report.pdf](Continuations/Early_232_Witsenhausen_Round106_Report.pdf) | 2026-10-09 22:16:51.034685 | 2026-10-09 22:16:51.034685 | [Signed PDF](Verification.md#signed-research-reports) |
| [E233 · Round107 Report.pdf](Continuations/Early_233_Witsenhausen_Round107_Report.pdf) | 2026-10-10 02:56:46.657793 | 2026-10-10 02:56:46.657793 | [Signed PDF](Verification.md#signed-research-reports) |
| [E234 · Round108 Report.pdf](Continuations/Early_234_Witsenhausen_Round108_Report.pdf) | 2026-10-10 03:45:14.971124 | 2026-10-10 03:45:14.971124 | [Signed PDF](Verification.md#signed-research-reports) |
| [E235 · Round109 Report.pdf](Continuations/Early_235_Witsenhausen_Round109_Report.pdf) | 2026-10-10 05:23:09.810813 | 2026-10-10 05:23:09.810813 | [Signed PDF](Verification.md#signed-research-reports) |
| [E236 · Checked Continuation 2026-10-10.pdf](Continuations/Early_236_Witsenhausen_Checked_Continuation_2026-10-10.pdf) | 2026-10-10 16:18:38.235774 | 2026-10-10 16:18:38.235774 | [Signed PDF](Verification.md#signed-research-reports) |
| [E237 · 391 continuation.tex](Continuations/Early_237_391_continuation.tex) | 2026-10-10 16:18:41.844953 | 2026-10-10 16:18:41.844953 | Parent archive |
| [E238 · Structural And Hessian Addendum 2026-10-10.pdf](Manuscripts/Early_238_Witsenhausen_Structural_And_Hessian_Addendum_2026-10-10.pdf) | 2026-10-10 17:29:42.961758 | 2026-10-10 17:29:42.961758 | [Signed PDF](Verification.md#signed-research-reports) |
| [E239 · Global Contact And Curvature 2026-10-10.pdf](Manuscripts/Early_239_Witsenhausen_Global_Contact_And_Curvature_2026-10-10.pdf) | 2026-10-10 18:25:44.104838 | 2026-10-10 18:25:44.104838 | [Signed PDF](Verification.md#signed-research-reports) |
| [E240 · Checked Continuation 2026-10-12.pdf](Continuations/Early_240_Witsenhausen_Checked_Continuation_2026-10-12.pdf) | 2026-10-12 03:42:38.374266 | 2026-10-12 03:42:38.374266 | [Signed PDF](Verification.md#signed-research-reports) |
| [E241 · README(2).md](Research-notes/Early_241_README%282%29.md) | 2026-10-13 20:07:30.522271 | 2026-10-13 20:07:30.522271 | Library |
| [E242 · README Round19.md](Continuations/Early_242_README_Round19.md) | 2026-10-13 20:58:32.308144 | 2026-10-13 20:58:32.308144 | Library |
| [E243 · README Round20.md](Continuations/Early_243_README_Round20.md) | 2026-10-13 22:26:42.929493 | 2026-10-13 22:26:42.929493 | Library |
| [E244 · Round41 Research Summary.txt](Continuations/Early_244_Witsenhausen_Round41_Research_Summary.txt) | 2026-10-18 19:07:07.758190 | 2026-10-18 19:07:07.758190 | Library |
| [E245 · Round46 Research Summary.txt](Continuations/Early_245_Witsenhausen_Round46_Research_Summary.txt) | 2026-10-19 23:15:18.475928 | 2026-10-19 23:15:18.475928 | Library |
| [E246 · Round56 Research Checkpoint.txt](Continuations/Early_246_Witsenhausen_Round56_Research_Checkpoint.txt) | 2026-10-22 21:48:36.448515 | 2026-10-22 21:48:36.448515 | Library |
| [E247 · Round57 Research Checkpoint.txt](Continuations/Early_247_Witsenhausen_Round57_Research_Checkpoint.txt) | 2026-10-22 22:39:32.392052 | 2026-10-22 22:39:32.392052 | Library |
| [E248 · Round59 Research Checkpoint.txt](Continuations/Early_248_Witsenhausen_Round59_Research_Checkpoint.txt) | 2026-10-23 18:38:57.140214 | 2026-10-23 18:38:57.140214 | Library |
| [E250 · Round63 Technical Checkpoint.txt](Continuations/Early_250_Witsenhausen_Round63_Technical_Checkpoint.txt) | 2026-10-23 23:32:34.066143 | 2026-10-23 23:32:34.066143 | Library |
| [E251 · Round64 Technical Checkpoint.txt](Continuations/Early_251_Witsenhausen_Round64_Technical_Checkpoint.txt) | 2026-10-24 02:29:53.772024 | 2026-10-24 02:29:53.772024 | Library |
| [E252 · Round65 Technical Checkpoint.txt](Continuations/Early_252_Witsenhausen_Round65_Technical_Checkpoint.txt) | 2026-10-24 04:05:52.275773 | 2026-10-24 04:05:52.275773 | Library |
| [E253 · Round67 Technical Checkpoint.txt](Continuations/Early_253_Witsenhausen_Round67_Technical_Checkpoint.txt) | 2026-10-24 16:47:30.316202 | 2026-10-24 16:47:30.316202 | Library |
| [E254 · Round68 Technical Checkpoint.txt](Continuations/Early_254_Witsenhausen_Round68_Technical_Checkpoint.txt) | 2026-10-24 18:39:17.514116 | 2026-10-24 18:39:17.514116 | Library |
| [E255 · Round69 Technical Checkpoint.txt](Continuations/Early_255_Witsenhausen_Round69_Technical_Checkpoint.txt) | 2026-10-24 23:01:53.348628 | 2026-10-24 23:01:53.348628 | Library |
| [E256 · Round77 20261027 Technical Checkpoint.txt](Continuations/Early_256_Witsenhausen_Round77_20261027_Technical_Checkpoint.txt) | 2026-10-27 19:32:35.289979 | 2026-10-27 19:33:53.559231 | Library |

### November 2026

| File | Created (UTC) | Modified (UTC) | Record |
|---|---|---|---|
| [E257 · Round86 20261101 Technical Checkpoint.txt](Continuations/Early_257_Witsenhausen_Round86_20261101_Technical_Checkpoint.txt) | 2026-11-01 22:40:21.255933 | 2026-11-01 22:40:21.255933 | Library |
| [E258 · Round87 20261101 Technical Checkpoint.txt](Continuations/Early_258_Witsenhausen_Round87_20261101_Technical_Checkpoint.txt) | 2026-11-01 23:02:02.694398 | 2026-11-01 23:02:02.694398 | Library |
| [E259 · Round91 20261102 Technical Checkpoint.txt](Continuations/Early_259_Witsenhausen_Round91_20261102_Technical_Checkpoint.txt) | 2026-11-02 07:41:49.335605 | 2026-11-02 07:41:49.335605 | Library |
| [E260 · Round92 20261102 Technical Checkpoint.txt](Continuations/Early_260_Witsenhausen_Round92_20261102_Technical_Checkpoint.txt) | 2026-11-02 15:59:41.097162 | 2026-11-02 15:59:41.097162 | Library |
| [E261 · LOWER BOUND CERTIFICATE.md](Research-notes/Early_261_LOWER_BOUND_CERTIFICATE.md) | 2026-11-12 06:50:26.764131 | 2026-11-12 06:50:26.764131 | Library |
| [E262 · Continuation21 20261113 Technical Checkpoint.md](Continuations/Early_262_Witsenhausen_Continuation21_20261113_Technical_Checkpoint.md) | 2026-11-13 19:37:00.746212 | 2026-11-13 19:37:00.746212 | Library |
| [E263 · Continuation22 20261113 Technical Checkpoint.md](Continuations/Early_263_Witsenhausen_Continuation22_20261113_Technical_Checkpoint.md) | 2026-11-13 21:01:44.667733 | 2026-11-13 21:01:44.667733 | Library |
| [E264 · Continuation23 20261113 Technical Checkpoint.md](Continuations/Early_264_Witsenhausen_Continuation23_20261113_Technical_Checkpoint.md) | 2026-11-14 00:12:42.581630 | 2026-11-14 00:12:42.581630 | Library |
| [E265 · LOWER BOUND CERTIFICATE C23.md](Research-notes/Early_265_LOWER_BOUND_CERTIFICATE_C23.md) | 2026-11-14 00:12:42.675419 | 2026-11-14 00:12:42.675419 | Library |
| [E266 · Continuation24 20261114 Technical Checkpoint.md](Continuations/Early_266_Witsenhausen_Continuation24_20261114_Technical_Checkpoint.md) | 2026-11-14 18:32:42.633998 | 2026-11-14 18:32:42.633998 | Library |
| [E267 · Continuation25 20261114 Technical Checkpoint.md](Continuations/Early_267_Witsenhausen_Continuation25_20261114_Technical_Checkpoint.md) | 2026-11-14 19:17:53.104523 | 2026-11-14 19:17:53.104523 | Library |
| [E268 · LOWER BOUND CERTIFICATE 20261120.md](Research-notes/Early_268_LOWER_BOUND_CERTIFICATE_20261120.md) | 2026-11-20 22:52:14.320912 | 2026-11-20 22:52:14.320912 | Library |
| [E269 · LOWER BOUND CERTIFICATE 0 163200397.md](Research-notes/Early_269_LOWER_BOUND_CERTIFICATE_0_163200397.md) | 2026-11-21 01:22:17.515734 | 2026-11-21 01:22:17.515734 | Library |
| [E270 · Analytical Results.md](Research-notes/Early_270_Witsenhausen_Analytical_Results.md) | 2026-11-21 02:10:39.142378 | 2026-11-21 02:10:39.142378 | Library |
| [E271 · Phase Theorems.md](Research-notes/Early_271_Witsenhausen_Phase_Theorems.md) | 2026-11-21 03:13:41.130817 | 2026-11-21 03:13:41.130817 | Library |
| [E272 · Phase Verification.json](Research-notes/Early_272_Witsenhausen_Phase_Verification.json) | 2026-11-21 03:13:41.138848 | 2026-11-21 03:13:41.138848 | Library |
| [E273 · Unrestricted Replay.json](Research-notes/Early_273_Witsenhausen_Unrestricted_Replay.json) | 2026-11-21 03:51:09.843973 | 2026-11-21 03:51:09.843973 | Library |
| [E274 · Unrestricted Structure.md](Research-notes/Early_274_Witsenhausen_Unrestricted_Structure.md) | 2026-11-21 03:51:09.885491 | 2026-11-21 03:51:09.885491 | Library |
| [E275 · Comparison Theorems.md](Research-notes/Early_275_Witsenhausen_Comparison_Theorems.md) | 2026-11-21 04:30:59.574412 | 2026-11-21 04:30:59.574412 | Library |
| [E276 · Comparison Replay.json](Research-notes/Early_276_Witsenhausen_Comparison_Replay.json) | 2026-11-21 04:30:59.579179 | 2026-11-21 04:30:59.579179 | Library |
| [E277 · Global Selection and Tails.md](Research-notes/Early_277_Witsenhausen_Global_Selection_and_Tails.md) | 2026-11-21 05:07:24.074838 | 2026-11-21 05:07:24.074838 | Library |
| [E278 · Exact Class Replay.json](Research-notes/Early_278_Witsenhausen_Exact_Class_Replay.json) | 2026-11-21 05:07:24.220447 | 2026-11-21 05:07:24.220447 | Library |
| [E279 · Policy Recovery.md](Research-notes/Early_279_Witsenhausen_Policy_Recovery.md) | 2026-11-21 05:30:01.450525 | 2026-11-21 05:30:01.450525 | Library |
| [C027.txt](Continuations/C027.txt) | 2026-11-25 01:36:31.895363 | 2026-11-25 01:36:31.895363 | Library |
| [C028.pdf](Continuations/C028.pdf) | 2026-11-25 01:56:24.003335 | 2026-11-25 01:56:24.003335 | [Signed PDF](Verification.md#signed-research-reports) |
| [C029.pdf](Continuations/C029.pdf) | 2026-11-25 03:20:22.331721 | 2026-11-25 03:20:22.331721 | [Signed PDF](Verification.md#signed-research-reports) |
| [C030.pdf](Continuations/C030.pdf) | 2026-11-25 04:23:27.601701 | 2026-11-25 04:23:27.601701 | [Signed PDF](Verification.md#signed-research-reports) |
| [C031.pdf](Continuations/C031.pdf) | 2026-11-25 05:11:10.418817 | 2026-11-25 05:11:10.418817 | [Signed PDF](Verification.md#signed-research-reports) |
| [C032.pdf](Continuations/C032.pdf) | 2026-11-25 06:10:10.189505 | 2026-11-25 06:10:10.189505 | [Signed PDF](Verification.md#signed-research-reports) |
| [C033.pdf](Continuations/C033.pdf) | 2026-11-25 07:59:34.941206 | 2026-11-25 07:59:34.941206 | [Signed PDF](Verification.md#signed-research-reports) |
| [C034.pdf](Continuations/C034.pdf) | 2026-11-25 18:29:31.810345 | 2026-11-25 18:29:31.810345 | [Signed PDF](Verification.md#signed-research-reports) |
| [C035.pdf](Continuations/C035.pdf) | 2026-11-25 19:59:57.494228 | 2026-11-25 19:59:57.494228 | [Signed PDF](Verification.md#signed-research-reports) |
| [C036.pdf](Continuations/C036.pdf) | 2026-11-25 21:56:04.162178 | 2026-11-25 21:56:04.162178 | [Signed PDF](Verification.md#signed-research-reports) |
| [C037.pdf](Continuations/C037.pdf) | 2026-11-26 00:26:42.528774 | 2026-11-26 00:26:42.528774 | [Signed PDF](Verification.md#signed-research-reports) |
| [C038.pdf](Continuations/C038.pdf) | 2026-11-26 02:08:19.316413 | 2026-11-26 02:08:19.316413 | [Signed PDF](Verification.md#signed-research-reports) |
| [C039.pdf](Continuations/C039.pdf) | 2026-11-26 03:17:34.807772 | 2026-11-26 03:17:34.807772 | [Signed PDF](Verification.md#signed-research-reports) |
| [C040.pdf](Continuations/C040.pdf) | 2026-11-26 04:54:40.865389 | 2026-11-26 04:54:40.865389 | [Signed PDF](Verification.md#signed-research-reports) |
| [C041.pdf](Continuations/C041.pdf) | 2026-11-26 06:58:12.723704 | 2026-11-26 06:58:12.723704 | [Signed PDF](Verification.md#signed-research-reports) |
| [C042.pdf](Continuations/C042.pdf) | 2026-11-26 19:01:50.364711 | 2026-11-26 19:01:50.364711 | [Signed PDF](Verification.md#signed-research-reports) |
| [C043.pdf](Continuations/C043.pdf) | 2026-11-26 19:52:35.179282 | 2026-11-26 19:52:35.179282 | [Signed PDF](Verification.md#signed-research-reports) |
| [C044.pdf](Continuations/C044.pdf) | 2026-11-26 20:46:00.755738 | 2026-11-26 20:46:00.755738 | [Signed PDF](Verification.md#signed-research-reports) |
| [C045.pdf](Continuations/C045.pdf) | 2026-11-26 21:36:59.248217 | 2026-11-26 21:36:59.248217 | [Signed PDF](Verification.md#signed-research-reports) |
| [C046.pdf](Continuations/C046.pdf) | 2026-11-26 23:38:22.550247 | 2026-11-26 23:38:22.550247 | [Signed PDF](Verification.md#signed-research-reports) |
| [C047.pdf](Continuations/C047.pdf) | 2026-11-27 03:12:01.522285 | 2026-11-27 03:12:01.522285 | [Signed PDF](Verification.md#signed-research-reports) |
| [C048.pdf](Continuations/C048.pdf) | 2026-11-27 04:25:03.248381 | 2026-11-27 04:25:03.248381 | [Signed PDF](Verification.md#signed-research-reports) |
| [C049.pdf](Continuations/C049.pdf) | 2026-11-27 06:18:31.098871 | 2026-11-27 06:18:31.098871 | [Signed PDF](Verification.md#signed-research-reports) |
| [C050.pdf](Continuations/C050.pdf) | 2026-11-27 07:47:00.558675 | 2026-11-27 07:47:00.558675 | [Signed PDF](Verification.md#signed-research-reports) |
| [C051.pdf](Continuations/C051.pdf) | 2026-11-27 17:42:21.859576 | 2026-11-27 17:50:29.922299 | [Signed PDF](Verification.md#signed-research-reports) |
| [C052.pdf](Continuations/C052.pdf) | 2026-11-27 18:50:46.146744 | 2026-11-27 18:50:46.146744 | [Signed PDF](Verification.md#signed-research-reports) |
| [C053.pdf](Continuations/C053.pdf) | 2026-11-27 22:16:22.187295 | 2026-11-27 22:16:22.187295 | [Signed PDF](Verification.md#signed-research-reports) |
| [C054.pdf](Continuations/C054.pdf) | 2026-11-27 23:50:22.998952 | 2026-11-27 23:50:22.998952 | [Signed PDF](Verification.md#signed-research-reports) |
| [C055.pdf](Continuations/C055.pdf) | 2026-11-28 02:17:40.078625 | 2026-11-28 02:17:40.078625 | [Signed PDF](Verification.md#signed-research-reports) |
| [C056.pdf](Continuations/C056.pdf) | 2026-11-28 03:41:07.932708 | 2026-11-28 03:41:07.932708 | [Signed PDF](Verification.md#signed-research-reports) |
| [C057.pdf](Continuations/C057.pdf) | 2026-11-28 06:20:25.344973 | 2026-11-28 06:20:25.344973 | [Signed PDF](Verification.md#signed-research-reports) |
| [C058.pdf](Continuations/C058.pdf) | 2026-11-28 19:02:58.515108 | 2026-11-28 19:02:58.515108 | [Signed PDF](Verification.md#signed-research-reports) |
| [C059.pdf](Continuations/C059.pdf) | 2026-11-28 20:08:13.402062 | 2026-11-28 20:08:13.402062 | [Signed PDF](Verification.md#signed-research-reports) |
| [C062.pdf](Continuations/C062.pdf) | 2026-11-29 06:56:57.976970 | 2026-11-29 06:56:57.976970 | [Signed PDF](Verification.md#signed-research-reports) |
| [C061.pdf](Continuations/C061.pdf) | 2026-11-29 03:45:03.981896 | 2026-11-29 06:56:58.324039 | [Signed PDF](Verification.md#signed-research-reports) |
| [C063.pdf](Continuations/C063.pdf) | 2026-11-29 07:59:33.261166 | 2026-11-29 07:59:33.261166 | [Signed PDF](Verification.md#signed-research-reports) |
| [C064.pdf](Continuations/C064.pdf) | 2026-11-29 18:13:12.916186 | 2026-11-29 18:13:12.916186 | [Signed PDF](Verification.md#signed-research-reports) |
| [C065.pdf](Continuations/C065.pdf) | 2026-11-29 19:06:51.275017 | 2026-11-29 19:06:51.275017 | [Signed PDF](Verification.md#signed-research-reports) |
| [C066.pdf](Continuations/C066.pdf) | 2026-11-29 21:10:39.231492 | 2026-11-29 21:10:39.231492 | [Signed PDF](Verification.md#signed-research-reports) |
| [C067.pdf](Continuations/C067.pdf) | 2026-11-29 22:06:14.048319 | 2026-11-29 22:06:14.048319 | [Signed PDF](Verification.md#signed-research-reports) |

### December 2026

| File | Created (UTC) | Modified (UTC) | Record |
|---|---|---|---|
| [C069.pdf](Continuations/C069.pdf) | 2026-12-01 06:33:16.523301 | 2026-12-01 06:33:16.523301 | Source file |
| [C071.pdf](Continuations/C071.pdf) | 2026-12-02 06:40:05.742063 | 2026-12-02 06:40:05.742063 | [Signed PDF](Verification.md#signed-research-reports) |
| [C072.pdf](Continuations/C072.pdf) | 2026-12-03 07:01:51.335539 | 2026-12-03 07:01:51.335539 | Source file |
| [C073.pdf](Continuations/C073.pdf) | 2026-12-03 18:21:54.804518 | 2026-12-03 18:21:54.804518 | [Signed PDF](Verification.md#signed-research-reports) |
| [C074.pdf](Continuations/C074.pdf) | 2026-12-03 19:21:08.309018 | 2026-12-03 19:21:08.309018 | [Signed PDF](Verification.md#signed-research-reports) |
| [C075.pdf](Continuations/C075.pdf) | 2026-12-03 21:24:15.812394 | 2026-12-03 21:24:15.812394 | [Signed PDF](Verification.md#signed-research-reports) |
| [C076.pdf](Continuations/C076.pdf) | 2026-12-03 23:01:27.599336 | 2026-12-03 23:01:27.599336 | [Signed PDF](Verification.md#signed-research-reports) |
| [C077.pdf](Continuations/C077.pdf) | 2026-12-04 00:13:22.640787 | 2026-12-04 00:13:22.640787 | [Signed PDF](Verification.md#signed-research-reports) |
| [C078.pdf](Continuations/C078.pdf) | 2026-12-04 03:01:15.959759 | 2026-12-04 03:01:15.959759 | [Signed PDF](Verification.md#signed-research-reports) |
| [C079.pdf](Continuations/C079.pdf) | 2026-12-04 04:04:53.185379 | 2026-12-04 04:04:53.185379 | [Signed PDF](Verification.md#signed-research-reports) |
| [C080.pdf](Continuations/C080.pdf) | 2026-12-04 05:04:29.429429 | 2026-12-04 05:18:20.374225 | [Signed PDF](Verification.md#signed-research-reports) |
| [C081.pdf](Continuations/C081.pdf) | 2026-12-04 06:07:56.536079 | 2026-12-04 06:07:56.536079 | [Signed PDF](Verification.md#signed-research-reports) |
| [C082.pdf](Continuations/C082.pdf) | 2026-12-04 06:59:27.766129 | 2026-12-04 06:59:27.766129 | [Signed PDF](Verification.md#signed-research-reports) |
| [C083.pdf](Continuations/C083.pdf) | 2026-12-04 17:09:11.695465 | 2026-12-04 17:09:11.695465 | [Signed PDF](Verification.md#signed-research-reports) |
| [C084.pdf](Continuations/C084.pdf) | 2026-12-05 20:45:27.830996 | 2026-12-05 20:45:27.830996 | [Signed PDF](Verification.md#signed-research-reports) |
| [C085.pdf](Continuations/C085.pdf) | 2026-12-05 22:10:10.613805 | 2026-12-05 22:10:10.613805 | [Signed PDF](Verification.md#signed-research-reports) |
| [C086.pdf](Continuations/C086.pdf) | 2026-12-06 00:28:40.808139 | 2026-12-06 00:28:40.808139 | [Signed PDF](Verification.md#signed-research-reports) |
| [C087.pdf](Continuations/C087.pdf) | 2026-12-06 01:49:10.772275 | 2026-12-06 01:49:10.772275 | [Signed PDF](Verification.md#signed-research-reports) |
| [C088.pdf](Continuations/C088.pdf) | 2026-12-10 19:04:22.717160 | 2026-12-10 19:09:05.868207 | [Signed PDF](Verification.md#signed-research-reports) |
| [C089.pdf](Continuations/C089.pdf) | 2026-12-10 20:06:00.411863 | 2026-12-10 20:06:00.411863 | [Signed PDF](Verification.md#signed-research-reports) |
| [C090.pdf](Continuations/C090.pdf) | 2026-12-10 21:04:02.354847 | 2026-12-10 21:04:02.354847 | [Signed PDF](Verification.md#signed-research-reports) |
| [C091.pdf](Continuations/C091.pdf) | 2026-12-10 22:15:16.782306 | 2026-12-10 22:15:16.782306 | [Signed PDF](Verification.md#signed-research-reports) |
| [C092.pdf](Continuations/C092.pdf) | 2026-12-11 04:27:20.489228 | 2026-12-11 04:27:20.489228 | [Signed PDF](Verification.md#signed-research-reports) |
| [C093.pdf](Continuations/C093.pdf) | 2026-12-12 06:47:11.744751 | 2026-12-12 06:47:11.744751 | [Signed PDF](Verification.md#signed-research-reports) |
| [C094.pdf](Continuations/C094.pdf) | 2026-12-12 07:20:20.527020 | 2026-12-12 07:20:20.527020 | [Signed PDF](Verification.md#signed-research-reports) |
| [C095.pdf](Continuations/C095.pdf) | 2026-12-12 18:56:26.230580 | 2026-12-12 18:56:26.230580 | [Signed PDF](Verification.md#signed-research-reports) |
| [C096.pdf](Continuations/C096.pdf) | 2026-12-12 19:59:26.284604 | 2026-12-12 19:59:26.284604 | [Signed PDF](Verification.md#signed-research-reports) |
| [C097.pdf](Continuations/C097.pdf) | 2026-12-13 00:15:52.023410 | 2026-12-13 00:15:52.023410 | [Signed PDF](Verification.md#signed-research-reports) |
| [C098.pdf](Continuations/C098.pdf) | 2026-12-13 04:16:50.079673 | 2026-12-13 04:16:50.079673 | [Signed PDF](Verification.md#signed-research-reports) |
| [C099.pdf](Continuations/C099.pdf) | 2026-12-13 05:25:38.827330 | 2026-12-13 05:25:38.827330 | [Signed PDF](Verification.md#signed-research-reports) |
| [C100.pdf](Continuations/C100.pdf) | 2026-12-13 17:54:50.216095 | 2026-12-13 17:54:50.216095 | [Signed PDF](Verification.md#signed-research-reports) |
| [C101.pdf](Continuations/C101.pdf) | 2026-12-13 19:00:04.753439 | 2026-12-13 19:00:04.753439 | [Signed PDF](Verification.md#signed-research-reports) |
| [Universal103.pdf](Research-notes/Universal103.pdf) | 2026-12-13 19:43:47.295564 | 2026-12-13 19:43:47.295564 | [Signed PDF](Verification.md#signed-research-reports) |
| [Optimal Policies.pdf](Research-notes/Optimal_Policies.pdf) | 2026-12-13 21:02:27.283547 | 2026-12-13 21:02:27.283547 | [Signed PDF](Verification.md#signed-research-reports) |
| [Evaluation and Algorithms.pdf](Research-notes/Evaluation_and_Algorithms.pdf) | 2026-12-13 21:49:22.737810 | 2026-12-13 21:49:22.737810 | [Signed PDF](Verification.md#signed-research-reports) |
| [Global Control Laws.pdf](Research-notes/Global_Control_Laws.pdf) | 2026-12-13 22:30:56.706963 | 2026-12-13 23:28:58.917339 | [Signed PDF](Verification.md#signed-research-reports) |
| [Benchmark.pdf](Research-notes/Benchmark.pdf) | 2026-12-14 02:53:01.094431 | 2026-12-14 02:53:01.094431 | [Signed PDF](Verification.md#signed-research-reports) |
| [Spacing.pdf](Research-notes/Spacing.pdf) | 2026-12-14 03:12:29.325618 | 2026-12-14 03:12:29.325618 | [Signed PDF](Verification.md#signed-research-reports) |
| [Two Sided.pdf](Research-notes/Two_Sided.pdf) | 2026-12-14 03:50:58.615237 | 2026-12-14 03:50:58.615237 | [Signed PDF](Verification.md#signed-research-reports) |
| [Link Ceiling.pdf](Research-notes/Link_Ceiling.pdf) | 2026-12-14 04:45:45.368830 | 2026-12-14 04:45:45.368830 | [Signed PDF](Verification.md#signed-research-reports) |
| [Optimal Control Laws.pdf](Research-notes/Optimal_Control_Laws.pdf) | 2026-12-14 05:14:54.202369 | 2026-12-14 05:14:54.202369 | [Signed PDF](Verification.md#signed-research-reports) |
| [Structure and Construction.pdf](Manuscripts/Structure_and_Construction.pdf) | 2026-12-14 05:24:33.573083 | 2026-12-14 05:24:33.573083 | [Signed PDF](Verification.md#signed-research-reports) |
| [Structure and Construction v2.pdf](Manuscripts/Structure_and_Construction_v2.pdf) | 2026-12-14 05:58:27.023824 | 2026-12-14 05:58:27.023824 | [Receipt](#file-dates-and-timestamp-receipts) |
| [Structure and Construction Focused.pdf](Manuscripts/Structure_and_Construction_Focused.pdf) | 2026-12-14 06:38:59.671292 | 2026-12-14 06:38:59.671292 | [Signed PDF](Verification.md#signed-research-reports) |
| [Global Optimality Proof.pdf](Research-notes/Global_Optimality_Proof.pdf) | 2026-12-14 07:13:49.528561 | 2026-12-14 07:13:49.528561 | [Signed PDF](Verification.md#signed-research-reports) |
| [Structure and Construction v3.pdf](Manuscripts/Structure_and_Construction_v3.pdf) | 2026-12-14 07:32:09.068530 | 2026-12-14 07:32:09.068530 | [Receipt](#file-dates-and-timestamp-receipts) |
| [Structure and Construction v4.pdf](Manuscripts/Structure_and_Construction_v4.pdf) | 2026-12-14 16:27:52.456844 | 2026-12-14 16:27:52.456844 | [Signed PDF](Verification.md#signed-research-reports) |
| [Structure and Construction v5.pdf](Manuscripts/Structure_and_Construction_v5.pdf) | 2026-12-14 17:00:29.824274 | 2026-12-14 17:00:29.824274 | [Signed PDF](Verification.md#signed-research-reports) |
| [Structure and Construction v6.pdf](Manuscripts/Structure_and_Construction_v6.pdf) | 2026-12-14 17:39:32.863397 | 2026-12-14 17:39:32.863397 | [Signed PDF](Verification.md#signed-research-reports) |
| [Structure and Construction v6 Supplement.pdf](Manuscripts/Structure_and_Construction_v6_Supplement.pdf) | 2026-12-14 17:39:34.890762 | 2026-12-14 17:39:34.890762 | [Signed PDF](Verification.md#signed-research-reports) |
| [Structure and Construction v6 Complete.pdf](Manuscripts/Structure_and_Construction_v6_Complete.pdf) | 2026-12-14 18:20:55.046684 | 2026-12-14 18:20:55.046684 | [Signed PDF](Verification.md#signed-research-reports) |
| [Structure and Construction v7 Complete.pdf](Manuscripts/Structure_and_Construction_v7_Complete.pdf) | 2026-12-14 18:45:20.717190 | 2026-12-14 18:45:20.717190 | [Signed PDF](Verification.md#signed-research-reports) |
| [Structure and Construction v7 Complete-revision.pdf](Manuscripts/Structure_and_Construction_v7_Complete-revision.pdf) | 2026-12-14 20:09:16.845594 | 2026-12-14 20:09:16.845594 | Library |
| [Structure and Construction v8 Complete.pdf](Manuscripts/Structure_and_Construction_v8_Complete.pdf) | 2026-12-14 21:09:32.768474 | 2026-12-14 21:09:32.768474 | [Signed PDF](Verification.md#signed-research-reports) |
| [Structure and Construction v9 Complete.pdf](Manuscripts/Structure_and_Construction_v9_Complete.pdf) | 2026-12-15 02:38:54.409252 | 2026-12-15 02:38:54.409252 | [Signed PDF](Verification.md#signed-research-reports) |
| [A Solution v10.pdf](Manuscripts/A_Solution_v10.pdf) | 2026-12-15 07:20:34.576471 | 2026-12-15 07:20:34.576471 | [Signed PDF](Verification.md#signed-research-reports) |
| [A Solution v11.pdf](Manuscripts/A_Solution_v11.pdf) | 2026-12-15 16:30:01.078891 | 2026-12-15 16:30:01.078891 | [Signed PDF](Verification.md#signed-research-reports) |
| [A Solution v11a.pdf](Manuscripts/A_Solution_v11a.pdf) | 2026-12-15 17:39:31.639072 | 2026-12-15 17:39:31.639072 | [Signed PDF](Verification.md#signed-research-reports) |
| [A Solution v12.pdf](Manuscripts/A_Solution_v12.pdf) | 2026-12-16 03:11:44.279298 | 2026-12-16 03:11:44.279298 | [Signed PDF](Verification.md#signed-research-reports) |
| [A Solution v13.pdf](Manuscripts/A_Solution_v13.pdf) | 2026-12-16 04:30:26.167838 | 2026-12-16 04:30:26.167838 | [Signed PDF](Verification.md#signed-research-reports) |
| [Appendices v13.pdf](Manuscripts/Appendices_v13.pdf) | 2026-12-16 04:30:26.849457 | 2026-12-16 04:30:26.849457 | [Signed PDF](Verification.md#signed-research-reports) |
| [E280 · 661 results.csv](Research-notes/Early_280_661_results.csv) | 2026-12-16 20:54:04.258188 | 2026-12-17 05:32:41.557752 | Parent archive |
| [E281 · 662 results.csv](Research-notes/Early_281_662_results.csv) | 2026-12-17 05:45:26.706474 | 2026-12-17 14:05:17.118339 | Parent archive |
| [2026-12-18-0320Z-main.pdf](Manuscripts/v14/2026-12-18-0320Z-main.pdf) | 2026-12-17 04:16:55.978218 | 2026-12-18 03:20:40.127283 | [Signed PDF](Verification.md#signed-research-reports) |
| [2026-12-18-0320Z-appendices.pdf](Manuscripts/v14/2026-12-18-0320Z-appendices.pdf) | 2026-12-17 04:16:56.490395 | 2026-12-18 03:20:48.974350 | [Signed PDF](Verification.md#signed-research-reports) |
| [2026-12-18-0655Z-full.pdf](Manuscripts/v14/2026-12-18-0655Z-full.pdf) | 2026-12-17 04:16:55.437559 | 2026-12-18 06:55:01.546875 | [Signed PDF](Verification.md#signed-research-reports) |
| [2026-12-18-0742Z-full.pdf](Manuscripts/v14/2026-12-18-0742Z-full.pdf) | 2026-12-18 07:42:54.172367 | 2026-12-18 07:42:54.172367 | Library |
| [2026-12-18-1540Z-full.pdf](Manuscripts/v14/2026-12-18-1540Z-full.pdf) | 2026-12-18 15:40:16.861236 | 2026-12-18 15:40:16.861236 | [Signed PDF](Verification.md#signed-research-reports) |
| [2026-12-18-1543Z-full.pdf](Manuscripts/v14/2026-12-18-1543Z-full.pdf) | 2026-12-18 15:43:21.000115 | 2026-12-18 15:43:21.000115 | [Signed PDF](Verification.md#signed-research-reports) |
| [2026-12-18-1612Z-full.pdf](Manuscripts/v14/2026-12-18-1612Z-full.pdf) | 2026-12-18 16:12:14.756813 | 2026-12-18 16:12:14.756813 | [Signed PDF](Verification.md#signed-research-reports) |
| [2026-12-18-1648Z-full.pdf](Manuscripts/v14/2026-12-18-1648Z-full.pdf) | 2026-12-18 16:48:55.457180 | 2026-12-18 16:48:55.457180 | [Signed PDF](Verification.md#signed-research-reports) |
| [2026-12-18-1718Z-full.pdf](Manuscripts/v14/2026-12-18-1718Z-full.pdf) | 2026-12-18 17:18:41.419854 | 2026-12-18 17:18:41.419854 | [Signed PDF](Verification.md#signed-research-reports) |
| [2026-12-18-1724Z-full.pdf](Manuscripts/v14/2026-12-18-1724Z-full.pdf) | 2026-12-18 17:24:14.737268 | 2026-12-18 17:24:14.737268 | [Signed PDF](Verification.md#signed-research-reports) |
| [2026-12-18-1851Z-full.pdf](Manuscripts/v14/2026-12-18-1851Z-full.pdf) | 2026-12-18 18:51:20.208960 | 2026-12-18 18:51:20.208960 | [Signed PDF](Verification.md#signed-research-reports) |
