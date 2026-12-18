# Witsenhausen continuation — Round64

**Both original goals remain unresolved.** This round substantially reduces
the exact containing-family size, proves a quantitative obstacle to a generic
central convexification, and strengthens the global lower through exact
sublevel exclusions. It does not identify an exact unrestricted optimizer.

The canonical problem is X~N(0,25), independent Z~N(0,1), K=1/25, and
J(T)=K E(T(X)-X)^2+MMSE(T(X)|T(X)+Z). No optimizer symmetry is assumed.
The action-law formulation uses monotone quadratic transport.

## Current unrestricted bounds

    0.16228847250612350317326587603505079 <= J* <= 0.16692231009563098128723244277352933.

- Lower: `8364284183179147270393549909/51539607552000000000000000000`.
- Upper: `2294162761067218230761764237/13743895347200000000000000000`.
- Gap: at most `0.00463383758950747811396656673847853`.
- Gain over Round63: `877603081640635281/549755813888000000000000`.

The complete 1,014-domain cover is retained. New accepted leaf lower bounds
come from exact exclusions of low-cost ordered assignments. A forward/backward
algorithm first proposes forbidden label intervals. Independent replays using
the inherited forward dynamic program prove the interval exclusions; the new
backward implementation is not needed as a premise of these accepted gains.
Every failed proposal and unrecovered multiplier trial is kept separate.
The final join uses the inherited full-source and action-rounding transfer.
The upper policy and its complete tail accounting are unchanged.

The earlier apparent lower/upper conflict still has the same resolution:
the lower near 0.169842 concerns only translates of the spacing 6.5 lattice.
The feasible upper policy is outside every such translate. That restricted
lower is not an unrestricted lower.

## Problem1: a much smaller, still impractical containing class

Under the retained original-tail structural premises, every unrestricted
optimizer has an exact finite-data reconstruction using at most

    6*10^28 +250001 real coordinates.

The previous count was ceil(6 exp(300))+5, roughly 10^131. Instead of placing
one global polynomial over the huge tail entrance, the new construction
fixes each intermediate band's cumulative mass and uses 41 clipped local
moments there. Fixed cumulative masses eliminate finite-gap CDF directions.
A full-posterior concentration bound handles the near-anchor intervals;
the exponentially rare connectors need no further moments. The infinite
tail retains its previously proved narrow convex reconstruction.

There are fewer than 2,500 intermediate intervals per sign. Their complete
response contribution is below 10^-15 in squared norm. Combined with the
central and infinite-tail estimates, the full squared response norm is
below 0.654, proving strict convexity and uniqueness inside each nonempty
finite-data fibre. No unknown function is supplied as an input.

The remaining central interval is enclosed in [-10^14,10^14]; the current
proof uses degree 6*10^28.
That count is not practical. The new result does not include an executed
inner minimization at that dimension or an identification of its outer data.
See `round64/practical/Adaptive_Intermediate_Band_Moments.md` and its
independent audit under `round64/foundations`.

A separate direct-entry construction removes the old two entry labels:
four bounded carrier coordinates suffice. It also proves a compact joint
outer graph and converging value bounds for the old head/carrier class.
It does not prove a computable exact minimizing law, global uniqueness,
or automatically extend that outer theorem to the new adaptive charts.

## Why generic central convexification cannot be made small

For each R>=120000, the new construction gives one centered law supported
in[-R,R], with cost below 0.167, whose mixture Hessian has at least

    floor(R^2/(720*pi))-2

independent negative directions. Rare far atoms keep the source transport
curvature bounded while a tiny positive bridge permits the signed density
directions. A complete observation-tail calculation preserves the negative
MMSE curvature. This quantifies the older rare-ladder obstruction.

Any scheme making the entire bounded strict-cost sublevel convex on affine
moment fibres needs at least that many coordinates, even if its affine
statistics are chosen after seeing the reference law. At R=10^14 this is
more than 4.4*10^24. This does not rule out a small class based on additional
properties of original optimizers, or arbitrary nonlinear coordinate fibres.
It identifies why that additional original-only information is necessary
for this route. See `Quadratic_Negative_Index_In_A_Fixed_Action_Box.md`.

