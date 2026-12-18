# Witsenhausen research — Round 43

September 20, 2026. **Neither original problem is solved.** This round gives
new restrictions on every exact original optimizer, a constructive reduction
of continuous seven-band shapes to thirteen statistics, and improvements to
both endpoints of the original objective bracket. The restrictions also
show why several tempting finite-parameter tail descriptions cannot work.

The two requested success criteria remain unchanged:

1. Prescribe a meaningful finite-parameter class containing at least one
   attained exact original global optimizer, and demonstrate its usefulness
   for finding that optimizer.
2. Identify one original global optimizer and prove dominance over every
   admissible policy.

An approximation with positive error, a conditional reconstruction, and a
global solve of a restricted model do not satisfy these requirements.

For the canonical problem,

\[
X\sim N(0,25),\quad Z\sim N(0,1),\quad K=1/25,
\qquad J(T,h)=K\mathbb E(T(X)-X)^2+
\mathbb E(T(X)-h(T(X)+Z))^2,
\]

the new original bracket is

\[
\boxed{0.16180769296336234<J_*<0.166922310095798897.}
\]

The exact lower endpoint before decimal rounding is

\[
\frac{8339504994226207147769656159}
{51539607552000000000000000000}.
\]

Both endpoints have passed independent directed checks. The lower audit
separately replayed all 1014 domains and 8112 factor minima; the upper audit
rebuilt the posterior and doubled the noise grid. The remaining original gap is
about .00511461713244. No restricted-family value below replaces this bracket.

## 1. Every exact optimizer has persistently oscillating tail ratios

Let T be the increasing representative of any exact original optimizer.
On each tail, write a=liminf T(x)/x and b=limsup T(x)/x. We prove

\[
\boxed{b\ge\frac{99}{100},\qquad
b-a>\frac1{5{,}000{,}000}.}
\]

In particular, neither tail has a limiting linear slope. This conclusion
uses optimality of the actual original encoder, including its full
pointwise best-response condition. It is not merely a counterexample in a
larger moment-constrained class.

The proof begins with a general rare-tail improvement. For a Gaussian
source of variance sigma squared greater than 1/4, an increasing encoder
with

\[
\limsup_{x\to\infty}T(x)/x<1-\frac1{4\sigma^2}
\]

cannot even be a local minimum in Gaussian L2 after Bayes-decoder
rematching. Choose a slope envelope a and constants satisfying

\[
\sqrt{a^2+\sigma^{-2}}<b<\gamma<2-a.
\]

Replace the source tail x>R by action gamma R. A decoder using the
retained core's Bayes rule below observation bR and action gamma R above
it has classification losses o(R squared times P(X>R)). Its control
saving has a strictly positive coefficient on that same scale. The policy
change tends to zero in Gaussian L2, although its supremum norm need not.
Both Gaussian source and observation tails are included in the proof.

Next, if an optimal encoder had a positive limiting slope alpha, a source-
coordinate Laplace argument would imply

\[
\frac{h(y)}y\longrightarrow
\beta=\frac{25\alpha^2}{1+25\alpha^2},\qquad
\frac{r_h(u)}{u^2}\longrightarrow(1-\beta)^2.
\]

The original global best-response inequality would then force

\[
\alpha=\frac{K}{K+(1+25\alpha^2)^{-2}}
<\frac{676}{701}<.99,
\]

contradicting the rare-tail improvement theorem.

The quantitative strengthening replaces a limiting slope by upper and
lower slopes. Put d_s=1/(1+25s squared), beta_b=1-d_b and
e squared=beta_b(d_a-d_b). If b-a is at most 1/5,000,000, the posterior
ratio is asymptotically trapped between beta_b-e and beta_b+e. This gives
quadratic risk bounds. The resulting contact inequality contradicts a
strict rational margin 13/6,125,000. The small explicit oscillation constant
is conservative; the theorem does not locate the oscillations.

Proofs are in `tail_contact/No_Asymptotically_Linear_Optimal_Tails.md` and
`tail_contact/Quantitative_Tail_Ratio_Oscillation.md`. Both have independent
analytic reviews; the latter also has a separate exact-rational review.

The no-limiting-slope theorem also extends beyond the canonical parameters.
For source variance s>1/4, the sufficient regime is

\[
0<K\le\frac{4s-1}{(1+s)^2}.
\]

The boundary is included. At s=25 the threshold is 99/676, comfortably
above the canonical K=.04. The general proof derives its own optimizer
growth bound and does not import the canonical second-moment constant.

## 2. Consequences for possible exact formulas

The tail argument has several further consequences for actual optimizers.

* No optimal tail is regularly varying with any finite index. This also
  excludes index-one slowly varying multipliers whose ratio has no limit.
