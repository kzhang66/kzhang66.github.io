# Witsenhausen research — Round 42

September 20, 2026. **Neither original problem is solved.** This round proves
an exact finite-moment reduction for compact action laws, solves several
finite validation problems globally, and develops a common-decoder
approximation with a uniform error tending to zero. It also strengthens
restrictions on actual unrestricted optimizers. These results do not identify
an original Gaussian-source global optimizer.

The requested goals remain: (1) prescribe a useful finite-parameter class
containing at least one attained exact original optimizer, and (2) identify
one such optimizer and prove its dominance over every admissible policy.
A positive approximation error, a conditional local minimum, or a solved
finite model does not meet either requirement.

For the canonical problem,

\[
X\sim N(0,25),\quad Z\sim N(0,1),\quad K=1/25,
\qquad J(T,h)=K\mathbb E(T(X)-X)^2+
\mathbb E(T(X)-h(T(X)+Z))^2,
\]

the unrestricted certified bracket is **unchanged**:

\[
\boxed{0.16174010306764<J_*<0.166922310095849839.}
\]

The inherited exact lower bound is
\(8336021437526663651148781159/51539607552000000000000000000\).
No number from a restricted family or finite-source model below replaces
either endpoint.

## 1. Exact reconstruction from finitely many moments on a compact interval

This is the main new result toward functional closure. It controls arbitrary
action laws, including continuous shapes, rather than only their number of
bands or an approximation by polynomials.

Write the exact Gaussian-source problem in action-law coordinates:

\[
F(\mu)=K W_2^2(N(0,25),\mu)+\operatorname{MMSE}(\mu).
\]

For a fixed law, increasing transport minimizes the effort and the Bayes
decoder minimizes the estimation error. Consider centered laws supported
on \([-A,A]\), with second moment at most \(S\). There is an explicit finite
moment order \(M\) such that **on every fiber with moments through order
\(M\) fixed, \(F\) is uniformly strongly convex**. Consequently every
nonempty fiber has a unique minimizing law. The finite moment vector
therefore determines the remaining optimal shape uniquely through a convex
problem.

Let \(\rho_{\max}=1/(5\sqrt{2\pi})\), choose \(L\) with
\(q=A^2/(L+2)<1\), and set

\[
T=\frac{A^{2L+2}}{(L+1)!},\qquad
E_0=\frac{T}{1-q},\qquad
E_1=T\left(\frac{L+2}{1-q}+\frac{q}{(1-q)^2}\right),
\]
\[
B=2A e^{S/2}(\sqrt{E_0}+2A\sqrt{E_1})^2.
\]

If \(B<K/\rho_{\max}\), take \(M=L+2\). For two laws in a common fiber,
put \(v=F_\nu-F_\mu\), their difference of cumulative distribution
functions. Along their linear mixture,

\[
\frac{d^2}{dt^2}F((1-t)\mu+t\nu)
\ge 2(K/\rho_{\max}-B)\int v(u)^2\,du.
\]

The transport term supplies positive curvature in cumulative distribution
coordinates. The negative MMSE curvature is the squared norm of a Gaussian
smoothing operator. Equal moments annihilate its low-order Hermite terms;
the displayed factorial tail bounds control everything left. A uniform
denominator bound,
\(p(y)\ge e^{-S/2}\phi(y)\), follows from Jensen's inequality and centering.
Thus this is a bound on every law in the fiber, not a posterior assumption
at a numerical candidate.

Independent directed computations give the following sufficient orders:

| Action radius \(A\) | Second-moment cap \(S\) | Moments fixed through order | Free moment coordinates at most |
|---:|---:|---:|---:|
| 1 | 1 | 7 | 6 |
| 2 | 4 | 19 | 18 |
| 5 | 25 | 89 | 88 |
| 10 | 50 | 309 | 308 |
| 20 | 50 | 1129 | 1128 |
| 40 | 50 | 4394 | 4393 |
| 85 | 50 | 19687 | 19686 |

For example, at \(A=20,S=50\), the curvature modulus exceeds \(.80945\).
The constants are conservative. No efficient implementation of the outer
moment search is claimed.

