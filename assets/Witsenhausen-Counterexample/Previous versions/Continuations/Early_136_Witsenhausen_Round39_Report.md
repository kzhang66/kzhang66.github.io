# Witsenhausen research — Round 39

September 20, 2026. This round proves an explicit compact exact encoder-potential reformulation, reduces the attained finite approximation from 3,379 parameters to 787, and improves the independently certified unrestricted lower bound. The practical global minimization is still unresolved. No proof that the numerical incumbent is globally optimal is claimed.

The original model is \(X\sim N(0,25)\), independent \(Z\sim N(0,1)\), \(K=1/25\), and

\[
J(T,h)=K\mathbb E(T(X)-X)^2+
\mathbb E\{T(X)-h(T(X)+Z)\}^2.
\]

**The strongest completed unrestricted certificate is**

\[
\boxed{0.16096612143238<J_*<0.166922310095849839.}
\]

The exact lower certificate is

\[
\frac{165922614555849646638547416563}
{1030792151040000000000000000000}.
\]

It improves Round 38 by approximately **0.0011881372399596753**, reducing the previous certified gap by about **16.6%**. The remaining gap is below **0.00595618866347**.

The upper policy and its independent certificate are unchanged. The lower calculation retains all 455 fine and 559 midpoint domains of the original complete cover. It does not assume symmetry, a fixed number of bands, proximity to a reference policy, or positive mass in each action cell.

**1. An exact class defined by explicit potential bounds.**

For real \(x,s\), let

\[
B(x,s)=K(x^2+s^2)+e^{s^2/2}
\left[(1+\sqrt{x^2+51})^2+s^2\right].
\]

Let \(\mathcal E\) consist of the entire functions \(Q\) that are real on the real axis and satisfy

\[
Kx^2\le Q(x)\le Kx^2+(1+\sqrt{x^2+51})^2,
\qquad |Q(x+is)|\le B(x,s)
\]

for all real \(x,s\). These constraints are explicit; by continuity it suffices to impose them on rational points. Define

\[
T_Q(x)=\operatorname{least\ argmin}_{u\in\mathbb R}
\{Q(u)-2Kxu\},
\quad
G(Q)=K\mathbb E(T_Q(X)-X)^2+operatorname{MMSE}(T_Q(X)).
\]

Then \(\mathcal E\) is compact for locally uniform convergence, \(G\) is continuous, and

\[
\boxed{\min_{Q\in\mathcal E}G(Q)=J_*.}
\]

The class definition does not require solving an unknown posterior fixed point. A centered competitive policy has action second moment below 50. Its Bayes decoder gives an entire risk potential in \(\mathcal E\), and taking the encoder best response cannot increase its original cost. Conversely, every potential specifies a feasible encoder. This gives equality of infima. The explicit complex bounds, coercivity, almost-everywhere uniqueness of the scalar minimizer, and Gaussian tail domination prove compactness, continuity, and attainment.

This is a precise exact representation result. It remains an infinite-dimensional class, and compactness alone does not make its global minimization practical. The uniform growth bound for arbitrary \(Q\in\mathcal E\) is weaker than the sharper inherited \(|T_*(x)|<2|x|+4.4\) for actual original optimizers; the proofs keep these two statements separate.

Proof: `optimizer_structure/Entire_Potential_Exact_Class.md`. Independent review: `audit/Entire_Potential_Exact_Class_Audit.md`.

**2. An attained 787-parameter approximation with a whole-line error bound.**

Set \(R=40.3\), \(A=85\), and let \(\mathsf T_k\) denote a Chebyshev polynomial. For coefficients \(c\) in a fully explicit compact box, define

\[
P_c(u)=\sum_{k=1}^{787}c_k\mathsf T_k(u/A),\qquad
T_c(x)=
\begin{cases}
\operatorname{least\ argmin}_{|u|\le A}\{P_c(u)-2Kxu\},&|x|\le R,\\
0,&|x|>R.
\end{cases}
\]

Use the actual Bayes decoder of the resulting action law, including its zero-tail atom. Its original objective \(H(c)\) is continuous, attains its minimum \(H_{787}\), and satisfies

\[
\boxed{J_*\le H_{787}<J_*+1.79\times10^{-13}.}
\]

The more precise directed allowance is \(1.7774625569294583534498\times10^{-13}\). It includes source tails, and the decoder risk is defined on the entire observation line. The earlier 3,379-parameter approximation had allowance below \(2.12570471167\times10^{-13}\).

