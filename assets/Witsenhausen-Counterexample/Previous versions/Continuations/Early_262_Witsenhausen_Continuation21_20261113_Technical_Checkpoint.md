# Witsenhausen continuation 21

NEW checkpoint, 13 November 2026. This continuation turns a previously
unperformed finite-dimensional global search into an executable continuous
simplex certificate and tests it on small prescribed action alphabets. It
does not solve either original exact optimizer problem or change the retained
unrestricted objective endpoints.

## 1. What was already known and what changes here

C4 already gave an unrestricted finite approximation theorem, including
complete Gaussian source and observation tails. It reduced the objective to
an action-probability simplex, then replaced that simplex by rational
probability vectors with denominator N. Its probability rounding debt was
explicit, but its global search was not performed.

C21 does not claim that finite approximation itself is new. Such approximation
results also appear in Saldi, Yüksel and Linder, *Finite Model Approximations
and Asymptotic Optimality of Quantized Policies in Decentralized Stochastic
Control*, https://arxiv.org/abs/1511.04657. The contribution within this
continuation is the explicit continuous-cell certificate, a terminating
implemented evaluator, and an executed global cover on a small alphabet.

The probability denominator N and its rounding debt are absent from the new
certificate. Instead, every leaf of an exact subdivision covers a whole
continuum of probability vectors. No local solver's minimum or convergence
status is used as a global lower bound.

## 2. The continuous-cell lower bound

Let X_R have the N(0,25) law conditioned on |X| <= R. Write its variance as
v_R and its quantile as Q_R(t), and define

\[
C_R(t)=-\int_0^t Q_R(s)\,ds.
\]

For ordered prescribed raw actions a_0,...,a_d, a probability vector p,
cumulatives t_i, mean m(p), and gaps Delta_i=a_{i+1}-a_i, the complete
centered-policy cost is exactly

\[
F(p)=S_0(p)+G(p),
\]

\[
S_0(p)=\frac1{25}\left[v_R+\sum_i p_i a_i^2
 -2\sum_{i=0}^{d-1}\Delta_i C_R(t_i)\right],
\qquad G(p)=\operatorname{MMSE}(p)-\frac{m(p)^2}{25}.
\]

The actual centered actions are a_i-m(p). Their channel risk equals that
of the raw actions by translation invariance. The Gaussian-quantile source
integrals and the entire observation line are retained.

S_0 is convex because C_R is concave. G is concave because Bayes risk is
an infimum of functions linear in the prior probabilities, and -m(p)^2
is concave. For a simplex cell with vertices v_j and any anchor c in the
cell, define

\[
L_C=\min_j\left[S_0(c)+\nabla S_0(c)\cdot(v_j-c)+G(v_j)\right].
\]

Then **F(p) >= L_C for every p in the entire cell**, including zero-mass
faces and asymmetric laws. In executable certificates every displayed
quantity is replaced by an outward enclosure, and the lower endpoint is
used. Source gradients at the probability faces remain finite because the
conditional source quantiles have endpoints -R and R.

Proof: `continuation21/global_obstruction/Continuous_Simplex_Global_Certificate_And_Convergence.txt`,
Sections 1-4. The source and channel computations are implemented in
`continuation21/finite_evaluator/certified_staircase_cost.py`.

## 3. Coverage, convergence and actual computation

The driver starts with the entire probability simplex. It bisects a longest
Euclidean edge at its exact rational midpoint. The two child simplexes have
union equal to the parent. The certificate records the full tree and all
terminal cells, so a missing region cannot be silently discarded.

After at most d(d+1)/2 splits along any lineage, the Euclidean diameter
contracts by at least sqrt(3)/2. Bounded source gradients and a global
Lipschitz bound for G therefore prove finite termination at every positive
target tolerance, provided the certified primitives are evaluated to the
specified accuracy. This is a termination theorem, not a practical
complexity guarantee in large dimension.

The implemented finite-policy evaluator supports rational source thresholds
and rational action probabilities. It evaluates complete Gaussian cell
moments or conditional-source quantile transport, followed by the full
finite-mixture Bayes risk. Arb/Acb balls provide outward enclosures.
Observation tails are bounded explicitly. A finite number of adaptive
integration attempts is followed, if necessary, by a composite midpoint
rule with a proved error bound and increasing arithmetic precision.

The numerical audit tests a genuine complex pole, complete real-interval
quadrature, independently bisected Gaussian quantiles, tiny source-tail
masses, zero weights, centering and invalid inputs. It found and corrected
a fallback counter that had confused source-precision retries with actual
adaptive integration attempts. This affected efficiency, not the validity
of previously accepted enclosures.

The completed three-action minimum has exact rational endpoints in
`Continuous_Simplex_Certificate.json`. Rounded outward, its bracket is

