# Witsenhausen research, Round46

2026-09-25. Canonical parameters: X~N(0,25), Z~N(0,1), K=k^2=1/25.

**Both original problems remain open.** This round proves an effective
tail-entry chain through complete smooth action bands, constructs a more
robust finite-coordinate architecture, and certifies new exclusions of
the old rounded candidate. It does not identify an original globally
optimal policy or certify a concrete finite family containing one.

The requested goals remain exactly:

1. An independently prescribed, useful finite-parameter class containing
   an attained exact optimizer of the original problem.
2. An identified original policy with a proof of dominance over every
   admissible policy.

Unknown functional inputs, uninstantiated neighborhoods of an optimizer,
unbounded-dimensional catalogues, epsilon approximations, restricted
minima, and person-by-person stationarity do not meet these goals.
Uniqueness is not required.

The objective throughout is

    J(T)=(1/25) E[(T(X)-X)^2]
          +MMSE(T(X) | T(X)+Z).

The strongest certified original value bracket is unchanged:

    0.16189702343879567 < J* < 0.166922310095798897.

Its exact lower endpoint is
8344109051872474724908856159/51539607552000000000000000000;
the exact upper endpoint is 166922310095798897/10^18.
The new lower bounds below apply to specified excluded classes, not
to every original policy.

## 1. What changes in the effective original tail argument

Round45 established eventual geometric profiles, smooth complete bands,
sharp core asymptotics, geometric phase corrections, and exact two-tail
reconstruction under its stated hypotheses. Its original entrance scale
was not numerical. Round46 supplies explicit steps through the full-band
structure without assuming a preceding canonical thin core.

All references in this report are relative to
`Witsenhausen_Round46_Work/` unless explicitly identified as earlier work.
Independent reviews are linked to producer hashes; the audit index records
their current consistency and retains conditional scopes.

### 1.1 All-real cone and recurring actual gaps

For every original optimizer, the lower convex envelope C of
Q(u)=Ku^2+r_h(u) satisfies, for all real u,

    Ku^2<=C(u)<=(K*5007/5000)(u^2+10^12).

Consequently

    |T(x)-x|<=sqrt[(7/5007)x^2+(5007/5000)10^12].

In particular .96<T(x)/x<1.04 for |x|>=10^8, and occupied remote
actions have an explicit small normalized risk. The proof uses a
finite-noise whole-tail escape policy and bounds its false positives
and misses. It does not infer a rate from a qualitative limit.

For every R>=10^9 there is an actual maximal positive support gap
(a,b), with b in [R/5,5R], such that

    (b-a)/b>1/50.

The proof combines the cone, posterior monotonicity, a source-induced
Gaussian moment bound, and an integrated log-partition contradiction.
Reflection handles the other tail without assuming oddness.

Producers: `entry/Effective_Original_Cone_From_Finite_Noise_Escape.md`
and `entry/Effective_Macroscopic_Gap_Recurrence.md`. Both have independent
analytic reviews and exact arithmetic receipts.

### 1.2 Collapse the entire tail, then locate its mass at its endpoint

Take any qualifying gap with b>=2*10^8 and source threshold c. Write
p=Pr(X>=c) and let mu_L be the complete left action sublaw. The scalar
objective obtained by replacing the entire right source tail by u is

    f(u)=K E[(u-X)^2|X>=c]+MMSE(mu_L+p delta_u)/p.

Its exact Gaussian MMSE Hessian gives f''>=K on the entire half-line
u>=b. There is no upper-action truncation or removed-right-tail error.
Strong Jensen and exact collapsed-policy comparison imply

    Var(T(X)|X>=c)<=20000/c^2.

Variance alone leaves a rare-endpoint problem. A new comparison with
the original first-response endpoint b at source c removes it. If
m=E[T(X)|X>=c], then

    0<=m-b<=400/c,
    E[(T(X)-b)^2|X>=c]<=180000/c^2.

The proof keeps the full original MMSE in its objective constant and
uses constrained strong convexity, including a possible minimizer at b.
It does not assume positive atom mass at b.

Producers: `entry/Effective_Whole_Tail_Collapse_And_Thin_Core.md`
and `entry/Effective_Tail_Core_Endpoint_Localization.md`. Independent
reviews rederive both the Hessian and the exact objective comparisons.

### 1.3 Actual endpoint risk, source separation, and posterior transition

Using the complete tail moments and the original decoder, sign splitting
of the exact Gaussian derivative gives

    r_h(b)<2b/325+4200<b/100,
    b-c>=b/101,
    2b/2525<=-r_h'(b)<b/325.

