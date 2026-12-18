# Witsenhausen: convex reconstruction, outer bounds, and complete tails

Research continuation, Round 20 — 14 September 2026

**This continuation establishes useful conditional reconstruction and lower-bound results. It does not establish an attained original globally optimal policy or complete the end-to-end verification of the proposed original capturing class. No new numerical record or historical novelty claim is made.**

The important advance is that shape elimination now comes with concrete algorithms and error bounds. On one explicitly specified unbounded policy domain, we obtain both a 21-parameter exact reconstruction and convex subproblems that bound entire outer parameter boxes. Separately, a concentration restriction gives a conditional convex reconstruction of the complete sufficiently late tail, including its means. The remaining original-problem issue is the correct global geometry and its selection.

## 1. Model and the two requirements

Write the first controller's output as `T(X)`, with

\[
X\sim N(0,25),\quad Z\sim N(0,1),\quad K=k^2=1/25,
\]
\[
J(T,g)=E[K(T(X)-X)^2+(T(X)-g(T(X)+Z))^2].
\]

Monotone Gaussian transport and posterior decoding reduce the objective to

\[
\mathcal F(\mu)=K W_2^2(\gamma_5,\mu)+M(\mu),
\qquad M(\mu)=\operatorname{mmse}(U\mid U+Z).
\]

The requested Problem 1 is a meaningful, constructively useful restriction containing **at least one attained original optimum**. There is no requirement to contain every optimum. Problem 2 is to select and certify an original global optimum using that restriction. Attaining a restricted minimum or approximating the original infimum is not enough for these requirements.

## 2. What we take from the papers

| Source | Relevant insight | Its use in this continuation |
|---|---|---|
| Ajorlou–Jadbabaie, *Local Optimality of Almost Piecewise-Linear Quantizers* | Quantizer geometry, posterior separation, and stability under controller responses can support analytical policy restrictions. Their result concerns local minima in a specified parameter regime. | Prove uniform response bounds on an entire declared family, and derive an exact contraction and residual certificate. Their theorem is not imported as a canonical global-capture theorem. |
| Mehmetoglu–Akyol–Rose, deterministic annealing | Changes in branch geometry and branch count matter to nonconvex optimization. | Permit independent movements of band locations and thresholds; isolate the remaining outer geometry instead of treating every within-band sample as an independent nonconvex variable. |
| Tseng–Tang, variational local search | Flexible nonlinear branches and careful local controller updates can improve numerical search. | Retain arbitrary conditional distributions before exact convex reconstruction; the fixed-decoder step becomes an isotonic optimization rather than a prescribed affine branch fit. |