\[
[0.242228191784374314082446223036,
 0.242229144406270498670890469915].
\]

Its width is below 1e-6. The producer used 342 bisections and 343 terminal
cells in about 16 seconds. The separate cover review passed 4,809 checks
and rejected five corrupted certificates. The cost evaluator passed 82
producer checks and 2,101 separate numerical checks. The analytic constant
and coverage-identity ledger passed 22 exact checks.

A broader search used seven raw actions {-18,-12,-6,0,6,12,18} and R=40.
After 500 bisections and 501 terminal cells, in about 52 seconds, its valid
bracket remained [0, 0.182722524], rounded outward. Its requested 1e-3
width was not reached. The recorded status is GAP_OPEN. This failed
accuracy target is retained, not converted into a successful global solve.

The inherited original lower bound L can be combined separately with the
complete-source extension in Section 4. Since W_seven >= V_40 and
J* <= p_40 V_40 + D_40, the seven-action value also satisfies

\[
W_{\rm seven}\ge L-1.1\times10^{-13}.
\]

Thus the combined retained bracket is [L-1.1e-13, 0.182722524]. Its lower
side depends on the separately verified C20 certificate. It is not an
improvement produced by the new cell bounds or a new original endpoint.

The current implementation stores dense simplexes and defaults to an
explicit guard of 12 action sites. Its Python API permits a different
guard, but no high-dimensional benchmark cover has been executed.

The three-action example concerns raw actions {-6,0,6}, conditional source
cutoff R=20, arbitrary real probability weights, and exact centering. Its
minimum is a restricted-alphabet value. It is not J*, and its numerical
lower endpoint must never be placed in the original benchmark bracket.
The independent checker reconstructs the tree without importing the
producer's branch-and-bound code, then reevaluates the primitive bounds at
higher precision and tighter tolerance.

## 4. Exact connection to the original all-policy problem

No fine tail entrance, prescribed optimal head, bridge template or numerical
upper-policy premise is required for the following transfer.

The zero policy gives V_R <= 1 for the conditional-source problem. The
attainment and same-law Bellman argument then supplies a centered optimizer
with

\[
|T(x)|\le2|x|+10.
\]

Thus A=2R+10 suffices. Choose the **complete** lattice from -A to A with
spacing eta=A/M <= 1/5, for integer M. The inherited shifted-rounding proof
gives a centered lattice policy with objective increase at most
39 eta^2/200. Its continuous translation cancels upon centering.

Let p_R=P(|X|<=R). If a complete continuous-simplex search on this entire
lattice actually certifies ell <= W_(R,eta) <= u, then

\[
p_R\left(\ell-\frac{39}{200}\eta^2\right)
\le J^*\le p_Ru+D_R.
\]

Here D_R pays both source tails and the complete observation-line error
of a feasible extension. Set T(x)=x on the source tails and clip the head
decoder's noise-regression correction at magnitude 8. For R=40 a fresh
exact rational bound gives

\[
D_{40}<1.1\times10^{-13}.
\]

Proof: the continuous-cell note, Section 7, with unchanged C3 and Round77
proof copies and exact checks. The lower side applies to all measurable
original policies. The upper side comes from a feasible complete extension.
Nothing asserts a lossless finite representation of the exact optimizer.

For R=40, A=90 and eta=1/1000, the complete alphabet has 180001 sites.
If its global value were enclosed to width 2e-7, the resulting original
value bracket would have width below 3.9500011e-7. This is a conditional
error budget. That full computation has **not** been performed. The small
executed alphabets do not satisfy the complete action-admission condition.

## 5. Exact endpoints and unresolved original goals

The retained original lower and upper rational values are copied unchanged
from C20 into `Accepted_Results_Continuation21.json`. The lower display is

\[
0.163196167383036215245359018016624593672484548388652388028708.
\]

The upper display is

\[
0.166922310095540647682618268095949385585301011016935079326852.
\]

C20's full 35-task lower-bound replay is not repeated in C21. This
continuation neither improves those endpoints nor certifies equality.

The full action-admitting global search remains unfinished. The unknown
optimal compact head, full bridges and entrances have not been recovered.
A practical prescribed exact optimizer-containing class and a complete
exact policy with an unrestricted global optimality proof remain missing.

Computability of the value and convergence of approximate policies do not
alone select a computable exact optimizer when minimizers may be nonunique.
On an appropriately computably compact domain, a unique minimizer of a
computable continuous function is computable by compact exclusion search.
No uniqueness theorem for the present optimizer is proved here.

All new reviews are internal separate-agent reviews. The analytic arguments
are written proofs, not proof-assistant formalizations. Exact rational
checks, ball arithmetic, numerical cover verification and file-integrity
checks have different roles and are identified separately in the package.
