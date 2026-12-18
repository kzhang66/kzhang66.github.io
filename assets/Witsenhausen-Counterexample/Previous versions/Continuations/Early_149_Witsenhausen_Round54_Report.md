# Witsenhausen continuation: Round54

For the canonical problem, $X\sim N(0,25)$, $Z\sim N(0,1)$ independently,

\[
J(T)=\frac1{25}\mathbb E(T(X)-X)^2+
\operatorname{mmse}(T(X)\mid T(X)+Z).
\]

**Neither requested exact problem is solved.** A practical exact finite-coordinate class containing an unrestricted optimizer has not been proved, and an exact unrestricted globally optimal policy has not been identified. This continuation establishes stronger certificates, recovers an explicit near-optimal encoder, and develops several independently reviewed structural results. It preserves the earlier route map and literature qualifications rather than treating previously explored ideas as discoveries.

## 1. Verified global comparison

The complete lower certificate is

\[
J^*\ge \frac{486435652038895441}{3000000000000000000}
>0.16214521734629848.
\]

It improves Round53 by exactly

\[
\frac{24498006379581}{2500000000000000000}
\approx9.7992025518324\times10^{-6}.
\]

The newly certified explicit policy gives
\[
J^*\le J(T_{\rm explicit})\le
\frac{3007005014186025}{18014398509481984}
<0.16692231009563103.
\]
The safe printed upper endpoint improves the previous one by $1.67867\times10^{-13}$. This is a very small improvement; recovering and certifying the actual policy coordinates is the main upper-bound advance. The remaining certified gap is exactly
\[
\frac{984837942160415482827711299}
{206158430208000000000000000000}
<0.00477709274933255.
\]
The upper proof, independent analytic/code review, exact policy-input check, and matching 160-bit and 224-bit MPFR executions are bound in Bounded_Upper_Independent_Receipt.json. Precision replay uses the same reviewed implementation; it is not two independently written quadrature implementations.

All 1,014 inherited comparison regions remain: 113 strengthened regions and 901 unchanged regions. Both phase minima now reach $1021/6250=0.16336$. The selected witnesses represent 3,790 freshly checked raw dynamic-programming calls, 5,648 inherited checked calls, and three additional joint-residual calls. The independent dual calculation verifies 53,378 density-cap terms. Historical Gaussian kernels, complete-cover foundations, and original rounding proofs remain explicitly inherited premises.

The new correction uses the fact that one action sequence must realize all the observation-bin features simultaneously. Separate supporting inequalities can leave residuals which cannot all vanish on the same sequence. A joint dynamic program bounds their weighted sum. Certified density upper bounds convert that residual into a Bayes-risk lower improvement. This is included inside each applicable region's certificate, not appended as a candidate-specific correction to an unrelated global bound.

`round54/Complete_Cover_Independent_Receipt.json` binds the full lower assembly. Its upper field intentionally records the upper value available when that lower-only assembly was frozen. The final combined ledger is `round54/Final_Global_Ledger.json`.

## 2. A finite-core relaxation that preserves residuals exactly

The strongest new finite-core construction avoids an error incurred by deterministic source replacement. Let $F$ be a finite source label, constant on each source cell, and let

\[
d_f=\mathbb E[(X-T(X))1_{\{F=f\}}],\qquad
c=\frac{10000}{6954193}.
\]

An inherited stationarity inequality at an **original optimizer** gives, for $0\le\theta\le1$,

\[
J^*\ge K\mathbb E(T-X)^2+(1-\theta)R+\theta R_F
       +\theta c\|d\|_1^2.
\]

Here $R$ is common-decoder Bayes risk and $R_F$ is the risk when the decoder also observes $F$. No stationarity condition is imposed on a minimizer of the new relaxed problem.

For $x\in[x_j,x_{j+1}]$, randomly replace the source coordinate by one of its two endpoints with barycentric probabilities, while keeping the action $T(x)$ and label $F$ unchanged. Then

\[
\mathbb E[X_q\mid X]=X,
\quad \operatorname{law}(T,F)\text{ is unchanged},
\quad d_q=d,
\]

and the only source cost increase is the explicit quantity

\[
E_{\rm source}=K\sum_j\mathbb E[(X-x_j)(x_{j+1}-X)1_{I_j}].
\]

Keep both original tail encoders and all fiber action moments fixed temporarily. With $M$ tagged endpoint masses and $F$ fiber constraints, the hybrid objective is continuous and concave over a compact convex set of core action measures. A minimizing extreme point has at most **$M+F$ tagged atoms**. An exchange of crossed actions at the two endpoints of a source cell strictly decreases control cost while preserving every action law and residual; hence a minimizing configuration is ordered.