This is an exact finite-parameter reduction of each centered compact
problem: parameterize by its feasible moments and reconstruct the unique
inner minimizer. It is more than an unspecified collection of analytic
branches. **It still does not capture an original optimizer**, whose action
support is known to be unbounded in both directions. Taking \(A\) to infinity
also sends the required moment dimension to infinity. An exact tail
reconstruction theorem is missing.

The attempted uniform extension has a proved obstruction. For every fixed
finite moment order, there are centered laws with cost below \(.167\),
second moment below 50, and the inherited growth envelope
\(|T(x)|\le2|x|+4.4\), whose common moment fiber has negative curvature.
Tiny remote packets of mass \(\varepsilon=e^{-cR^2}\) admit perturbations
annihilating all the prescribed moments, while the entire core law remains
fixed. Their negative MMSE curvature is
of order \(\varepsilon\), while positive transport curvature is only
\(O(\varepsilon/R)\). This defeats a uniform convexity extension using
those restrictions alone. It neither proves multiple fiber minimizers nor
rules out a class using the exact optimizer contact conditions.

The complete construction is in
`tail_closure/Remote_Cluster_Moment_Obstruction.md`. Two independent analytic
reviews passed; the audit receipt is
`audit/Remote_Cluster_Analytic_Receipt.json`.

Proof: `analytic_complexity/Compact_Moment_Fiber_Convexity.md`.
Independent analytic review and 448-bit replay:
`audit/Compact_Moment_Fiber_Independent_Receipt.json`.

## 2. A complete global solution with unrestricted continuous actions for a three-point source

For the validation source
\(X\in\{-4,0,4\}\) with probabilities \((1/4,1/2,1/4)\), the new
common-decoder solver identifies **exactly two global minimizers**, related
by reflection. No symmetry constraint is imposed. One has actions close to

\[
(-1.76005286702725,\;-1.60965248094025,\;4.97935782890775).
\]

Its exact definition is the unique stationary point in the radius \(.01\)
product box centered at
\((-1.76005,-1.60965,4.97935)\); the other is its reflection.
The certified optimum satisfies

\[
0.1285884680653605992038341
<J_{\mathrm{three}}<
0.1285884680653605992038353.
\]

The exact rational enclosure has width less than
\(1.107\times10^{-24}\). This solves the validation problem in both policy
identification and unrestricted dominance, not merely by reporting a small
gradient.

Every global optimizer is ordered by the fixed-decoder best-response
comparison. Translation forces mean zero. These facts reduce all real
actions to two nonnegative consecutive gaps. A control-cost bound restricts
every optimum to \([0,16]^2\). A verified closed binary cover excludes the
entire rectangle outside the two boxes. On each box, a directed Hessian
bound gives strict convexity; the gradient bound puts its unique minimum
in the interior. Reflection and global existence then give exactly one
global minimum in each box.

