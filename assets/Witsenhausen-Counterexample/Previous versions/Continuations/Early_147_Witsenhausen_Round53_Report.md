# Witsenhausen continuation: Round53

Canonical problem: \(K=1/25\), \(X\sim N(0,25)\), independent \(Z\sim N(0,1)\),

\[
J(T)=\frac1{25}\mathbb E(T(X)-X)^2+
\operatorname{mmse}(T(X)\mid T(X)+Z).
\]

**Neither requested exact goal is solved.** There is no practical exact
finite-coordinate family proved to contain an unrestricted optimizer, and no
policy selected by a complete exact global comparison. This continuation
does establish new quantitative structural results and closes a previously
identified logical gap in transferring original stationarity to a finite
lower model. Each accepted new theorem has a separate independent audit. Policy statements
identify encoders up to source-null sets; pointwise envelopes use a
best-response representative.

## 1. The strongest accepted global numerical certificate

\[
\boxed{
\frac{2432031272156199719}{15000000000000000000}
\leq J^*\leq
\frac{166922310095798897}{1000000000000000000}.}
\]

The lower endpoint is greater than \(0.16213541814374664\). The remaining
gap is exactly \(8975422410097967/1875000000000000000\), less than
\(0.004786891952052250\). The gain over Round52 is only
\(499959313869/2500000000000000000\approx1.9998373\times10^{-7}\).
This small numerical gain should not obscure the distinction between a
better method and a solution of the original problem.

All 1,014 prior comparison regions remain. The 99 strengthened regions now
pass the exact phase target \(0.1633502\). Independent rational replay checks
the new witnesses and their target-dependent tail exclusions. It reuses the
same hash-verified Gaussian and integer-DP inputs, whose earlier independent
replay involved 6,518 DP calls; there are **zero new raw DP calls** in this
update. Historical kernel, cover and original-rounding premises remain
explicitly inherited.

The final assembly is `round53/Complete_Cover_Independent_Receipt.json`.
The new analytic results below are not silently added to this numerical
certificate.

## 2. A practical compact optimization with an explicit full-tail error

Let \(H_A=\{|X|\leq A\}\), \(p_A=\Pr(H_A)\), and define the unnormalized
compact-source value

\[
V_A=\inf_T\left\{K\mathbb E[1_{H_A}(T(X)-X)^2]
+p_A\operatorname{mmse}(T(X)\mid T(X)+Z,H_A)\right\}.
\]

This infimum permits every core encoder and its own optimal decoder. It has
no prescribed band pattern or symmetry. The new uniform theorem is

\[
0\leq J^*-V_A\leq G(1-p_A),
\]

where, for standard Gaussian density \(\varphi\) and upper tail \(Q\),

\[
G(\epsilon)=\inf_{t\geq0}\left\{
2(1-\epsilon)[(1+t^2)Q(t)-t\varphi(t)]
+\epsilon[1+2t\sqrt{2/\pi}+t^2]\right\}.
\]

The lower inequality gives the decoder the source-tail membership event and
drops nonnegative tail costs. For the upper inequality, extend any core
encoder by the identity on the full tails and clip its core decoder into
\([y-t,y+t]\). This gives a legitimate full original policy. No tail action
bound, tail moment of an unknown encoder, or candidate topology is used.

For \(A\geq20\), the compact problem itself admits a monotone optimizer with action bound

\[
|T(x)|\leq A+\sqrt{A^2+397/8}.
\]

Exact rational Gaussian enclosures give:

| Source cutoff \(A\) | Sufficient compact action interval | Proved upper bound on \(J^*-V_A\) |
|---:|---:|---:|
| 20 | \([-42,42]\) | \(0.001213545\) |
| 25 | \([-51,51]\) | \(0.000016560493\) |
| 30 | \([-61,61]\) | \(0.000000080447307\) |
| 35 | \([-71,71]\) | \(0.000000000140184622\) |
| 40 | \([-81,81]\) | \(0.000000000000088148449\) |

These are **truncation-error bounds, not a computed value of \(V_A\)**. The
compact global optimization is still unsolved. Its optimizer need not equal
the core of an exact full-source optimizer. The positive residual cannot be
set to zero, even at cutoff 40.

