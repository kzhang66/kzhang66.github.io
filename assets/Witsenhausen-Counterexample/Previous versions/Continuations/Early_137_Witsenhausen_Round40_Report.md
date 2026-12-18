# Witsenhausen research — Round 40

September 20, 2026. This continuation proves an unconditional, quantitative action-support restriction for every global optimizer and incorporates it into an exact class with 25 alternatives for computing the optimal value. It also supplies common-decoder feasibility cuts, a complete hierarchy of convex subproblems, and verified continuous-action conditional bounds. **Practical global minimization remains unfinished; both original research goals have not been completed together.**

The canonical model is

\[
X\sim N(0,25),\quad Z\sim N(0,1),\quad K=1/25,
\qquad J(T,h)=K\mathbb E[(T(X)-X)^2]+
\mathbb E[(T(X)-h(T(X)+Z))^2].
\]

The strongest verified unrestricted numerical bracket remains

\[
\boxed{0.16096612143238<J_*<0.166922310095849839.}
\]

Its exact lower certificate is

\[
\frac{165922614555849646638547416563}
{1030792151040000000000000000000}.
\]

Neither the new conditional bounds nor the discretization error below replaces this bracket. The unchanged Round 39 archive was recovered and verified against its SHA256, and all 3,067 members were checked before its dependencies were restored.

**1. Every global optimizer leaves a central interval of length one empty.**

Let \(U=T_*(X)\), let \(\mu_*\) be its law, and let \(S=\operatorname{supp}\mu_*\). There is an occupied action \(a\in S\cap[-10,10]\) such that at least one of

\[
\boxed{[a-11/4,a-7/4],\qquad[a+7/4,a+11/4]}
\]

is completely disjoint from \(S\). Consequently, every global optimizer has a closed empty action interval of length \(1\) inside \([-12.75,12.75]\). Its monotone encoder representative has a jump of at least one across that interval.

This is an exact support statement. It excludes arbitrarily small positive mass in the selected interval for a genuine optimizer. It goes beyond the inherited statement that most mass lies in separated clusters with an uncontrolled remainder. It does not specify all bands, locate the particular empty interval, or establish the incumbent's band pattern. Merely competitive policies need not satisfy it.

Here is the argument, with the numerical portions isolated.

Write

\[
r(u)=\mathbb E[(u-h_*(u+Z))^2],\qquad Q(u)=Ku^2+r(u).
\]

The inherited optimizer bounds give \(\mathbb EU^2<50\), \(\mathbb E r(U)<1/16\), and \(J_*<0.167\). More than half the action mass lies in \([-10,10]\), so some occupied \(a\) there has \(r(a)\le1/8\).

Every occupied action is a contact point of \(Q\) with its lower convex envelope \(Q^{**}\). Suppose both unit side intervals above meet the support. On the right, choose a contact \(a+d\), where \(7/4\le d\le11/4\). For every \(D\ge11/4\), the convex-envelope chord inequality gives

\[
r(a+d)\le(1-d/D)r(a)+(d/D)r(a+D)+K d(D-d).
\]

The endpoint \(a+D\) need not be occupied. This is crucial: global convexity of \(Q\) is not assumed.

Let \(B_5(d)\) denote the homogeneous Gaussian Bayes risk of the finite measure \(5\delta_0+\delta_d\). The same decoder must serve the anchor and the nearby contact, hence

\[
5r(a)+r(a+d)\ge B_5(d).
\]

Combining these inequalities with \(e=1/8\) yields

\[
r(a+D)\ge e+D s(d)-KD^2,
\qquad s(d)=\frac{B_5(d)-6e}{d}+Kd.
\]

The sign of the risk-cap substitution was checked explicitly: its coefficient is \(1-6D/d<0\). Directed arithmetic proves

\[
s(d)>21/40\qquad(7/4\le d\le11/4).
\]

Reflection supplies the left-sided barrier as well. Put \(d_0=11/4\), \(R=53/4\). On both sides, for \(d_0\le D\le R\),

\[
r(a\pm D)\ge e+(21/40)D-KD^2
\ge K(D-d_0)(R-D).
\]