The lower-bound oracle retains the single common Bayes decoder. It uses
calibrated residual identities, convex secants, and an additional positive
quadratic bound with shared action coordinates. Adaptive reference policies
make the bound converge on shrinking boxes. Complex-strip analyticity and
the exponentially convergent trapezoid rule give directed integral errors,
with observation tails treated separately. The integration theorem is from
Trefethen and Weideman, [The Exponentially Convergent Trapezoidal Rule](https://people.maths.ox.ac.uk/trefethen/publication/PDF/2014_149.pdf).

The independent audit checked all 3,159 cover nodes and 1,580 terminals,
23,041 Gaussian table bounds, 1,479 base quadratic terminal bounds,
782 adaptive reference caches, and 7,038 calibrated integrals, as well as
the Hessians and final cost/gradient bounds.

Proof and producers: `solver/`. Authoritative independent receipt:
`audit/Three_Atom_Global_Isolation_Independent_Receipt.json`.
**This source is discrete; the result is not a solution of the canonical
Gaussian-source problem.**

## 3. Exact Gaussian-source optimization of prescribed action families

The action-law formulation also supports a global search over action
probabilities while retaining the exact original Gaussian source and
common decoder. Cumulative probabilities make the source transport cost
separable and strongly convex. MMSE is concave in the probabilities;
its vertex values give affine lower bounds on each probability box.
Their combination can be minimized rigorously, including zero-mass faces.

For the five prescribed action levels \((-12,-6,0,6,12)\), the complete
mass search proves

\[
.183858158<\min_{\operatorname{supp}\mu\subseteq
\{-12,-6,0,6,12\}}F(\mu)<.183858160.
\]

The proof covers all mass allocations, not just a neighborhood of an
optimized candidate. The independent replay checked 591 search nodes,
296 leaves, and 1,332 full common-decoder risk vertices. The lower bound
exceeds the original feasible incumbent, so this alphabet cannot contain
an original global optimizer.

Proof: `finite_approximation/Complete_Five_Site_Mass_Minimum.md`.
Receipt: `audit/Global_Five_Site_Mass_Independent_Receipt.json`.

For a much closer family, retain the 257 actions of the dense reference,
split them at their six large gaps, and fix the conditional shape in each
of the seven bands. Optimize all seven mixture masses, including zero
masses and nonsymmetric allocations. The completed directed calculation
gives

\[
.166942790308<\min_{p_j\ge0,\,\sum p_j=1}
F\left(\sum_{j=0}^{6}p_j\nu_j\right)<.166942790316.
\]

There is a unique global minimizing mass vector. The exact original
Gaussian transport includes every within-band atom; this is not a sampled
source calculation. A complete 353-node cover has 177 leaves: 173 exclude
costs below the feasible incumbent, and four lie inside a relative mass
box where uniform strong convexity is certified. Thus global entry into
that box is proved for this family. It is not assumed from a local search.
The remaining convex optimization is bounded using a directed cost and
gradient evaluation.

This restricted global value is more than \(2.04\times10^{-5}\) above
the original incumbent. Hence these fixed shapes cannot contain an
original optimizer, however their masses are chosen. The result makes
global mass elimination practical for a near-optimal family, but leaves
shape, location, and tail optimization unresolved.

Proof: `finite_approximation/Complete_Seven_Band_Template_Minimum.md`.
The independent replay checked all 3,188 full-risk vertices, all group
moment rows, the complete cover, and a different-grid convexity bound.
It sharpened the producer's interval to the displayed endpoints.
Receipt: `audit/Seven_Template_Global_Independent_Receipt.json`.

## 4. Uniformly accurate risk windows without source genies

For an ordered finite action law, write its posterior variance as a sum
of positive sequential Welford increments. In the increment for action
\(u_j\), retain only preceding actions within distance \(D\). Call the
integrated sum \(R_D(\mu)\). The retained windows have nondecreasing left
endpoints.

A new coordinate-monotonicity lemma shows that this sum is nondecreasing
in every likelihood mass. Truncate the Gaussian noise at \(|Z|\le D/2\):
all active likelihoods then lie in one action interval of width \(D\), so
the window formula is exactly the truncated-noise common-decoder risk.
The discarded noise event has a uniform bound. For every finite
probability law,

\[
0\le\operatorname{MMSE}(\mu)-R_D(\mu)
\le 3D\phi(D/2)+2(1+D^2/4)\overline\Phi(D/2).
\]

The bound contains neither a source count nor an action radius. At distance
10 it is below \(5.96\times10^{-5}\); at distance 12 it is below
\(2.92\times10^{-7}\). Increasing the physical window width therefore
removes the old fixed-window approximation ceiling in principle.

An exact dynamic program uses cumulative source cuts and merges equal
action runs. Its six-source, ten-action validation covers all 5,005 ordered
encoders and certifies

\[
.1481768789362742\le J_{\mathrm{finite}}
\le .1481768789362806,
\]

with exact gap \(7/2^{50}\). Independent full enumeration verified the
result. It does not use a separate decoder for each source group.

The computational limitation is substantial: even distance 8 can retain
roughly 80 prior source coordinates in the dense canonical approximation.
The direct dynamic program still has too many states. A smaller state
representation needs a proved aggregation error or an exact closure.

Proofs and code: `common_decoder/`. Independent receipt:
`audit/Action_Window_DP_Independent_Receipt.json`.

## 5. Stronger restrictions on every original optimizer

**Finite central complexity at every risk level.** The entire growth bound
for the optimal potential, together with a nonzero-curvature anchor and a
finite-Blaschke zero count, gives an explicit bound on the zeros of \(Q''\)
on every compact interval. In \([-20,20]\), there are at most 2,482 zeros;
all central action mass is carried by at most 1,242 occupied intervals
and at most 2,483 analytic branch pieces.
This includes the high-risk part of the central action support, unlike the
earlier low-risk-only count. The bound is conservative, does not determine
the analytic functions, and does not bound the whole unbounded support.

Proof: `analytic_complexity/All_Risk_Compact_Band_Count.md`.
Independent receipt: `audit/Analytic_Constants_Independent_Receipt.json`.

**Two low-risk anchors exclude a larger middle interval.** If actions
\(a<b\) satisfy \(r(a),r(b)\le.2\), and
\(3.2<b-a\le7.8\), then no occupied action lies in
\([a+1.6,b-1.6]\). The previous upper separation was 6.5.
The new certificate compares the contact upper bound with a three-prior
Bayes-risk lower bound, using the same actual decoder. Extra actions
elsewhere do not invalidate the test.

**Source transport limits a surviving middle island.** If the same anchor
risks hold and \(7.95\le b-a\le8.05\), every action within \(.1\) of
their midpoint has risk greater than \(.7\). Comparing its source cost
with both anchors confines its entire source preimage to an interval of
length at most \(8.05-2\sqrt{12.5}\). Therefore

\[
\mu\left([\tfrac{a+b}{2}-.1,\tfrac{a+b}{2}+.1]\right)
<.077982915273.
\]

This improves the earlier total-risk mass cap of approximately \(.08714\)
on this region. It is a mass cap, not a proof that the island is empty.
Round41 guarantees separated low-risk anchors but does not put their
separation inside either displayed interval.

Proof: `structure/Two_Anchor_Contact_and_Island_Mass.md`.
Independent replay of all 855 new gap boxes and all 384 island-risk boxes,
including exact rectangle coverage, passed:
`audit/Anchor_Regions_Independent_Receipt.json`.

## 6. What the convexity calculations establish

The full action Hessian consists of a positive frozen-decoder term minus
a posterior adaptation term. A directed common-decoder certificate now
proves strong convexity around the dense 257-source reference. An exact
translation-quotient refinement certifies the entire radius \(.01\)
product box:
\(H_J\succeq .01\operatorname{diag}(p)\), an interior local minimizer,
and the whole-box bound \(J>.166960931770107\). Independent replay with
a different Gaussian approximation and observation grid passed.
There is no proof that the global finite-model minimum lies in this box,
and this finite source is not the exact Gaussian source.

A related analytic theorem gives conditional shape convexity when the
**entire** action law is confined to one band of width \(.6\) and its mean
is fixed. But applying this conclusion independently to many bands is
false. A directed three-band counterexample has negative shape curvature
even when every band's mass and mean are held fixed. It prevents an
unjustified shortcut from finite band count to unique band shapes.

Proofs: `posterior_global/Coupled_Hessian_Action_Box_Certificate.md`,
`structure/Shape_Hessian_and_One_Band_Convexity.md`, and
`structure/Narrow_Multiband_Convexity_Counterexample.md`.

## 7. Remaining work and reproducibility

The two central gaps are now precise. For the requested finite-parameter
restriction, the compact moment theorem needs an exact treatment of the
unbounded tails and a useful outer search. For unrestricted global
identification, a complete solver must cover the canonical Gaussian
problem, with all source/action tails and approximation allowances charged.
The solved finite benchmarks show that the local-oracle and global-cover
logic works; they do not supply that missing coverage.

The tail obstruction explains why the compact moment argument cannot be
extended by dropping its support bound while retaining one fixed moment
order. Exact knowledge of a whole analytic branch would determine its
analytic continuation, but a finite list of moments or sample values does
not supply that knowledge. No exact finite-data tail reconstruction was
established.

The archive embeds the unchanged Round41 archive, whose complete manifest
and CRC were independently verified this round. Every earlier mathematical
artifact is preserved. `Round42_State.json` records authoritative claims,
scope, and independent receipts; `Artifact_Manifest.json` records file sizes
and SHA256 hashes. The component proof files contain full derivations,
directed producers, independent replays, and unsuccessful screens whose
limitations affect the next step.