The same averaged first-response argument gives the sharper original-optimum
envelope

\[
|T(x)-x|^2<x^2+397/8.
\]

The clipping idea has earlier precedents in our record; the new contribution
is the uniform all-core variational reduction, explicit action box, constants
and sharpness statement. In fact a rare two-atom Gaussian-channel example
has MMSE exactly \(\epsilon\log((1-\epsilon)/\epsilon)\). A nearby asymptotic
example shows that the leading universal allowance \(2\epsilon\log(1/\epsilon)\)
is sharp. This precludes a zero-loss inference from tail continuity alone.

Proof and arithmetic: `round53/containment/Uniform_Compact_Source_Bridge.md`
and `Compact_Source_Bridge_Exact_Receipt.json`.

## 3. A full-tail finite branch theorem

Round52's oscillation argument required a finite atomic or finite
Gaussian-mixture decoder. The new theorem removes that prerequisite on a
compact source interval.

For **any centered canonical competitor with total cost at most 0.16693**,
let \(h\) be the Bayes decoder of its full action law and put

\[
C(u)=Ku^2+\mathbb E_Z(u-h(u+Z))^2.
\]

The entire original action law, including both unbounded tails, enters \(h\).
The frozen first-response objective is \(C(u)-2Kxu+Kx^2\).

| Source interval | Stationary actions in the interval containing all global minimizers, per \(x\) | Convexity intervals containing all core minimizers |
|---|---:|---:|
| \([-20,20]\) | at most 5,275 | at most 4,284 |
| \([-30,30]\) | at most 10,939 | at most 7,834 |

These are uniform worst-case bounds, not estimates of the actual number of
optimal bands. They apply to every original global optimizer because the
accepted upper bound is below 0.16693.

The proof uses convexity of the Gaussian-tilted log-MGF to bound the real
posterior mean by \(2|y|+\sqrt{50}\). Gaussian convolution of these real-axis
decoder values gives an **entire frozen risk**, without assuming a zero-free
complex posterior denominator. Averaging actual Bayes risks supplies a low
contact value; coercivity then supplies a uniform nonzero derivative or
curvature anchor. Explicit complex growth bounds and Jensen zero counting
give the displayed integer ceilings, including multiplicities.

