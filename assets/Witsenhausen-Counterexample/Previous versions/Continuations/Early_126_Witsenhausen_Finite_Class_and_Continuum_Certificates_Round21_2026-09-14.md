# Witsenhausen: finite-class capture and executed continuum cost certificates

14 September 2026 — Round 21 research continuation.

This report distinguishes a mathematical proof argument, a directed numerical certificate, and identification of an original global optimizer. They are different deliverables. The original optimal policy has **not** been identified, and no unrestricted global-cost certificate has been obtained.

The concrete advances in this round are:

1. An executed lower/upper cost bracket for a continuum of policies with arbitrary finite-band shapes, allowing asymmetric competitors and retaining both Gaussian tails. It uses the earlier convexification theorem to turn a computed residual into an all-competitor bound within a precisely specified region.
2. A quantitative connection from the proposed finite charts to complete-tail convex reconstruction. The strong coordinates preserve the microscopic mass balance; the raw chart laws satisfy the required exponential concentration. Reconstruction preserves the parameter count and weakly improves the repaired raw policy.
3. A joined audit of the original-optimum foundation, actual tail entry, prescribed reference, functional reduction, and effective chart emission. The new notes fill specific interface steps, including nonowner exclusion at transitions, normalization in the correct multiplier norm, and effective encoder evaluation without deciding jump ties.

The long original-capture argument remains a research proof, not a machine-checked theorem or externally validated result. This report records its exact chain and the scope of the independent internal checks; it does not infer correctness or novelty merely from the number of preceding audits. In particular, the numerical comparison domain below is **not** a captured original-optimal chart.

The sharp numerical calculation and its exact rational reference construction both passed independent internal review and a complete second execution. All reported cost bounds and input hashes matched. The standalone candidate definition is `integration_round21/outer_solve/sharp_policy_definition.json` in the archive.

## 1. Original model and a short existence argument

The parameters are

\[
K=k^2=1/25,\qquad X\sim N(0,25),\quad Z\sim N(0,1),\quad X\perp Z.
\]

Write the controlled state as \(T(X)=X+u_1(X)\). The cost is

\[
J(T,h)=\mathbb E\{K[T(X)-X]^2+[T(X)-h(T(X)+Z)]^2\}.
\]

For a controlled-state law \(\mu\in\mathcal P_2(\mathbb R)\), Gaussian monotone transport minimizes the first term among couplings with that law. Posterior decoding minimizes the second. Thus

\[
\mathcal F(\mu)=K W_2^2(\gamma_5,\mu)+M(\mu),
\quad M(\mu)=\operatorname{mmse}(U\mid U+Z),\ U\sim\mu.
\tag{1}
\]

The transport/MMSE formulation and general analytic-inverse structure are established antecedents, not novelty claims here. Ajorlou–Jadbabaie's paper explicitly discusses the earlier Wu–Verdú formulation and its consequences in its introduction. [Ajorlou–Jadbabaie, pp. 2–3](https://arxiv.org/pdf/1604.03806).

For completeness, existence need not remain an inaccessible upstream citation. The zero controlled state has cost one. A minimizing sequence with cost at most one has \(W_2^2(\gamma_5,\mu_n)\le25\), hence second moments at most 100, and is tight. Extract a weak limit \(\mu\), whose second moment is also finite. For fixed \(y\), each of

\[
p_n(y)=\int\phi(y-t)d\mu_n(t),\quad
n_n(y)=\int t\phi(y-t)d\mu_n(t),\quad
e_n(y)=\int t^2\phi(y-t)d\mu_n(t)
\]

converges to its limit: the three test functions are bounded and continuous. The limiting \(p(y)\) is strictly positive. The nonnegative Bayes-risk densities \(e_n-n_n^2/p_n\) therefore converge pointwise, and Fatou's lemma proves weak lower semicontinuity of \(M\). Quadratic transport cost is weakly lower semicontinuous as well. The limit minimizes (1), and its monotone transport and Bayesian decoder realize an attained original optimum. This is a short proof of a known existence fact.

## 2. The precise finite-class claim being checked

The proposed restriction is a **countable dictionary of finite-dimensional charts**, rather than a fixed finite collection or one uniformly bounded dimension:

