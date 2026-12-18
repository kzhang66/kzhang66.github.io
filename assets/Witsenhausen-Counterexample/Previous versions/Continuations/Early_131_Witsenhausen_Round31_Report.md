# Witsenhausen research continuation — Round31

17 September 2026. Canonical parameters: K=k²=1/25,
X~N(0,25), independent Z~N(0,1).

The original objective and its action-law formulation are

\[
J(T,h)=E[K(T(X)-X)^2+(T(X)-h(T(X)+Z))^2],
\qquad
F(\mu)=K W_2^2(N(0,25),\mu)+\operatorname{MMSE}(\mu).
\]

Here W_2 is quadratic Wasserstein distance, and MMSE(mu) is the
estimation error for U~mu observed through U+Z. Both formulations have
the same infimum J*.

This round develops an explicit exact optimizer-containing decoder domain,
stronger certified global lower bounds, and lower oracles that compare
entire policy families. It incorporates Gaussian posterior identities,
optimal transport, heat-flow estimates, and globally consistent branching.

**The unrestricted globally optimal policy has not been identified.**
The exact containing domain and its finite approximations are positive
results for Problem 1. The completed calculations for Problem 2 still
leave an unrestricted gap. Local or conditional certificates below must
not be substituted for a global comparison.

The unrestricted certified bracket is

\[
\boxed{0.15948078207220<J_*<0.16692231009610.}
\]

A separate, explicitly conditional certificate below brackets the best
cost in a candidate-containing posterior region to within 8.54e-7.

## 1. An explicit exact domain, with no unknown optimal potential

For an action law mu, let its Gaussian posterior mean be h(y), and let
p(y) be the observation density. Gaussian differentiation gives

\[
h'(y)=\operatorname{Var}(U\mid U+Z=y)\ge0.
\]

For a centered action law with E U²<=B, a relative-entropy/Jensen
argument also gives

\[
h'(y)+(h(y)-y)^2
=E[(U-y)^2\mid U+Z=y]\le y^2+B.
\]

Every competitive canonical policy can be centered, and its effort budget
gives E U²<50. Thus define the entirely explicit domain

\[
\mathcal H_{50}=\{h\in AC_{\rm loc}(\mathbb R):
0\le h',\quad h'+(h-y)^2\le y^2+50\}.
\]

This is a compact convex set in the topology of uniform convergence on
compact intervals. For each decoder define its global scalar response

\[
T_h(x)=\max\arg\min_u
\{K(u-x)^2+E_Z[u-h(u+Z)]^2\},
\]

and let V(h)=J(T_h,h). The response is measurable and monotone, its
value is continuous on this domain, and

\[
\boxed{\min_{h\in\mathcal H_{50}}V(h)=J_* .}
\]

The proof starts with a feasible minimizing sequence, centers its action
laws, takes Bayes decoders, and uses compactness. It establishes attainment
within the same argument. It does not need a pre-assumed tail geometry,
symmetry, number of occupied bands, or an unknown optimal Bellman potential.
Trial decoders need not themselves be Gaussian posteriors: they are
feasible original decoders, and Bayes consistency is forced at an exact
global minimum by conditional orthogonality.

This is an infinite-dimensional exact domain. Its convexity does not
make the reduced objective convex. For example, h=0,y/2,y are all
feasible, but V(y/2)=129/116 exceeds [V(0)+V(y)]/2=51/52.

