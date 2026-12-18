# Witsenhausen continuation — Round69

1 October 2026. Canonical model: X~N(0,25), independent Z~N(0,1), U=T(X),
Y=U+Z, and control coefficient 1/25. No symmetry restriction is imposed.

**Neither original problem is solved.** The exact containing family remains
impractical, and no unrestricted minimizing policy with an all-competitor
optimality proof has been identified. This continuation produces a stronger
original-policy exclusion, an additional finite-source-shift exclusion, a new
covariance transfer bound, an energy-constrained total reconstruction, and
audited conditional finite-model improvements. It also proves a concrete
obstruction explaining why merely improving the current risk field cannot
reach the chosen finite-model target at the old mixing weight.

## 1. Unrestricted ledger: unchanged

Under the retained original proof and transfer foundations,

\[
\frac{2091684599009035541349352321}{12884901888000000000000000000}
\le J^\star\le
\frac{57354069026673583580852337349}{343597383680000000000000000000}.
\]

Outward decimal endpoints remain

    0.16233609050271998014839306481493016
    0.16692231009561098058723244277352933.

The gap is approximately 0.004586219592891. No Round69 conditional result is
substituted into this ledger without an original-policy transfer and complete
cover. The feasible upper encoder remains the retained 7236-piece construction,
not an identified optimizer.

The earlier apparent lattice contradiction remains resolved:

    L_all <= J_star <= U < L_lattice <= J_star_lattice.

The lattice lower concerns its restricted family. The feasible upper encoder's
terminal action difference in lattice units is 927/65, a noninteger.

## 2. Stronger original-policy exclusion using first response

Define C=E[XU] and Q=E Cov(X,U|Y)^2. Original optimality requires

\[
Q+C^2/25\le C.
\]

The Round68 original-policy mask has been widened from action halfwidth 3/40
to 31/400, retaining the four moving transition bands and arbitrary actions on
both source tails beyond |X|=30. The new proof obtains posterior-mean brackets
from the signs of complete likelihood numerators. These brackets bound the
frozen decoder risk curvature. The original first-response equation then
forces positive action separation within each narrow action cluster, even
where the older action boxes overlap.

This restores within-cell and within-cluster terms in the positive covariance
pair formula. It uses the first-response equality at source points, rather than
differentiating an encoder through its jumps. The complete Gaussian observation
tail is charged in the curvature estimate; arbitrary source-tail mass remains
in the posterior denominators.

Centering supplies a further useful improvement. Since EU=0,
C=E[(X-lambda)U]. The exact multiplier lambda = 49/100 yields
C>=24.98326, hence

\[
Q\le0.016728790896.
\]

The 160/220-bit producer proves Q>=0.01836590653419989. An independent
rational/Decimal implementation on a finer observation mesh proves

\[
Q\ge\frac{335510353817}{17592186044416}
=0.01907155557416\ldots,
\]

so the independent contradiction margin exceeds 0.00234276. The independent
audit checks 10002 posterior signs and 960000 curvature rectangles, as well as
the source-pair factors, centered covariance bound, integer arithmetic and tails.

The mask-only covariance lower on this enlarged mask is only about 0.01311578,
so that specified older oracle does not exclude it. This comparison does not
assert that every other scalar or objective oracle would fail.

This is an exclusion of one family of **original** policies. The old finite
path9055 supplies its center only. The mask is not a lift of that path's full
concavity-relaxation preimage, and no complete original-policy mask cover has
been supplied.

Proof: `round69/covariance/First_Response_Slope_Mask_Exclusion.md`.
Audit: `round69/audit_covariance/First_Response_Slope_Mask_Independent_Audit.md`.

## 3. A separate finite source-shift exclusion

The retained finite source-warp theorem has now been executed on an
original-policy mask enlarged from the Round68 baseline, with action halfwidth 193/2500=0.0772 and shift t=7/10.
The complete tilted posterior has a positive source-pair regret formula with
two different density denominators. Both denominators retain their respective
full source-tail masses.