The key is to approximate the entire risk potential, rather than the discontinuous encoder. A uniform potential error \(\delta\) gives at most \(2\delta\) excess cost when comparing its global scalar minimizers. No positive curvature margin or guessed jump pattern is needed. Centering the optimal action law sharpens the complex majorant through

\[
|h(y)-y|^2\le y^2+50.
\]

The broad coefficient box \([-16000,16000]^{787}\) suffices. Independently certified individual dyadic bounds are much tighter at high orders: for example, \(|c_{400}|<0.235368\), \(|c_{600}|<2.42023\times10^{-7}\), and \(|c_{787}|<4.37621\times10^{-15}\). Replacing the broad box with these bounds preserves attainment and the approximation guarantee.

| Number of scalar parameters | Strict original-value approximation allowance |
|---:|---:|
| 358 | \(10^{-4}\) |
| 458 | \(10^{-6}\) |
| 556 | \(10^{-8}\) |
| 654 | \(10^{-10}\) |
| 751 | \(10^{-12}\) |
| 784 | \(2.10\times10^{-13}\) |
| 787 | \(1.79\times10^{-13}\) |

These are guarantees about attained minima, not objective values obtained by solving the coefficient problems. The coefficients determine every branch and the common decoder. Polynomial root isolation and supporting-tangent tests recover the action law, with at most 393 interior nonconstant inverse branches in the main class, plus endpoint pieces and the prescribed tails. An explicit coefficient-to-objective continuity modulus supplies a finite-cover algorithm in principle. Exhaustive covering in hundreds of variables is still prohibitive.

Proofs and directed coefficients: `optimizer_structure/Polynomial_Potential_Compact_Class.md`, `certify_polynomial_potential.json`, and `certify_coefficient_box.json`. Independent 640-bit checks cover all seven accuracy rows and all 787 coefficient bounds.

**3. A stronger complete lower certificate from exact order min-marginals.**

The inherited finite model splits 88 ordered source coordinates among eight tractable fibers. An adjacent order constraint permits the nonpositive threshold potential

\[
\lambda_{e,t}\{1[a_e>t]-1[a_{e+1}>t]\},\qquad\lambda_{e,t}\ge0.
\]

For each domain, the valid lower bound is the sum of eight exact fiber minima minus the maximum total added potential on the globally ordered domain. That maximum can be negative and is retained exactly.

When two minimizing fibers violate order, two constrained min-marginal queries give nonnegative integer gaps \(g_A,g_B\). Increasing the multiplier by \(\lfloor(g_A+g_B)/2\rfloor\) raises their summed minima by exactly \(\min(g_A,g_B)\). The ordered correction cannot worsen. Thus each accepted coordinate update preserves a valid lower bound. Sparse storage accelerates the same recurrence; it does not change the risk approximation. Floating scores and linear programs propose multipliers only. The certificates use integer multipliers, exact minima, and a complete retained cover.

The first completed target, finite value 0.162 on every original terminal domain, used 686 new witnesses. A separate value-only implementation replayed 691 produced witnesses, including unused alternatives, and checked their supplied paths directly. Its original lower certificate is

\[
\frac{5293052405714948332970855683039}
{32985348833280000000000000000000}
>0.16046677064013.
\]

The stronger completed target is finite value **0.1625 on every original terminal domain**. It replaces 813 Round 38 leaf bounds and retains the other 201. Every selected new witness passed independent replay of its eight exact fiber minima and direct path costs: **6,504 selected fiber minima** in the final certificate. Across both tiers and intermediate alternatives, 1,761 distinct witness byte hashes were checked.

The endpoint minima are \(178670687961/2^{40}\) in fine leaf 325 and \(178670716487/2^{40}\) in midpoint leaf 745. Their complete original transfer gives the stronger fraction at the beginning of this report. Ten manifest/file mismatches were caught before acceptance; those witnesses were regenerated, selected witnesses were frozen under content-addressed names, and the final cover was reconstructed from actual verified bytes. The final manifest SHA256 is `3072ae3a973664b44755f997513d828ecc8d875233cd9ed8f98cd93df9a0367b`.

The independent auditor reconstructs the domains and unary inputs through the earlier separate audit, rebuilds all threshold potentials, verifies eight minima and eight direct path costs per new witness, checks the source-order correction, and verifies integer range safety. The complete-cover aggregator matches every domain against the frozen Round 38 cover and independently recomputes the exact original-source transfer. No successful subset of leaves is substituted for that cover.

The fixed old window/fiber architecture still has a proved method ceiling below 0.161666050665978 under the current transfer, well below the incumbent. This is a ceiling on possible lower-bound outputs from that unchanged model, not an upper bound on the original optimum. The improved search cannot by itself close the remaining gap. Proof: `consensus_search/Exact_Order_Min_Marginals.md`; authoritative final receipt: `audit_consensus/complete_cover_original_lower.json`.