The positive-noise estimate multiplies two bounds on the decoder error
instead of squaring an exponential tilt bound. Gaussian weighting then
cancels the exponential, including every arbitrarily remote right action.

Let D_* be the unique crossing of the complete left and right output
subdensities and put d=b-D_*. For b>=10^12,

    1/(200000b)<phi(d)<20/b,
    2log b-8<d^2<2log b+24.

No preceding-core identification is used: support separation squeezes
the posterior odds, and the original first-response derivative bounds
the resulting weighted risk. The earlier conservative logarithmic-window
and signed-risk derivations are preserved as separate proofs.

Producers: `global/Effective_Endpoint_Risk_From_Whole_Tail_Moments.md`,
`entry/Effective_Logarithmic_Posterior_Transition_Window.md`, and
`global/Effective_Squared_Logarithmic_Transition.md`. These have
independent hash-linked analytic PASS reviews.

### 1.4 Exact smooth source plateaus and sharp whole-tail moments

The useful new curvature identity is

    r_h''(u)=2+E[(Z^2-1)g(Z)^2+4Zg(Z)],
    g(z)=u-h(u+z).

For every real g and |z|>=2, its quadratic part is at least -16/3.
Below the actual posterior transition, the separated left support makes
g large and yields a positive curvature contribution. This avoids the
need to approximate the preceding posterior by an atom.

At the explicit conservative cutoff b>=exp(10^9),

    Q''>=b^(.9) on [b,b+51].

Global first-response comparison confines every response for
c<x<=201b/202 to that interval. It is therefore one unique smooth
branch. A second application on the first source unit gives, for
1<=j<=100, the complete conditional tail bound

    E[(T(X)-b)^j|X>=c]<=j![10^12/(b^2 d)]^j.

A pointwise source core of width 2600log(b)/b omits at most b^-100
of the complete tail mass. All remaining source points are bounded
using the original global encoder envelope.

Producer: `entry/Effective_Smooth_Initial_Plateau_And_Sharp_Tail_Moments.md`.
Its independent review checks global response confinement as well as
the complete moment remainder.

A separate relative-curvature proof, recorded in
`literature/Arbitrary_Head_Relative_Curvature_And_Smooth_Core.md`, improves
the displayed source-slope estimate to 3232/(bd) on the whole initial
source plateau at b>=exp(12544). It compares r'' directly with -d*r'
and proves positivity at every stationary point in the confinement
interval. It has a separate independent analytic PASS review.

### 1.5 Effective complete bands and indefinite forward propagation

The full initial branch survives a positive observation tilt of order b:
its displacement has an exponential survival rate at least a constant
times b^1.8. Later source points are controlled by the exact trial-action
bound

    X>=b+D/2-b/(8D),      D=T(X)-b>0.

Combining this with Gaussian source decay and survival integration gives
the complete-prior estimate

    |h(y)-b|<=100b^(-1.8),  b-1<=y<=1.045b.

This includes the entire early branch, every future action, and the
complete earlier head. It does not discard all but a selected mass core.
The curvature kernel then proves

    Q''(u)>=2,     b<=u<=1.04b.

The occupied-risk cone excludes all actions in [1.015b,1.04b]. The
first following support gap (A,B) must therefore satisfy

    b<A<1.015b,     B>1.04b,
    (B-A)/B>5/208>1/50.

Strict convexity excludes hidden gaps within the complete current band
[b,A], whose original source slope is at most .04. The next endpoint
B satisfies the same qualifying-gap hypotheses, so the construction
repeats. The anchors grow by a factor greater than 1.04 and their bands
and gaps exhaust the positive tail beyond the starting anchor. Reflection
gives the other tail independently.

Taking R=5exp(10^9) in the recurring-gap theorem supplies a starting
anchor in [exp(10^9),25exp(10^9)]. Thus the full-band structural entrance
is now explicit. The size of this cutoff is not a numerical practicality
claim.

Producer: `global/Effective_Forward_Core_Dominance_And_Full_Band.md`.
The root and a separate agent independently reviewed the complete proof;
both hash-linked reviews pass. A third independent review also passes.

The independently reviewed addendum
`literature/Lower_Cutoff_Full_Band_And_Sharp_Moments_Addendum.md`
reduces the full-band, sharp-moment, and source-core cutoff to exp(12544),
using the relative-curvature source slope and only the weaker initial
requirement Q''>=2. Its initial anchor window is
[exp(12544),25exp(12544)]. The earlier stronger unconditional estimate
Q''>=b^(.9) retains its exp(10^9) cutoff.

### 1.6 Numerical neighboring-band and scalar recurrence bounds