The producer proves that the Bayes-regret lower exceeds the maximum permitted
phase slack by more than 1.0007e-6. Root's separate implementation changes the
core integration, tail estimate, Gaussian panel mesh and integer scales; it
independently proves a margin greater than 5.77e-7. The matched infinitesimal
covariance bounding oracle is inconclusive on this mask.

This executes a previously retained finite-amplitude necessary condition.
It is not a new general source-warp identity or a sufficient global test.

Proof: `round69/global_variational/Finite_Source_Shift_Enlarged_Original_Mask.md`.
Audit: `round69/root/Finite_Phase_Independent_Audit.md`.

## 4. A more useful action-error transfer for covariance

For two square-integrable encoders on the same complete canonical Gaussian source,

\[
\left|\sqrt{Q(T)}-\sqrt{Q(V)}\right|
\le50\|T-V\|_\infty.
\]

The proof differentiates sqrt(p)c in the fixed Hilbert space L2(dy), including
the changing observation density. The exact general constant before multiplying
by the source standard deviation is
180^(1/4)+(3/2)315^(1/4)<10. A separate audit verifies the derivative, Gaussian
moments, full-tail integrability and combined source-label transfer.

With a uniform source-label error eta and action error delta this gives

\[
Q(T)\ge\bigl(\sqrt{Q_{\rm proxy}}-50\delta-\eta\bigr)_+^2.
\]

It can remain positive when the older additive 950 delta bound gives no
information. It still requires a genuine coupling with the stated errors;
the old concavity reduction to extreme proxy paths does not supply one.

Proof: `round69/root/Root_Covariance_Action_Transfer.md`.
Audit: `round69/literature/Root_Covariance_Transfer_Independent_Audit.md`.

## 5. Exact reconstruction now permits the density-energy cap

The exact containing family retains the safe coordinate count

\[
952560000000000250001.
\]

The new theorem closes an explicit Round66 gap: its atomic skeleton and
atomic enumeration had infinite density energy, so they could not justify
adding the valid original cap Gamma <= 28.800314 to the total evaluator.

A non-atomic skeleton is now constructed for every previously admissible
geometry, with Gamma<11/4 and EU^2<26. It preserves exact finite source masses,
support guards, complete tails, centering and all moment inequalities.
Piecewise-linear interpolation of the retained transformed CDF A(F) never
increases Gamma. Together with energy-controlled tail gluing and a central
mean correction, this supplies dense computable feasible descriptions.

The retained strong convexity and minimizer modulus therefore give a total
W2 evaluator, relative to its supplied real-number oracles, after imposing the
original energy cap. This uses the same finite
inputs and the same admissible geometry domain. The square-root-Gaussian cell
profile and transformed-CDF identity were already retained in Round44; their
full integration into this evaluator is the new result.

Producer and independent audits check 23 and 26 scalar gates, respectively,
plus the functional and computability arguments. The old smooth negative-index
obstruction still applies to broader energy-bounded competitive classes.
There is no coordinate-count reduction or practical runtime theorem here.

Proof: `round69/structure/Smooth_Energy_Constrained_Total_Reconstruction.md`.
Audit: `round69/literature/Smooth_Energy_Totality_Independent_Audit.md`.

## 6. Conditional finite model: stronger bound and joint exclusions

The complete cell5 lower improves from

    180816188956/2^40 =0.16445136585025466...

to

\[
\frac{180819467193}{2^{40}}=0.16445434738943732\ldots.
\]

The exact increase is 3278237/2^40, approximately 2.98154e-6. All 35 resource
classes are covered. New consensus witnesses and an adaptive pair field supply
the improvement; the worst remaining class is q=-2. Independent checks replay
all 399062 new pair/triple floors, 24 factor minima and three reverse resource
minima, then reconstruct the full join. A separate pair-consensus witness
for q=-1 reaches 180822380365/2^40; its independent audit passes, but q=-2
still determines the complete-cell bound.

