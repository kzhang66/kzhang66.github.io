# Witsenhausen continuation — Round65

**Neither original problem is solved.** The practical containing-family problem
and the exact unrestricted global-optimizer problem remain open in this work.
This checkpoint records new proved steps, an actual improving encoder, and
failed approaches without promoting a restricted certificate to a global one.

The canonical parameters remain X~N(0,25), independent Z~N(0,1), K=1/25,
with J(T)=K E(T(X)-X)^2+MMSE(T(X)|T(X)+Z). No optimizer symmetry is assumed.

## Exact unrestricted ledger

    0.16228847250612350317326587603505079 <= J* <= 0.16692231009563098058723244277352933.

The exact lower is `8364284183179147270393549909/51539607552000000000000000000`. The new exact upper is
`57354069026680455528525937349/343597383680000000000000000000`. The remaining gap is at most
`0.00463383758950747741396656673847853`. The lower endpoint is unchanged.
The upper decreases by exactly the certified amount 7*10^-19. This tiny gain
does not materially close the global gap.

The earlier lattice-bound conflict remains resolved: a lower bound for
translates of the spacing6.5 lattice is not an unrestricted lower. The new
encoder's terminal-level difference in lattice units is927/65, not an integer.
Thus L_all<=J*<=U_new<L_lattice<=J*_lattice is consistent.

## An actual improving encoder and a larger convex inner problem

Move only the two terminal actions from plus/minus46.4 to plus/minus46.35.
Every source cut, all292 slopes, and the other290 intercepts are retained.
Using the exact old complete Bayes decoder, a directed calculation proves
that the conditional action derivative exceeds0.14 throughout the entire
movement interval on each sign. Integrating it and charging both Gaussian
observation tails gives J_new<J_old-7*10^-19. The changed source probability
is about1.04*10^-16. This proves the old incumbent was not stationary after
terminal actions were released; it does not identify the new optimizer.

The associated bounded law class now allows all13 masses to vary between
half and twice their reference masses and allows every atomic or continuous
profile in11central bins plus the two inward terminal intervals. With65bin
moment coordinates and12mass-transfer coordinates, the full functional
J+2304||z||^2 is strongly convex. All posterior components, gap columns,
transport-potential offsets, endpoint atoms and observation tails are included.

At the explicit tilt a=g/4608, the unique convex inner minimum lies between
0.16692200446524181213 and0.16692231009563098129, a width below3.06*10^-7.
This applies to the entire stated mass/profile class, not just a tiny moment
box. Its reference upper is the old incumbent, so it is quoted separately
from the improved unrestricted upper above. No outer stationarity equation
has been certified, and this bounded class has no proved unrestricted capture.

See the two notes and exact new encoder in `round65/outer`, the independent
functional audit in `round65/nonlinear`, and root's isolated directed replays.

## Total exact reconstruction without a moment-boundary promise

For an independently defined compact convex class C with affine z, suppose
A(mu)=J(mu)+||z(mu)||_G^2 is strictly convex. Define

    mu_a=argmin_(mu in C) [A(mu)-2a^T Gz(mu)].

Every class-global optimizer is mu_a at a=z(mu). Completing the square proves
this directly. The reconstructed law is feasible at every input, and the
outer value Phi(a)=||a||_G^2+min_C[A-2a^TGz] obeys

    J(mu_a)=Phi(a)-||z(mu_a)-a||_G^2,
    J(mu)>=Phi(a)-r^2 whenever ||z(mu)-a||_G<=r.

Applied to the OLD four-seed original-containing carrier/head class, the
new uniform convexifier, compact graph and dense feasible family give a
terminating whole-law evaluator at every computable seed/tilt input. No exact
moment-body membership test or interior-moment promise is needed. An explicit
W2 error modulus turns certified objective approximants into law approximants.

This closes an evaluator gap, not the requested practical result. The count
for this total chart remains ceil(6 exp(300))+5. A separate original-entry audit now reduces the adaptive containing count
from6*10^28+250001 to6*10^22+250001. The totality theorem has not been silently
transferred to that different adaptive family. Neither chart is practical,
and no minimizing outer input has been identified.

## Original-only information and a sharper curvature argument

The R64 large-negative-index bridge laws can satisfy a very low cost while
failing first-controller optimality badly. With bridge mass at mostexp(-3B^2),
B>=10000, every action in the positive bridge has frozen-decoder regret above
B^2/10 relative to action zero. A feasible modification improves total cost
by more thanepsilon B^2/20. Thus that rank obstruction does not apply unchanged
to a class enforcing actual best-response conditions. A practical rank bound
for the remaining class is still missing.

A separate new Gaussian-channel lemma uses the support gap to obtain
h'>=(h-a)(b-h), then integrates inverse posterior levels. Retaining the positive
transition curvature replaces the old crude lower-noise subtraction. For gap
length at least100 and midpoint crossing at least2below the upper endpoint,
the clipped risk has r''>=2-eta, eta<10^-6. Explicit upper-field and complete
Gaussian-tail debts restore the actual full posterior. This removes the old
exp(25) requirement from the curvature step.