Primary sources: [Ajorlou–Jadbabaie](https://arxiv.org/abs/1604.03806), [deterministic annealing paper](https://scl.ece.ucsb.edu/sites/scl.ece.ucsb.edu/files/publications/d14_4_0.pdf), [Tseng–Tang](https://people.ece.cornell.edu/atang/pub/17/CDC17.pdf). The last column describes our synthesis, not theorems attributed to those authors. The earlier version-specific Jadbabaie audit is retained in the archive; it does not extend the reviewed large-variance hypotheses to the canonical `sigma=5` case.

The negative numerical comparison remains controlling. In Round 19, the reconstructed action-grid policy failed to beat an ordinary policy rounded onto the same action grid. The strongest smooth seed also remained cheaper. Tseng–Tang report `0.166897` from their specified numerical discretization; we have not recovered and certified its full original-model policy and cannot claim to beat that reported figure. No lower-cost policy was produced in this round. [Tseng–Tang, numerical setup and Table I](https://people.ece.cornell.edu/atang/pub/17/CDC17.pdf)

## 3. Exact reconstruction on a specified unbounded domain

The variable part consists of eleven action bands:

\[
[-.117,.117],\quad\pm[6.451,6.686],\quad\pm[13.195,13.431],
\]
\[
\pm[20.268,20.509],\quad\pm[27.796,28.045],\quad\pm[35.880,36.046].
\]

Here reflection of `[a,b]` means `[-b,-a]`. Ten internal Gaussian source thresholds vary independently within `0.001` of the archived smooth seed's thresholds. No oddness is imposed on these choices or the eleven conditional laws.

Outside the fixed source entrances `±a0`, specify the exact real continuation

\[
T_{\rm ext}(x)=s x+(1-s)c_0q^n,
\qquad a_0q^n\le x<a_0q^{n+1},\quad x\ge a_0,
\]

with odd reflection on the negative exterior and exact terminating decimals

\[
a_0=37.413026737160436,\quad c_0=38.79096491885888,
\]
\[
q=1.07729338968122,\qquad s=.035522142452005245.
\]

The exterior has infinitely many cells and unbounded actions. It is a precisely defined candidate tail, not an assertion about the original optimal tail.

For any fixed ten thresholds and eleven conditional means, allow every probability distribution in the eleven bands with those masses and means. A directed 160-bit certificate proves the uniform response bound

\[
\boxed{\rho<.419084269058<.42.}
\]

Consequently the exact original law objective is strongly convex on each such fiber, and its unique minimum is attained. There is an exact 21-parameter reconstructed family that weakly improves every candidate in the stated domain when given that candidate's thresholds and means. No finite action grid appears in its definition.

Both source tails and both observation tails are included. The proof uses the central mass anchor to obtain `|h(y)|<2|y|+3`, encloses the entire geometric exterior, and bounds residual mass and first moment beyond its finitely enumerated groups. Its observation-ray integration is analytic.

**The exact inner algorithm.** For the current posterior decoder, put

\[
R_h(t)=E[(t-h(t+Z))^2],\qquad G_h(t)=t+R_h'(t)/(2K).
\]

On each action band, project `G_h` onto the nondecreasing functions in ordinary `L²(dt)`, subtract a scalar mean multiplier, clip to the corresponding source interval, and apply the source Gaussian CDF. This gives the exact fixed-decoder minimizer. Eleven band solves run independently once the common decoder is fixed.

The resulting exact update `A` satisfies

\[
\|A(f)-A(g)\|_\Gamma\le .42\|f-g\|_\Gamma,
\]

where `f,g` are CDFs in the same fiber and `Gamma` is the certified transport-weight norm. For an exact update `u=A(f)`,

\[
\boxed{0\le\mathcal F(u)-\mathcal F_*
<.30414\|u-f\|_\Gamma^2.}
\]

Thus the restriction provides a convergent reconstruction procedure and a stopping certificate. Floating mesh errors must still be enclosed when implementing the exact update.

Proofs and receipts: `integration_round20/unbounded/Unbounded_Exterior_Convex_Reconstruction_Round20.md`, `Exact_Isotonic_Shape_Iteration_and_Residual_Certificate_Round20.md`, and `certificate_t8_dy005.json`.

## 4. A lower bound for an entire outer box, on the same unbounded domain

The outer motion need not be treated through a generic continuity estimate. Partition the variable action hull into its eleven occupied bands and ten gaps. For each interval `A_j` of length `ell_j`, define the normalized linear CDF coordinate

\[
z_j(\mu)=\sqrt{\kappa_j/\ell_j}
\int_{A_j}[F_\mu(t)-F_{\rm ref}(t)]\,dt.
\]

These 21 coordinates are equivalent to the ten independent band masses and eleven band first moments. The `kappa_j` are fixed, positive lower Gaussian transport weights. Their feasible image is a compact polytope.

A new **joint** calculation, on the same unbounded law domain and with the same fixed weights, proves

\[
\rho_{\rm fine}<.419084239456<.42,
\qquad q_{\rm coarse}<23.451009187658<24.
\]

For a CDF direction decomposed into coarse coordinates `x` and a zero-average remainder `w`,

\[
\tfrac12\mathcal F''\ge
\|x\|^2+\|w\|_\Gamma^2
-(\sqrt{24}\|x\|+\sqrt{.42}\|w\|_\Gamma)^2.
\]

It follows that, for every center `v`,

\[
\boxed{\mathcal G_v(\mu)=\mathcal F(\mu)+41\|z(\mu)-v\|^2}
\]

is strongly convex throughout the complete domain, even when all masses and means vary. Its half-Hessian is at least `1/100` of the full weighted CDF norm. The rational verification is

\[
(1+41-24-.01)(1-.42-.01)-24(.42)=.1743>0.
\]

For any feasible outer box contained in `||z-v||≤r`, let `l_B` be a certified lower bound on the minimum of `G_v` in that box. Then

\[
\boxed{l_B-41r^2\le\min_{z\in B}\mathcal F.}
\]

An exact convex minimizer provides a feasible original policy within `41r²` of that box's best value. For example, normalized radius `10^-5` gives an allowance `4.1×10^-9`; this is not a raw threshold radius.

One may instead use penalty 64 for a faster guaranteed inner iteration. In the correspondingly weighted norm, the exact regularized decoder/encoder update contracts by at most

\[
24/65+.42<.789231.
\]

This supplies a concrete route from the policy restriction to whole-box lower certificates and branch-and-bound. **The complete outer minimization and certified box pruning were not executed.** Nor is a 21-dimensional covering claimed inexpensive. The theorem proves the required subproblem structure and error allowance.

Keeping the individual matrix rows gives tighter coordinate-dependent penalties. The same `1/100` curvature margin needs coefficient `5.94` on the central band coordinate and `1.73` on its adjacent gap coordinate, instead of 41 on each. A second diagonal choice certifies full iteration contraction below `.799976`. For coordinate halfwidths `delta_j`, the box allowance becomes `sum_j lambda_j delta_j²`. This is a verified improvement in the lower-bound allowance, not a measured improvement in policy cost. Exact coefficients and checks are in `integration_round20/unbounded/Diagonal_Penalties_and_Outer_Box_Allowances_Round20.md`.

Primary receipt: `integration_round20/unbounded/joint_outer_certificate.json`; separate source/formula audit and replay are in `integration_round20/geometry/`. The earlier bounded 13-band calculation, with coefficient 64, remains a separate theorem in `integration_round20/outer/`.

## 5. Geometry can move substantially

On the separate bounded 13-band model, a uniform certificate now permits independent action-center movements of `±.20` centrally, then `±.12`, `±.06`, `±.03`, and `±.02` for the remaining pairs. Source thresholds can move independently by `±.30` near the center, `±.15` at the next pair, and `±.10` farther out. Actual occupied-band widths remain fixed.

The directed response bound is

\[
\rho<.851314619566837271<1.
\]

Every fixed-geometry, fixed-mass, fixed-mean shape problem therefore still has a unique global minimizer. This gives a 38-coordinate family before removing common action translation, or a 37-coordinate representation on the correctly projected, translation-closed domain. Translation can be optimized exactly through

\[
\mathcal F(\tau_a\mu)=\mathcal F(\mu)+K(2aE_\mu U+a^2).
\]

This known identity does not eliminate source-threshold phase. Neither the moving-geometry certificate nor its constants are automatically transferred to the unbounded model.

## 6. Why the unrestricted tails need a stronger restriction

An important obstruction was verified: **fixing every tail band's mass and mean does not make its full law fiber convex.**

For the regular tail geometry supplied by the prior route, almost all conditional mass sits near the landing `b_i`, with mean displacement of order `b_i^-2/sqrt(log b_i)`. The full occupied band nevertheless has width proportional to `b_i`. One can preserve its mass and mean while placing a tiny three-point cluster at distance `4 sqrt(log b_i)` from the landing. A signed `(1,-2,1)` redistribution of that cluster has negative MMSE curvature of order its mass, while positive transport curvature is only of order mass divided by `b_i`. The full objective consequently has a negative second derivative there for late enough bands.

The construction includes all unchanged posterior components; it does not discard the exterior. It rules out a tempting extension of the finite-band theorem. It is conditional on the explicitly retained regular-tail estimates and does not claim a descent from the original optimum itself.

## 7. A conditional convex reconstruction of the complete late tail

The stronger restriction suppresses such rare isolated clusters through a linear exponential-moment condition. Fix all tail endpoints and Gaussian band masses, with the prior geometric and landing data:

\[
b_{i+1}/b_i\to q\in[1.077,1.078],\quad
\log m_i=-\gamma b_i^2/2+o(b_i^2),
\]
\[
\gamma=(q-1)/(q+1),\quad
L_i\asymp\sqrt{\log b_i},\quad d_i\varphi(L_i)\le C,
\]

where `d_i=b_i-b_{i-1}` and the exact neighboring mass ratio defines `L_i`. The exact Gaussian source-rank identities are also required. On every sufficiently late band allow arbitrary conditional laws satisfying

\[
\boxed{\operatorname{supp}\nu_i\subset[b_i,1.002b_i],\qquad
E_{\nu_i}[e^{.12b_i(U-b_i)}-1]
\le\frac{C_0}{b_i\sqrt{\log b_i}}.}
\]

These constraints define a convex family. None of the tail means is fixed.

The restriction has a concrete effect: a satellite cluster with conditional mass fraction `r` at displacement `v>0` must obey `r≤delta_i/(exp(.12 b_i v)-1)`. It therefore excludes the rare isolated clusters responsible for the preceding nonconvexity example, even though those clusters preserved the exact first moment. This is the additional information that makes the response bound small.

The proof retains both neighboring components in the observation density. The normalized logistic contribution has integral `1/2`; combined with the concentration-dependent Gaussian source rank, it yields

\[
H_i=O((\log b_i)^{3/2}/b_i).
\]

The sum over geometric tails tends to zero. Uniform two-owner control is proved for the **whole** constrained family: exact rational nonowner rate margins exceed `.003` and `.004`, while the preceding owner's required tilt is below `.09956<.12`. Remote components, posterior first moments, and both infinite observation rays are included.

Consequently, with the earlier law fixed, the sufficiently late tail objective is strictly convex and has a unique attained minimizer. Infinite-family convexity is justified by finite-component truncation and integrated Jensen inequalities. The cutoff and constants depend on the supplied tail data; qualitative asymptotics alone do not give a certified numerical entrance index.

Under the prior actual-optimum weighted-moment theorem, the selected original optimal tail satisfies this restriction and must equal that unique reconstruction for its own geometry. **This conclusion is conditional on the earlier tail classification and landing inputs. It does not determine their infinitely many endpoints and masses.**

Proofs: `integration_round20/weighted_tail/Uniform_Two_Owner_Interface_From_Geometric_Tail_Data_Round20.md` and its companion kernel note. The independent audit is `integration_round20/outer/Independent_Uniform_Tail_Interface_Audit.md`.

## 8. The precise remaining capture and selection issues

The numerical fixed exterior cannot be the exact optimal tail. Its distinct affine branches have the same positive slope and different intercepts. If such branches were globally optimal, first-controller stationarity would force two different affine formulas for the same analytic function `R_h'` on open intervals, hence everywhere. This is impossible. The proof is recorded in the integration review. The fixed-tail certificates are useful restricted-domain results, not original capture.

The proposed earlier finite analytic charts can, conditionally on their construction, generate full endpoint and mass sequences from finitely many parameters. Generic raw chart laws, however, may be signed; their geometry must not be confused with that of their emitted Bellman response. This round supplies an explicit bounded-core positivity repair that preserves positive raw tails and fixes a captured positive normalized optimum. A unique convex tail reconstruction can then preserve that one-optimum capture without adding real parameters. Captured-optimum membership suffices; membership of every old chart output is unnecessary for capture alone.

This composition still depends on the proposed original capture module. The controlling Round 17 assessment records that module as an internally checked research claim whose complete end-to-end verification is not asserted. This round neither identifies a new foundational counterexample nor retroactively verifies the entire chain. Moreover, evaluating the old coupled chart already generates its profiles; replacing those profiles afterward does not automatically reduce the chart's computational cost.

For Problem 2, no actual global parameter has been selected, no comparison across all eligible geometries has been completed, and no unrestricted lower bound matches a feasible policy's cost. The newly proved box bounds apply to their explicitly certified domain. Neither local stationarity nor a unique inner reconstruction supplies that missing global comparison.

## 9. Verification and reproducibility

The accompanying archive contains the exact programs, input tables, interval receipts, rational checks, derivations, and independent internal reviews. Directed computations certify envelopes, not unverified floating eigenvalues. Separate reviews checked the key posterior, Gaussian-tail, Schur, isotonic, and infinite-component arguments. Numerical replay of a program is distinguished from an independent implementation. These checks are not external peer review or formal machine verification.

The proofs give concrete uses for the restriction: exact shape reconstruction, uniform convergence and inner stopping bounds, movement of geometry within certified boxes, and quadratic outer-box lower certificates. Numerical superiority and original global optimality remain unestablished.
