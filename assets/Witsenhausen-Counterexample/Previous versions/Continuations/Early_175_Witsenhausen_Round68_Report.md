# Witsenhausen continuation — Round68

1 October 2026. Canonical parameters: X is Gaussian with variance 25,
independent observation noise has variance 1, and the control coefficient
is 1/25. No symmetry restriction is imposed.

**Neither original goal is solved.** The exact containing family is still
impractical, and no unrestricted minimizing policy or all-competitor
optimality certificate has been identified. This continuation gives a
smaller exact containing family, a small unrestricted lower-bound
improvement, a direct original-policy covariance exclusion, and larger
complete conditional covers. Numerical searches are distinguished from
directed certificates below.

## Unrestricted cost interval and the earlier apparent contradiction

Under the retained original transfer foundations, the accepted interval is

\[
\frac{2091684599009035541349352321}
 {12884901888000000000000000000}
\le J^\star\le
\frac{57354069026673583580852337349}
 {343597383680000000000000000000}.
\]

Outward decimal endpoints are

    0.16233609050271998014839306481493016
    0.16692231009561098058723244277352933.

The remaining gap is

    4727439159297907434608826367 /
    1030792151040000000000000000000,

approximately 0.004586219592891. The upper is unchanged. The lower rises
by exactly 3/2500000000=1.2e-9 from Round67. This gain is rigorous within
the retained proof chain but far too small to close the gap.

The earlier lattice lower bound near 0.169842 concerns a restricted family.
The correct relation remains

    L_all <= J_star <= U < L_lattice <= J_star_lattice.

There is no contradiction. The feasible upper policy's terminal action
difference in lattice units is 927/65, not an integer. Neither a lattice
lower bound nor a testing-family ceiling is an unrestricted lower bound.

## Exact containing family: about 63 times fewer coordinates

The previously deferred reconstruction interface at B=200000000 is now
closed, under the same retained original structural hypotheses. The
conservative coordinate count decreases from 6*10^22+250001 to

\[
\boxed{952560000000000250001}.
\]

The changes are concrete: local polynomial degree 41, Bernstein ellipse
parameter 15, centered moment coefficient 92000, lower support
offset 280000, and central radius H=63B=12600000000. The central degree
is N=6H²=952560000000000000000. The conservative extra allowance remains
250001 coordinates. A literal count permits a slightly smaller extra
allowance, but the stated theorem uses the conservative number.

The proof rechecks the complete-cell moment integration and the ellipse
fit that Round65 explicitly left unresolved at this smaller cutoff. It
retains complete source cells, observation tails, remote carriers and
all shared-observation cross terms. The Round66 total W2 tilt evaluator
transfers to the changed explicit admissible geometry domain times the
full tilt cube. It is not a total evaluator on arbitrary incompatible
geometry, and no practical running-time claim is made.

Verification: 66 producer rational gates and 22 historical bindings;
separate analytic review, 60 independent scalar gates and 224-bit interval
checks. The old regularity, monotonicity, contact and remote-tail
foundations remain inherited premises.

Proof and audit:

- `round68/structure/Adaptive_Entry_At_2e8.md`
- `round68/audit_structure/Adaptive_2e8_Independent_Audit.md`

This is a meaningful reduction of the established family, not a practical
solution of the first goal.

## Directed refinement of the retained score envelope

The octic polynomial coefficients and score identities are unchanged.
The new integration uses the exact Gaussian integral of the semiconvex
chord remainder, rather than its maximum over each bin. Directed runs
use 100000 bins at 200 bits and 120000 bins at 260 bits. Both retain the
complete Gaussian observation tail.

The accepted strict rational gates are

    C_score <0.006216185,
    Gamma <28.800314.

The smaller rounding allowance improves the inherited1014-domain lower
ledger by (28.80035-28.800314)/30000=1.2e-9. Independent checks reconstruct
the polynomial identities, exact tail majorant and full lower-ledger
arithmetic. A second reviewer checks the semiconvex argument, uses exact
Sturm isolation at six endpoints including multiple-root branches, and
checks 16 sag bins through independent monotone-density brackets.