The curvature lemma alone gives a conditional implication at action scale
400000. A separate, completed audit now lowers the ACTUAL original full-band
and connector onset from10^12 to2*10^8. It replaces the coarse logarithmic
crossing estimate, preserves the strong early slope, uses the correct new
forward-field constant160000/b^2, substitutes the stronger existing contact
envelope, and uses an exact negative-tilt moment inequality in the connector.
All seven connector interfaces and complete future-source bounds are checked.

The downstream adaptive construction starts at10^9, respecting the separate
centered-moment theorem. Its corrected scale90000 and support offset270000
fit the existing M=10^6 class; the degree40 ellipse still fits its analytic
disk. The first ten cells fit inside the central radius10^11. The result is
an exact containing reconstruction with at most

    6*10^22+250001 real coordinates,

and full response squared norm below.654, under the retained original
structural premises. This reduces the central degree by a factor of one
million, but it is still far from practical. The remote carrier starts at
exp(150) as before; its independent contraction onset has not been lowered.
See the new original-entry audits and `round65/outer/adaptive_onset`.

## A complete conditional cover and a nearly exact risk representation

For the inherited fine899 proxy leaf at surrogate cost<=0.1648, ordered
cluster membership partitions all competitors into630cells. Exact factor
bounds and independently replayed interval exclusions leave15cells. There
are still about2.05*10^42 ordered action vectors inside them;15cells is not
15candidate policies. The independent audit makes32,433 historical-oracle
calls, including every retained-label minimum marginal. Another150integer
DPs certify centroid resource bounds.

This improves that whole proxy leaf to11278870495/68719476736. The other1013
leaves are retained, and the phase minima that determine the unrestricted
lower endpoint remain unchanged.

The inherited R37 ordered-window theorem retains every cluster's internal
risk and neighboring cluster interactions. On every law in all15cells,
independent directed calculations now bound its deficit from the complete
88-source core MMSE by

    1761231529407/10^18 <1.762*10^-6.

All observation tails are included. Original source tails remain a separate
transfer obligation. The theorem is inherited; its uniform applicability to
this newly certified cover is the new result. The functional still needs to
be minimized over its within-cluster laws; small approximation error is not
a lower bound on that minimum.

## Why the previous local tests stalled

For instrument component i seeing only a local action statistic Z_i, exact
weighted projection leaves at least

    sum_i integral E_pi[p_i Var_pi(h_u | Z_i)] dy

under an adverse policy mixture. A rigorously checked ordered five-source,
two-policy example has a strict pair-local game gap greater than1/250000.
Frozen fluxes have a separate strict gap even on arbitrarily small translation
neighborhoods. More observation panels cannot remove these information losses.

Adaptive fluxes nevertheless improve useful restricted lower bounds. Floating
mixture games, failed translation-equivariant repairs, exact panel integration,
and directed restricted results are preserved separately in `round65/path`.
No fixed-law recovery or conditional-cell experiment is called unrestricted
optimality. Additional accepted path results, if any, are recorded in the state
and the accompanying path certificate note.

## Literature and verification

The full Zhu preprint PDF became accessible in this pass. Its asserted
oddness/connected-support attribution, quartic threshold, and cheap-control
binary-optimality claim were checked against the retained primary references
and explicit counterchecks. None supplies the missing canonical certificate.
The targeted literature audit and earlier successful and failed strategies
remain preserved; this is not a claim of exhaustive literature coverage.

All6,519members of the R64 archive are retained byte-for-byte. New receipts
bind proofs, exact policies, tables, scripts and dependencies. Selected checks
are replayed from a fresh archive extraction; the expensive full-posterior and
cover replays have separate receipts. Independent mathematical audits are
not machine formalization. Historical structural premises retain their stated
scope. The exact unresolved outcomes remain a practical original-containing
class and an identified optimizer with a proof against every original competitor.

## Executed common-decoder certificate on a full conditional cell

The strongest accepted path result this round covers every ordered action
vector in cell11 of the exact15-cell cover. Its complete88-source core effort
plus common-decoder MMSE is at least

    5810981633741/35184372088832 = approximately0.16515803149960107.

The test uses candidate-adaptive adjacent fluxes, set to zero outside[-20,20].
Within each observation panel, inverse likelihoods are integrated using the
exact erfi primitive. Directed interval arithmetic and integer dynamic
programming minimize over the entire saved action mask. The independent
200-bit audit uses a different source-nodal factorization and Bellman recurrence
from the producer's120/180-bit edge-linear factorization. It counts all88
source efforts exactly once and needs no conditional resource penalty.

Zero test outside the observation window is a valid whole-risk lower, with no
missing risk-tail subtraction. The absent original source tails are a different
issue: this remains a finite-core conditional certificate. It is not a proof
that the old surrogate S has no points in this cell. The valid future use is a
conditional lower on the common objective inside the old sublevel cover, joined
with its complementary old-surrogate bound and full original transfer. This
one cell does not determine the weakest phase minimum, so the unrestricted
lower endpoint remains unchanged.
