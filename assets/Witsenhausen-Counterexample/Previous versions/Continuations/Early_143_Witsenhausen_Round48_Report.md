# Witsenhausen research — Round48

2026-09-25. Throughout, X~N(0,25), Z~N(0,1), and K=1/25.

**An exact, independently prescribed finite-parameter containment construction is complete in this research record. The unrestricted global-optimality problem remains unsolved.** The parameter count is still astronomically large, so a practically useful small family is not claimed. No numerical value improvement or exact globally dominant policy is claimed.

The original goals remain: (1) an independently prescribed finite-parameter class containing an attained exact original global optimizer, without retaining unknown functions or an unbounded-dimensional catalog; (2) an identified original policy proved to dominate every admissible policy. Local optimality, a conditional reconstruction lemma, and a sufficient but unverified comparison test do not settle either goal.

## Reconstruction

The main advance is an explicit reconstruction chain, with separate reasoning reviews and exact rational checks. Its constants are deliberately conservative:

\[
A=e^{10^9},\qquad E=e^{1000},\qquad s_A=\sqrt{2\log A}.
\]

The completed blocks include whole-cell response estimates, centered Gaussian two-core kernels, curvature over the full evaluation interval, shape self-mapping and contraction, exact mass-distance elimination, and the coupled first-mean mass-matching equation. These retain the full Bayesian decoder and the non-atomic within-cell laws.

The outer mean recurrence now has a genuine comparison estimate between candidate sequences. If a is a tail-cell mean, its virtual switch correction satisfies

\[
|\tau|\le 10/\sqrt{2\log a},\qquad
|\delta\tau|\le e^{4000}M/\sqrt{2\log a},
\]

where M measures relative mean changes. An explicit finite boundary-phase row is preserved by the first-mean solver. The resulting one-sided ratio map contracts by less than .706. A separately proved actual-optimizer bound places its ratio sequence within weighted radius 6000 of the prescribed reference orbit, inside the working radius e^10000.

The ratio equations are fixed-point conditions. They are not identities at arbitrary candidate sequences. At a fixed point their exact telescoping identity forces all later source cuts to equal the virtual switches.

The complete simultaneous two-tail map has outer contraction factor below .705 and explicit external-field sensitivity

\[
H_{\rm tail}=\exp\{10003(M+64)^2\},\qquad M=100e^{10^9}.
\]

Twelve finite geometric coordinates prescribe the source/action endpoints, anchors, and barriers. Every continuous input field is repaired into admissible finite-head laws, and the two tails are then uniquely reconstructed. The reference core tags stay fixed throughout.

The final projection step uses an additional idea from analytic approximation theory. The risk field has an entire extension obtained by integrating over real observations; no complex continuation of the Bayes decoder is needed. An explicit Bernstein-ellipse estimate makes the discarded Chebyshev coefficients a contraction with factor below 1/4. A single continuous field on [-M,M] supplies all three required restrictions.

The preferred exact family is specified by

\[
\boxed{n+13\text{ real parameters},\qquad
n=1+\left\lceil40000(M+64)^2\right\rceil.}
\]

It contains an attained exact original optimizer, using the inherited original-entry and attainment theorems. All other field coefficients, means, distances, and conditional shapes are unique outputs of prescribed contractions. No unknown function or global-optimization oracle remains as an input. The family contains the exact policy; it is not a polynomial approximation to that policy.

This reduces the original projection count from exponential in M^2 to quadratic in M. Nevertheless n+13 is still below only the enormous bound exp(2*10^9+22). The result establishes structural finite-dimensional containment and exact reconstruction, not a numerically practical parameterization or the minimizing coordinates.

The full domain, tail assembly, Gaussian smoothing, and final Chebyshev construction have separate completed review records. The preferred proof is `reconstruction/Analytic_Chebyshev_Exact_Finite_Coordinate_Assembly.md`; its dependency audit is stored beside it.

## A global-comparison route is ruled out

The new two-sided Bayes-regret identity is exact. With an appropriate weighted observation density and transport metric, it gives

\[
(1-\eta)(J_1-J_0)
=O_0+\eta O_1+(1+\eta)
\bigl(\|v\|_2^2-\|A_\eta v\|_2^2\bigr),\qquad 0<\eta<1.
\]

The contact terms O_i are nonnegative. Initially this suggested certifying a norm bound for A_eta. A further audit found a structural obstruction: even at an actual optimizer, its unrestricted diagonal L2 operator is unbounded. Unit-norm bumps inside successively larger empty action gaps satisfy

\[
\|A z_b\|_2^2\ge b^3/375000^2\longrightarrow\infty.
\]

These bumps violate CDF monotonicity. Thus this result does not contradict optimality; it shows why discarding the feasible-CDF constraints breaks the proposed certificate. The specific quadratic contact tents with fixed mass caps at least the reference source-tail mass also fail to restore a bounded full-space operator.

An exact replacement decomposition separates each gap's constant CDF mode from the residual caused by the competitor's positive mass inside that gap. The latter can be charged against actual contact slack.

For the constant modes, a positive result is now proved: with the complete Bayesian decoder, the countable span of adjacent-cell mass transfers on both tails has squared comparison norm at most .485, improved to .30 under the actual Maxwell rows. The proof includes every observation, rare non-core pieces, the earlier transition, and all cross terms within this span. It combines an exact two-atom beta integral with a full-prior comparison and a summable off-window remainder.

The next step now extends that infinitesimal estimate to finite changes in the entire countable mass profile. A prescribed convex mass family keeps the cell means, complete conditional laws, central law, boundary-cell masses, and total mass of each tail fixed. Its adjacent mass-ratio bounds preserve the crossing estimates throughout every chord. Explicit Gaussian envelopes justify both transport and Bayes second derivatives even when infinitely many masses change. Throughout this family,