* The encoder is neither eventually convex nor eventually concave.
  For Q(u)=Ku squared+r_h(u), the third derivative Q''' takes both signs
  arbitrarily far along each tail.
* None of Q(u)/u squared, r_h(u)/u squared, h(y)/y, or
  log p_Y(y)/y squared has a one-sided tail limit.
* Risk cannot remain bounded even on the occupied action support. More
  quantitatively, on each occupied tail,
  \[
  \limsup \frac{r_h(u)\sqrt{\log(e+|u|)}}{|u|}>10^{-9}.
  \]
  This is a limsup statement, not an eventual lower bound.

These conclusions do **not** prove infinitely many occupied bands. A
single analytic tail with nonregular asymptotics is not excluded merely by
infinitely many zeros of Q'''. Gaussian upper and lower envelopes also
remain possible despite the absence of one limiting logarithmic rate.
In particular, the exact optimal action law cannot be a finite Gaussian
mixture: after adding observation noise, such a mixture would have one
limiting quadratic logarithmic density rate.

A further formula exclusion uses o-minimality. In an o-minimal real
structure, every definable subset of the line is a finite union of points
and intervals. Consequently every bounded definable function on a tail
has a finite limit: otherwise a threshold set and its complement would
both be unbounded. Since T(x)/x is bounded and has no limit, no original
optimal tail can be definable in any such structure, even with arbitrary
real parameters or up to almost-everywhere equivalence.