The Gaussian posterior derivative identity is a literature ingredient;
see [Dytso, Poor, and Shamai](https://arxiv.org/abs/2104.01883).
The delivered argument and numerical constants are self-contained, and
no historical novelty claim is made.

## 2. A solved transport subproblem sharpens that domain

For D=167/40, consider the least possible observation density at y
among all action laws with W2²(N(0,25),mu)<=D. This auxiliary optimization
is solved exactly by a scalar monotone map. For a>0, let w_a(v)>=a solve

\[
v=w_a(v)\left[1-e^{(a^2-w_a(v)^2)/2}\right].
\]

Then

\[
t_{a,y}(x)=y+\operatorname{sgn}(x-y)w_a(|x-y|)
\]

is a global pointwise minimizer of
phi(y-u)+[phi(a)/2](u-x)². Choosing its displacement budget to equal
D solves the density-floor problem. For numerical lower certificates,
any rational a supplies a valid dual bound, so no root-finding accuracy
is assumed.

Independent directed computations give the following upper bounds on
the posterior second-distance quantity h'+(h-y)²:

| Observation, also reflected | Earlier bound | New certified bound |
|---:|---:|---:|
| 0 | 50 | 20.009 |
| 2 | 54 | 21.074 |
| 5 | 75 | 27.377 |
| 10 | 150 | 60.724 |
| 15 | 275 | 146.334 |
| 20 | 450 | 289.204 |

An explicit log-density continuity estimate propagates these eleven
point constraints to the elementary function

\[
\beta(y)=\min\left\{y^2+50,
\min_s\left[C_s+2|y-s|\sqrt{\max(y^2,s^2)+50}\right]\right\},
\]

where s ranges over 0, ±2, ±5, ±10, ±15, ±20 and C_s is the final
column of the table. Replacing y²+50 by beta(y) defines a smaller
compact convex domain H_beta with the same
attained global minimum J*. This solves the auxiliary density problem
and strengthens exact containment; it does not solve the original
nonconvex policy optimization.

## 3. Finite approximation and its computational limits

The exact domain has a finite-grid lower/upper approximation theorem.
Decoder-value intervals give a pointwise distance lower risk; the
corresponding scalar encoder response paired with one common decoder
gives an original feasible upper policy. Both source and observation
tails are retained with explicit Gaussian estimates. Thus the finite
cover comes with a global error certificate, not just a density claim.

The raw cover is extremely large. A second construction gives a much
smaller finite parameterization while preserving the exact domain's
shape constraints. For a finite proxy law nu_theta, define

\[
h_\theta=\arg\min_{h\in\mathcal H_\beta}
E_{U\sim\nu_\theta,Z}[U-h(U+Z)]^2,
\qquad T_\theta=T_{h_\theta}.
\]

The inner minimizer is unique and is obtained by convex optimization.
Finite quadratic programs with second-order cone constraints give
converging upper and lower enclosures for this inner problem. Thus its
definition does not hide another instance of the original nonconvex
team problem. The outer proxy parameters remain nonconvex.

Positive Gaussian moment compression and uniform weighted risk bounds
give the following representation guarantees:

| Proxy atoms | Real parameters, at most | Certified excess over J* |
|---:|---:|---:|
| 336 | 671 | less than 9.060e-7 |
| 468 | 935 | less than 9.497e-11 |

These certify the best value in each displayed finite family. They do
not assert that its best parameters have been found. In general the
atom count grows as O(log(1/epsilon)); no comparable global search-time
bound is proved. Round30's smaller clipped-mixture sieves also remain
available, with a different decoder construction.

A separate result settles an exactness issue: for every fixed finite L,
the entire class |y-h(y)|<=L has a strictly positive gap from J*, even
if it has arbitrarily many parameters. The bound is deliberately tiny
and is not used to improve the numerical bracket. It shows why a fixed
clipping level cannot be promoted from approximation to exact containment.

## 4. Numerical certificates for the original problem

The completed hard-order calculations and independent replay prove

\[
J_*>0.15948078207220,
\]

compared with Round30's 0.15522563175821. The two exact finite-model
lower certificates are 177059994390/2^40 at the source-phase endpoint
and 177010694105/2^40 at its midpoint. Their exhaustive covering trees
have 455 and 559 leaves, respectively. A separately compiled value-only
recurrence replays every leaf, and an independent reconstruction checks
the entire domain cover and all root eliminations. All sixteen positive
kernel arrays were also regenerated and compared entry by entry.
In total, the replay checked 1,014 leaves and 8,121 distinct phase-fiber
minima. The final certificate-chain receipt links those checks to the
exact original lower fraction below.

The computation enforces global encoder order by actual domain splits.
It therefore removes the inconsistent marginal cycles that capped the
previous separable order relaxation. This follows the distinction between
local consistency and realizable global configurations developed in
[Lagrangian relaxation for MAP estimation](https://arxiv.org/abs/0710.0013).

A new common-phase Gaussian secant comparison transfers the finite
endpoint calculation to the original continuous source with quadratic
phase-spacing loss. The original-optimum action-rounding theorem is
applied before the genie, and omitted-source tail pairs add a disjoint
positive contribution. Exterior action labels cover entire half-lines;
the global claim does not assume an arbitrary bounded action range.

The transferred original lower certificate is the exact dyadic rational

\[
\frac{3158842329979593358918960937}
{19807040628566084398385987584}
>0.15948078207220.
\]

Two directed implementations agree on this fraction and bind it to the
two frozen branch trees by SHA256 hashes. The original upper bound is
unchanged, so the remaining unrestricted gap is less than 0.007441529.

The upper bound remains the Round30 original-policy certificate
J*<0.16692231009610. The new lower proofs retain documented Round29
rounding and earlier tail-pair dependencies. Independent program replay
is not a proof-assistant formalization or an external peer review.

There is now also a rigorous limit on this particular route. Explicit
globally ordered lattice policies, evaluated with rational binned
decoders and exact Gaussian interval probabilities, upper-bound both
finite endpoint minima. Substitution proves that the fixed N=11, J=8,
h=0.1 two-endpoint secant-and-rounding lower-bound formula can never
exceed **0.162262**, even if both endpoint optimizations are solved
exactly. This is a ceiling on that lower-bound method, not an upper
bound on the original optimum. A separate Arb288 implementation checks
the policies, source weights, and all observation tails. Consequently,
deeper branching in this unchanged relaxation cannot prove the
incumbent globally optimal; the shared-posterior method below addresses
a different lower problem.

## 5. Whole-family comparisons, including a near-incumbent posterior region

Posterior bounds become linear constraints on the actual action law:

\[
h_\mu(y_j)\le b_j
\iff\int(u-b_j)\phi(y_j-u)\,d\mu(u)\le0.
\]

Between knots, monotonicity gives a posterior interval [a,b]. The
inequality h²<=(a+b)h-ab supplies an exactly integrable Gaussian-CDF
lower potential. Keeping the nonnegativity of each observation-cell
Bayes risk strengthens it to a sum of positive parts. This is convex
in the action law and combines with quadratic transport. Its dual
requires globally solving scalar Bellman problems, with the original
Gaussian source retained.

The strongest executed certificate applies to arbitrary original laws
whose true posteriors lie in 19,201 frozen intervals of half-width
0.0001 around the saved reference posterior on [-24,24]. It assumes
no finite action support, no fixed band shape, and no discarded
source/action tails. For this precisely defined class B,

\[
\boxed{0.16692145621955
<\inf_{\mu\in\mathcal B}F(\mu)
<0.16692231009610.}
\]

The width is less than 8.54e-7. The saved original polynomial policy
is certified to belong to this class: its true posterior differs from
the frozen centers by less than 2.645e-6, including its identity source
tails. Bayes rematching can only reduce the already certified original
upper cost, which establishes the displayed conditional upper bound.

An independent implementation verifies the Gaussian table, replays all
640,001 integer potential values, reconstructs the rational lower
envelope, and integrates it by a different formula. It also independently
bounds the complete floating arithmetic error below 8.219e-8, within
the subtracted allowance 2e-7. Using the different source core [-36,36],
it obtains the slightly stronger lower bound .16692145630144. Both
calculations include the complete source and action exteriors through
explicit lower estimates. Earlier wider posterior boxes and their
certificates are retained separately in the archive.

**This is a conditional branch bound.** It does not raise the unrestricted
lower bound to .166921, because the complement of this posterior region
has not been excluded. That complement is a central remaining global
search task.

Other completed certificates exclude competing families outright:

- A 65-dimensional relative-mass region on the saved 66 actual action
  nodes has cost above .16692990479.
- Allowing arbitrary profiles within radius .001 of those nodes, and
  varying relative masses within their specified .01 log-weight box,
  still gives cost above .16697819976.

These are exclusions of actual action-law families. They do not exclude
the Round30 66-atom **proxy decoder**, whose scalar-response encoder has
a different, generally nonatomic law.

## 6. Literature-informed structural and local results

[Ajorlou and Jadbabaie](https://arxiv.org/abs/1604.03806) provide invariant
slopey-quantizer classes and local optimality under explicit sufficient
conditions. Their stated large-variance regime does not directly certify
the canonical sigma=5 case. This round uses their basin-verification
viewpoint in a rigorous finite-source calculation: an 11-source cluster
box has uniformly positive full-MMSE Hessian and a unique interior local
minimizer. Other cluster sectors remain to be compared globally.

An equal-mass binary problem also admits a certified forbidden interval
of optimal action gaps, [.14,5.93]. A counterexample with very unequal
prior masses shows why this cannot be imposed indiscriminately on all
pairs in the full problem.

A separate heat-flow argument sharpens the low-power question considered
in [Zhao, Le Treust, and Oechtering](https://arxiv.org/abs/2509.02381).
For source variance Q, noise variance N, and displacement budget P,
the globally optimal estimation cost satisfies

\[
S_*(P)=\frac{QN}{Q+N}
-\frac{2N^2\sqrt Q}{(Q+N)^2}\sqrt P+O(P).
\]

This is uniform over measurable encoders, rather than a derivative
calculation for a selected policy family. Its asymptotically optimal
normalized displacement is uniquely the linear direction -X/sqrt(Q).
It is a low-power result; it does not identify the canonical optimizer
at its much larger displacement power.

The literature audit also records why two tempting shortcuts cannot be
used: the previously audited fixed-point uniqueness argument does not
give global uniqueness, and covariance matching does not justify the
conditional-entropy equality used in a claimed exclusion of absolutely
continuous action laws. An explicit smooth-within-branches scalar policy
provides a directly checked counterexample to the latter conclusion.

A further check of [Noffke's 2025 variational thesis](https://juser.fz-juelich.de/record/1045815)
and [the May 2026 decentralized-DP paper](https://arxiv.org/html/2605.27645v1)
found local candidate-generation and equilibrium results, respectively.
They do not provide the missing unrestricted comparison. The 2026 paper's
claim about solving the counterexample cites the same previously audited
uniqueness argument. The companion literature note records the exact
theorem scopes and explicitly identifies a separate manuscript whose
full text could not be accessed.

## 7. Remaining status of the two objectives

Problem 1 now has an explicit convex decoder domain containing exact
optimizers, an exactly solved transport-density subproblem sharpening
it, and finite mixture approximations with a unique convex decoder
reconstruction. No fixed finite-dimensional exact representer has been
proved, and the displayed approximation sizes are not search-time bounds.

Problem 2 has stronger unrestricted lower certificates and practical
branch lower oracles that have been executed on entire families. The
unrestricted gap remains positive, and the globally optimal parameter
or original policy has not been computed. Neither a successful local
certificate nor the near-incumbent posterior-branch bound fills that gap.

The companion archive contains proof notes, exact data, source code,
directed arithmetic receipts, independent audit scripts, and the
necessary earlier proof dependencies. Claims and diagnostic experiments
are labeled separately throughout.