The last difference is affine in \(D\), with positive minimum \(47/800\). Define

\[
C_a=[a-d_0,a+d_0]\cup(-\infty,a-R]\cup[a+R,\infty).
\]

For every source value \(x\) and every trial action \(u\),

\[
K(u-x)^2+r(u)\ge K\operatorname{dist}(x,C_a)^2.
\]

On either omitted interval, the negative quadratic in the risk barrier cancels the positive control quadratic, leaving an affine function whose minimum occurs at an endpoint. This proves the inequality with coefficient \(K\), without losing a factor of two.

The full Gaussian integral, uniformly over all \(|a|\le10\), is certified to exceed \(0.18\). Both nearby contacts would therefore imply \(J_*>0.18\), contradicting the feasible upper bound. One complete unit side interval must be empty.

The producer used 1,000 distance boxes and 1,001 Gaussian anchor-grid evaluations. A separate implementation used midpoint quadrature with analytic interpolation errors at 224-bit precision. It proved the stronger uniform slope bound \(>0.5312213213\) and, with outer radius \(13.4\), a hypothetical source-cost bound \(>0.182155789813\). These are contradiction bounds under the bilateral-contact hypothesis, **not lower bounds for the actual optimal cost**. The two implementations use different quadrature and distance-covering arguments.

Proof and receipts: `optimizer_restriction/Central_Empty_Interval_Theorem.md`, `optimizer_restriction/central_gap_directed.json`, and `audit/No_Gap_Independent_Audit.md` with its independent Python/JSON certificate.

**2. Fifty explicit support alternatives cover every optimizer; 25 suffice for the value.**

Every unit interval in the central window contains a fixed half-unit grid cell. Thus every global optimizer satisfies at least one of

\[
\boxed{\mu_*\bigl((j/2,(j+1)/2)\bigr)=0,
\qquad j=-25,-24,\ldots,24.}
\]

These are 50 known-position alternatives. Using the open cell makes each zero-mass restriction closed under weak convergence. This is a proved finite support disjunction, not an assumed numerical neighborhood.

Reflection maps cell \(j\) to cell \(-j-1\) and preserves the Gaussian problem's objective. Therefore paired branch minima agree, and **only the 25 alternatives \(j=0,\ldots,24\) are needed to compute the optimal value**. The reduced union contains at least one optimizer; the full 50-way union covers every optimizer. No assertion that an individual optimizer is odd is used.

A jump-size or cell-emptiness restriction cannot automatically be imposed on an existing rounded-action search. The new potential construction below enforces the gap directly and proves its approximation guarantee anew.

**3. An exact compact convex potential class with an explicit concave objective.**

Round 39 supplied a compact convex class \(\mathcal E\) of real entire potentials, defined by explicit real-axis and complex-growth bounds. In particular \(Q(u)\ge Ku^2\). This round adds the common-decoder inequalities

\[
\sum_i w_i[Q(u_i)-Ku_i^2]\ge
\operatorname{MMSE}\!\left(\sum_i w_i\delta_{u_i}\right)
\tag{1}
\]

for every finite nonnegative prior. The MMSE is homogeneous for unnormalized measures. Rational nodes and rational nonnegative weights suffice. Let \(\mathcal C\subset\mathcal E\) be the resulting class.

These affine inequalities characterize exactly the members of \(\mathcal E\) whose excess \(Q-Ku^2\) dominates the risk of **one common decoder at every action**. The proof first separates the closed convex upward risk region on finitely many actions, then uses weak compactness in a Gaussian-weighted \(L^2\) ball and the finite-intersection property to obtain one decoder on the whole line. It does not interchange the original nonconvex minimization and a maximization.

For \(I_j=(j/2,(j+1)/2)\), define

\[
V_j(Q)=K\mathbb EX^2+
\mathbb E\min_{u\in\mathbb R\setminus I_j}
[Q(u)-2KXu].
\]

Then

\[
\boxed{J_* = \min_{j=0,\ldots,24}\ \min_{Q\in\mathcal C}V_j(Q).}
\]

