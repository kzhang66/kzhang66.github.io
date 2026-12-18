# Witsenhausen Continuation24

NEW research record, 14 November 2026, America/New_York.
Both original exact optimizer goals remain open. The unrestricted rational
endpoints are retained from C23 without alteration.

## 1. Retained original result and what is newly certified

For independent X~N(0,25), Z~N(0,1), k=1/5, the retained outward bracket is

\[
0.163196961614766867390220617032603649075613151329863420760672
\le J^*\le
0.166922310095540647682618268095949385585301011016935079326852.
\]

The exact rational endpoints are copied from C23 into the new accepted-results
JSON. The separate C23 lower archive remains the complete numerical lower
certificate. C24 does not claim another full foundation replay or a stronger
unrestricted endpoint.

C24 closes the earlier 1e-3 certification-width target for a strictly broader
restricted family. It also proves two concrete obstructions to proposed
global-proof shortcuts, excludes a class of exact policy representations,
and fills a readable proof gap in the inherited lower certificate. These
statements are distinct from solving the original optimizer problems.

## 2. All translated step-six lattice laws, including infinite support

Let W6 be the infimum of the original complete Gaussian cost over every
measurable encoder/decoder pair whose output lies in c+6Z for some real c.
The law may be asymmetric, have arbitrary real probabilities, and have
countably infinite support. Then

\[
0.181707352617838\ldots\le W_6\le0.182624627341,
\]

with exact rational interval width below 0.000917275, hence below 1e-3.
The conditional-source lower is exactly 109024411570703/600000000000000.
The original-source lower is this number times an exact downward rational
enclosure of Pr(|X|<=40), recorded in the JSON and component receipts.

The proof first conditions on the complete source event |X|<=40. It centers
the output, rounds its lattice phase with a paid 1/10000 source-cost debt,
then clips the two action tails to endpoints outside the source range.
Clipping decreases source error pointwise. It does not have to decrease
channel risk: the lower relaxation discards all risk involving the clipped
endpoints and retains the original interior submeasure. This admits every
countable lattice law into a finite 17-site lower problem.

Supporting source lines and concave binary risks reduce all continuous
probability cells to ordered CDF vertices. An exact concave homogeneous
binary interpolant has a Monge transition matrix. Retaining its integer
numerators avoids entrywise rounding that could destroy this property.
The recurrence consequently uses O(d N^2 log N) time per phase rather than
the previous O(d N^3), while covering every ordered path.

The executed certificate uses 1200 CDF bins and all 31 nonnegative phase
values, with reflection covering the negative phases. Producer replay has
149 checks. A separate implementation with fresh 320-bit primitives and a
backward recurrence has 601,416 checks and reproduces every phase minimum.
Its full-source feasible upper evaluation imports no producer oracle.

Proof: `continuation24/global_dp/All_Translated_Lattice_Proof.txt`.
Independent review: `continuation24/independent_review/`.

This family is now rigorously excluded as a possible exact original
optimizer class, since its lower exceeds the retained feasible original
upper. It does not cover continuously varying output laws or sloped policies.
The larger number must never replace the unrestricted lower endpoint.

## 3. Positive directional curvature does not even imply L2 local optimality

Put a=(5-sqrt(21))/10. The complete affine encoder T(x)=ax and decoder h(y)=ay
are mutual global Bellman/Bayes best responses with cost exactly 24/25.
For every fixed bounded measurable direction f, the Bayes-completed cost has
second variation at least (2/25)||f||_2^2.

Nevertheless, for every R>=20, define

\[
T_R(x)=ax+(1-a)R\operatorname{sign}(x)\mathbf1_{\{|x|>R\}},
\qquad
h_R(y)=\begin{cases}ay,&|y|\le R/2,\\y,&|y|>R/2.\end{cases}
\]

These are complete admissible policies. Exact Gaussian-tail estimates give

\[
J(T_R,h_R)-24/25
< -\left(17R^2/500-1-50/R^2\right)\Pr(|X|>R)<0,
\]

while ||T_R-T||_2 tends to zero. Every individual encoder difference is
bounded, but the direction changes with R. Thus the positive second-order
expansions along fixed bounded directions have no uniform L2 remainder.
The affine reference is not an L2 local minimum and has no second-order
Frechet expansion there.

This is an explicit benchmark counterexample to promoting mutual best
responses and directional curvature to a global certificate. A valid local
certificate combined with a complete global exclusion argument is not
ruled out. Proof and 7100 exact arithmetic checks are in
`continuation24/dual/`, with separate analytic tail review included.

## 4. Exact optimizers cannot contain algebraic policy patches