\[
\mathscr C=\bigcup_{j\ge1}\{\mu^+_{j,v}:v\in V_j\subset\mathbb R^{d_j}\},
\qquad d_j<\infty.
\tag{2}
\]

Each chart is prescribed by finite reference, core, projection, and strict-contraction certificate data. Its infinitely many remaining coordinates are determined by a contraction; they are not independent parameters or a supplied unknown tail function. The raw graph law \(\nu_{j,v}=\xi_{j,v}+f_{j,v}(t)dt\) may have a signed bounded core. The repaired law is

\[
\mu^+_{j,v}=\xi_{j,v}+
(1-\xi_{j,v}(\mathbb R))
\frac{(f_{j,v})_+}{\int(f_{j,v})_+}\,dt.
\tag{3}
\]

Finite strict certificates ensure positive tails, total tail mass below one, and a positive core anchor. Oriented core intervals make (3) meaningful through collapsed or crossing slots. At a positive normalized represented optimum, (3) is exactly the identity.

The target theorem is that (2) contains at least one attained original optimum and is effectively evaluable in the natural law/\(L^2\) sense. The end-to-end working proof now has the following explicit chain. Each row states the mathematical output used by the next row; an unevaluated numerical constant is not automatically a missing existence proof.

| Step | Output and supplier | Check completed in this round |
|---|---|---|
| Original optimality to leading geometry | Exact Bellman/rank identities, joint insertion inequality, output-rate monotonicity, Bellman epi closure, owner idempotence, and geometric macrogaps | Root and foundation review of the direct foundation and Round 17 rate/epi note |
| Leading geometry to actual probabilistic entry | Full positive-tail large-deviation principle **after** actual gap matching; exponentially small nonowner posterior moments; endpoint risk \(o(b_i^2)\); midpoint depth \(o(b_i)\) | New foundation note, including an explicit exclusion of extra tied owners at a transition |
| Actual probabilistic entry to strong coordinates | Joint tail pinning; logarithmic landing; weighted moments before eliminating microgaps; full-band positive curvature; phase and Green bootstrap; exact source/action interpolation | Direct Round 17 entry proof; further cross-check of the scalar bootstrap and closed-band coordinate estimates |
| Prescribed reference independent of optimizer | Scalar root and recurrence; positive atomless bands; exact band-depth correction; weighted moments; aligned complex contour and denominator | Reference audit, plus an executed 192-bit scalar-root certificate |
| Represented root to a finite graph | Common strong matching map; positive multiplier and bounded preconditioner; full triangular principal block; compact remainder; bounded projections including the border | Functional audit, including the additional Hermite derivative needed for multiplier-norm continuity |
| Finite graph to an emitted feasible class | Dense positive finite centers; common neighborhood bounds; computable finite-rank approximation; strict invariant-ball tests; translated rational boxes; repair (3) | Emission audit and chart repair proof |

The corresponding notes and the original calculations they consume are included in the archive. The original root is used only to prove that some finite certificate in the enumeration contains it. The dictionary itself does not query an optimal value, an optimal phase, a matching-zero oracle, or an optimizer-specific convergence modulus.

**Working theorem of the joined argument.** Composing these modules gives

\[
\exists j<\infty\ \exists v_*\in V_j:
\quad \mathcal F(\mu^+_{j,v_*})=\min_{\mu\in\mathcal P_2(\mathbb R)}\mathcal F(\mu).
\tag{2a}
\]

This is the precise original one-optimum containment claim supported by the assembled proof, with the constructive qualifications in Sections 3–4. It is not a claim that each chart is optimal or that the optimal chart has been recognized. The individual reviews are bounded checks of their stated calculations; the mathematical argument, rather than their favorable verdicts alone, is what supports (2a). A single accessible, fully consolidated proof of all those long technical modules would make this research claim substantially easier to assess.

This is stronger than leaving an unspecified “chart hypothesis” at every interface. It is also narrower than claiming an explicit canonical captured chart has been computed: none has. The scalar cutoff computed below belongs to the reference root construction, not to the complete original-optimal chart.

For that scalar reference, 192-bit directed arithmetic encloses
\(q=1.0772933896812207677504807170454841860976735\)
with radius below \(8.87\times10^{-44}\). On the prescribed sector and root disk, its Rouché error at radial cutoff 512 is below \(0.002780551\), whereas the boundary separation exceeds \(0.004600338\). The reference recurrence and complete-law cutoffs remain separate effective searches.