The two full meshes share their producer implementation; they are not
two independently implemented full quadratures. Interval lower endpoints
are never interpreted as lower bounds on the true score integral or
Gamma. Only the rational upper gates enter the ledger.

Proof and audit:

- `round68/score/Refined_Gaussian_Integration.md`
- `round68/audit_score/Independent_Score_Integration_Audit.md`
- `round68/root/Refined_Score_Global_Ledger_Receipt.json`

## A direct original-policy covariance exclusion

For U=T(X), Y=U+Z, define

\[
C=\mathbb E[XU],\qquad
Q=\mathbb E[\operatorname{Cov}(X,U\mid Y)^2].
\]

The retained necessary condition at an unrestricted optimum is

\[
Q+C^2/25\le C.
\]

An explicit 92-source-cell action mask now has a directed contradiction:

\[
C\ge24.9917,\qquad
Q\ge\frac{7734774817}{549755813888}>0.014,
\]

whereas optimality would imply

\[
Q\le\frac{20743111}{2500000000}=0.0082972444.
\]

The margin exceeds 0.00577. The mask permits action deviations 3/40,
four large transitions moving within source bands of halfwidth 1/1000,
and arbitrary actions on both source tails beyond |X|=30. The complete
denominator includes those tails. A positive source-pair formula supplies
the lower numerator; omitted pairs and observation tails have
nonnegative contributions. No 950-times-action-error transfer is used.

The final action mask is translated by 11/100 so that its mean interval
contains zero. Its elementary second-moment lower is below the retained
original cap. A control-plus-elementary-MMSE lower is only about 0.1399582,
so those particular scalar/objective tests do not exclude the mask.
This does not assert that every stronger cost oracle would fail or that
a competitive policy exists inside the mask.

Two corrections were made before acceptance: the original unshifted
mask was already excluded by mean zero, and the exploratory distortion
rounding 4.173 was below 25U. The final certificate uses the safe exact
budget 4.1731. Both 160-bit and 220-bit producer runs agree exactly after
these corrections.

The historical finite path 9055 supplies a center only. This is **not**
an exclusion of that path from the old concavity-based source cover.
A complete cover by these new original masks has not been constructed.

An independent implementation uses exact rational Gaussian CDF bounds,
Decimal exponential enclosures, different fixed-point scales and 4800
observation panels. It proves Q > 0.013713, still above the phase upper,
with a strict margin greater than 0.0047. A centered monotone member of
the final mask also meets the covariance, second-moment and effort caps
jointly; total-cost feasibility is not asserted.

Proof: `round68/covariance/Original_Covariance_Mask_Exclusion.md`.
Independent review: `round68/audit_covariance/Original_Tube_Independent_Audit.md`.

## Conditional covers and common-field computation

The final complete four-anchor posterior cover has 4320 boxes. Without
the surrogate budget, 91 rectangles exclude 131 leaves. An aligned
270-box whole-surrogate screen first raised the combined count to 2070.
The completed fine screen now uses 550 exclusion rectangles and excludes
**3287 of 4320 leaves**, leaving **1033**. All 131 posterior-only exclusions
are contained in that final set. Every box is excluded or retained
exactly once; retained boxes are not asserted to be feasible.

Both 200-bit and 260-bit producers pass. An independent sparse
last-three-label oracle replays all 4400 factor minima through 112649900
transitions, checks their literal historical-table path sums, and verifies
the exact cover. These results concern the finite 88-source, 993-label
cell 5 model with its retained old-surrogate cost at most 103/625. That
surrogate is distinct from the posterior-variance moment used in the
score inequality. No unrestricted original-source posterior cover or
whole-cell objective lower follows.

The exact resource-class screen also now excludes **18 of 35 classes**:
q=-22,...,-13 and q=5,...,12. The remaining 17 are q=-12,...,4. The
weakest exclusion is q=5, with surrogate lower approximately
0.1648894043974, strictly above 0.1648. Independent reverse-suffix
dynamic programming checks all 35 resource minima without using the
producer's prefix bounds, and 280 fresh whole-factor minima and witness
paths are checked. The posterior and resource screens are separately
valid sublevel covers; no uncomputed Cartesian-product exclusion is
claimed.

