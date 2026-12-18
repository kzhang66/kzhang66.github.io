# Witsenhausen continuation 25: verified scope and remaining obligations

NEW work, 14 November 2026. This document and its companion archive are newly
created continuation artifacts. They are not reconstructions of the November 2
originals. Historical C23 and C24 inputs are preserved as identified copies.

**Neither original optimizer problem is solved. No improved unrestricted
objective endpoint is certified in this continuation.**

The retained outward enclosure is

\[
0.163196961614766867390220617032603649075613151329863420760672
\le J^\star\le
0.166922310095540647682618268095949385585301011016935079326852.
\]

The exact internal rational endpoints are copied, without decimal
reconstruction, from the original C24 accepted-results JSON into
`Accepted_Results_Continuation25.json`. These are inherited results. The C25
archive does not purport to reexecute the complete C23 unrestricted lower
certificate. Its independent review and two selected native replays are
identified below.

## 1. The original obligations

The two original goals remain:

1. A practical, independently prescribed exact optimizer-containing class
   recovering the unknown head, bridges, and tail entrances.
2. A complete exact optimal policy and an unrestricted global-optimality proof.

No named finite policy, tail ansatz, finite moment tuple, stationary solution,
or numerical solver output is substituted for either goal. In particular,
evaluating the true risk accurately at a prior does not certify its global
minimum over priors.

## 2. A closed risk representation with a uniform error bound

See `continuation25/risk_state/Bilateral_Gaussian_Risk_State.md`, Sections 1–6,
and `risk_state.py`, `check_risk_state.py`, `Risk_State_Receipt.json`.

For every probability prior P with finite second moment and independent
standard Gaussian observation noise, the new signed-kernel functional S obeys

\[
S(P)-\delta-\epsilon_B\le R(P)\le S(P)+\delta,
\qquad
\epsilon_B=6B\phi(B)+2(1+B^2)Q(B).
\]

This has no minimum-density or minimum-atom-mass hypothesis. The proof uses a
decoder displacement bound, not division by an assumed positive density floor.
The approximating kernels are signed. Their Gaussian moment errors are bounded
in L1 by explicit periodization and Fourier-tail estimates. Minimizing the
bounded quadratic in the decoder displacement preserves a uniform error bound.

On a uniform action grid, all three moment kernels share bilateral exponential
states. Both left and right recurrences are closed and retain arbitrarily
distant atoms. They use the following real state counts and certified upper
caps on the lower-functional debt \(\delta+\epsilon_B\):

| B | Real states | Strict debt upper cap |
|---:|---:|---:|
| 6 | 46 | 0.0000002938 |
| 7 | 62 | 0.0000000005137 |
| 8 | 78 | 0.0000000000003744 |

The full enclosure width before integration uncertainty is
\(2\delta+\epsilon_B\), not \(\delta+\epsilon_B\).

The executed evaluator covers all 1,803 sites of the action grid from -90.1 to
90.1. Its positive uniform-prior and separated-atom tests are explicitly
named-prior evaluations. The separated pair has index separation 69 and retains
positive risk exceeding 0.0103. Thus this construction avoids the earlier
obstruction for short factors that vanish on singleton windows.

The numerical implementation uses 192-bit Arb/Acb, exact rational input,
Euclidean disk propagation to prevent interval wrapping, centered Taylor
enclosures for complex exponential sums, certified clipping branches, and
complete exterior observation bounds. A polynomial local-moment alternative is
also analyzed, including an exact counterexample to its forward closure.

**Unresolved global step:** if M is the global infimum of control plus S on the
whole grid simplex with both boundary conditions, then
\(M-\delta-\epsilon_B\le J_{\rm grid}\le M+\delta\). M has not been globally
computed. A one-sided sweep alone cannot optimize the two-sided state system.
A valid unrestricted source/action comparison is also required before such a
grid result could replace the original lower certificate.

