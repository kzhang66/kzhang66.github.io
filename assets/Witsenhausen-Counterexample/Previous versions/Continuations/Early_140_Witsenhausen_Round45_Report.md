# Witsenhausen research — Round 45

24 September 2026. Canonical parameters: \(X\sim N(0,25)\), independent
\(Z\sim N(0,1)\), and \(K=k^2=1/25\).

**Both requested original problems remain unresolved.** This round proves
substantial new necessary structure for every exact original optimizer and
exactly reconstructs both original tails from its bounded central encoder.
The central functional reduction is conditional. This work does not identify
an original policy with unrestricted global dominance.

The two goals remain:

1. An independently prescribed, meaningful finite-parameter class containing
   an attained exact original global optimizer and useful for finding it.
2. Identify an original policy and prove that no admissible policy improves it.

An unspecified central function, an approximate policy, a restricted minimum,
or a conditional fixed point does not meet these requirements.

## What changed

The main advance is a complete passage from limiting tail geometry to
finite-scale regularity of actual optimizers. Previously, a geometric
candidate profile did not exclude other profiles or arbitrarily rare extra
support components. The new chain classifies every original tail blowdown,
finds canonical actual gaps, proves sharply concentrated mass cores, and
then rules out every hidden gap within sufficiently remote cells. It also
proves convergence to fixed tail phases with an explicit first correction.

Separately, the entire central occupied-risk \(1/5\) exclusion cover has been
completed and audited. Exact infinite shape, distance, and ratio elimination
now reconstructs both original tails from the actual central function and
its finite endpoint data. A further projection theorem eliminates the
central functional freedom on a uniformly certified parameter domain;
such an optimizer-containing domain has not yet been supplied.

All relative proof paths below are inside Witsenhausen_Round45_Work.

## 1. Every original tail profile is now classified

Let \(c_0=\sqrt{26}/5\). The universal geometric ratio is the unique root

\[
25\frac{q-1}{q+1}
=\left(\frac{c_0+1/q}{1+c_0}\right)^2,
\qquad q=1.07729338968122076775\ldots.
\]

Put

\[
\rho=\frac{c_0+1/q}{1+c_0}=0.9644778575479944\ldots,
\qquad
\beta=q-\frac{q-1}{c_0}=1.0015009854011676\ldots.
\]

Every positive joint blowdown of every original optimizer has the same
geometric-band form, up to a positive dilation. Its contact support is
\(\bigcup_n[a_n,\beta a_n]\), where \(a_n=Aq^n\). The limiting encoder
is constant \(a_n\) on \([\rho a_n,a_n]\), then has slope \(1/26\) up
to the next source cut. The limiting decoder equals \(a_n\) between
consecutive anchor observations. Reflection gives the negative profile;
its phase is independent, and oddness is not proved.

The proof retains the original full-escape inequalities. Posterior gap
skipping and rightmost-saddle contact closure first force recurring own
anchors; strict rate separation propagates each anchor to the next. This
closes the old profile-entry gap without assuming the candidate profile was
the only possible one. Even superexponentially rare occupied actions cannot
accumulate in its open profile gaps.

Main proof: entry/Own_Anchor_Propagation_and_Profile_Classification.md.
Independent reviews: global/Full_Profile_Classification_Independent_Review.md
and audit/Own_Anchor_Propagation_Independent_Audit.md.

Exact original tail invariants and canonical actual gap coordinates are in
global/Exact_Original_Tail_Invariants_and_Support_Phase_Approximation.md
and global/Canonical_Macroscopic_Gap_Coordinates.md. Intermediate cone
bounds and the rejected missed-anchor model are preserved.

## 2. Exact original cells have sharp mass cores and no hidden gaps

Select canonical sufficiently remote positive gaps \((\ell_n,b_n)\), with
source cuts \(c_n\), and let \(I_n=[c_n,c_{n+1})\). Write

\[
a_n=\mathbb E[T(X)\mid I_n],\qquad s_n=\sqrt{2\log b_n}.
\]

The proof passed through necessary intermediate steps, all preserved:

* An exact cell-collapse comparison and a positive decomposition of the
  atom-location MMSE Hessian give conditional variance \(O(b_n^{-2})\).
* A whole-cell Gaussian atom approximation and exact first response locate
  the mass mean near the actual gap endpoint.
* The complete left-versus-current likelihood ratio has one monotone
  transition. Its distance satisfies
  \(d_n^2=2\log b_n+C_d+o(1)\), where
  \(C_d=-0.6496161542336564\ldots\).
* Global comparison with action \(b_n\), using nonnegative risk, confines a
  macroscopic source interval to a region of positive curvature. This gives
  a smooth initial branch and the missing uniform integrability.
