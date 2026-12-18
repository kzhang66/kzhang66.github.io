# Witsenhausen: checked continuation, Round 19

Date: 2026-10-13. This is an incremental continuation of Round 18.

**Both original exact goals remain unresolved.** This round improves the
certified global lower endpoint, proves an effective global approximation
theorem with complete policies, strengthens complete-tail control, and
tests the outstanding structural proof routes. It does not identify an
exact global optimizer or a manageable finite exact optimizer class.

The canonical problem throughout is

\[
X\sim N(0,25),\quad Z\sim N(0,1),\quad X\perp Z,
\qquad J(T,h)=\frac1{25}\mathbb E(T(X)-X)^2
+\mathbb E(T(X)-h(T(X)+Z))^2.
\]

For a fixed action law, monotone Gaussian quantile transport minimizes the
first-stage cost and the conditional mean is the complete Bayes decoder.
Thus the law objective is
\(J(P)=W_2(N(0,25),P)^2/25+R(P)\), with complete Gaussian MMSE \(R\).

## Selected global bounds

\[
\boxed{0.163002190874030958\ \le J^*
\le\ 0.16692231009554064768263269643150.}
\]

The upper bound is unchanged from Round 18. The exact rational lower
endpoint improves by approximately \(5.39375675256875136\times10^{-8}\).
The exact rational gap is approximately
\(0.00392011922150968875785079893\).

The improvement replaces one phase-rounding tail allowance in the existing
complete source transfer. A cyclic ramp inequality respects the actual
rounding phase, giving a smaller positive convex integration weight.
The independent checker derives the piecewise polynomial integral,
checks its critical values, and reweights all 2049 directed Gaussian
endpoints before replaying the rational global join. The old allowance is
replaced once; alternative improvements are not added together.

Start with `Round19_Selected_Combined_Bounds.json` and
`source_bound/Cyclic_Phase_Rounding_Transfer.md`. The matching independent
receipt is `audit/Cyclic_Phase_Transfer_Independent_Receipt.json`.
Earlier kernel integrations, the completed finite cover and the feasible
upper policy remain inherited, hash-pinned premises. They were not all
reintegrated in this round.

## Effective global approximation with complete tails

The new universal estimate, requiring only finite second moments, is

\[
|R(P)-R(Q)|\le 8W_2(P,Q).
\]

`Universal_MMSE_Wasserstein_Modulus.md` proves it by differentiating along
a coupled interpolation, using the conditional Gaussian-noise variance,
and then extending from bounded priors by complete-risk continuity.
The subsequent constant-refinement addendum improves 8 to approximately
6.342465054; the original estimate and every theorem using it remain valid.
Neither constant is claimed optimal.

This supplies an explicit finite global bracket. On the grid
\(a_i=-B+2Bi/N\), enumerate every law
\(Q=\sum_{i=0}^N(n_i/M)\delta_{a_i}\), where the nonnegative integers
\(n_i\) sum to \(M\). Let \(j\) be their minimum complete cost. With
\(t=(B-50)/10\), put

\[
d=\sqrt{200\{(1+t^2)Q(t)-t\phi(t)\}}
+\frac B{\sqrt M}+\frac BN,
\qquad
\rho(d)=\left(8+\frac{\sqrt{17}}{25}\right)d+\frac{d^2}{25}.
\]

Then \(j-\rho(d)\le J^*\le j\). The proof uses the optimizer-containing
compact potential class from Round 18 and its full-line encoder envelope.
An independent version in `constructive_class/All_Competitor_Tail_Compactness.md`
uses the new tail bounds and minimizing sequences, without assuming that
class or prior optimizer existence.

Every enumerated policy has exact Gaussian-quantile source thresholds,
infinite first and last source cells, and an everywhere-defined finite
Gaussian-mixture Bayes decoder. Complete observation tails have an explicit
quadrature allowance. Interval costs avoid deciding exact candidate ties.

`constructive_class/Effective_Global_Finite_Approximation.md` gives explicit
integer parameters for any positive rational tolerance and a terminating
evaluation procedure. Consequently the optimal value is a computable real,
and complete globally epsilon-optimal policies can be computed. This does
not prove computability, uniqueness, or a finite formula for an exact
optimizer.

The enumeration is extremely large. For the documented tolerance 0.001,
the conservative recipe uses B=150, N=8,100,000, M=65,610,000,000,000 and
\(\binom{M+N}{N}\) candidates. **That enumeration was not performed.**
The supplied `finite_policy_tools.py` computes parameters and certifies
individual finite-policy costs; its small examples are validation examples,
not improved canonical upper bounds. See `constructive_class/TOOLS_README.md`.

## Stronger control of arbitrary competitor tails

The total-variation modulus proved here is asymptotically sharp:

\[
\sup_{\operatorname{TV}(P,Q)\le\delta}|R(P)-R(Q)|
\sim 2\delta\log(1/\delta),\qquad\delta\downarrow0.
\]

