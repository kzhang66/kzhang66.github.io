# Witsenhausen Continuation22: parameter normalization and posterior coupling

NEW continuation record, 13 November 2026. This is not a reconstructed
historical artifact. Both original exact optimizer goals remain open.
No unrestricted objective endpoint changes in this continuation.

## 1. The problem and retained endpoints

Let X have distribution N(0,25), let Z have distribution N(0,1) independently,
and put K=1/25. The original problem is

\[
J^*=\inf_{T,h}\mathbb E\{K[T(X)-X]^2+[T(X)-h(T(X)+Z)]^2\},
\]

where the infimum ranges over admissible measurable encoder and decoder pairs.
The retained downward lower display and upward upper display are

\[
0.163196167383036215245359018016624593672484548388652388028708
\le J^*\le
0.166922310095540647682618268095949385585301011016935079326852.
\]

The exact rational endpoints are copied without alteration from C21 into
`Accepted_Results_Continuation22.json`. The displayed lower rational is

\[
\frac{40799041845759053811339754504156148418121137097163097007177}
{250000000000000000000000000000000000000000000000000000000000}.
\]

The internal certified lower rational is slightly larger. Its complete
numerator and denominator are retained in the JSON. C20 freshly replayed the
separate original lower package: 35 tasks and 2,183 input bindings passed in
about 1,076 seconds. C22 does not repeat that full replay or the original
upper certificate. No result below replaces that separate lower proof.

## 2. Exact mean normalization with unchanged approximation debt

C21 reduced the conditional-source problem X_R=X given |X|<=R to a continuous
probability simplex on a finite raw action lattice. Write its cost as

\[
F(p)=S_0(p)+G(p),\qquad
G(p)=\operatorname{MMSE}(p)-m(p)^2/25,
\]

where S_0 is the convex exact Gaussian quantile transport cost and
m(p)=sum_i a_i p_i. The actual actions are a_i-m(p).

For A=M eta, a centered conditional optimizer bounded by A can be shifted,
rounded and centered with inherited average cost debt 39 eta^2/200.
C22 proves that integer translation of the raw action labels can always
put their mean in [-eta/2,eta/2] while preserving the actual centered policy.
The complete prescribed raw support is

\[
\eta\{-(M+1),\ldots,M+1\}.
\]

There are only two extra sites. An exact asymmetric counterexample proves
why they cannot silently be dropped from this particular normalization.
No symmetry assumption is imposed on the unknown optimizer.

The resulting mean polytope has a point mass at zero and two-atom vertices
on its two mean boundaries. Its vertex count is exactly
2(M+1)(M+2)+1. The artificial mean penalty has magnitude at most eta^2/100.
For R=40, A=90 and eta=1/10 this means 1,803 raw sites and 1,625,405 vertices.
These are domain counts, not an executed global search.

The unrestricted value transfer remains

\[
p_R\bigl(\ell-39\eta^2/200\bigr)\le J^*\le p_Ru+D_R,
\qquad D_{40}<11/10^{14},
\]

conditional on an actual global enclosure ell<=W_slab<=u over the entire
admitted mean polytope. The source admission A=2R+10 and tail estimate are
inherited from C21. That full global enclosure has not been computed.

Given a certified conditional feasible upper B, every slab minimizer also
satisfies S_0<=B+39 eta^2/200+eta^2/100. Any finite collection of certified
source-tangent cuts at this threshold preserves the exact slab minimum.
Intersection vertices can have more than two atoms and must be recomputed.

Proof: `continuation22/mean_phase/Fundamental_Mean_Slab_And_Exact_Action_Admission.txt`,
Sections 1-7. Exact checks and independent analytic review are supplied.

## 3. A rigorous obstruction, including source and moment budgets

Restricting the mean fixes a large artificial penalty. It does not make
a single whole-domain convex minorant of G sharp enough. This statement
has a specific scope: the relaxation retains exact S_0 and substitutes
one convex function g<=G. It includes the supremum of all affine lower
functions on the same domain. It does not include arbitrary convex
reformulations of the complete objective or local subdivision.

The first witness shows that every such whole-slab relaxation has minimum
below 0.05. A stronger witness survives the convex restrictions

\[
|m|\le0.05,\qquad S_0\le0.155,\qquad\sum_i p_i a_i^2\le30.
\]