## Problem2: complete common-posterior tests, with their remaining gap

For finite source masses, a connected path of antisymmetric likelihood
tests recovers the full common-decoder MMSE at each fixed action vector.
Its expansion contains neighboring and distance-two terms, including a
positive cross term essential for completeness. Coefficients may depend on
the adjacent candidate actions; exact minimization then uses a dynamic
program retaining two consecutive actions. No source-phase genie remains
in the fixed-law representation.

The normalized exact coefficients have uniform bounds 2AP and Lipschitz
constant 8A²P for actions in[-A,A] and total massP. This supplies an explicit
finite observation approximation. The complete 563-mass source model and
an action grid of width 1/40 have total inherited transfer debt

    2094224672706335080841/11258999068426240000000000
    = approximately 0.00018600451603.

That full global grid problem has not been minimized. Fixed-policy recovery
does not allow exchanging the minimum over actions and the maximum over
shared tests. Executed floating games expose substantial losses: a broad
frozen-coefficient game has ceiling about 0.124688; even a stabilized frozen-
flux game in a ±0.1 action tube has ceiling about 0.164441. Its constituent
policies have appreciably higher true finite-core costs. These are relaxation
diagnostics, not original bounds or counterexamples to the path identity.

The retained two irrational shifts are also complete, but a new Pell-mode
argument proves that they have no positive coercivity constant on the full
Hilbert complement. A uniform rate would need extra restrictions on the
specific residual class. Smaller complete action cells or richer adaptive
flux tests remain unclosed global steps.

## An executed outer-coordinate certificate

The restricted incumbent-bin calculation now allows 55 moment coordinates
to vary while retaining every continuous or atomic profile inside eleven
bins. All thirteen bin masses and the two terminal atom laws are fixed.
Uniform complete-posterior estimates prove that J+576||z||² is strongly
convex on this class. The existing corrected tangent therefore yields

    J(nu)>=L0+g·z(nu)-576||z(nu)||²,

whose minimum over any coordinate box is explicit. For conditional CDF-
moment radius 10^-5, the certified lower is above 0.16692171649, within
5.94*10^-7 of the retained incumbent upper. The box includes independent
small translations of the eleven profiles; it is more than a single fixed
moment fibre. Directed 100/160-bit calculations include both complete
observation tails and were independently replayed byte-for-byte.

This 55-coordinate result is not a certificate of an outer optimum or
unrestricted containment. A separately checked extension permits ten
independent interior mass changes as well, for 65 coordinates in total.
Interior masses range from half to twice their reference masses; the two
terminal atom laws remain fixed. All ten gap-response columns and the
global transport-potential offsets are included. Its convexifier is 2048.
At reference-normalized coordinate radius 10^-5, its lower is above
0.1669208754779514, within 1.435*10^-6 of the incumbent upper. This is an
executed bounded neighborhood certificate, not a global optimizer.
See `round64/evaluator/Uniform_Posterior_Convexification_And_Outer_Box_Oracle.md`
and `round64/root/Outer_Box_Independent_Audit.md`.

## Continuity, verification, and exact remaining obligations

All 6,035 members of the Round63 archive is preserved unchanged. Earlier
successful results, rejected approaches, exact policies, and literature
scope audits remain in the cumulative archive. The new literature note
distinguishes classical Bayesian testing and prior R39/R41 calibration
from the new connected-path factorization. Recent primary-source checks
were targeted, not exhaustive; no new canonical optimality claim was
imported from a different parameter regime, density model, PbP theorem,
or low-power asymptotic result.

The analytic proofs have independent mathematical audits and exact or
directed scalar checks. They are not machine-formalized proofs, and the
retained original-tail structural theorems remain explicit premises.
Diagnostic experiments are labeled separately from accepted certificates.

The two missing outcomes are precise: a practical original-containing
family with a usable whole-law evaluator, and exact minimizing data with
a proof against every original competitor. The files do not claim either
outcome has been obtained.