## 3. An effective tail theorem for every exact optimizer

See `continuation25/tail_structure/Effective_Tail_Excursions_And_Linear_Properness.md`
and `check_effective_tail.py`.

Every canonical exact global optimizer satisfies

\[
T(x)>\frac{38800}{49049}x\quad(x\ge16016/25),\qquad
T(x)<\frac{38800}{49049}x\quad(x\le-16016/25).
\]

The cutoff is exactly 640.64. More strongly, for every A≥0, the interval

\[
[A,\max\{16016/25,(49049/40000)A\}]
\]

contains a point with \(T(x)>0.97x\), with a reflected negative-tail statement.
For \(u\ge24832/49\), writing \(\beta=38800/49049\), the optimizer's output law
also obeys

\[
Q\!\left(\frac{u}{5\beta}\right)
\le \Pr(T(X)>u)
\le Q\!\left(\frac{u-8}{10}\right),
\]

and the analogous negative-tail bounds.

The proof changes the encoder on a finite rare source interval and changes the
decoder above a specified observation threshold. It explicitly pays all missed
detections, head false alarms, and the untouched later source tail. It does not
invoke the historical asymptotic tail classification. The constants are checked
with exact integer/rational arithmetic, including the positive final cost-saving
margin. The analytic assumptions are canonical monotonicity, the established
linear encoder/decoder envelopes, and unrestricted global optimality. Their
foundational proof is bundled. Other representatives differing on null sets
inherit the inequalities almost everywhere.

This is an effective coarse tail-growth theorem. It does not identify the sharp
geometric-tail entrance, the optimal head, bridges, or a complete optimal policy.

## 4. Compatible moment bounds and a finite all-policy relaxation

See `continuation25/partition_risk/Moment_Aware_Partition_Risk.md`.

For a prior supported in an interval of diameter h, Cauchy–Schwarz in the exact
two-copy posterior variance identity proves

\[
R(P)\ge e^{-h^2/4}\operatorname{Var}(P).
\]

This removes the earlier extra factor \(1/\sqrt2\). Density and posterior-mean
envelopes derived from the same prior mass, mean, and variance give a stronger
between-cluster bound. The exact within/between variance decomposition prevents
double counting.

Section 7 supplies a finite-dimensional all-policy moment relaxation. It retains
both unbounded exterior action bins and the original Gaussian source tails.
Source/output covariance Cauchy–Schwarz bounds control using the same moments
that enter the risk factors. The adaptive maximum of increasing-path edge
weights is exactly a maximum-weight bipartite matching, so tiny masses do not
force existing large edges to disappear.

The new checker evaluates 98,304 rigorous lower rectangles at 384-bit Arb. For
one archived fixed encoder it proves cost above 0.1660269670799615986. Replacing
actual control by the same coupled moment lower bound still gives more than
0.1660269342322590491 at that tuple.

**Neither number is a lower bound on \(J^\star\).** They certify the strength of
the relaxation at one specified encoder or moment tuple. The global infimum of
Section 7 has not been computed. No convexity of its full objective is asserted.

## 5. A fully executed, but weaker, all-policy minimization

See `continuation25/interval_global/AllPolicy_Interval_Proof.md` and
`check_interval_global.py`.

The interval-bin reduction now has an executed global lower certificate for
its continuous all-policy relaxation, using source conditioning, convex
supporting planes, concave-cell vertex coverage, and an exact integer Monge
dynamic program. The final finite tangent/interpolant relaxation is minimized
exactly. The continuous relaxation's exact minimum is not computed. Both
unbounded exterior action bins remain. The executed probability grid has 256
cells and the dynamic program performs 394,379,329 risk queries.

The conditional lower result is exactly
\(1379079723/65536000000\). Multiplication by a certified lower bound on
\(\Pr(|X|\le40)\) gives an unrestricted lower bound approximately 0.0210431.
The complete rational is in the receipt. It is much weaker than the inherited
lower bound and does not replace it.