**4. A global optimizer must spend most source probability on shallow branches.**

For an actual original optimizer, let \(M\) be its Bayes MMSE and \(T'(X)\) the ordinary derivative on its analytic branches. Then

\[
\boxed{\mathbb E\left(26-\frac1{T'(X)}\right)_+\le62.5M.}
\]

This positive-part inequality is stronger for slope concentration than an unrestricted expectation of \(1/T'\). For \(s>1/26\), it implies

\[
\Pr\{T'(X)>s\}\le
\min\left\{1,\frac{62.5M}{26-1/s}\right\}.
\]

Using the independently inherited optimizer MMSE certificate gives

\[
\Pr\{T'(X)\le0.1\}>0.7633170210647597,
\qquad
\Pr\{T'(X)\le0.2\}>0.8196701112874359.
\]

The proof uses Gaussian differentiation of decoder risk and the nonnegativity of posterior variance. Jumps and critical boundary values have zero Gaussian source probability. This statement concerns actual optimizers; it is not asserted for every competitive encoder. It does not locate the branches, fix their number, or prove that the remainder mass vanishes.

Proof and exact rational consequences: `slope_constraint/Positive_Part_Slope_Restriction.md` and `slope_consequences.json`. Independent analytical review: `audit/Slope_Concentration_Independent_Audit.md`.

**5. Exhaustive mass-box optimization with continuous action pricing.**

A calibrated likelihood-ratio Cauchy bound makes the lower risk separable across action cells. For fixed reference masses \(w_i\), actions \(c_i\), and reference decoder \(h\), define

\[
b_i=\mathbb E[c_i-h(c_i+Z)],\quad
G_i(u)=e^{(u-c_i)^2}\mathbb E[c_i-h(2c_i-u+Z)]^2.
\]

For actual masses \(p_i>0\) and conditional action laws in the corresponding cells,

\[
M\ge2a\sum_i w_i b_i\mathbb E_iU
-a^2\sum_i\frac{w_i^2}{p_i}\mathbb E_iG_i(U).
\]

The reference equality and its first-order match hold before minimizing over each action cell. Since \(G_i''\ge0\), the cell price, including a frozen mean multiplier, is concave in the action. Its minimum occurs at an endpoint. The resulting mass price is concave. Combining it with the shared source minorant reduces a complete cumulative-mass grid domain to an \(O(NQ^2)\) chain dynamic program.

Two calculations cover all 502 action cells, all 501 cumulative coordinates, and 3,084 admissible exact transitions each:

| Stated mass domain | Independently audited lower value |
|---|---:|
| Narrow reference mass box | \(0.16389214236103902\) |
| Tenfold wider box, with new source tangents and multipliers | \(0.16068879912003964\) |

These minimize whole stated domains, not only a candidate mass vector. The independent audit replayed 78 whole-line likelihood integrals, both complete dynamic programs, and all 1,503 new source tangent values used in the wider calculation. Neither domain has proved optimizer entry, so these values are not unrestricted original lower bounds.

A nontrivial fixed calibration becomes singular at zero-mass faces of the full simplex. Optimizing a frozen scalar or taking finite convex mixtures does not remove that obstruction. Thus this useful node oracle does not constitute a practical global mass solver.

Proof and receipts: `coupled_solver/Calibrated_Likelihood_Mass_DP.md`, `mass_dp_certificate.json`, and `mass_dp_optimized_certificate.json`. Independent replay: `audit/Calibrated_Mass_DP_Numerical_Audit.md`.

**6. Restoring the missing common decoder with a uniform error theorem.**

For genie groups, write their likelihood moments as \(p_j,b_j\), set \(p=\sum_jp_j\), and \(D_{jk}=b_jp_k-b_kp_j\). The exact omitted common-decoder variance is the integral of

\[
\sum_{j<k}\frac{D_{jk}^2}{p_jp_kp}.
\]

For any fixed tests \(s_{jk}(y)\), each term is bounded below by

\[
2s_{jk}D_{jk}-s_{jk}^2p_jp_kp.
\]

This cubic likelihood expression needs no artificial lower bound on output density. Consistent tests \(s_{jk}=f_j-f_k\) reduce its evaluation to four aggregate likelihood moments. Piecewise constant tests give explicit Gaussian pair and triple factors. Signed tails must be bounded; they cannot simply be dropped.

If actual and reference actions have a group-preserving coupling with displacement at most \(r\), and total mass \(m\), the calibrated correction approximates the omitted variance with error at most \(mE_{\rm gap}(r)\). The proved leading coefficient is

\[
E_{\rm gap}(r)=58.75509922744\ldots\,r^2+O(r^4),
\]

and directed arithmetic gives \(E_{\rm gap}(0.0025)<0.000367234437959869\). The estimate has no support-radius, density-floor, or number-of-groups factor. Eight rows were independently recomputed at 640 bits.

On one narrow reference box, a floating diagnostic recovers about 99.13% of the missing genie variance. That is not a global minimum. The uniform theorem proves consistency under action refinement; it does not show that all original optimizers lie in one narrow reference box.

Proofs: `common_decoder/Posterior_Contrast_Correction.md` and `Uniform_Cubic_Genie_Gap_Error.md`. Independent reviews: `audit/Contrast_Correction_Independent_Audit.md` and `Uniform_Cubic_Gap_Independent_Audit.md`.

**7. Additional necessary conditions for actual optimizers.**

Partition the optimal action law into arbitrary components with masses \(w_i\) and likelihood moments \(p_i,b_i,c_i\). Put \(h=b/p\), \(v=c/p-h^2\),

\[
A_i(y)=(1-yh)p_i+(y+h)b_i-c_i,
\qquad G_{ij}=\int\frac{A_iA_j}{p}\,dy.
\]

Let \(L(G)\) have off-diagonal entries \(-G_{ij}\) and diagonal entries \(\sum_{j\ne i}G_{ij}\). Centered translations of the components give

\[
K[\operatorname{diag}(w)-ww^T]+L(G)\succeq0.
\]

The signed finite-atomic translation identity was known in the earlier work. The extension here allows arbitrary component shapes and expresses it using common likelihood moments of orders zero, one and two. It also gives exact Gaussian-source first-order cell forces and finite-amplitude chord inequalities, which are stronger than testing the Hessian alone.

For centered component translations \(d_i=v_i-\sum_jw_jv_j\), let \(\mu_t\) translate component \(i\) by \(td_i\). For \(a<0<b\) and \(\theta=b/(b-a)\), every optimizer satisfies

\[
M(\mu)\le\theta M(\mu_a)+(1-\theta)M(\mu_b)
+K(-ab)\operatorname{Var}_w(v).
\]

All three analytical conditions passed independent review. The whole-line matrix-tail allowance at observation radius 160 is below \(5.3\times10^{-25}\). A directed producer rejects a previously excluded competitive contaminant, confirming the new representation; it does not exclude a new basin. These conditions belong in a direct law/moment formulation. Adding them after a concave mass-vertex reduction does not automatically preserve that reduction's completeness.

Proof: `transport_certificate/Optimizer_Component_Translation_PSD_Cuts.md`; independent review: `audit/Component_Translation_PSD_Independent_Audit.md`.

**8. Multiple instruments and the next global formulation.**

For a finite source with fixed positive weights \(w_i\), the exact Gaussian MMSE admits the variance dual

\[
M(u)=\sup_{\sum_i z_i(y)=0}\int\left[
2\sum_i u_i z_i(y)-\sum_i\frac{z_i(y)^2}{w_i\phi(y-u_i)}\right]dy.
\]

Multiple reference instruments can be combined, retaining every cross term. With observation-dependent coefficient functions, a finite spanning dictionary represents all zero-sum fields. This is an exact representation, not permission to interchange the outer minimum and supremum.

The unrestricted frozen-field max–min collapses to zero: any nonzero fixed field has a negative inverse-likelihood penalty growing faster than quadratic effort as an ordered action suffix escapes to infinity. On the tested bounded broad domains, even quantizer-plus-identity instruments with two shared constant coefficients have severe method ceilings. Directed two-path mixture calculations place their entire dual values within \(1.4\times10^{-14}\) of effort-only minima, near 0.00314878 and 0.00140874. These are ceilings for that method, not values of the original objective. Their analytical justification passed independent review; the two numerical ceiling receipts were not separately replayed. They rule out improving that particular master simply by optimizing its two coefficients more accurately.

A different construction removes the zero-mass singularity. Keep the ratio-defining label features fixed throughout the complete cover. Choose features \(a_{ri},b_{ri}\), with \(b_{ri}\ge0\) and \(a_{ri}=0\) wherever \(b_{ri}=0\), and observation fields \(f_r\). Introduce ratios satisfying

\[
\sum_i p_i a_{ri}=m_r\sum_i p_i b_{ri}.
\]

When the denominator vanishes, this equation is automatic. Set

\[
z_i(y)=p_i d_i(m,y),\qquad
d_i(m,y)=\sum_r(a_{ri}-m_rb_{ri})f_r(y).
\]

The moment equations give \(\sum_i z_i=0\). The risk bound becomes linear in the masses:

\[
M\ge\sum_i p_i\left[
2\mathbb E_iU\int d_i,dy
-\mathbb E_i\int\frac{d_i(y)^2}{\phi(y-U)},dy\right].
\]

Every zero-mass face stays finite. With fixed ratios, continuous action pricing is again concave, so endpoint minimization is exact. Dualizing the moment equalities gives a constant cell price \(\rho_i(m)\). All fields and multipliers must remain frozen across each ratio box.

There is then an exact elimination of the entire mass search. Write

\[
c_i^\lambda(x)=\min_{u\in I_i}\{K(u-x)^2-\lambda_i u\}.
\]

For fixed prices and the whole ordered mass simplex,

\[
\boxed{\min_q\left\{C_\lambda(q)+\sum_i p_i\rho_i(m)\right\}
=\mathbb E\min_i\{c_i^\lambda(X)+\rho_i(m)\}.}
\]

For ordered cells, differences of these clipped quadratic costs are nondecreasing in the source. Thus a pointwise minimizing cell assignment can be chosen in source order, proving equality. A monotone lower-envelope construction, including skipped cells and flat ties, reduces the value to Gaussian primitives. No cumulative-mass grid or source-envelope approximation is needed.

The completed relaxed value is concave in the ratio vector when witnesses stay frozen. Its minimum on a ratio box therefore occurs at a vertex. The same ratio vertex must be used across the entire source-envelope solve. Freezing a different multiplier separately at every vertex would invalidate this concavity argument.

A directed implementation covers all 502 action cells, both exterior cells, every zero-mass face, and the complete one-ratio range by 20 boxes with two vertices each. Rational/surd envelope crossings and 256-bit Gaussian primitives give the unrestricted lower certificate

\[
\frac{3451959577209615936333}{604462909807314587353088}
\approx0.005710788075169081.
\]

This is far weaker than the main certificate. Its role is to demonstrate a complete, finite, nonsingular global oracle with exact source integration. More expressive fields and an efficient multidimensional ratio cover are still needed for competitive bounds. It does not establish a practical solver for the original problem.

Proof and receipt: `coupled_solver/Multireference_and_Mass_Dependent_Instruments.md` and `ratio_envelope_global_certificate.json`. Independent analytical reviews: `audit/Mass_Adaptive_Instrument_Independent_Audit.md` and `Exact_Source_Envelope_Elimination_Audit.md`. Independent 640-bit replay passed all 20 boxes, 40 shared vertices, 6,400 endpoint price calculations, 18,012 algebraic crossings, 2,028 omitted-cell dominance checks, and 18,052 Gaussian envelope pieces.

**9. Literature and scope.**

The separation between exact subproblem minimization, optimized dual bounds, and full consistency follows the useful framework of [Johnson, Malioutov and Willsky](https://arxiv.org/abs/0710.0013). The integer witnesses and complete domain cover, rather than a general dual-decomposition theorem, certify the numerical values in this report.

The distributional concavity and posterior regularity of Gaussian MMSE are consistent with [Guo, Wu, Shamai and Verdu](https://arxiv.org/abs/1004.3332). They support the choice of likelihood and mass representations but do not make the combined transport-plus-MMSE problem convex.

[Ajorlou and Jadbabaie](https://arxiv.org/abs/1604.03806) establish local slopey-quantizer results. [Zhao, Le Treust and Oechtering](https://arxiv.org/abs/2509.02381) establish first-order low-power results. Neither provides the missing unrestricted canonical-parameter global certificate. No local or asymptotic statement has been promoted to such a certificate here.

**What remains unresolved.**

The exact potential class answers a formal optimizer-containing representation question, and the finite approximation is now substantially smaller. We have not shown how to globally minimize either class in practical resources. The improved complete certificate still leaves a positive gap to the incumbent. The cell solvers, moment constraints, and common-decoder corrections have not yet been assembled into a tractable complete cover with sufficiently tight lower bounds. These are the remaining practical parts of the two original goals.

**Reproducibility.**

`Round39_State.json` identifies the authoritative fractions, proofs, audits, and hashes. The archive contains this round's proofs, producers, independent auditors, and frozen witnesses, plus the unchanged Round 38 archive with its nested prior dependencies. `restore_prior_dependencies.py` verifies hashes and restores the packages without overwriting differing files. The previous archive was verified before this round's work. The new archive is checked member by member after creation. Python dependencies are numpy, scipy, and python-flint; the integer path oracles require g++.