The connector/Maxwell producer now derives an actual finite-noise
residual. The next band endpoint is first proved to lie a macroscopic
distance from b; only then is its risk compared to the constant decoder b.
This order matters: a fixed displacement of 51 is not enough to make
the left-transition error small in absolute terms at a giant b.

For successive qualifying endpoints b,B and the source cut x between
their cells, the proof gives

    1.04<B/b<1.096,
    |x-(b+sqrt(1.04)B)/(1+sqrt(1.04))|<10.

The entire completed band's source slope is at most .04. Its source
hazard therefore controls its likelihood under the next order-b
observation tilt. With the complete earlier head and complete new right
tail included, the exact crossing identity has a log-likelihood error
at most 4. Gaussian Mills bounds then give an absolute mass-equation
error at most 500.

For the actual endpoint ratios r_n=b_n/b_(n-1), define

    E(r,t)=25(r-1)^2
      -[(sqrt(1.04)r+1)^2-(sqrt(1.04)+1/t)^2]
         /(1+sqrt(1.04))^2.

The resulting original-policy estimate is

    |E(r_n,r_(n-1))|<=1000sqrt(2log b_n)/b_(n-1).

It supplies a numerical forcing constant for the independently checked
weighted recurrence contraction, whose coefficient is 411/875<1/2.
The explicit conversion to actual whole-cell means has forcing constant
2000. The alternate finite reference orbit carries the first ratio as a
scalar parameter and captures the actual mean sequence in weighted radius
10000. This numerical recurrence theorem retains its conservative
exp(10^9) cutoff. Its independent review and the final audit index record
the precise indexing and hypotheses.

Producer: `entry/Effective_Connector_Maxwell_And_Two_Core_Residual.md`.
The actual-sequence residual is distinct from a Lipschitz bound for the
tail operator on all fields in a prescribed parameter domain. The latter
is still needed to close the finite-family construction.

## 2. A central representation which survives changing support topology

The new construction uses the smooth field A=Q'/(2K) before convexification.
Continuous isotonic projection is nonexpansive in the supremum norm.
Projecting A, clipping to a source interval, and applying its Gaussian
CDF gives the exact constrained first-response action CDF, including
endpoint atoms and changing support gaps.