Use two symmetric, saturated nearest quantizers of spacing 6.8. Their
phases are 0 and 3.4, their outer actions are respectively +/-34 and +/-37.4,
and the source is conditioned on [-40,40]. Both laws have exactly zero mean,
belong to the admitted 0.1 lattice and satisfy both budgets. Their source
costs are approximately 0.1541289890 and 0.1541376777.

Their equal mixture law has its own monotone quantile source transport,
with source cost approximately 0.0416991933. A complete infinite-coset
hard decoder bounds each component's MMSE above by approximately 0.0311592185.
All Gaussian tails are paid by an explicit convergent series and geometric
majorant. Jensen's inequality then forces every convex minorant relaxation
on a convex domain containing these two laws to have minimum

\[
\inf_p[S_0(p)+g(p)]<0.072858411767683<0.08.
\]

These inequalities bound the weakened relaxation, not J*. In particular,
they do not contradict the retained original lower bound above 0.16.
The first binary-law witness alone would not have justified this stronger
claim. The two separate low-control coset laws are necessary for it.

Proofs: `continuation22/global_relax/Global_Convex_Minorant_Ceiling.txt` and
`continuation22/global_relax/Source_Budget_Convexification_Ceiling.txt`.
Their producer checkers pass 138 and 180 checks. A separate implementation
proves ceilings below 0.047 and 0.076, using exact rational estimates for
the first witness and 384-bit Gaussian-CDF bisection for the second.

## 4. Optimized source planes and an exact root-cell ceiling

C22 implements better source-plane anchors for the C21 simplex cover.
Floating calculations only propose anchors. Exact rational barycentric
membership and fresh Arb source planes determine accepted lower bounds.
No local solver's convergence is treated as global optimality.

For the seven raw actions {-18,-12,-6,0,6,12,18}, improving anchors on the
same 501 C21 leaves raises the raw cover lower bound from about -4.30055
to -4.09274. A new 500-split cover raises it to about -3.34705. Both
nonnegative-cost-clipped lower bounds remain zero. Both failed requested
accuracy targets remain recorded as `GAP_OPEN`.

The unchanged full-simplex root chord has an exactly computable ceiling:

\[
\min H_{\rm root}=\frac{v_R-2A\,\mathbb E|X_R|}{25}.
\]

At A=18 and R=40 this is approximately -4.74477. Exact source minimization,
or any number of source supporting planes with that same chord, cannot
raise the root minimum. This identifies a limitation of that decomposition.
It is not an impossibility theorem for subdivision or mean constraints.

Proof and checker: `continuation22/anchor_solver/Source_Anchor_Ceiling_And_Verification.txt`
and `check_source_anchor.py`. The producer replay passes 1,533 checks.
The separate all-leaf verifier passes 18,050 checks over both covers,
with fresh higher-precision primitives and corrupted-certificate controls.

## 5. Posterior-coupled certificates

For action probabilities w, write P_w for the Gaussian observation density
and N_w=P_w V_w-M_w^2 for its nonnegative posterior variance numerator.
For a fixed positive reference density b with finite coefficient integrals,

\[
C_b(w)=\int N_w\left(\frac2b-\frac{P_w}{b^2}\right),\qquad
R(w)-C_b(w)=\int\frac{N_w}{P_w}\left(\frac{P_w}{b}-1\right)^2\ge0.
\]

Thus C_b is a cubic lower polynomial. It equals the exact risk at a prior
whose output density is b. It retains the common posterior density lost
by the preceding convexification. It is generally nonconvex and can be
negative. Generic signed integrands require signed tail bounds.

Take the same two coset laws Q_0,Q_1 from Section 3 and the entire segment
Q_t=(1-t)Q_0+tQ_1, 0<=t<=1. Use b=(P_0+P_1)/2. On this complete segment,
P_t<=2b, so the cubic integrand is nonnegative and bounded by the exact
MMSE integrand. A Gaussian noise second-moment estimate pays the entire
observation tail. The midpoint risk and cubic are near 0.72297803.

Four complete cubic evaluations enclose its exact scalar polynomial
coefficients. Bayes-risk concavity supplies a second lower bound from the
two endpoint risks. Combining their maximum with source supporting planes
and a complete 2,000-cell rational cover proves

\[
\inf_{0\le t\le1}\{S_0(Q_t)+R(Q_t)\}>0.17.
\]