* Gaussian source decay controls every remaining component. A complete
  posterior comparison on the full action band then proves positive curvature.

For the actual common decoder \(h\), put
\(r_h(u)=\mathbb E[(u-h(u+Z))^2]\) and \(Q(u)=Ku^2+r_h(u)\).
The final original-policy conclusion is

\[
\boxed{Q''(u)\ge2\quad(b_n\le u\le\ell_{n+1}),\qquad
0<T'(x)\le1/25\quad(c_n<x<c_{n+1}).}
\]

Every sufficiently remote occupied cell is one connected interval. There
are no additional microgaps or satellite support components inside it.
The exact branch is \(T=(Q')^{-1}(2Kx)\), with smooth one-sided extensions.
This is a fact about original optimizers, not an imposed class assumption.

Moreover, conditional on the complete cell,

\[
b_n^2\sqrt{2\log b_n}\,[T(X)-b_n]
\Longrightarrow A_{\rm core}E,\qquad E\sim\operatorname{Exp}(1),
\]
\[
A_{\rm core}=\frac{25}{\rho(1-\rho)}
=729.707139664461\ldots.
\]

Every fixed positive integer moment converges as well. In particular,

\[
b_n^2\sqrt{2\log b_n}(a_n-b_n)\to A_{\rm core},\qquad
b_n^4(2\log b_n)\operatorname{Var}(T(X)\mid I_n)\to A_{\rm core}^2.
\]

The source core \([c_n,c_n+M\log b_n/b_n]\) has pointwise action radius
\(O(\sqrt{\log b_n}/b_n^2)\). These are the small cores required by the
exact reconstruction modules.

Final proofs: entry/Original_Smooth_Source_Plateaus_and_Core_Moments.md
and global/Original_Full_Band_Convexity_and_Shape_Entry.md. Independent
reviews: audit/Original_Smooth_Plateau_Moments_Independent_Audit.md and
entry/Full_Band_Convexity_Independent_Review.md. All-real posterior and
observation tails are retained. The onset cutoff is not yet numerical.

## 3. Actual phases converge, with an explicit correction

For each original optimizer and each fixed indexing of its positive tail,
there is a positive \(A_+\) such that

\[
\boxed{a_n=A_+q^n-\chi\sqrt{2\log a_n}
+o(\sqrt{\log a_n}),\qquad
\chi=25.920760963406511\ldots.}
\]

The support endpoints \(b_n\) have the same phase and correction. The
negative side has its own \(A_-\). Thus the earlier scale-dependent phase
ambiguity is resolved; equality of the signed phases remains open.

This follows from actual branch-value equality, the exact whole-cell
Gaussian mass relation, and a stable forward ratio recurrence. Its weighted
contraction coefficient is approximately \(0.3148692541\). No boundary
condition at infinity is inserted. The source cuts also satisfy

\[
c_n=\frac{c_0a_n+a_{n-1}}{1+c_0}
+\frac{\gamma}{\sqrt{2\log a_n}}
+o((\log a_n)^{-1/2}),\qquad
\gamma=0.5049024320361\ldots.
\]

Proof: entry/Original_Quantitative_Geometric_Phase_Entry.md. Independent
reviews and separate directed constant calculations are in global/ and
audit/Original_Geometric_Phase_Independent_Audit.md.

A further original boundary-layer theorem resolves the plateau/connector
transition. For \(s=\sqrt{2\log b_n}\), uniformly on compact sets of \(\xi\),

\[
\frac{T(b_n+\xi s)-b_n}{s}
\longrightarrow\max\{\sqrt2-1,\xi/26\}.
\]

Its first logarithmic correction is in
entry/Original_Plateau_Connector_Boundary_Layer.md, independently reviewed
in global/Plateau_Connector_Boundary_Layer_Independent_Review.md.

## 4. Exact boundary reconstruction and simultaneous tail elimination

The construction eliminates all within-cell shape functions, all distance
variables, and the infinite ratio sequence. It retains one common actual
Bayes decoder and all countable remote interactions.

For a specified zero head plus one frozen boundary action, three numbers
\((a_0,a_1,x_1)\), in stated asymptotic boxes, determine a unique tail in the
prescribed class. The construction solves the variable-cell first-response
equations and all switches between variable cells by convergent operators.
It uses fixed conditional-quantile cores, centered mass/action cancellations,
actual virtual branch minima, and a weighted Green inverse of norm below two.

The first switch to the frozen boundary cell is external. The theorem does
not compare every action outside its prescribed bands. Its specified head
is not an unknown original central policy, so it does not solve problem 1.

Proof: tail/Finite_Boundary_Tail_Reconstruction.md. Independent audits:
decoder/Finite_Boundary_Tail_Reconstruction_Independent_Audit.md and
tail/Finite_Boundary_Reconstruction_Independent_Audit.md.

The preceding shape, distance, and moving-mean proofs and their audits are
retained. The earliest shape theorem additionally proves an attained unique
minimum over its fixed-skeleton class; that minimum is restricted.

The construction was then extended to an actually fixed nonatomic head,
preserving its source cut, last-cell mass, and complete conditional law.
An exact scalar equation determines the first new mean while the distance
and ratio contractions remain valid. Head dependence can be measured
directly through per-band distribution functions. This avoids an invalid
inverse-rank Lipschitz assumption at possible zero rank derivatives.

Finally, both signed tails can be reconstructed simultaneously from a
bounded central encoder. Opposite-sign posterior scores give exponentially
small cross-coupling; all one-sided inverse factors have at most polynomial
growth. A product contraction therefore determines both infinite tails.
The full central function remains external data, and the two switches
against it remain compatibility conditions.

These extensions are in tail/Fixed_Actual_Head_Tail_Reconstruction.md and
tail/Two_Tail_Reconstruction_From_A_Central_Encoder.md. Their independent
reviews are in tail/ and global/Two_Tail_Reconstruction_Independent_Review.md.
The original matching corollary has now also passed independent review.
Every original optimizer, cut sufficiently far out on both sides, satisfies
the required head likelihood, mass, shape, and weighted ratio conditions.
Its exact first mass identity fixes the reference first mean, and the
original switch equalities identify its actual pair with the unique product
fixed point. Thus this is an exact reconstruction of original tails given
the actual central encoder, not merely a conditional resemblance.

Proof: entry/Original_Tails_Match_Central_Reconstruction.md. Independent
reviews: entry/Original_Tails_Matching_Independent_Review.md and
entry/Fixed_Actual_Head_Second_Independent_Review.md.

The central functions admit a precise conditional finite-coordinate
reduction. A positive-derivative repair maps arbitrary forward ranks to
feasible monotone laws; it fixes original monotone ranks and is Lipschitz
from the C1 norm to the C0 norm. Per-band distribution-function estimates
and the two-tail stability theorem make the forward response smoothing
from C1 to C2. An explicit endpoint-preserving projection P_N satisfies

\[
\|(I-P_N)g\|_{C^1}\le\frac{2}{N}\|g''\|_\infty.
\]

On an entire certified parameter cylinder, the remaining coordinates are
the unique fixed point of

\[
w=(I-P_N)F(p+w).
\]

This reconstructs the central functions exactly from finite coordinates
when the stated self-map and contraction bounds hold. It requires no
inverse-rank Lipschitz assumption and no positive lower central curvature.
However, no numerical cutoff, capturing endpoint box, full certified
cylinder, or resulting numerical N has been supplied. The result is
therefore not counted as a solution to the first requested problem.

Proof: entry/Finite_Core_High_Coordinate_Reduction.md. Independent review:
decoder/Finite_Core_High_Coordinate_Independent_Audit.md.

There is also a separately audited local consequence around each unknown
original center. Strict boundary-rank and likelihood margins persist in
a sufficiently small repaired C1 neighborhood. A finite projection order
then gives a full contracting cylinder that captures that original center.
Its defining data are finite, but their values, radius and projection order
are unknown and selected using the original center. This local existence
result does not supply the independently prescribed global class requested
in problem 1. See decoder/Local_Original_Centered_Core_Reconstruction.md
and audit/Local_Original_Centered_Core_Root_Review.md.

An additional quantitative result supplies a uniform finite branch count
on any prescribed action interval. The original second-moment budget and
an elementary decreasing Gibbs-weight inequality give
\(|h(y)|<2|y|+8\) and \(Q(0)<76\). Gaussian analytic continuation,
a nonzero curvature reference, and disk zero counting then imply

\[
\#\{\text{occupied components meeting }[-R,R]\}
\le 1+\left\lceil(2R+135)^2\right\rceil.
\]

A sharper logarithmic formula is supplied in the proof. Each actual
support gap contributes two distinct curvature zeros, so the argument
does not assume the support already has finitely many components. This
makes the band count effective at a supplied radius; the radius for
uniform tail entry and the capturing cylinder are still missing.

Proof: tail/Explicit_Compact_Action_Band_Count.md. Independent review:
audit/Explicit_Compact_Action_Band_Count_Root_Review.md.

## 5. The central occupied-risk certificate is complete

Every original occupied action \(u\in[-1,1]\) satisfies

\[
\boxed{r_h(u)<1/5.}
\]

The positive-half exact cover has 419 nodes and 210 excluded rectangles.
Negative actions are handled by reflecting the whole problem, without
assuming an odd optimizer. There are 920,061 certified adaptive phase cells.
The weakest conditional lower bound is

\[
\frac{8613409473700974308719062409}
{51539607552000000000000000000}
=0.16712213931801137\ldots,
\]

exceeding the incumbent by \(0.00019982922221246086\ldots\). Every leaf's
source bound, parameter charge, hash, and phase partition passed the final
audit. The weakest complete inherited root was replayed. Earlier independent
integrand checks are distinguished from this complete-cover audit, which
is not a second independent solver.

The central support diameter is below \(21/20\), and its branch, if present,
has slope below \(8/51\). **Central nonemptiness is still not proved.**

Proof: decoder/Central_Occupied_Risk_Cap_020.md. Complete audit:
audit/Complete_Risk020_Cover_Independent_Receipt.json.

An exact obstruction prevents repeating one failed route: the old factor
model has an ordered profile already avoiding the entire central mask.
Even complete order and copy consistency leaves its improved method ceiling
at \(0.1630124150482633\ldots\), below the incumbent. The witness and bounded
branch pilots are in decoder/Empty_Support_Ordering_Continuation.md and
its independent audit.

## 6. The original value bracket has not changed

The strongest retained unconditional original bracket remains

\[
0.16189702343879567<J_*<0.166922310095798897.
\]

The exact lower endpoint is
\(8344109051872474724908856159/51539607552000000000000000000\);
the upper endpoint is \(166922310095798897/10^{18}\).
The \(0.167122\ldots\) value above is a lower bound under an excluded
predicate, not an unconditional lower bound. No better feasible original
policy is claimed in this round.

## 7. Literature, earlier ideas, and remaining work

The additive ledger literature/Primary_Literature_Bridges_and_Route_Ledger.md
preserves earlier routes and adds the new ones. The unchanged Round44
archive remains the cumulative dependency. Earlier failures and superseded
constants have not been deleted or silently turned into assumptions.

Concentrated-source Poincaré and MMSE results were checked with their actual
hypotheses. Transferring a source Poincaré inequality to an arbitrary
disconnected action law would have been circular. The collapse and global
comparison arguments above supply the missing regularity. Weak-source
asymptotic linearity and special affine team results were not imported as
exact canonical optimality theorems.

A recent transport preprint was checked against its actual statements. A
negative exact Hermite-mode calculation conflicts with a reported numerical
local-linearity threshold; the derivation and rational receipt are preserved.
This is a limited mathematical audit, not a blanket judgment of that paper.
Third-party full PDF/text copies are excluded from the deliverable archive;
source identifiers, hashes, and derived notes remain.

The historical real-phase Fredholm and forward-rank architecture is retained
in literature/Historical_Round25_Fredholm_Chart_Route_and_Current_Gates.md.
Its earlier asserted microscopic entry is not imported through the old
classification. The new entry chain supplies stronger justified inputs;
central reconstruction and effective chart certification need their own proof.

The decisive obligations are a concrete finite central class with verified
original-optimizer capture, followed by a comparison covering every original
competitor. Exact original tail matching is now established, but it leaves
the central function as input until that class is instantiated. The tail
theorems do not supply the unrestricted comparison.

A final exact obstruction clarifies what the comparison must control.
At the canonical parameters, one exactly specified affine mutual best
response has a globally positive quadratic frozen-decoder cost gap and
a coercive second variation in every regular direction. Nevertheless,
changing only an escaping source tail and adjusting the decoder produces
strict descent while the encoder L2 distance tends to zero. The exact
Bayes regret identity isolates an output-density and nonlinear-kernel
remainder that stays of full quadratic size along these perturbations.
The regular-direction Hessian therefore does not furnish a uniform
second-order expansion on the unrestricted L2 neighborhood.

This rules out a stronger local-sufficiency shortcut at a fixed reference.
It neither targets the nonlinear incumbent nor disproves certificates
that retain the full remainder or use proved weighted-tail restrictions.
The construction and independent review are
global/Coercive_Gaussian_Hessian_and_Nonlocal_Tail_Descent.md and
audit/Coercive_Hessian_Tail_Descent_Root_Review.md.

## Verification and preservation

Independent review means separate derivations or calculations within this
research session, not external peer review or proof-assistant verification.
Directed certificates, floating proposal searches, and shared-implementation
replays are distinguished in their receipts.

The cumulative archive contains the unchanged Round44 archive, all new proofs,
code, directed receipts, and failed experiments, with a member hash manifest.
The small checkpoint omits the large cover tables and does not replace it.