Each feasible set is compact and convex; each objective is explicit, continuous, and concave; and every inner minimum is attained. Each generated least-minimizer encoder omits its selected open cell. This removes the nested Bayes-decoder objective from the exact potential formulation. **Minimizing a concave objective over a convex set is still a global nonconvex problem.**

The finite construction keeps degree \(787\), source radius \(40.3\), and action radius \(85\). Retaining the constant potential coefficient gives 788 scalar coefficients. The constant is needed by \(V_j\), even though it does not change an encoder's argmin. With the inherited coefficient bounds and (1) for every finite prior supported on \([-85,85]\), minimize over

\[
[-85,85]\setminus I_j
\]

on the source core, and choose action zero outside it. Zero belongs to none of the open cells, so the entire constructed policy retains its prescribed empty cell, including the tails. The attained minimum \(H_{\rm gap}\) over the 25 alternatives satisfies

\[
\boxed{J_*\le H_{\rm gap}<J_*+1.79\times10^{-13}.}
\]

The comparison uses the unknown optimal potential's Chebyshev truncation shifted upward by its uniform error. The true optimal action remains admissible in its gap branch, preserving the original two-error-plus-tail argument. No unsupported claim that an unconstrained polynomial approximation preserves gaps is made. The analogous free-potential construction with the actual Bayes objective still uses 787 nonconstant parameters.

Proofs: `potential_solver/Risk_Realizable_Potential_Convex_Class.md` and `potential_solver/Fifty_Gap_Potential_Problems.md`. The finite parameter minima have **not** been computed globally.

**4. Common-decoder separation and complete potential-box bounds are implemented.**

For fixed action nodes and proposed risk values \(r_i\), the separator maximizes

\[
\operatorname{MMSE}\!\left(\sum_i w_i\delta_{u_i}\right)-\sum_iw_i r_i
\]

over the probability simplex. MMSE is concave in the prior weights, so this is a convex optimization problem. A positive rationalized witness gives a rigorously checkable affine cut; a numerical solver's nonpositive output alone is not accepted as a feasibility certificate.

On 23 nodes from an inherited limiting profile, a 10-node rational prior separates an incompatible genie-derived risk vector by more than **0.04574986897424854**, verified by positive Gaussian integration. A separate whole-line certificate verifies a feasible 23-node vector using one explicit common decoder. The separating inequality was also converted to an exact-valid dyadic coefficient cut.

For the continuous-action coefficient master, a new lower oracle uses any feasible reference encoder \(S\) whose core actions lie in the allowed set and which equals zero outside \(|X|\le40.3\):

\[
V_{j,R}(P)\ge F(S)-\mathbb E\,\operatorname{Reg}_{P}(X;S),
\]

where \(F(S)\) uses the reference's true Bayes cost and \(\operatorname{Reg}_{P}\) is its exact fixed-potential encoder regret. For a coefficient box, maximization over coefficient perturbations reduces to a single scalar action maximization containing

\[
\sum_{k\ge1}r_k
\left|T_k(S(x)/85)-T_k(u/85)\right|.
\]

The constant coefficient cancels. This avoids enumerating all coefficient-box vertices and handles uncertain jump locations through the scalar pricing problem. The full continuous-action theorem is proved; its global coefficient cover is not computed.

An exact auxiliary implementation on a **fixed 23-action alphabet** integrates rational affine envelopes over the Gaussian source. It certifies a complete radius-0.003 potential box above **0.16768560256474**. This excludes that auxiliary box at the incumbent ceiling. It is not an unrestricted continuous-action bound, and it does not certify the complete 788-parameter class.

Proofs and receipts are in `potential_solver/`, with independent checks in `audit/audit_finite_risk_cut.json`, `audit/audit_finite_action_box.json`, and `audit/audit_robust_finite_action_boxes.json`.

**5. Posterior envelopes yield convex subproblems and verified conditional bounds.**

For an action law \(\mu\), put

\[
p(y)=\int\phi(y-u)\,d\mu(u),\quad
b(y)=\int u\phi(y-u)\,d\mu(u),\quad h(y)=b(y)/p(y).
\]