This uses the contraction idea in Fan Yang and Rina Foygel Barber,
*Contraction and uniform convergence of isotonic regression*,
[arXiv:1706.01852v3](https://arxiv.org/abs/1706.01852v3). The required
continuous version is proved directly in the workspace; a discrete
theorem is not silently substituted for it.

For a fixed exterior law, the resulting Bayes update maps all continuous
input fields into uniformly smooth output fields, with explicit Gaussian
moment constants. Piecewise-linear projection of sufficiently high finite
order removes the remaining coordinates by contraction. This gives an
exact finite-coordinate theorem for a fixed exterior, not goal 1 by itself.

For variable tails, strong-isotonic boundary repairs and explicit finite
piecewise-affine barriers keep the final head cells monotone, inward,
and concentrated. The earlier six-cell-per-side construction is preserved.
The effective cone yields a stronger one-cell-per-side likelihood
certificate under its displayed finite rows, reducing the architecture
to three continuous fields before high-coordinate elimination.

The interior can change its band topology. The construction no longer
requires an unknown functional center or a fixed list of its action bands.
It still requires an actual capturing finite parameter box and uniform
tail-completion and projection certificates.

The bounded-core constants are now explicit as well: the repaired law's
mass in [-64,64] gives |h(y)|<=2|y|+66. For head actions in [-M,M],
one may take a smooth output bound 100(3M+67)^2 and an inward barrier
slope 1/[1000(3M+67)^2]. The still-missing input to the projection order
is the Lipschitz constant of the complete head-plus-tail update, which
depends on a certified matrix for all stages of the tail reconstruction.
These bounds and the exact remaining gates are reviewed in
`global/Effective_Core_Bounds_And_Tail_Operator_Gates.md`.

The broad scalar ratio interval cannot be substituted into the earlier
collar rows without checking them: some old sufficient likelihood
exponents become positive. A finite warmup or different collar rows can
repair this compatibility issue, but their complete finite-domain
certificate must actually be supplied.

Producers and independent reviews are in `literature/` and `audit/`:
`Isotonic_Convex_Envelope_Core_Chart.md`,
`Strong_Isotonic_Boundary_and_Collar_Repair.md`,
`Explicit_Piecewise_Affine_Collar_Barriers.md`, and
`Single_Boundary_Cell_With_Effective_Cone.md`.

## 3. Stronger original common-decoder exclusions

A new source-interval lower bound retains one common decoder at each
observation. Source intervals may cover only part of the real line;
the omitted original costs are nonnegative. Observation intervals are
disjoint. The model can use exact interval-factor minimization or a
certified Fenchel dual. This retains information lost by the previous
ordered alphabet model.

For the literal old rounded witness, every original encoder within
1/400 of its action values on [-33.66,38.94], with arbitrary behavior
outside, satisfies

    J>=94101436697313113/562949953421312000
      =0.16715773067466186... .

The lower exceeds the incumbent by 0.00023542057886296797... .
This fixed-action tube does not include moving discontinuities.

The additional moving-threshold certificate handles an entire parameter
box. For the rounded periodic family with spacing d, anchor p, and slope s,

    d in [6.5985,6.6015],
    p in [2.6385,2.6415],
    s in [0.03985,0.04015],

and arbitrary encoder behavior outside the same source interval,

    J>=187990819319089403/1125899906842624000
      =0.1669693888209606... .

This exceeds the incumbent by 0.00004707872516... . It includes the
motion of both cell jumps and rounding thresholds. The proof actually
covers the larger class specified by 89 explicit source/action domains.
Independent 384-bit Arb calculations and Python arbitrary-size integer
arithmetic reproduce all 85,000 observation cells and the exact bound.

These are meaningful local exclusions of the old obstruction. They do
not prove central support nonemptiness or exclude every central-empty
optimizer. No unconditional lower endpoint of the original value bracket
has changed.

Producers: `central/Source_Interval_Common_Decoder_Lower_Bound.md`,
`central/Moving_Threshold_Parameter_Box_Exclusion.md`, and their scripts
and directed receipts. The separate floating periodic-family screen
is diagnostic only; it is not a certificate.

An independently audited two-endpoint Maxwell dual additionally enforces
both endpoint slopes and the gap cost equality on this same common
decoder. Its observationwise minimization is an explicit piecewise
quadratic problem. A complete finite parameter cover remains missing.

## 4. The unrestricted comparison route and a quantified obstruction

The exact CDF comparison is an extension of the Round32/33 identity,
not a newly discovered identity. For an exact mutual-response reference,
the extension covers every finite-second-moment competitor, including
atomic laws and nonmonotone encoders, through

    J(T)-J(T0)
      =rearrangement slack + contact slack
        +CDF transport Bregman energy - Bayes rematching regret.

The mismatch numerator is exactly linear in the CDF difference. The
denominator is the actual competitor output density. Verified CDF and
density envelopes give a concrete sufficient integral-operator norm
certificate, with a finite Gram matrix and a complete residual bound.
No such certificate has yet been instantiated for an identified globally
optimal original policy.

The companion rare-tail calculation sharpens the earlier failure of
local Hessian sufficiency. At the exact small affine mutual response
alpha=(5-sqrt(21))/10, changing only X>=R to tX has a detectability
threshold t=sqrt(alpha). The actual finite-amplitude regret-to-slack
ratio can approach

    (1+sqrt(alpha))/(1-sqrt(alpha))=1.51354058...,

although the local weighted operator norm squared is 1-alpha<1.
The critical scaling t=sqrt(alpha)+b/R gives the explicit Phi(b)
transition. The proof keeps the deleted original tail and actual
likelihood denominator. This is an obstruction analysis, not a better
competitive policy.

Producers: `global/Exact_CDF_Slack_and_Nonlinear_Global_Certificate.md`
and `global/Rare_Tail_Detectability_Transition.md`, both independently
audited with their exact hypotheses retained.

## 5. Remaining obligations and preserved record

The effective entry work still has to be connected to a concrete finite
reconstruction domain: fix a capturing endpoint/head/phase box, verify
all uniform two-tail completion constants, and instantiate a projection
order. The new numerical actual-sequence residual does not provide the
required parameter-difference bounds for the eliminated functional
operator. The scalar contraction and alternate reference-orbit routes
retain that explicit distinction.

Global dominance additionally needs an identified exact policy and a
comparison certificate covering all possible improvements. Neither
the new local exclusions nor an exact finite-coordinate architecture
alone establishes that comparison.

The additive literature ledger preserves every earlier paper, failed
approach, and qualification. Round46 also preserves failed numerical
screens and implementation corrections alongside the final audited
certificates. The continuation checkpoint records the new forward and
adjacent-recurrence ideas, distinguishing proposals from proofs.

The Round45 cumulative archive is embedded unchanged. Its verified
SHA-256 is
e9c6d1c91a8567bd2b6a4e147062f7dae35c5625ac12c6f30628d2b0d1954f2f,
with 344040630 bytes and 1294 members. It in turn preserves the earlier
cumulative work. No earlier research is replaced by this report.