\[
J''(\theta)\ge .96 K\int q_{\rm src}'(F_\theta(u))\,S(u)^2\,du>0
\]

for every nonzero mass chord, where S is its CDF difference. Exact branch equations and Maxwell switch ties supply mass stationarity. A stationary profile therefore uniquely minimizes cost throughout this full fixed-law family, with both tails allowed to vary simultaneously. This is a finite-amplitude dominance theorem, not just an infinitesimal test.

It still fixes the cell locations, conditional laws, and central data. It does not control arbitrary policy changes or mass inserted into contact gaps. No exact reference policy or complete global inequality has been identified. These results are not a solution of Problem 2.

## Conditional shape minimization and remaining central obstructions

A complementary finite-amplitude theorem now settles the conditional shapes when the head, masses, means, and physical source cuts are fixed. The complete frozen-decoder response B is a strict self-map and contraction. Its exact strong-convexity inequality gives

\[
J(U)-J(B(U))\ge\|U-B(U)\|_{L^2(N(0,25))}^2.
\]

Iteration converges to the unique reconstructed shape U*, and the full Bayesian cost is continuous along that convergence. Therefore

\[
J(U)-J(U^*)\ge\sum_{m=0}^{\infty}
\|B^m(U)-B^{m+1}(U)\|_{L^2(N(0,25))}^2.
\]

This proves unique global shape minimization throughout that fixed-data class, including simultaneous updates on both tails. It does not require an unproved convexity claim for the full Bayesian objective. The mass theorem fixes the conditional laws, while the shape theorem fixes the masses and source cuts. Their conclusions do not automatically establish joint minimization when these data vary together.

Several attempts to bridge the remaining central problem have precise outcomes. An explicit feasible two-point central mass chord has cost curvature below -.33; adding arbitrarily small fixed remote tails preserves negative curvature. A separate centered-law example shows that reflection averaging can increase cost. Thus neither universal law-mixture convexity nor universal reflection symmetrization supplies the missing central argument. An elementary transport/decoder minimax relaxation has value exactly zero. These are obstructions to the specified broad shortcuts, not impossibility results for a tailored low-cost certificate.

Finite-dimensional global search also needs care. Even granting effective compact search, accurate optimal costs alone do not identify a particular exact minimizing policy. A proved unique minimizer would bridge this gap through an adaptive near-minimizer diameter test. Neither uniqueness nor certified global localization has been proved for the benchmark. The accompanying computability example concerns generic selection and does not assert that the Witsenhausen optimizer is noncomputable or that every possible exact limit specification is inadequate.

A positive central structural result is also proved. The entire response potential Q has fewer than 5(M+2000)^2 curvature zeros on [-M,M], and fewer than 5(M+2000)^2+4 contact components there. A quantitative curvature anchor and Jensen's formula give this uniform bound without assuming nonzero curvature at the origin. It permits finite topology analysis at a fixed decoder; it does not enumerate the coupled decoders or select the global minimum.

The joint-action investigation retains one further positive calculation: the exact fixed-mass two-atom translation response has a weighted gain below .97 throughout the specified occupied band. The general action Hessian is also derived exactly. Extending this atom estimate to complete conditional laws, bounding mass–action cross terms, and constructing a valid joint comparison domain are explicitly unfinished. The package preserves these estimates as the next concrete tail route.

## Further results and literature checks

Every encoder of the form T(x)=t x+delta(x), with finite real t and bounded measurable delta, admits strict improvements converging to it in every finite Lp(N(0,25)). Such an encoder cannot be an unrestricted finite-Lp local minimum. This extends the earlier bounded-displacement exclusion. It does not exclude local optimality in the uniform norm used in the examined Ajorlou–Jadbabaie argument.

The literature review checked the complete Ajorlou–Jadbabaie manuscript and the Wu–Verdú regularity paper. It retained the distinction between their proved conclusions and the stronger conclusions needed here. A retrieved 2026 transport/quantization preprint was also examined: an explicit small-control comparison and a Gaussian Hermite second-variation calculation contradict specific claims in that text. Its inconsistent date metadata is preserved, and none of its disputed claims is used as a premise.

The spectral sharpening uses the standard Bernstein-ellipse idea described in Section 3 of Trefethen's [2017 primary paper](https://people.maths.ox.ac.uk/trefethen/hypercube_published.pdf). The Witsenhausen-specific complex bound, constants, and exact reconstruction argument are derived separately and self-contained in the new proof.

The continuation also checked Telsang, Djouadi and Charalambous's [2025 change-of-measure preprint](https://arxiv.org/html/2509.11013v1). Its coupled equations do not supply a global certificate here: the stated convexity premise fails, uniform norm rescaling cannot create a contraction, and the alternative inverse-function argument is local. Independent affine calculations show that its natural right-hand-side map is locally expansive even at a small admissible affine fixed point. The scope of its additional integrability hypothesis is recorded separately. The constructive-selection discussion uses [Brattka, de Brecht and Pauly](https://arxiv.org/abs/1002.2800) as context and supplies its own explicit proof and uniqueness-based search argument.

The Gaussian Hessian calculation, the affine-tail exclusion, the exact two-sided identity, and the empty-gap obstruction have separate review notes and executable exact checks in the package. These are internal mathematical reviews, not a machine-checked proof or external peer review.

## Preserved record and unchanged numerical bracket

The cumulative archive embeds the intact Round47 archive unchanged. All prior papers, proofs, corrections, failed routes, and audit records remain available. Two old local archive copies were found truncated; an intact authoritative copy was recovered and verified before packaging this round.

\[
0.16189702343879567<J^*<0.166922310095798897.
\]

That bracket is unchanged. The exact numerator/denominator representations and all outstanding original-goal obligations are retained in the state file.