Separately, the posterior constraints have finally been combined with resource
constraints, instead of merely intersecting their separately reported counts.
Complete directed partitions for q=-10,-1,4 use 2667 witnesses. Exact threshold
scanning excludes 764 additional (resource class, posterior box) pairs, leaving
14731 pairs in the complete 151200-pair bookkeeping. One extra exact-threshold
leaf is included although discovery conservatively marked it unresolved.

The independent posterior audit checks 5296662 Gaussian floors, 21336 factor
minima and 2667 reverse resource minima. These are joint-pair exclusions;
they do not reduce the unconditional 1033 posterior survivors by 764. The
posterior exclusions do not themselves produce the displayed complete-cell
lower improvement.

The full calculation remains conditional on the retained finite 88-source,
993-label cell5 model. It neither covers the other original reduction cells
with this stronger objective nor supplies the missing original transfers.

Audits: `round69/audit_hybrid/Hybrid_Improvements_Independent_Audit.md` and
`round69/joint_cover_audit/Joint_Cover_Independent_Audit.md`.

## 7. A proved obstruction changes the next numerical step

The q=-2 frozen-table lower is attained to within one unit of 2^-40 by a
single consistent finite path. Pair-consistency constraints cannot remove
that actual path. Its old surrogate, including the inherited tail credits,
is exactly 45155641801/274877906944.

An independent directed calculation encloses its actual common-core Bayes
cost, including the complete observation line. The finer enclosure is
approximately [0.16686602423446,0.16688128686892]. Consequently even replacing
the common-field risk by exact Bayes risk cannot make the retained hybrid
reach 0.1648 at any old-surrogate weight a>=0.8. The producer's necessary
weight upper is below 0.798647. Root independently confirms the entire a>=0.8
obstruction using an explicit rational bin decoder and complete tails.

This is a ceiling for that retained mixture on that feasible finite path,
not a ceiling for arbitrary stronger methods and not an upper bound on the
original Witsenhausen optimum. It explains why further tuning at weight 0.9
cannot achieve the chosen target.

Substantial weight changes and adaptive field directions were then executed.
They exposed different low-valued paths. Five successive directions at
weights 0.7 and 0.75 reached diagnostic lower values 0.1527024357 and
0.1559261523. A full 7,066,800-coordinate field run at weight 0.75 completed
350 iterations and reached 0.1565328371. A reduced perspective search reached
0.1627101530. None improved the accepted conditional bound. These are finite
search outcomes, not method ceilings. The full-field perspective
parametrization was already used in Round68. Its reuse and the reduced-direction
concavity explanation are explicitly attributed to that history.

Proof: `round69/path_diagnostic/Exact_Finite_Path_Risk_And_Hybrid_Obstruction.md`.
Independent decoder check: `round69/root/Path_Weight_Ceiling_Independent_Audit.md`.

## 8. Literature and unresolved obligations

Primary-source checks preserve the previous Wu–Verdu transport/analyticity,
Ajorlou–Jadbabaie regime qualifications, LoPE low-power distinctions, and
the Telsang and Zhu theorem-scope counterchecks. Additional 2026 vector-transport
and information-state DP sources were inspected where accessible. Their
high-dimensional, person-by-person or distribution-valued conclusions are
not imported as scalar exact optimizer theorems. The ICC2026 vector paper's
full theorem text was not retrieved. This is a targeted continuation of the
source ledger, not an exhaustive literature claim.

Detailed source URLs and model comparisons are in
`round69/literature/Expanded_Primary_Literature_And_Model_Scope.md`.

The decisive missing steps remain:

1. Original-specific structure giving a practical independently specified
   exact family, beyond the current enormous coordinate bound.
2. A complete original-policy global comparison, rather than exclusions of
   selected masks or lower bounds for one conditional finite model.
3. A verified minimizing policy and a certificate matching its feasible cost.

The archive preserves all earlier work and precise scopes. Packaging checks,
numerical receipts and independent mathematical reviews do not constitute a
fresh machine formalization of the full historical proof chain.