The fixed-field barrier path has full surrogate cost approximately
0.17026164, above 0.1648. It therefore obstructs only the weaker
additive-budget formulation, not the full-surrogate method. This scope
correction is retained explicitly.

Full pair-local fields, entropy-smoothed resource oracles, whole-factor
consensus, and a normalized hybrid were implemented. The completed
directed shared-field certificate improves the full conditional cell 5
bound from

    180727082341/1099511627776 = 0.16437032385601924...

to

    180816188956/1099511627776 = 0.16445136585025466...,

an improvement of 89106615/1099511627776, about 0.000081042. The worst
class is q=-1. The proof covers all 35 resource classes: 18 have surrogate
lower bounds above 0.1648, and the other 17 have directed hybrid witnesses.
The resulting common bound remains below the 0.1648 target.

The certificate retains exactly the Round66 balanced nodal base field
and its directed tables, adds a frozen pair-dependent field correction,
and fixes the whole-factor weight at 9/10. Arb encloses all new Gaussian
coefficients; outward interval operations enclose the signed pair and
triple corrections; integer resource and factor oracles verify the final
witnesses. The observation test vanishes outside [-20,20], and source
tail credits remain in the whole-factor portion.

A failed prefix-field initialization suffered catastrophic floating
cancellation and is quarantined. Stable base-plus-correction fields and
per-panel large-component balancing restore the archived initial value
before further optimization. Weaker new numerical diagnostics do not
replace stronger retained certificates.

Final production receipt: `round68/fields/Directed_Hybrid_Complete_Cell5.json`.

Independent review checks all 397200 inverse-Gaussian coefficients by a
different Taylor/Cauchy construction and all 400 exact-balance panels.
An alternate long-double outward implementation checks every one of the
17667 pair and 381395 triple integer floors. Separate reverse dynamic
programming checks the 17 signed-cost resource minima, 136 factor minima,
and the full 35-class join. Selected exact-Arb checks also confirm that
some zero contributions were conservatively rounded to -1; this only
weakens the lower bound.

No floating master value, resource-class search result or conditional
hybrid value changes the unrestricted cost interval stated above.

## Literature and historical continuity

All 8167 members of the verified Round67 archive are preserved unchanged
in the new checkpoint archive. The recovered archive hash is
`c1325ef894b99b8517c340d54f081b0da6734ba0157557ecb555fb58a2e3b2fd`.
Targeted historical searches prevented retained compactness,
threshold-decoder, density-floor, posterior-transport and residual-resource
arguments from being presented as new theorems.

The new finite-extendibility note checks the relevant primary de Finetti
and causal-inflation hypotheses. An exact finite parity obstruction shows
why exchangeability of whole experiments does not enforce common-policy
consistency. The valid full response-table construction is retained work
and remains large. The withdrawn non-signaling team theorem is not used.

The root also reopened the recent transport, low-power and
change-of-measure records and retained the earlier scope qualifications.
These were targeted checks, not an exhaustive rereading of the literature.
Primary URLs and exact limitations appear in:

- `round68/literature/Finite_Extendibility_Scope_And_Replica_Obstruction.md`
- `round68/root/Primary_Literature_Continuity.md`
- the unchanged `round67/literature/Primary_Source_Scope_Audit.md`.

## Remaining obligations

1. A practical exact family requires substantially stronger original-only
   central structure or much earlier effective tail entry. The new
   roughly 9.53e20-coordinate family does not meet that requirement.
2. A global solution requires exact minimizing outer data and an
   all-competitor proof. Neither a necessary-condition mask exclusion nor
   an improved conditional proxy cover supplies that proof.
3. The numerical shared-decoder methods still require complete directed
   covers, all original source/action transfers, and closure of the
   remaining cost gap. Additional optimization iterations alone are not
   a certificate of any of those steps.

The receipts record analytic premises, exact arithmetic, directed
computations, independent reviews and floating diagnostics separately.
No full-history machine formalization is claimed.

The complete history archive exceeds the 512 MiB individual-file limit.
It is delivered in two binary parts with an external SHA256 manifest and
a Python reassembly script. Place both parts, the manifest and script in
one directory and run `python Witsenhausen_Round68_Reassemble.py` to
recover the single full ZIP. The archive preserves all earlier members;
splitting changes only its delivery format.