This excludes finite definable families made from field operations,
exponentials, logarithms, real powers, and restricted analytic functions.
The relevant o-minimality theorem is the primary result of
[van den Dries, Macintyre and Marker, Corollary 5.13](https://www.math.ens.psl.eu/~zchatzid/papiers/o-min-21/DMM.pdf).
The application to optimal Witsenhausen tails is our deduction, recorded in
`tail_contact/No_Ominimal_Optimal_Tail_Formula.md`. It does not exclude
arbitrary finite-parameter oscillatory families, such as potential
logarithmically periodic constructions. Thus it is an exclusion theorem
for many formula classes, not a negative solution of the first problem.

The topology matters when comparing this result with
[Ajorlou and Jadbabaie's almost piecewise-linear local policies](https://arxiv.org/abs/1604.03806).
Their reviewed theorem has a different parameter regime, and their local
comparison uses a uniform neighborhood. Our rare-tail variations are
small in Gaussian L2 and can be large in supremum norm. The package records
the exact hypotheses; no contradiction with that local theorem is claimed.

## 3. One occupied contact constrains the whole source budget

A new global-cost inequality supplies restrictions beyond pointwise anchor
comparisons. If u is an occupied action, its contact source point is
c=Q'(u)/(2K). The supporting line and nonnegative risk give

\[
Q(v)\ge\max\{Kv^2,\ Q(u)+2Kc(v-u)\}\qquad(v\in\mathbb R).
\]

Put D squared=(u-c) squared+r_h(u)/K. Minimizing this lower potential over
every competing action is explicit, and yields the original source-budget
inequality

\[
\boxed{J_*\ge K\mathbb E[(D-|X-c|)_+^2].}
\]

The supporting line remains valid at every point of the action-law support
by continuity from full-contact actions. No low-risk anchors, symmetry of
the optimizer, or action discretization are assumed.

Combining this formula with the incumbent upper bound gives independently
certified necessary conditions for every original optimizer:

\[
|u|\le\tfrac12,\ u\in\operatorname{supp}\mu_*
\ \Longrightarrow\ r_h(u)<.76,
\]
\[
|u|\le1,\ u\in\operatorname{supp}\mu_*
\ \Longrightarrow\ r_h(u)<.77.
\]

For a proposed radius A and risk floor r0, minimization over |u|<=A reduces
the tent radius to sqrt(dist(c,[-A,A]) squared+25r0). Gaussian symmetry,
an explicit Lipschitz bound and analytic contact-location tails reduce the
verification to a complete one-dimensional cover. The producer's
contradiction lower bounds exceed .16810595770 and .16822338348,
respectively; a different contact grid and higher precision independently
confirm both. These are risk caps on occupied central actions, compatible
with the separately proved unbounded risk on occupied remote tails.

The proof and producer are in `contact_budget/`; the final independent
receipt is `audit/Central_Contact_Risk_Caps_Independent_Receipt.json`.

Combining the global contact parabola with binary-prior anchor inequalities
also removes a previously unresolved central island. For the actual
optimal decoder, suppose two trial actions a<b satisfy

\[
r_h(a),r_h(b)\le.2,\qquad
7.95\le b-a\le8.05,\qquad |m|\le1,\quad m=(a+b)/2.
\]

Then

\[
\boxed{[m-.1,m+.1]\cap\operatorname{supp}\mu_*=\varnothing.}
\]

The anchors need not be occupied. A hypothetical occupied middle action
would force the exact original cost lower bound
17027125234823474024506489/10^26, approximately .17027125234823,
which exceeds .167. Independent checks cover all 1600 risk cells,
240,000 Gaussian source-mass cells, and 110,000 parameter combinations,
using a different exact action-minimization algorithm. Action and source
exteriors are included with valid lower bounds. This strengthens the
previous middle-island mass cap to zero under the stated conditions.

The theorem does not establish that an optimizer has anchors in this
particular window, and it does not exclude every possible high-risk island.
Its proof is `structure/Central_Island_Exclusion_From_Contact_Budget.md`;
the independent receipt is
`audit/Central_Island_Contact_Budget_Independent_Receipt.json`.

## 4. Thirteen statistics uniquely reconstruct arbitrary continuous shapes

In action-law coordinates the exact objective is

\[
F(\mu)=K W_2^2(N(0,25),\mu)+\operatorname{MMSE}(\mu).
\]

Fix seven disjoint compact action intervals near the seven principal
bands of a competitive numerical policy. Allow each band mass to vary by
at most 1% of its exact reference value and each conditional mean by at
most .001. Total mass one leaves thirteen independent statistics: six
masses and seven means. The endpoints and exact central statistics are
specified in `law_global/mass_mean_fiber_exact.json`.

For **every** fixed tuple in this parameter box, the minimizer over all
probability laws with those statistics and supports is attained and
unique. The theorem includes new atoms, zero candidate weights, singular
laws, and arbitrary continuous shapes. The source remains the whole
original Gaussian, and every action uses the same full Bayes decoder.

Two independently checked uniform convexity inequalities establish this.
For laws in a common fiber, with f their CDF difference,

\[
\frac{d^2}{dt^2}F((1-t)\mu_0+t\mu_1)
\ge\frac9{10}\int f(u)^2\,du.
\]

For the corresponding increasing encoders in the common source-cell
fiber,

\[
\frac{d^2}{dt^2}J((1-t)T_0+tT_1)
\ge\int(T_1-T_0)^2\,d\gamma.
\]

Fixed masses make the CDF difference vanish between bands; fixed first
moments make its integral on each band zero. Those cancellations suppress
the negative decoder-response curvature. Mean-aware posterior bounds
control every shape in the fiber, rather than just the posterior at a
sampled candidate. Weak compactness and strict convexity give existence
and uniqueness; the reconstruction varies continuously with the thirteen
statistics.

There is also an explicit convergent reconstruction procedure. Alternate
the common Bayes decoder with the globally minimizing encoder subject to
the fixed band and mean constraints. Each encoder update uses seven scalar
mean multipliers and monotone pointwise inversion. Independent bounds on
frozen-decoder curvature and the cross-decoder derivative give

\[
\|\mathcal B(T)-\mathcal B(S)\|_{L^2(\gamma)}
\le\frac8{35}\|T-S\|_{L^2(\gamma)}.
\]

Thus the exact iterations converge to the unique fiber optimizer from
every admissible initialization. Ten exact updates have encoder L2 error
below 9.342e-8, using the maximum band width .24. A validated approximate
implementation must additionally bound its per-update errors; the ten-step
number is an exact-iteration theorem, not an unqualified floating runtime
claim. The proof is `posterior_shape/Constructive_Fiber_Contraction.md`.

This is a much smaller conditional description than the previous compact
moment construction, but it is not a replacement theorem on that larger
class. In particular, these seven intervals are bounded, whereas every
exact original optimizer has unbounded action support. The required entry
into a suitable class and an exact noncompact tail extension are missing.

Additional independently checked action-cell bounds give frozen-decoder
curvature greater than 2.125 throughout the seven bands. They imply
conditional variance caps for the reconstructed minimizing shapes, useful
for a future reduced outer-parameter analysis. They do not prove convexity
of that outer problem. The reference Schur-complement screen still has
uncontrolled uniform kernel and unseen-action contributions.

## 5. A complete continuous-fiber value certificate

For the exact central thirteen-statistic fiber, the unique attained value H
satisfies the independently checked enclosure

\[
\boxed{.16693879206<H<.16693892772.}
\]

This interval covers the full continuous-law class, not just an action
grid. The candidate used to generate its supporting functional has 2007
sites; all 2000 within-band action cells were bounded continuously.
New actions between sites are therefore included in the lower bound.

For the certified candidate mu, whose source first variation is finite,
and its Bayes decoder h, a first-variation price is

\[
G(u)=Ku^2+r_h(u)+2K\int_u^A Q_X(F_\mu(v))\,dv.
\]

Choose affine minorants G(u)>=c_j+beta_j u throughout each band.
The law-mixture convexity then gives

\[
H\ge F(\mu)+\sum_j(m_jc_j+\beta_j M_j)-\int G\,d\mu.
\]

Directed Gaussian quadrature, complex-strip error bounds, analytic
observation-tail estimates, and interval-complete cell prices make this a
certificate for every shape. An independent calculation used 320-bit
arithmetic and a different observation mesh. This restricted value is
above the unrestricted incumbent and is not an original lower bound.

## 6. A stronger convexity shortcut fails

It is tempting to infer joint convexity while the thirteen statistics
vary. That inference is false on the whole proposed parameter tube.

We constructed a law supported at the two endpoints of each band with
exactly the central masses and means. A feasible perturbation remaining
inside the statistic box has directed second derivative less than
-.00895834949. All endpoint masses are positive. This disproves joint
convexity of the unrestricted shape tube, even arbitrarily close to its
central outer parameters. It does not contradict convexity on each fiber,
because the perturbation changes the outer statistics.

The counterexample costs about .17188, above the competitive cutoff. A
possible repair therefore requires a proved cost-sublevel or shape-entry
restriction; merely shrinking the outer parameter box cannot fix it.
`law_global/endpoint_law_nonconvexity_directed.json` records the exact
counterexample. Conditional variance and CDF-distance consequences of the
fiber certificate are retained as necessary sublevel restrictions, not as
a completed joint-convexity theorem.

## 7. Stronger original lower and upper bounds

The new lower bound improves the inherited one by more than
.00006758989571328. It retains the previous complete source allocation,
whole-source action rounding, 176-node source comparison, and 1014-domain
action cover. Both Gaussian source tails remain allocated; no extra tail
mass is added a second time.

The new step compresses the last two ordered actions of each risk factor
into a stronger terminal-tail certificate. It retains both their
likelihood contribution and the shift of their common posterior mean.
The final version uses the exact terminal gap on the existing .1 action
lattice, so this improvement requires no extra dynamic-program state.
Directed tables and complete integer witnesses support the exact lower
fraction stated at the beginning of this report.

The final independent audit checks every table coefficient and separately
replays the full cover. Earlier v1 witnesses are preserved; v2 is an
intermediate producer result. The final v3 certificate is checked against
the inherited baseline and does not require treating v2 as independently
audited.

This method still has a certified fixed-model ceiling below
.16292308457283 after its source-transfer charges. Therefore optimizing
this particular relaxation perfectly cannot close the original gap.
A separate floating diagnostic attributes most of the remaining risk
loss on a test profile to letting different source groups use separate
decoders; it is not a new rigorous lower bound. A future global comparison
must retain more of the single common decoder, as well as reduce the
rounding and transfer allowances.

The upper improvement is explicit and very small. Starting from the
inherited degree-nine encoder, replace the identity action on
[37.413026737160436,38] by 36.05 and reflect this patch oddly on the
negative side. Keep the inherited full Bayes decoder. The encoder remains
nondecreasing. Directed risk integration proves a saving greater than
5.0942286854601885e-14, giving the new strict upper bound
.166922310095798897. An independent posterior reconstruction and doubled
noise grid verify the saving. This is a feasible policy improvement, not
a claim of stationarity or optimality.

## 8. What remains unresolved

The new tail results eliminate asymptotically linear, regularly varying,
and o-minimal formula tails. They leave oscillatory exact representations
open. The thirteen-statistic theorem gives exact, unique inner shape
reconstruction on a prescribed compact class, but no original optimizer
can be captured by those bounded supports. Neither a valid tail extension
nor global entry into a finite-dimensional outer class has been proved.

The unrestricted lower bound remains strictly below the feasible upper.
The fixed lower-bound model has an identified ceiling, and the larger
shape tube has an explicit nonconvexity witness. Neither can be declared a
global certificate by numerical refinement alone.

The source-allocation/common-posterior route is also retained with its
scope marked. Incorporating a total source-cost budget improves individual
posterior bounds in floating experiments, but independently minimizing
them across observation points loses the requirement that one law attain
all those bounds simultaneously. Those experiments alone give no island
exclusion. The separate contact-parabola certificate in Section 3 supplies
an exclusion under its explicit anchor conditions.

## 9. Reproducibility and preservation

All Round42 and earlier mathematical files remain unchanged. The archive
includes the unchanged Round42 archive with SHA256
`fbf35729bfa26101b1b26aa6cae391a929549f1bb09c82b135eaee85a337f01f`,
the new proofs, directed witnesses, producer scripts, and independent audit
receipts. `Witsenhausen_Round43_Work/Round43_State.json` records exact scope
and final results. `Artifact_Manifest.json` records the length and SHA256
of every other archive member.

After extraction, `Witsenhausen_Round43_Work/restore_prior_dependencies.py`
verifies and restores the prior dependency chain without overwriting
differing files. The component notes specify reproduction commands and
which intermediate calculations are exploratory. Historical producer
receipts may say an audit was pending; the final independent receipts and
state record determine the completed checkpoint status.