After enlarging the class by freeing the preserved moments and original action intervals, this proves

\[
J^*\ge \inf_{Q\in\mathcal P_{M,F}}
\left[K\mathbb E_q(Q-X_q)^2+(1-\theta)R_q+\theta R_{qF}
+\theta c\|d_q\|_1^2\right]-E_{\rm source}.
\]

For the existing 354-slot, 16-fiber core this needs at most **370 tagged atoms**, only 16 beyond one per slot. The 372-slot binary model needs at most **374**. A common absolute action grid preserves ordering and atom count, with residual loss at most $Ph$; the independently reviewed rounding allowance remains necessary. Overlapping source partitions work with a support bound $M+\sum_r F_r$ and weights summing to at most one.

This is an exact theorem about a **relaxation**, not exact containment of the original optimizer. Its weights remain continuous, its complete tail functions remain free, and its nonlinear global infimum has not been evaluated. These distinctions are essential.

Proof and audit: `round54/stationarity/Exact_Residual_Randomized_Support_Transfer.md` and `round54/audit/Exact_Residual_Support_Independent_Audit.md`.

## 3. Exact stationary core data determine the whole encoder

For a centered finite-second-moment action law $Q$, let $h_Q$ be its Gaussian-channel posterior mean and

\[
r_Q(u)=\mathbb E_Z[(u-h_Q(u+Z))^2].
\]

The full frozen risk is entire. If two such laws have equal $r'_Q$ on any open interval, their risks differ by a constant everywhere. The elementary proof identifies that constant using cross-Bayes regret:

\[
c=-\int p_1(h_1-h_2)^2\le0,
\qquad c=\int p_2(h_1-h_2)^2\ge0.
\]

Thus $c=0$, the posterior means agree, their observation scores agree, and Gaussian convolution injectivity identifies the full prior. Combining this with original stationarity,

\[
2K(T(x)-x)+r'_Q$T(x)$=0,
\]

shows that two monotone stationary encoders agreeing at infinitely many bounded source points, with bounded action values, coincide globally up to null sets. Exact core agreement therefore leaves no independent stationary tail to choose.

The limitation is substantial: an exact analytic germ contains infinitely many coefficients. Prescribed finite continuous measurements, including finite risk jets, do not identify all competitive priors. The original pointwise action envelope does restore qualitative compactness and a uniformly continuous inverse for complete interval data; it does not supply an effective finite-coordinate reconstruction.

The quantitative addendum controls output-weighted decoder regret by a core risk-derivative discrepancy plus an explicit full-tail remainder. It is not a prior-Wasserstein error bound or a global objective certificate.

Preferred proof: `round54/containment/Elementary_Risk_Identifiability_And_Quantitative_Decoder_Continuation.md`. Separate independent audits and the alternative constructive proof are retained.

## 4. An explicit admissible incumbent with full source tails

The earlier certified upper number lacked recovered generating parameters in the searched archive chain. This continuation independently optimized piecewise affine encoders, including slopes, action levels, source switches, and within-region shape, while permitting asymmetry. Conditioning by source mass and conditional variance was necessary to optimize the rare outer regions.

The best frozen encoder has 11 coarse regions. The nine finite regions each have 32 affine pieces; the two exterior regions are affine. A bounded version becomes constant below $-50$ and above $50$, retaining every Gaussian source-tail probability. It has 292 pieces in total and satisfies $|T|<37$.

Every stored finite decimal is an **exact rational coordinate**. The corresponding decoder is the exact posterior mean under that policy, defined by complete Gaussian integrals. Small discontinuities from rounding coefficients are allowed; no exact monotonicity claim is needed for this admissible upper witness.

| Variant | Saturated pieces | Floating cost, for orientation only |
|---|---:|---:|
| Four shape segments per finite region | 40 | 0.1669223103725394 |
| Eight | 76 | 0.1669223101124941 |
| Sixteen | 148 | 0.1669223100965249 |
| Thirty-two | 292 | 0.1669223100956298 |

The directed certificate, rather than this floating table, determines the accepted upper endpoint. For bounded $|U|\le B$, $g(z)=n(z)^2/p(z)$ is analytic for $|\Im z|B<\pi/2$, and a contour estimate bounds the infinite trapezoid error. Because $g(y)\ge0$, dropping distant observation nodes is conservative for an upper bound on $\operatorname{mmse}=\mathbb EU^2-\int g$. Entire source components far from a node may also be omitted with a separately proved explicit correction. No Gaussian source mass is dropped.