The upper bound comes from clipping the posterior noise estimate; a sparse
binary prior proves the matching leading constant. TV is normalized as
\(\sup_A|P(A)-Q(A)|\).

A separate one-sided construction is stronger for clipping an action law
to [-B,B]. It splices the original decoder on a central observation interval
with the identity decoder outside. For any competitive source coupling with
\(\mathbb E(U-X)^2\le A\le17/4\), it gives

\[
R(P_B)-R(P)\le \frac{A+o(1)}{B^2}.
\]

In particular all possible improvements over the displayed upper bound may
use \(A=4.17305775238851619206581741078750\). This improves the earlier
coefficient 50 and removes the logarithmic loss of the generic TV estimate.
It is an asymptotic upper allowance, not a claim of optimal leading constant.

For finite B the note supplies explicit bounds, including the sharp
tail-probability cap implied by the effort budget alone: invert

\[
C_r(\delta)=\int_0^\delta
\left(r-5\Phi^{-1}(1-t/2)\right)_+^2dt\le A.
\]

The closed Gaussian expression is independently checked. Combined with a
coercive effort decrease, these estimates control the second-moment tails of
all minimizing sequences, establish their W2 precompactness and yield an
independent existence proof. They do not solve the bounded-head optimization.
See `constructive_class/Effort_Controlled_Clipping_Tail_Corollary.md` and its
independent receipt in `audit/`.

## What happened to the unsolved proof directions

**Changing the reference exterior.**
`Free_Exterior_Projection_And_Local_Comparison.md` gives the exact W2 metric
projection onto laws with the reference exterior: retain reference tail
quantiles and clip the competitor's middle quantiles to the certified head.
If the projected law passes both parts of the old local norm test, a
competitive law Q with projection distance e obeys

\[
J(Q)>L-(8+2\sqrt{\overline J/25})e-e^2/25,
\quad L=0.166922310095540647682588.
\]

This allows arbitrary exterior changes with a quantified debt. It does not
prove that every competitive projected head passes the test or that every
competitor has small e. Thus L is not substituted into the global lower bound.

**Finite summaries and transport duality.**
The notes in `global_dual/` construct remote-tail mixtures that preserve any
fixed finite list of real-valued measurable linear features while retaining
a strict nonconvex midpoint gap. A separate theorem uses Borsuk-Ulam to rule
out W2-continuous finite summaries having both mixture-convex level sets and
a convex objective on each level set. A strict exponential-moment budget
with exponent below 1/32 does not remove these constructions. These are
precisely scoped obstructions, not exclusions of every conceivable reduction.
The unrestricted Kantorovich-plus-MMSE dual considered in the companion
note has value exactly zero; additional constraints or different certificates
are not covered by that statement.

**The actual Gaussian-source numerator.**
The first note in `centered_exact/` inserts an exactly residue-free triple
observation zero at arbitrarily small complete cost. The second inserts a
quadruple zero shared by the actual source numerator
\(N(z)=\mathbb E[X\phi(z-T(X))]\), with nonzero Stein numerator H and
zero reciprocal residue. Thus these tests together still do not exclude
competitive higher-multiplicity laws.

The centered identity \(N'p-Np'=\beta Hp\), however, imposes an additional
actual-numerator jet. At a p zero of order k>=3, with H nonzero and regular
coefficient b, it requires \(N''/N'=-2b/(k-2)\). In the constructed
quadruple family this contradicts the exact source-pairing relation.
The construction is therefore excluded by this stronger necessary test.
No proof yet forces every nonlinear stationary candidate to violate it.
The independent review is
`audit/Centered_Triple_Common_Zero_And_Source_Jet_Independent_Review.md`.

## Exact obligations still open

1. Replace the compact but infinite-dimensional exact class by a genuinely
   manageable optimizer-containing exact reduction, or solve its optimization.
2. Identify an exact complete global optimizer and prove comparison against
   every admissible policy, including independently changing heads and tails.

Effective positive-accuracy approximation, existence, local certification,
stationary necessary conditions and failed proof routes do not establish
either of these exact conclusions. No pending background computation is
claimed to be solving them.

## Recovery, verification and trust boundary

The ZIP is incremental and preserves workspace-relative paths. Restore the
prerequisite archives identified in `ROUND19_STATE.json`, including all four
Round18 parts, then extract Round19 to the same workspace root. The included
`Round18_Archive_Identities.json` records their saved identities and checksums;
the Round18 state retains the older restore paths.

For the numerical refinement, run from the workspace root:

```bash
python3 newwork/global_round19/source_bound/certify_cyclic_phase_transfer.py
python3 newwork/global_round19/audit/check_cyclic_phase_independent.py
python3 newwork/global_round19/join_selected_bounds.py
```

The selected JSON receipt records exact rationals; displayed decimals are
rounded outward. `Round19_Content_Manifest.json` records packaged file hashes.
Each mathematical note has a distinct independently written review or audit
receipt. These are analytic reviews and directed arithmetic checks, not
formal proof-assistant verification or a priority claim over the literature.