On each nontrivial convexity interval \(C'\) is strictly increasing; its
inverse is analytic except at finitely many zero-curvature values. However,
finitely many unknown analytic functions are still not finitely many scalar
coordinates. This theorem does not reconstruct the decoder or the full tail,
select global branches, or justify imposing symmetry.

Proof and exact checker: `round53/literature/Full_Tail_Entire_Risk_Branch_Count.md`
and `check_full_tail_branch_counts.py`.

## 4. Original stationarity can now be transferred as a whole objective

Round52 left the source-partition diagnostic untransferred: proxy residual
moments were not coupled to the original optimizer's moments. The new proof
avoids asserting that coupling.

For an actual original optimizer and a genuine source partition, write

\[
d_f=\mathbb E[(X-T(X))1_{\{F=f\}}],\qquad
D=R\!\left(\sum_f\rho_f\right)-\sum_fR(\rho_f).
\]

The inherited original-optimum condition gives
\(D\geq c\|d\|_1^2\), with \(c=10000/6954193\). For fixed contrasts \(a_f\)
and \(0\leq\theta\leq1\), Fenchel's inequality gives a lower objective
consisting of control cost, a weighted common/fibre Bayes risk, and the
linear tilt \(2\theta\mathbb E[a_F(X-T(X))]\), minus
\(\theta\|a\|_\infty^2/c\).

**Only then** do we apply the source-hat inequality. Within each source cell,
restrict the auxiliary response to the original encoder's action range on
that cell. Its two endpoint minimizers are ordered within the cell and
across cells. Retaining two independent endpoint slots per cell is essential;
neighboring slots with the same source coordinate cannot be identified when
their fibre decoders differ.

The result is the exact lower bridge

\[
J^*\geq\inf_Q H_{\theta,a}(Q)-E_{\rm source}
-\theta\|a\|_\infty^2/c,
\]

where \(Q\) ranges over the new globally ordered endpoint-slot model and its
**complete original source tails**. The source and label measures are
explicit. Rational reductions of source masses require an additional signed
mass debt; the proof includes it. No stationarity is imposed on \(Q\).

A concrete 354-slot model and exact source accounting are saved. A separate
universal action-grid theorem now supplies a valid rounding debt for this
hybrid objective. It uses Gaussian conditional moments and Hermite
orthogonality, not the original-optimum Gamma bound at a genie minimizer.
For grid width \(h\leq1\), retained mass \(P\), and a valid bound
\(A_{\rm hyb}\leq\overline A\), the preferred fixed absolute grid has debt

\[
D_h=KP h^2/4+\overline A h^2/12+7P h^4/240.
\]

Shared randomized rounding preserves order, and translated decoders remove
the otherwise missing common-phase issue. An alternative free-phase model
has an exact global-mean correction; that correction cannot be ignored by a
unary-only dynamic program.

The universal fallback is \(\overline A=4P\). Universal quartic Gaussian-channel
bounds sharpen it on an explicitly justified competitive sublevel.

A separately optimized and independently replayed universal quartic envelope
proves

\[
S\leq2.87379m+c_0,\qquad c_0<0.191884.
\]

For total retained mass at most one and hybrid risk at most 0.1672, this gives
\(\overline A<1.337982\). With \(h=1/20\), an exact safe fixed-grid debt is

\[
D_h\leq\frac{1458857}{4800000000}<0.000303928542.
\]

For \(\theta=1\) and \(\|a\|_\infty\leq1/3000\), the actual 354-slot
example admits infimizing sequences satisfying this risk cap eventually,
including its source and discarded-mass debts. This is a competitive-sublevel
statement, not a risk bound on every feasible assignment.
The independent replay encloses all 4,000 scalar quartic bins and complete
Gaussian tails. Larger contrasts require recalculating the competitive risk
cap; this example's debt is not a bound for arbitrary contrasts.

**The new grid infimum has not been solved.** These theorems close transfer
gaps; they do not authorize adding the old residual diagnostic to the old
1,014-region bound. That cover has different source slots and labels.

Proofs, model and checkers are in `round53/stationarity/` and
`round53/global_variational/`. The independent reviews check the ordering,
signed mass debt, full-tail allocations, rounding and phase distinctions.

An additional full-source diagnostic tests residual-aware labels on a
separately documented reference encoder of cost approximately 0.16709777,
which is worse than the certified incumbent. Binary residual-sign labels
have a much larger residual scale than the old periodic labels. However,
a competing monotone encoder with interlaced label codebooks has exactly
zero residual integral on every source band and a computed pure-genie cost
of only 0.07094. Its common-decoder cost is much larger. This exposes why
choosing the pure-genie hybrid weight can destroy the useful lower bound;
a substantial common-risk term must remain. These observation integrals
are exploratory quadrature, not directed certificates. Exact source-label
refinements with 372, 388 and 420 endpoint slots are saved, but their risk
kernels and global covers have not been generated. See
`Residual_Partition_Diagnostics_And_Obstruction.md` for the complete
reference, competitor and limitations.

## 5. Likelihood uncertainty and posterior uncertainty share one cost budget

The new numerical certificate keeps a fibre's likelihood floor in the form
\(c_f-d_f e_f\), rather than evaluating every floor at the entire cost slack.
The same \(e_f\geq0\) enters its posterior-moment upper bound, and the fibres
share \(\sum_fe_f\leq\Delta\).

After balanced square completion, the relevant penalty has the form

\[
f(e)=\frac{(A+Be)_+}{c-de},\qquad B,d\geq0,\ c-de>0.
\]

It is convex: on its positive branch,

\[
f''(e)=\frac{2d(Bc+dA)}{(c-de)^3}\geq0,
\quad Bc+dA=B(c-de)+d(A+Be)\geq0.
\]

Consequently the joint cost-plus-decoder lower expression is concave in the
shared excess-cost vector. Its minimum on the eight-fibre simplex occurs at
one of **nine joint vertices**. The same vertex is used in every observation
bin. This preserves coupling discarded by independent worst-case floors.
The whole positive numerator is clamped after square completion, which is
also stronger than clamping a moment intercept first.

Every final multiplier is rational and independently checked. A floating
solver need not report convergence for its proposed witness to be valid.
The original active/inactive cost split is still required; an active lower
bound cannot alone establish a higher whole-region target.

Further density-cap and polytope-subdivision pilots are retained separately.
For one difficult leaf a 45-cell cost-simplex cover improves its active
bound to about 0.16344203, still short of its trial target 0.16345. Neither
an isolated pilot nor a failed solver establishes the complete global floor
or a limit on what other certificates can prove.

## 6. Literature and failed shortcuts remain part of the record

The prior 29-route map is preserved in the accompanying Round52 material.
This round connects Gaussian entire-function zero counting to arbitrary
full-tail frozen risks, while retaining the distinction from channel-capacity
finite-support theorems. Primary references are linked in the detailed proof.

I rechecked the fixed-point argument in
[Telsang–Djouadi–Charalambous, arXiv:2509.11013v1](https://arxiv.org/html/2509.11013v1).
Multiplying a norm by a scalar does not reduce a map's Lipschitz ratio; its
alternative inverse-function argument is local. Neither supplies the missing
canonical global uniqueness conclusion. The earlier applicability warnings
therefore remain. Finite-model asymptotic optimality in
[Saldi–Yüksel–Linder](https://arxiv.org/abs/1511.04657) also does not turn a
finite approximate model into an exact original optimizer.

The additional Gaussian-mixture mode-count reference is treated separately
from Witsenhausen curvature branches. Its variance-controlled examples
cannot be used to assert a universal whole-line mode count, and they are not
claimed to be competitive Witsenhausen optimizers.

The practical-tail investigation identifies the first missing gate as
**actual branch/gap and relative-likelihood localization**. Tiny source-tail
mass or small conditional source variance alone does not control posterior
curvature. An exact two-action example demonstrates this failure. Also,
mean-preserving monotone splices can put arbitrarily many rare bands into
any positive cost margin while retaining the core. Neither obstruction
refutes a theorem specifically about exact optimizers; both show why a
strict global comparison remains necessary.

## 7. Remaining obligations and reproduction

For a practical exact containing family, finite core branch counts still
need an exact finite-coordinate reconstruction and a universally justified
tail continuation at a practical cutoff. Round52's conditional \(e^{6000}\)
construction has not been moved to cutoff 30 or 40 by the value-error theorem.

For an identified global optimizer, the new tilted ordered proxy or another
complete comparison must exclude every rival head, mass, asymmetric policy
and support change, and then close the nonzero original gap. A local fixed
point, an accurate value approximation, or a valid transfer debt is not that
comparison.

The accompanying archive includes all Round53 proofs, code, inputs, exact
witnesses and independent audits, plus the compact Round52/Round51 predecessor
material. The large Round50 archive is referenced by its existing SHA256 and
is not duplicated. Its extractor restores the 104 inherited numerical inputs.

From the extracted root, using Python 3.11+, NumPy and SciPy:

```sh
python round52/common_decoder/extract_round52_inputs.py /path/to/Witsenhausen_Round50_Proofs_and_Code.zip
python round53/audit/check_likelihood_vertex_independent.py round53/common_decoder/selected99_1633502 --out round53/audit/Selected99_Vertex_1633502_Independent_Receipt.json --expected 99
python round53/audit/check_complete_cover_r53.py
python round53/literature/check_full_tail_branch_counts.py
python round53/containment/check_compact_source_bridge.py
python round53/stationarity/check_universal_grid_bridge.py
```

The independent structural audit manifest binds seven analytic claims and
their supporting checks. The optimized quartic envelope has a separate audit
and manifest, leaving the earlier verified fallback unchanged. The archive
content manifest hashes each saved file. Exploratory numerical policies and
isolated higher-target trials are marked as such and excluded from the
accepted global numerical ledger.