For a canonical optimum, let V be its entire Bellman potential and
F=V'/(2k^2). Bellman stationarity gives F(T(x))=x. If a nonzero polynomial
P(x,T(x)) vanished on infinitely many points of a compact source interval,
the entire function P(F(u),u) would vanish identically. An entire algebraic
function is polynomial. The quadratic real-growth bound on V would then
force F to be affine and the whole optimal encoder to be affine.

A self-contained feasible lattice policy has cost below 1/4, whereas every
affine encoder has cost at least 1/4. The contradiction proves that the
canonical optimal graph meets any fixed algebraic curve only finitely many
times on source compacts. For any optimal representative, agreement with
an algebraic graph on a positive-measure source set is impossible.

Therefore countably piecewise polynomial, rational, spline or algebraic
encoders cannot be exact optimizers. They remain legitimate approximations
and feasible upper-bound constructions. This does not exclude every finite
transcendental parametrization.

The same note gives explicit, but large, compact bounds. On the action
interval [-88,88], covering optimal outputs for source [-40,40], there are
at most 31,205 zeros of V'' and at most 15,604 convex-envelope noncontact
gaps. Degree-60 Taylor approximations of V on the stated radius-one patches
have error below 1e-12. Their coefficients and switch locations are unknown.
These are quantitative admissibility bounds, not a recovered exact head.

Proof: `continuation24/structure/Algebraic_Policy_Obstruction_And_Compact_Count.txt`.
The exact arithmetic checker has 37 checks and four rejection controls.

## 5. An all-policy interval-bin relaxation and its interaction obstruction

Finitely many ordered output intervals, including unbounded exterior bins,
cover every output law. If their masses are p_i, concavity of homogeneous
Bayes risk permits independently sampling one atom from each bin before
lower-bounding its risk. For a collection of disjoint increasing paths,
this gives the rigorous lower sum of interval-gap binary primitives

\[
\sum_{(i,j)\in E}\inf_{d\in D_{ij}} B_d(p_i,p_j).
\]

Each primitive is concave, homogeneous and supermodular. Exact transport
to the output intervals gives separable convex source terms in cumulative
probabilities. This yields an all-policy finite-dimensional lower relaxation
with no omitted action tail and no action-rounding debt. Its global minimum
has not been computed in C24.

The need for substantial interaction cannot be avoided by simply retaining
shorter local risks. On the full eta=0.1 action grid, take the 27-level odd
quantizer with spacing 6.9 and levels from -89.7 to 89.7. Its complete source
control cost is less than 0.158694. Every risk factor seeing at most 69
consecutive grid sites and vanishing on singleton laws is identically zero
at this law. Therefore any relaxation of that stated form has global value
below 0.159, even with an exact source cost and exact minimization.

The actual policy risk exceeds 0.01359 and its actual cost exceeds 0.17228.
This is not a counterexample to the retained lower bound. It proves that
the stated local relaxation loses too much information and that a uniform
missing-risk debt below 0.01359 would be false. The C23 representation using
up to 120 sites is not invalidated, and nonlocal prices or constraints fall
outside this obstruction.

Proof and fresh numerical checks: `continuation24/coupling/`.

## 6. New source-variance lemma and completed tail exposition

For a complete or interval-conditioned Gaussian quantile Q, the
unnormalized cell variance

\[
V(s,t)=\int_s^t Q(z)^2dz-
\frac{\left(\int_s^t Q(z)dz\right)^2}{t-s}
\]

is jointly strictly convex for 0<s<t<1 and extends convexly to the closed
triangle. The proof gives an exact positive Hessian determinant. This
allows globally valid supporting planes for within-cell variance penalties.
Twenty-four rational supporting planes were constructed and checked afresh
at 384 bits, with 170 checks and three corrupted-coefficient rejections.
The lemma was reviewed independently twice. It has not been substituted
into a completed unrestricted global minimum.

The inherited lower audit also supplies explicit readable proofs of ordered
tail increments, scalar tail reduction, two-anchor corrections and binary
risk monotonicity ranges. Its 5158 exact checks cover every retained scalar
tail cell and source-mass ratio used by that supplement. This closes an
exposition gap without pretending to rerun the full historical foundation.

## 7. Remaining original obligations

Neither the practical independently prescribed exact optimizer-containing
class nor an identified complete exact policy with unrestricted global
optimality has been obtained. The all-policy interval-bin problem still
needs a sufficiently strong executed global certificate. The new structural
and local-geometry results constrain that task but do not solve it.

All analytic reviews are internal separate-agent reviews. The proofs are
written mathematics supported by numerical or exact arithmetic checks, not
proof-assistant formalizations or external human peer-review acceptance.