The producer's outward rational bound exceeds 0.17051847. A separate
implementation uses pair-numerator integration, a different tail margin,
Gaussian-CDF quantile brackets and a different 2,500-cell cover. Its outward
bound exceeds 0.17023816 and independently certifies the same simpler 0.17
threshold. Neither computation uses a local optimizer. This is a global
certificate on the prescribed segment, not on all 23-action probability laws.

This excludes an explicitly defined family of original policies. If the
conditional law of T(X) given |X|<=40 is Q_t, revealing that source event
to the decoder and discarding nonnegative outside cost gives

\[
J(T,h)\ge p_{40}[S_0(Q_t)+R(Q_t)]>0.16999.
\]

The inherited feasible upper bound is below 0.167. Consequently none of
these original encoder/decoder pairs is optimal, regardless of its behavior
outside the source interval. The exclusion also holds for every real
translation Q_t+c: conditional source mean zero makes its minimum source
cost S_0(Q_t)+c^2/25, while channel risk is translation invariant.
The restriction describes only the excluded
family. It is not imposed on arbitrary original policies or the unknown
optimizer. Quantile rearrangement and Bayes-risk minimization justify the
lower bound for every encoder/decoder with the stated conditional law.

Proof: `continuation22/posterior_coupling/Posterior_Coupled_Reference_Polynomials.txt`,
Sections 2-6. Complete integration and segment checkers, their input receipts,
and a separate independent verifier are included.

A second reference construction sets b(y)=max_i phi(y-a_i). For every
probability vector, including all zero-mass faces, 0<P_w/b<=1. Consequently

\[
R_n(w)=\int\frac{N_w}{b}\sum_{k=0}^{n-1}(1-P_w/b)^k
\]

is a nonnegative polynomial lower bound, increases to the full risk and
has degree at most n+1. Gaussian integration on the envelope's Voronoi
intervals gives explicit coefficient formulas. A positive-coefficient
representation permits dropping terms while preserving a lower bound.
That sparsification property has not yet been turned into a global solver.

The uniform remainder proof has no minimum-weight assumption. Put
B_env=integral b and h_n=n^n/(n+1)^(n+1). Then

\[
0\le R-R_n\le M_2(\min\{1,B_{\rm env}h_n\}),\qquad
B_{\rm env}\le1+\frac{\operatorname{span}(a)}{\sqrt{2\pi}},
\]

where M_2(delta) is the standard Gaussian second moment in its outermost
probability mass delta. The bound follows by Gaussian rearrangement even
though the observation event and noise are dependent.

On the retained seven-action feasible prior, n=4096 gives channel error
below 5.187e-7. This is a certified evaluation at one named prior. The
checker also covers boundary and highly skewed examples, with all Gaussian
tails included. It performs 185 checks over 25 named-prior evaluations,
coefficient crosschecks and rejection controls.

Uniform accuracy is much more expensive. For the complete raw span 180.2,
the supplied conservative bound gives sufficient polynomial degrees 589,849
for error 1e-3 and 987,965,388 for error 1e-6. These are sufficient degrees,
not necessary ones. Neither huge polynomial has been generated or globally
minimized. This does not resolve the practical dimensionality bottleneck or
add a new value-computability theorem to those already available in C21.

Proof: `continuation22/reference_review/Reference_Envelope_Proof.txt`.
The executable engine and named-prior checker are supplied, together with
an unchanged, provenance-bound copy of the C21 complete-cost evaluator.

## 6. Remaining original obligations

The following obligations are still unresolved:

1. A useful global certificate on the complete original-admitting action
   domain, or another comparison that covers all original policies.
2. Recovery of the unknown exact optimizer's compact head, bridges and
   entrances in a practical independently prescribed optimizer-containing class.
3. Identification of a complete exact policy and a proof of unrestricted
   global optimality for that policy.

The new normalization, obstructions and restricted demonstrations do not
fulfill these obligations. No equality between the inherited lower and upper
endpoints is certified. Neither original exact optimizer goal is solved.

Written analytic proofs, exact rational identity checks, rigorous ball
enclosures, complete finite-cover verification and integrity checks are
distinguished throughout the package. Reviews are internal separate-agent
reviews. There is no proof-assistant formalization or external human peer
review. The numerical primitive library is python-flint 0.9.0, using Arb/Acb.
