# Verification notes for v14

The current complete PDF has 187 pages. The quick checks for this package are recorded in checks/packaged/quick.txt. Historical logs retain their original page numbers and filenames. The 52 integration logs retain their original input names. In earlier transcripts, the classical comparison labeled Theorem 6.2 corresponds to Theorem 6.1 here.

## Guide to the in-text arguments

| Location | Point checked | Where to find the justification |
|---|---|---|
| Section 2 | Analyticity for discontinuous signal maps | The Gaussian bound is uniform in the real signal on every compact complex observation set. Integrate the Cauchy formula. The denominator is positive on the real line. |
| Section 2 and A.1 | Differentiation and least squares | The normalized kernel gives a conditional covariance. Apply it to the first two moments. The conditional residual has zero mean. |
| Section 2 and A.1 | A minimizing selection, ties and convergence of the actions | Coercivity bounds the choices locally. The two optimality inequalities order them. Disjoint open tie intervals contain distinct rationals. The compactness proof uses a cutoff before passing to the limit. |
| A.2 and A.3 | Density, gaps and the inverse | The inverse fixes the source event at each support point up to a null event. The boundary has zero mass. A characteristic function argument recovers the signal law. |
| Section 3 and B | Representation and selection | The coefficient bounds are uniform over streams. Strict inequality in the clipping bound identifies the derivative on a neighborhood of zero. The score intervals apply to every extension. The upper and lower error budgets are distinct. |
| Section 3 and B.5 | Comparing two actions | The exchange in source quantiles preserves the signal law. Only the cross term in the effort changes. The observation law alone cannot distinguish the two assignments. |
| Section 4 and C | Gaussian overlap, curvature and the lattice shift | Split at the midpoint. The two squared errors exceed half the squared signal distance in sum. The proof of the packing bound establishes monotonicity of the density modulo a period. |
| Section 5 and D | Pooling, slopes and affine approximation | The within-cell variance is independent of the chosen level. The projected quadratic has squared residual integral proportional to the fifth power of length. Hölder's inequality yields the knot density. |
| Section 6 and E.4–E.5 | Swapping a receiver and refitting | The common-law integral is obtained by completing a square at each observation. The comparison over signal distributions distinguishes the two decisions. |
| E.8–E.10 | Conditional laws and translated Gaussian risks | Differentiate the hazard ratio and the translated likelihood. The derivative of the latter multiplies the likelihood at Z by Z minus the shift. The inequality for the posterior height is imposed on an expectation. |
| E.18 | Second variation along a segment | The posterior draws are conditionally independent given an observation. Their product law is integrated against the unnormalized observation measure. |
| E.20–E.22 | Bounds on both actions | Distinguish the derivative at a fixed observation from the derivative along a moving observation. Use the joint law for the latter. The auxiliary scalar in the moment bound is beta. |

## Lemma E.14

The second assertion now requires p₀ ≥ 0. The pointwise estimate in the first assertion is unchanged. In the second, the propagated lower bound on U₋ is nonnegative. We can therefore apply the increasing function v ↦ gv/(g+v) on the nonnegative half-line. This gives the first argument of the barrier in Eq. (E.34). With a negative trial weight the premise can hold automatically while the proposed bound fails.

The interval calculation in Appendix E.9.3 uses the contrapositive. If a certified lower sum exceeds the upper endpoint of the risk interval, the proposed lower bound on U₋ cannot hold. All 445 trial weights are strictly positive. The constants program in audit/geom99 already checked this. The supplementary check in audit/check_trace.py uses the original C++ routine directly and compares the implementations used in the two interval tests.

## Checks recorded for an earlier v14 build

The following historical transcripts in checks/v14 refer to a previous 182-page build. Earlier transcripts remain in their original directories. For the current build, the identity tests, the fits, the cost checks, the trace test and the continuation programs were rerun, and their transcripts are in [checks/reproduce](checks/reproduce/README.md).

- The project, the single-file TeX edition and the separate source archive produced identical text, figures and link destinations on all 182 pages. The two reading copies were compared with the complete PDF one page at a time. See editions.txt and reading.txt.
- Among numbered statements, only the hypothesis of Lemma E.14 changed. The only changed proof environment is its proof. The equation numbers, labels and order of results are unchanged.
- The short checks and the identity tests passed. The latter include 263 explicitly indexed expectations, the Gaussian score and posterior derivatives, the least squares projection, and rational tests for the search error and approximation constants. See quick.txt and identities.txt.
- Recomputing both initializations in each of the five settings reproduced the ten fits and all 5,395 entries in the selected tables. All 52 cost integration checks passed. The inputs and numerical routines are identical to those used in the previous edition. See fits.txt and integrations.txt.
- The five archived JSON files were serialized with a one-space indent, their original key order and a final newline. The first 20 hexadecimal digits of each SHA-256 digest matched its submission identifier. See tables.txt. The published identifiers are truncated hashes.
- The trace test checked all 445 weights and reproduced the original set of 11,963 residual cells and its minimum margin. The seven continuation programs reproduced all numerical lines of the archived run. See trace.txt and geom99.txt.

## Scope

A separate Lean 4 project verifies the theorems of Sections 2–5 and, since the update of December 23, 2026, Theorem 6.1 at the classical parameters. It includes the corrected form of Lemma E.14 and its use with positive weights, the main construction, convergence of the actions, tail jumps and the leading cost under the gain constraint. The formalization may use different estimates or proofs. For Theorem 6.1, certificates checked by the Lean kernel replace the numerical programs. The sources are available in [assets/Lean](../Lean/).

The complete localization pipeline in audit/reproduce.sh was rerun for this revision on December 19, 2026. All 26 commands completed, and every output with an archived transcript agrees with that transcript. The identity tests, the regeneration of the ten fits, all 52 cost checks and the trace test were also rerun. The new transcripts and a command-by-command comparison are in [checks/reproduce](checks/reproduce/README.md). The paper uses different arguments to enclose a feasible cost, bound its gap to the optimum, and compare the two actions with those of every optimum.