### Two concrete details in the joined proof

First, the rightmost limiting posterior owner being idempotent does not alone exclude an additional tied owner at a switch. Normalize a transition to observation 1; let \(r=1/q\), \(\beta=\theta+(1-\theta)/q\), and let a bridge action be \(r+s\), \(s>0\). Its excess rate-plus-noise cost over owner \(r\) is exactly

\[
\frac{r^2(1-\beta^2)}{50}
+\left(\frac{51r}{25}-1\right)s+
\frac{701}{50}s^2>0.
\tag{4}
\]

This closes that particular two-owner gap. The large-deviation upper bound on open limiting gap interiors uses actual zero mass there, obtained from contact/epi matching. Assigning infinite rate before that matching would have been unjustified.

Second, actual strong entry supplies the positive multiplier

\[
a_*(t)=\frac{G_*'(P_*(t))}{D_0(t)},\qquad
0<c_*\le a_*\le C_*,
\]

in the norm \(\sup\|a\|_\infty+\sup B_i^{-1}\|a_i'\|_\infty\). Its derivative is

\[
a_*'=G_*''(P_*)P_*'/D_0-a_*D_0'/D_0.
\]

The explicit Hermite-kernel calculation controls this norm without requiring a second derivative of an arbitrary input \(C^1\) profile. Mere uniform convergence of multiplier values would not establish the needed preconditioner bound.

## 3. Why this is a restriction, and how it is evaluable

On a compact \(d\)-parameter subbox, coupling common reference labels gives

\[
W_2^2(\mu_v^+,\mu_w^+)\le C|v-w|.
\tag{5}
\]

Consequently its law image has Hausdorff dimension at most \(2d\) in \(W_2\). Every \(W_2\)-open ball contains Euclidean cubes of arbitrarily large finite dimension: approximate its center by a finite atomic law, add sufficiently small positive masses at separated points, and independently move those points in small disjoint intervals. In one dimension their ordered quantile coupling gives a Euclidean metric with positive weights. Thus each compact chart image is nowhere dense. A countable compact exhaustion makes the class (2) meager and gives it no nonempty \(W_2\)-open ball.

The dimensions \(d_j\) can be unbounded, so the whole dictionary need not have finite Hausdorff dimension. Thinness establishes a substantive restriction; it does **not** imply faster search or a better policy cost. Nor is the dimension bound automatically inherited by a subsequently reconstructed image without its own quantitative continuity estimate.

The effective claim is also specific. The high graph and decoder are computable relative to parameter names; the law and true chart cost have certified approximation procedures. The repaired law's own quantile encoder is effectively evaluable from its \(W_2\) name, using the exact identity

\[
\|Q_\mu\circ\Phi_5-Q_\nu\circ\Phi_5\|_{L^2(\gamma_5)}=W_2(\mu,\nu).
\tag{5a}
\]

There is a separate useful evaluation result for the Bellman encoder of an emitted decoder, which need not have the repaired raw law away from a matched root. Exact rightmost Bellman argmin decisions at a tie need not be uniformly pointwise computable. The new emission note supplies Gaussian-\(L^2\) reconstruction instead. If a finite rational action/risk grid has convex-envelope error \(\varepsilon\) on a source interval slightly larger than \([-S,S]\), its monotone Bellman approximation satisfies

\[
\|T_N-T\|_{L^2(\gamma_\sigma)}^2
\le \frac{8A^2h+4AS\varepsilon/(Kh)}{\sigma\sqrt{2\pi}}
+\mathbb E[(2|X|+H)^2;\ |X|>S].
\tag{6}
\]

The constants bound the relevant actions and Bellman growth. Choosing \(S\), then \(h\), then \(\varepsilon\), gives a terminating approximation procedure. No strict curvature at a jump is assumed.

## 4. Same-parameter complete-tail reconstruction

The earlier full-tail mass-and-mean fiber was nonconvex. Its counterexample placed tiny subclusters too far from a landing. The repaired restriction instead imposes, on each sufficiently remote band,

\[
\operatorname{supp}\nu_i\subset[b_i,1.002b_i],\qquad
\mathbb E_i[e^{.12b_i(U-b_i)}-1]
\le\frac{C_0}{b_i\sqrt{\log b_i}}.
\tag{7}
\]

All conditional means are free. The geometry and band masses are fixed during this convex reconstruction, but are generated by the finite chart and may vary with its finite parameter.

The new interface proof derives (7) for the entire small real raw chart. In particular, if the reference masses are \(m_i^0\), the actual coordinate formula is

\[
m_i=(1+f_i)m_i^0,\quad |f_i|\le\xi<1/2,
\quad |b_i-B_i|\le C_u r/B_i.
\]

With \(d_i=b_i-b_{i-1}\) and exact two-owner depth
\(L_i=d_i/2-\log(m_{i-1}/m_i)/d_i\), direct subtraction gives

\[
|L_i-L_i^0|\le
\frac32C_u r(B_i^{-1}+B_{i-1}^{-1})
+\frac{4\xi}{(1-\xi)d_i^0}=O(r/B_i).
\tag{8}
\]

This preserves logarithmic landing balance uniformly; a quadratic mass-rate asymptotic alone would not. Constant hazard multipliers cancel after conditioning on a band. Near landing the reference density is bounded by \(CB_i^2L_i e^{-cB_i^2L_i s}\). Beyond a source-rank increment of \(.01B_i\), the source exponent contributes at least \(.000382B_i^2\), while the permitted exponential tilt costs at most \(.00028B_i^2\). The positive remaining margin is

\[
.000102B_i^2.
\tag{9}
\]

The complete posterior-response Hessian is then dominated by transport curvature on all sufficiently late bands. The independent tail audit provides an explicit one-dimensional per-band integral, including both observation rays, and a summable geometric remainder for choosing the cutoff.

The late follow-up removes a remaining relative-asymptotic shortcut in the rank gain. For explicit finite gates including \(\Delta\ge512\), \(1\le L\le\Delta/100\), \(\Delta/B\ge.07\), and endpoint normalization at least \(3/4\), direct symmetric logistic moments prove

\[
\Gamma(B+1/L_{\rm band})-c
\ge\frac{19253619}{1600000000}B>.01B.
\tag{9a}
\]

The survival depth and actual band-mass depth are compared explicitly. Integrating the exact Gaussian survival bound sharpens the full moment estimate to \(11303/(B L_{\rm band})\); an additional explicit scalar depth gate gives the common choice \(C_0=12500\) in (7). It is a conservative proof constant, not a measured entrance estimate. These formulas replace an unspecified little-o remainder; the common reference recurrence cutoff remains an effective search rather than a numerical canonical chart computed here.

Holding the repaired middle law and generated geometry fixed, let \(\widehat\mu_v\) be the unique minimizer over (7). The family is convex in laws and compact in \(W_2\); the full infinite-tail strict-convexity proof proceeds through finite-band paths before taking the limit. Therefore

\[
\boxed{\mathcal F(\widehat\mu_v)\le\mathcal F(\mu_v^+).}
\tag{10}
\]

If \(\mu_{v_*}^+\) is an original optimum, it is feasible for this conditional problem; global optimality and uniqueness imply \(\widehat\mu_{v_*}=\mu_{v_*}^+\). This is capture-preserving reconstruction with **no additional free real parameters**. Equation (10) compares with the repaired raw law, not with the separate Bellman-emitted pair of an older construction.

This has a constructive use. If the certified response sum is \(h_N<1\), exact constrained fixed-posterior updates have the Bregman certificate

\[
\mathcal F(\mu_n)-\mathcal F(\widehat\mu_v)
\le h_N^nD_{\max},\qquad
D_{\max}=2K\sum_i m_i\operatorname{diam}(I_i)(c_{i+1}-c_i).
\tag{11}
\]

For a finite implementation, round actions toward their landing, preserving (7), and replace omitted bands by landing atoms. If the resulting uniform \(W_2\) error is \(E\), a certified convex grid solve gives

\[
L_{\rm grid}-L_FE\le\min\mathcal F\le U_{\rm grid},
\quad L_F=8+2K(5+\sqrt{B_2}).
\tag{12}
\]

The grid lower certificate can be obtained from one linear program applied to a rigorously enclosed objective gradient. It does not rely on a local solver's stopping flag.

There is an implementation limitation: the old graph evaluator still generates profiles while producing geometry. Composing (10) with that evaluator preserves parameter count and cost domination, but does not remove that upstream expense. A cheaper direct geometry generator has not been established.

## 5. An executed continuum cost bracket

The numerical domain is exactly the earlier prescribed-exterior domain. Its finite positive action bands, together with their reflections, are:

| Band | Action interval |
|---|---|
| Central | \([-0.117,0.117]\) |
| Positive 1 | \([6.451,6.686]\) |
| Positive 2 | \([13.195,13.431]\) |
| Positive 3 | \([20.268,20.509]\) |
| Positive 4 | \([27.796,28.045]\) |
| Positive 5 | \([35.880,36.046]\) |

The five positive internal source cuts vary independently within \(0.001\) of

\[
3.2946247788766905,\quad9.963610743855774,\quad
16.87231718121958,\quad24.16880291424688,\quad31.973041862866175.
\]

The five negative cuts have independently variable reflected boxes. The tail source entrance is exactly \(a_0=37.413026737160436\). For \(x\in[a_0q^n,a_0q^{n+1})\), the fixed exterior is

\[
T(x)=s x+(1-s)c_0q^n,
\quad c_0=38.79096491885888,\ s=0.035522142452005245,
\quad q=1.07729338968122,
\tag{13}
\]

and is reflected for negative sources. These terminating decimals define exact real constants; the last is not the exact asymptotic root. All finite-band probability laws, including atoms and asymmetric shapes, are allowed subject to the source-cut and coordinate constraints.

Partition the finite action span into the eleven bands and ten gaps \(A_j\). With the exact positive rational transport weights \(\kappa_j\) in the certificate, the 21 coordinates are

\[
z_j(\mu)=\sqrt{\kappa_j/|A_j|}\int_{A_j}F_\mu(t)\,dt.
\tag{14}
\]

They encode ten masses and eleven first moments. The certified region imposes \(|z_j(\mu)-z_j(\mu_0)|\le10^{-6}\) for all 21 coordinates.

The first reference is defined by clipping each finite affine branch from the retained degree-one approximation to its exact action band. Clipping is necessary: several original fitted endpoints exceeded the bands. It creates permissible endpoint atoms. Its exact infinite exterior remains (13).

The independently replayed directed certificate gives, with outward rounding,

\[
\boxed{
0.1669218884300437
\le \inf_{\mu\in\mathcal D,\ |z-z(\mu_0)|_\infty\le10^{-6}}
\mathcal F(\mu)
\le0.1669223545122532.}
\tag{15}
\]

The upper endpoint is a feasible reference cost. The bracket width is below \(4.661\times10^{-7}\). This certifies arbitrary continuum shapes within the region; the reference being piecewise affine does not restrict competitors to that form.

A sharper reference uses eight exact rational affine interpolants per source cell of the retained cubic approximation, again clipped to the same action bands. Its exact infinite exterior is unchanged. In the box centered at **this** reference's coordinates, the calculation gives the outward-rounded bracket

\[
\boxed{
0.16692230716069
\le \inf_{\mu\in\mathcal D,\ |z-z(\mu_1)|_\infty\le10^{-6}}
\mathcal F(\mu)
\le0.16692231011399.}
\tag{15a}
\]

The full receipt's bracket width is \(2.95328658789134\times10^{-9}\). This is approximately 158 times narrower than the first bracket, but the reference-centered boxes differ; it is not a repeated calculation of the same regional minimum. The sharp feasible policy is also an original-model upper bound. It does not improve the strongest retained floating candidate cost, approximately \(0.166922310096\), and no such improvement is claimed.

The new upper endpoint does improve the previously certified shared-grid policy upper bound in this workspace, \(0.166922311480038360889\ldots\), by approximately \(1.366\times10^{-9}\). This is an improvement in the available rigorous feasible upper bound using a more accurate continuous reference, not evidence that the captured analytical class beats other numerical solvers.

An explicitly finite decoder suffices for this upper bound: use the retained-source posterior on \(|y|\le65\), and \(g(y)=y\) outside. Its full original cost is bounded by the displayed upper endpoint. The true Bayesian decoder has no greater cost; the regional gradient calculation separately encloses that true posterior.

The standalone JSON embeds the exact cubic input decimals, the 48 central/positive rational affine segments and their clipping caps, reflection, and the infinite exterior. The finite decoder retains source cells through the exact radius \(a_0q^{14}\); this radius is given both symbolically and as a rational. Thus the upper-bound policy can be reconstructed without an unknown infinite posterior or a numerical optimizer.

### Why the lower endpoint is valid

The earlier directed diagonal-penalty certificate gives coefficients \(\lambda_j\ge0\) for which

\[
G(\mu)=\mathcal F(\mu)+\sum_j\lambda_j[z_j(\mu)-z_j(\mu_0)]^2,
\quad \tfrac12G''\ge .2\|D\|_{\Gamma_\Lambda}^2.
\]

Here \(D\) is a CDF direction, and

\[
\|D\|_{\Gamma_\Lambda}^2=
\sum_{\rm bands}\kappa_j\int(D-\bar D_j)^2
+\sum_{\rm all\ intervals}(1+\lambda_j)\kappa_j|A_j|\bar D_j^2.
\]

At the reference the penalty derivative is zero. The unpenalized gradient is

\[
g_0(t)=2K[Q_{\gamma_5}(F_{\mu_0}(t))-t]-R'_{h_0}(t).
\]

Since CDF directions are constant on gaps, its squared dual norm on the allowed affine space is

\[
M=\sum_{\rm bands}\kappa_j^{-1}\int(g_0-\bar g_{0,j})^2
+\sum_{\rm all\ intervals}
\frac{|A_j|\bar g_{0,j}^2}{\kappa_j(1+\lambda_j)}.
\]

Completing the square proves the computable certificate

\[
\boxed{\inf_{\mathcal D\cap B}\mathcal F
\ge\mathcal F(\mu_0)-M/.8-\sum_j\lambda_j\delta_j^2.}
\tag{16}
\]

No exact minimizer is assumed. The baseline calculation encloses \(M\) above by \(3.725144\times10^{-7}\); its box penalty is exactly \(4.3914\times10^{-10}\).

The program uses analytic Gaussian convolutions of affine source cells, 192-bit Arb/acb quadrature, and degree-20 Chebyshev interpolation of the **entire test-action function** \(R'_{h_0}\). A directed Gauss–Legendre rule then integrates the polynomial gradient and its square exactly; a uniform analytic interpolation bound encloses the remaining continuum error. Source cells beyond \(106.0959\ldots\) and observations outside \([-65,65]\) are enclosed by explicit Gaussian inequalities. They are not set to zero in the original policy.

For (15a), the same proof applies with an exact piecewise-affine inverse on each of the additional source pieces. The sharp residual allowance is below \(2.513893\times10^{-9}\); the unchanged box allowance is \(4.3914\times10^{-10}\). Its construction is a reference used to evaluate the tangent, while competitors still have arbitrary continuum band shapes.

An independent code review found that rounded interval-string cache keys were unsafe. Both caches were replaced by exact midpoint/radius keys, and the calculation was rerun. Equation (15) uses the corrected receipt. The older slightly higher lower endpoint is superseded.

The sharper variant was independently checked and replayed after its files were frozen. The reviewer verified equality of its exact tail constants with the earlier domain, rational interpolation and clipping, the piecewise inverse used in the gradient integration, and the inherited full-tail/interpolation error bounds. The second run matched every certified endpoint and input hash. These checks support (15a) on its stated region.

## 6. What these results establish, and what they do not

The finite-chart argument has a concrete usefulness claim: it restricts the law space substantially, offers effective evaluations, and permits unique convex reconstruction of complete remote shapes without adding free coordinates. The executed certificate demonstrates that the convexification machinery can produce a rigorous lower bound close to a feasible policy on a nontrivial continuum region.

Neither fact identifies the original optimum. In particular, **no original globally optimal policy can have the fixed exterior (13)**. If an optimal encoder has a nonzero affine branch \(T(x)=ax+d\), Bellman stationarity forces

\[
R'_h(t)=2K[(a^{-1}-1)t-d/a]
\]

on an open action interval. The posterior's linear envelope makes \(R_h\) entire, so the identity extends everywhere. Two branches of the same nonzero slope and different intercepts, as in (13), are incompatible. Monotone transport is the unique minimizing coupling for its law, so changing the realization of that fixed law does not evade this obstruction.

Thus the lower endpoint in (15) cannot be used as an unrestricted lower bound. To solve the original global-selection problem, one still needs to select a captured chart and parameter and compare its cost with every admissible competitor, or produce an independent global certificate covering those competitors. Solving one convex inner problem, finding a fixed point, or obtaining a small regional gap does not provide that comparison.

The literature informs the division of work. Ajorlou–Jadbabaie control slopey-quantizer geometry and best-response invariance to obtain local minima in their stated large-variance regime; their theorem does not identify the canonical \(\sigma=5\) global optimum. [Primary paper](https://arxiv.org/pdf/1604.03806). Deterministic annealing supplies branch creation and parameter search, while local search supplies strong numerical candidates. [Mehmetoglu–Akyol–Rose](https://scl.ece.ucsb.edu/sites/scl.ece.ucsb.edu/files/publications/d14_4_0.pdf), [Tseng–Tang](https://people.ece.cornell.edu/atang/pub/17/CDC17.pdf). Here the additional ingredient is a checked conditional curvature/residual certificate. No theorem of those papers is being promoted from local or numerical evidence to canonical globality.

No state-of-the-art cost improvement or historical priority is established in this round. The prior shared-grid comparison did not show an attributable numerical advantage for the class. A smaller regional optimality gap is a certification improvement, not a new unrestricted policy-cost record.

## 7. Reproducibility and proof navigation

The accompanying archive preserves the original relative paths, current code, directed receipts, internal reviews, and analytical dependencies. Read this report before older assessment files: the older files are historical, and not every earlier proposed theorem is endorsed merely by inclusion.

Principal current files:

- `integration_round21/foundation/Original_Optimizer_Geometric_Blowdown_to_Uniform_Owner_Exclusion_Round21.md`
- `integration_round21/foundation/Effective_Chart_Emission_and_Bellman_Evaluation_Audit_Round21.md`
- `integration_round21/reference/Reference_Input_Closure_and_Directed_Scalar_Certificate_Round21.md`
- `integration_round21/functional/Functional_Capture_Audit_and_Real_C1_Replacement_Round21.md`
- `integration_round21/functional/Actual_Endpoint_Profile_and_Core_Representation_Crosscheck_Round21.md`
- `integration_round21/chart/Finite_Chart_to_Uniform_Complete_Tail_Reconstruction_Round21.md`
- `integration_round21/tail_check/Independent_Tail_Audit_and_Effective_Reconstruction_Round21.md`
- `integration_round21/tail_check/Explicit_Logistic_Rank_Gain_and_Moment_Gates_Round21.md`
- `integration_round21/outer_solve/Executed_Outer_Box_Certificate_Round21.md`
- `integration_round21/reference/Independent_Affine_Tangent_Certificate_Audit_Round21.md`
- `integration_round21/outer_solve/Sharp_Piecewise_Affine_Outer_Box_Certificate_Round21.md`
- `integration_round21/reference/Independent_Sharp_Piecewise_Affine_Certificate_Audit_Round21.md`
- `integration_round21/outer_solve/sharp_policy_definition.json`

Main replay commands, from the extracted archive root, with NumPy and python-flint installed:

```bash
python integration_round21/reference/certify_scalar_reference.py
python integration_round21/chart/check_chart_interface_margins.py
python integration_round21/tail_check/check_effective_tail_algebra.py
python integration_round21/outer_solve/certify_affine_tangent.py
python integration_round21/outer_solve/certify_piecewise_affine_tangent.py --segments 8
```

The observed runtime used NumPy 2.3.5, SciPy 1.17.0, and python-flint 0.7.1. When python-flint is installed in the local `research_runtime` directory, prepend `PYTHONPATH=research_runtime`. Some older scripts retain an absolute historical workspace path. Current main certificate programs use relative input paths. Default replay outputs can overwrite their receipt; copy the delivered receipt or use the provided output option when preserving a comparison.

The directed numerical calculations certify their displayed inequalities subject to the mathematical envelope/curvature proofs. Internal review and replay are not independent numerical reimplementation, formal proof-assistant verification, or external peer review.