A certified identity-law witness gives this fixed continuous relaxation an
upper ceiling below 0.04, approximately 0.0305274. Refining its probability grid
alone therefore cannot close the original gap. Independent direct enumeration
of 3,352 ordered vertices in 12 small cases agrees with the accelerated code;
the producer also checks separate exhaustive cases and mutation controls.

## 6. Native-certificate audit and fresh target testing

See `continuation25/independent_audit/Independent_Foundation_Semantics_Review_C25.md`,
`New_Reduction_Semantics_Review_C25.md`, and `Native_Witness_Reconciliation_C25.json`.

Two apparent counterexamples had evaluated only the elementary native tables.
They omitted cross-fibre decoder-risk prices and longer interval increments.
Fresh execution of the exact strengthened exclusion gates gives costs
0.16455551602611762 and 0.1644455419273767, respectively, above the accepted
native target 0.16432. Both witnesses are excluded. Their smaller elementary
table values do not contradict the original certificate and are not ceilings
on the strengthened method.

The separate augmented-phase witness supplies a rigorous feasible upper bound
below 0.16748 on a precisely defined independent-phase relaxation. Its explicit
observation-bin decoders cover both infinite observation tails. Numerical local
optimization only proposed this witness; Arb then verifies its feasible cost.
It does not retain a common decoder or interlaced cross-phase ordering and is
not an upper bound on the original problem, a lower bound, or a counterexample
to the accepted native proof.

Raising the native target to 0.1644 cannot reuse old removals certified only at
0.16432. An original-domain inventory finds 160 of 1,014 leaves already above
the new target, while 854 require fresh target-valid work. Fresh higher-target
work does not provide a complete all-leaf certificate. No global endpoint is
raised on its basis.

One of those 854 domains, original midpoint leaf 909, now has a new certificate
at exactly \(411/2500=0.1644\). It starts from all 6,469 originally admitted
labels, reexecutes 47 gates at the new target, and covers the residual by an
exhaustive tree with 11 nodes, five binary splits, and six closed terminal
domains. No old-target conditional removals are reused. Newly valid coordinate
hulls allow reuse of individual long-window bounds, with the maximum taken for
each window and each increment counted once. The selected 995 distinct positive
window targets from 43 receipts are also freshly recomputed using 384-bit Arb
Gaussian endpoints and exact GMP rectangles. Fresh price computations include
the complete signed tail allowances.

This brings the independently classified native leaves covered at the new
target to 161, leaving 853 requiring target-valid coverage. The result is a
certificate for one original finite relaxation domain. It is not a new
unrestricted bound or an exact optimal policy. See
`continuation25/native_lift/Midpoint909_Retarget_Proof.md`,
`Midpoint909_New_Target_Check.json`, and
`continuation25/independent_audit/leaf909_review/Fresh_Selected_Long_Review.json`.

## 7. Verification and trust boundaries

The archive's README gives the exact replay command. Each selected numerical
checker runs in a temporary selected copy. Immutable inputs are hash-bound and
checked before and after execution. Fresh outputs and actual return codes are
retained, and deliberate corruptions must be rejected. The release receipt
records the measured runtime, archive size, and exact SHA256.

The mathematical claims combine written analytic proofs with exact rational or
outward ball computations. They are not formal proof-assistant developments.
The independent audit is a second agent's conventional mathematical/code review,
not external human peer review. Its coverage and unreviewed parts are listed in
the report. No full C23 foundation replay is claimed in C25.

The complete retained lower archive remains `LowerBound_Only_C23.zip`, SHA256
`00218c73d5477bdace03575b6cf94adc3aece37dee9812563c20546be56a20c0`.
The two original goals remain open because the stronger global comparison and
exact optimizer recovery are still absent. Numerical accuracy, tail control,
and finite-dimensional formulations do not by themselves discharge those
obligations.