The proof uses $B=37$, mesh $1/200$, strip height $1/25$, and nodes from $-60$ through $60$. Exact truncated-Gaussian source and channel moments are evaluated with directed MPFR intervals. The C++ wrapper's opaque MPFR objects rely on the verified local Linux ABI; this is documented rather than represented as platform-independent software verification.

Parameters: `round54/incumbent/Saturated_Encoder_Exact_Decimals.json`. Construction record: `round54/incumbent/Numerical_Incumbent_Recovery.md`. Analytic proof: `round54/incumbent/Bounded_Action_Trapezoid_Proof.md`.

## 5. Further routes examined and their precise status

| Route | Established result | Remaining obstruction |
|---|---|---|
| Decoder derivative penalty | A weighted Sobolev Bayes-risk formulation, weak differential equation, and flux dual give a valid complete-domain bridge from original stationarity. | The scalar MMSE-only version cannot improve the old bound; the full new infimum is unevaluated. |
| Retaining source-action covariance | The exact original identity $S=J-1+K\mathbb EXU$ yields a stronger signed bridge, equivalently a source dilation with $b=1+\alpha/2$ and subtraction $\alpha^2/4$. | Proxy second moments and source-transfer debt change under dilation; action-grid and tail transfers are not automatically inherited. |
| Nonlinear residual penalties | Keeping the squared residual norm inside the infimum improves the useful numerical behavior over a fixed linear contrast in the screened family. | Screened policy costs are upper comparisons for that hybrid problem, not lower bounds for the original problem. |
| Law-space convexity | Arbitrarily many negative directions occur in finite rare-signal ladders at costs arbitrarily close above $J^*$. | This defeats generic finite-statistic convexification, not an optimizer-specific finite representation. |
| Posterior operator truncation | Complete-tail near-optimal competitors can have posterior operator essential norm one, even with monotonicity and the original growth envelope. | Analytic smoothing alone does not justify a uniform finite-rank contraction. The combined Hessian may behave better and needs a separate estimate. |

All these structural statements have separate analytic audits. Their illustrative numerical screens are not silently promoted into the global ledger.

## 6. Literature and prior-work continuity

The archive includes the consolidated 29-route map, the Round44 research map and literature ledger, the additive Round45/46/49 records, and the Round51–53 applicability checks. The new crosswalk `round54/literature/Literature_Carry_Forward_Checklist.md` identifies the relevant inherited obligations and the actual new additions.

In particular, the Gaussian Hermite spectrum, transport Hessian eigenvalues, and rational counterexample to the reported quartic-only threshold were already derived in earlier rounds. Round54 independently revalidates them and sharpens a high-branch second-order crossing bracket; it does **not** rediscover them. The bracket near $k=0.7347785133$ is a local second-order condition, not a global linear-optimality threshold. Earlier bounded asymmetric descent results are retained as well.

Primary references inspected or rechecked include [Zhu](https://arxiv.org/pdf/2609.18992), the [RadiiPolynomial theorem documentation](https://olivierhnt.github.io/RadiiPolynomial.jl/stable/radii_polynomial_approach/), [Dytso–Poor–Shamai](https://arxiv.org/abs/2104.01883), [Barletta–Dytso](https://arxiv.org/html/2609.10039v1), and [Telsang–Djouadi–Charalambous](https://arxiv.org/html/2509.11013v1). The source-scope note states what was actually read and what was inaccessible. None supplies an applicable unrestricted global certificate here. A validated fixed-point ball proves only its stated local result; bounded-amplitude capacity support theorems do not transfer to this different, unrestricted objective.

## 7. Exact obligations still open

1. Characterize the globally optimal self-consistent analytic germs by a practical finite number of scalar coordinates, with validated complete-tail reconstruction. Analytic identifiability and finite branch counts alone do not do this.
2. Solve a complete global comparison that retains common-decoder coupling, asymmetric competitors, support changes, and both full tails. The new sparse residual-preserving relaxation is one concrete candidate, but its infimum is unresolved.
3. Close the strictly positive certified gap and identify a policy attaining the resulting value. A recovered near-optimal encoder and local stationarity do not establish this.

All assertions about policies are up to source-null sets. Historical and new supporting files, exact receipts, source code, failed diagnostic routes, and provenance are retained in the accompanying archive. The machine-readable state distinguishes proved results, inherited premises, numerical diagnostics, and these unresolved obligations.