On an observation region where \(L\le h\le U\), the exact secant identity is

\[
\operatorname{MMSE}_D(\mu)
=\int_D\!\int (u-L(y))(u-U(y))\phi(y-u)\,d\mu(u)\,dy
+\int_D p(y)(h(y)-L(y))(U(y)-h(y))\,dy.
\]

The second term is nonnegative. Dropping it gives a functional linear in \(\mu\). At an observation node, posterior membership is equivalent to

\[
\int(u-L)\phi(y-u)\,d\mu(u)\ge0,
\qquad
\int(U-u)\phi(y-u)\,d\mu(u)\ge0.
\]

These are linear constraints. Since \(h'(y)=\operatorname{Var}(U\mid Y=y)\ge0\), adjacent node bounds give valid full-panel envelopes. Combining the linear risk proxy with quadratic transport from the Gaussian source produces a convex optimization problem in each fixed posterior branch.

The new solver supplies two directed **conditional** original-problem certificates:

| Exact posterior region | Verified cost lower bound |
|---|---:|
| Saved narrow step envelope on \([-45,45]\) | \(0.166591128795\) |
| Every envelope endpoint widened by exactly \(9/1000\) | \(0.166486134536\) |

Both cover arbitrary measurable encoders, all real actions, and the entire Gaussian source. The narrow certificate uses 12,092 action cells, including both unbounded exteriors, 4,500 observation panels, and 7,174 active source-envelope pieces. A separate implementation recomputed every cell price, every source-envelope dominance comparison, and the Gaussian integral with different CDF approximations and higher precision.

The region is rigorously nonempty: a specified exact 352-atom reference satisfies all 4,501 posterior-node bounds, and monotonicity fills the panels. Quadrature comparisons suggest that the polynomial incumbent's posterior is also close, but they are **not** a membership proof. Neither these comparisons nor the nonempty atomic example proves that every global optimizer lies in either region.

Files: `posterior_convex/Posterior_Convex_Certificate.md`, `continuous_cells_certificate.json`, `wider_box_certificate.json`, and `reference_membership.json`; independent receipts: `audit/audit_continuous_posterior_box.json` and `audit/audit_wider_posterior_box.json`.

**6. A complete finite convex hierarchy has a certified error below \(1.615\times10^{-5}\).**

The posterior construction also yields a complete hierarchy, rather than only a candidate neighborhood. A useful original-problem coupling class has fixed Gaussian source marginal and

\[
|u|\le2|x|+4.4,\qquad\mathbb EU=0,\qquad\mathbb EU^2\le50.
\]

It is compact and convex, with uniformly integrable quadratic moments, and it contains an original global optimizer. Deterministic monotone transport shows that allowing couplings does not reduce the original optimal value below \(J_*\). Fixed posterior branches attain their convex minima. Their scalar Lagrange dual has zero duality gap, without a Slater assumption; dual multiplier attainment is not claimed. The fixed gap alternatives can be imposed through closed allowed-action sets.

The interpolation estimate avoids an action-radius or density-floor factor. Let \(V(y)=h'(y)\). Conditional Jensen gives

\[
\mathbb E[V(Y)^q]\le\mathbb E|Z|^{2q}.
\]

A Gaussian likelihood-ratio moment bound controls shifted weighted derivative energies. For any \(r>1\), with \(H_{2r}\ge\mathbb E V(Y)^{2r}\), define

\[
A_r(\eta)=H_{2r}^{1/r}
\exp\!\left(\frac{\eta^2}{2(r-1)}\right).
\]

A direct secant-kernel argument on a deterministic mesh of width \(\eta\), with node-value bins of width \(\delta\), gives

\[
\text{secant loss}\le
\eta^2 2^{-1-1/r}A_r(\eta)
+\delta\eta\sqrt{2A_r(\eta)}+\delta^2.
\]

Observation tails are added separately. A cost-sublevel bootstrap legitimately improves the moment constants for proxy minimizers: start with a universal error, infer a true-cost cap, and only then apply the inherited all-policy affine MMSE bound. Optimizer-only constants are not imposed directly on arbitrary proxy laws.

Using observation window \([-100,100]\), 20,000 panels with \(\eta=1/100\), and node-value bins of width \(1/10000\), the complete hierarchy's optimum \(H_{\rm grid}\) satisfies

\[
\boxed{H_{\rm grid}\le J_*
\le H_{\rm grid}+0.000016141732007.}
\]

The exact directed allowance is

\[
\frac{16141732006942033101}{10^{24}}.
\]

The finite-window proof includes the linear action-tail restriction inherited from the optimizer growth bound and all observation-tail losses. Independent 640-bit replay checked the sharper constants, the bootstrap stages, and the exact affine-transfer coefficient \(703125/326438\).

**The hierarchy's minimum is uncomputed.** Naive enumeration has roughly \(10^{54771}\) monotone posterior-bin assignments. This is a complete approximation theorem and a source of convex branch certificates; it is not a practical enumeration algorithm or a new numerical global lower bound.

Proofs: `global_common/Posterior_Envelope_Convex_Hierarchy.md`, `moment_solver/Uniform_Posterior_Grid_Error.md`, and `moment_solver/Sharper_Secant_Grid_Constant.md`. Constants: `moment_solver/grid_bootstrap_sharper_certificate.json`, independently checked in `audit/audit_posterior_grid_constants.json`.

**7. Unsuccessful routes and literature used.**

The unchanged old window-four/fiber lower model has a verified transfer ceiling below \(0.161666050665978\). Further optimization of only that model cannot close the current gap. This continuation therefore investigated common-decoder restrictions and posterior branches.

The old broad leaf domains do not automatically produce narrow posterior envelopes. One complete-leaf diagnostic retained posterior width about 2.575 at observation zero; its linear secant proxy was very weak. Adding a scalar control-effort multiplier did not resolve that width. These floating finite-model screens are preserved with their restricted scope.

A unary common-decoder correction recovered almost all the missing genie variance at a reference profile, but became weak when priced over the whole inherited leaf. Fresh order and posterior multipliers did not repair it. Reference accuracy did not establish a useful global bound. The direct convex posterior-law formulation is better supported by the completed conditional certificates.

The initial anchor-packing relaxation also failed. The successful support theorem uses both common-decoder Bayes-risk inequalities and global supporting-line contact. Cost and MMSE restrictions alone still do not justify removing arbitrary contaminants from every competitive law.

The literature supplies specific ingredients, rather than a claim that the original global problem has already been solved. Concavity of Gaussian-channel MMSE in the input distribution is established in [Guo, Wu, Shamai and Verdú, *Estimation in Gaussian Noise: Properties of the Minimum Mean-Square Error*](https://arxiv.org/abs/1004.3332). This supports the finite-prior convex separator; the complete risk-region and potential reformulations are proved in the accompanying notes. The branch duality argument checks the compactness and semicontinuity hypotheses of [Sion, *On general minimax theorems*](https://msp.org/pjm/1958/8-1/pjm-v8-n1-p14-p.pdf). The local quantizer results in [Ajorlou and Jadbabaie](https://arxiv.org/abs/1604.03806) concern local optimality; they are not used as an unrestricted entry theorem. No publication-priority claim is made for this continuation's structural result.

**8. What is complete and what remains.**

The exact central support gap, the 50-way optimizer cover and 25-way value reduction, the common-decoder potential class, and the attained gap-preserving finite approximation are proved. Directed separation, auxiliary complete-box pruning, and original continuous-action conditional certificates are implemented and independently checked. A complete finite convex hierarchy has a quantified approximation error.

The outstanding calculation is a useful complete global minimization over the 25 structural alternatives, with all coefficient or posterior branches accounted for. Neither an incomplete cover nor the two favorable posterior regions supplies that calculation. No global optimizer or globally optimal incumbent has been certified, and the unrestricted numerical gap remains below \(0.00595618866347\).

The archive contains the proofs, code, exact inputs, independent receipts, frozen component manifests, and the unchanged Round 39 archive. `Witsenhausen_Round40_Work/README.md` gives the main reproduction entry points; `Round40_State.json` records the scope and unresolved items for the next continuation.
