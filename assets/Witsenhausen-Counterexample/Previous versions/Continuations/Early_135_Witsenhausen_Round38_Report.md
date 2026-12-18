# Witsenhausen research — Round 38

September 20, 2026. Both original research goals remain unresolved: a useful constructive exact class containing a global optimum, and practical certified global optimization of that class. This round establishes new bounds and formulations; it does not claim to solve the canonical counterexample.

The model is \(X\sim N(0,25)\), independent \(Z\sim N(0,1)\), \(K=1/25\), and

\[
J(T,h)=K\mathbb E(T(X)-X)^2+\mathbb E(T(X)-h(T(X)+Z))^2.
\]

**The unrestricted certified bracket has improved to**

\[
\boxed{0.15977798419242<J_*<0.166922310095849839.}
\]

The exact lower certificate is

\[
\frac{2635166272232654148319041315887}{16492674416640000000000000000000}.
\]

Its increase over Round 37 is approximately **0.000007300218667935690345846224500**. The remaining gap is less than **0.007144325903428718301882424389**. The upper policy and its independent certificate are unchanged. The earlier attained finite approximation with 1,690 decoder-proxy atoms and error below \(2.12570471167\times10^{-13}\) also remains valid; its global minimum has not been computed.

**1. A new source partition improves an actual complete global certificate.**

The old lower model split 88 ordered source coordinates into eight fixed residue fibers. This round permutes the eight coordinates separately in each source row, preserving eight ordered fibers of length eleven. Revealing any such partition to the decoder is a valid relaxation. A weighted combination of the old and new partitions remains a lower model when evaluated at one common action assignment.

Separate copies of that assignment can be coupled by signed threshold potentials whose sums cancel identically. Each copy is minimized by an exact integer path oracle. Frozen multipliers are witnesses; a floating linear-program value is never accepted as a bound. The source-secant comparison and reflection argument are applied at the full common-decoder endpoint level, so the new partition need not itself be reflection symmetric.

The completed certificate retains all **455 endpoint and 559 midpoint domains**. It replaces 27 weak leaf bounds and retains the other 987. Independent validation regenerated **68,982,192** new kernel integers, checked all 176 source masses with directed Gaussian arithmetic, replayed all **432** weighted path minima with a separate value-only recurrence, verified all 432 supplied path costs, and independently recomputed the exact source transfer. The bound above comes from this complete cover.

The finite endpoint minima after these replacements occur in untouched leaves immediately above the requested target. A much stronger result on one leaf is therefore not a stronger global bound by itself. A separate shared-coordinate branch tree raises leaf 836's finite lower bound to \(357241704353/2^{41}\), approximately 0.16245471868069217. Its 54 splits, 55 retained frontier domains, exact path costs, copy-potential corrections and selective oracle reuse were independently audited. This unfinished one-leaf search does not change the displayed unrestricted bound, whose source remains the audited 27-leaf cover.

Authoritative proof and receipts: `genie_correction/Permuted_Source_Fibers_and_Consensus.md`, `audit_consensus/Consensus_Global_Lower_Independent_Audit.md`, and `audit_consensus/complete_cover_original_lower.json`.

**2. A higher effort coefficient gives a stronger unconditional structural restriction.**

Write \(D=\mathbb E(U-X)^2\), and let \(M\) be the Bayes MMSE of the action law. An original policy need not minimize the auxiliary objective \(I_a=aD+M\). For \(a>K\), a valid lower bound on its auxiliary objective and the competitive ceiling \(KD+M_h\le B\) imply a lower bound on its actual effort and an upper bound on its actual estimation cost \(M_h\).

The auxiliary calculation uses \(a=3/40\). Every original policy with cost at most \(B=0.166922310095849839\) satisfies

\[
D>2.6569980911299389,\qquad M\le M_h<0.0606423864506523.
\]

Combining this with Round 37's independently proved low-MMSE clustering theorem gives mass greater than **0.9175192371295044** in a finite or countable union of closed action intervals of width at most **1.66**, with gaps at least **3.34**. This improves the earlier 77.2966% retained-mass guarantee. It assumes no symmetry, candidate support pattern, or proximity to the incumbent.

For actual original optimizers, the sharper posterior-derivative constant gives \(M<0.0605908426074216\) and retained mass greater than **0.9175893428057448**. The locations, number and masses of these intervals remain unknown, and the discarded mass is not proved to vanish. This is not full entry into the incumbent's eleven bands. In fact, the inherited tiny Gaussian-contamination example has full support, cost strictly below the incumbent ceiling, and MMSE close to the incumbent's. Thus cost and MMSE restrictions alone cannot prove zero-remainder support entry for every competitive law; a successful restriction on exact optimizers must use additional optimality conditions.

The transfer retains the original posterior quantities:

\[
\eta_a=\frac{K(\Gamma-1)+3a}{12}h^2+R_4,\qquad h=1/10.
\]

The source quadratic penalty scales by \(a/K\); the separate positive tail lower bound remains **unscaled**. For arbitrary competitive policies, \(\mathbb E(h'_\mu)^2\le\lambda M+c_\lambda\) keeps the original effort in the rounding estimate. This avoids applying original-optimizer stationarity to an auxiliary optimizer.

Both base trees were recomputed on all 1,014 terminal domains with the new effort coefficient and a new safe root cap. Later splits preserve a complete committed frontier: a parent is replaced only after both child bounds have been obtained. Thus an unfinished target search can still yield a valid global lower bound. Audit receipts distinguish the inherited base recurrence, independent input/cover checks, and separately replayed new node values.

The exact values in this section come from `global_structure/higher_effort_refined_final_consequences.json`. The source and transfer audits are in `audit_effort/` and `audit_math/Higher_Effort_Analytic_Audit.md`.

There is also a proved limit to one version of this method. Four explicit ordered profiles give a rational upper envelope for the frozen auxiliary lower model, for every coefficient \(a>K\). With the fixed optimizer constant \(\Gamma<36.140861387\) and the existing kernels and transfer, this method cannot produce an MMSE upper certificate below \(0.0486885161135430237486\ldots\). An independent audit replayed every profile's exact effort floors and window risks and checked the rational envelope. This is a limit on certificate strength, not a lower bound on actual MMSE, and does not cover improved kernels or the effort-dependent posterior variant. See `audit_math/Auxiliary_Method_Ceiling_Independent_Audit.md`.

**3. The unchanged 41-slope source master cannot close the gap.**

An independent six-atom Gaussian-decoder calculation proves

\[
\inf_\mu\{C_L(\mu)+\operatorname{MMSE}(\mu)\}<0.164068024689,
\]

where \(C_L\) is the frozen 41-slope Gaussian transport minorant used in Round 37. This is a ceiling for that lower master, not an upper bound for the original problem.

The witness uses exact rational masses and actions. A separate adaptive complex-ball integration of the full Gaussian pair-risk formula gives its master value near \(0.164068024688538656774\). Independent Gaussian quantile integration gives its original cost near \(0.173996881310040255472\). The source relaxation loses \(0.009928856621501598698\) on this policy. Empty endpoint contributions are included.

Consequently, even an exact unlimited search of this unchanged master cannot certify the incumbent. The formulation must be strengthened. Adding the bad policy's threshold tangents and the required endpoint/tail tangents reduces that policy's source defect below \(1.225\times10^{-14}\), using 58 slopes, but the strengthened master's global minimum is unknown.

The new complete-frontier event solver was also tested. It preserves every unresolved branch and inherits parent lower bounds. The 81-action experiment reached a three-million-edge memory limit with a certified finite-master frontier lower bound above \(0.130751375\). That result is incomplete and weak; it is not an original-model improvement. Independent small exhaustive tests checked the frontier logic.

Proofs: `source_refinement/Source_Envelope_Refinement_and_Ceiling.md` and `audit_source_ceiling/Source_Ceiling_Independent_Audit.md`.

**4. A mean-coupled continuous-cell formulation keeps exact Gaussian source integration.**

For ordered action cells \(I_i\), frozen multipliers \(\lambda_i\), cumulative masses \(q_i\), and \(Q(s)=5\Phi^{-1}(s)\), define

\[
c_i^\lambda(x)=\min_{u\in I_i}\{K(u-x)^2-\lambda_i u\},\qquad
C_\lambda(q)=\sum_i\int_{q_{i-1}}^{q_i}c_i^\lambda(Q(s))\,ds,
\]
\[
R_\lambda(p)=\inf_{\nu_i\text{ on }I_i}
\left\{\operatorname{MMSE}\!\left(\sum_i p_i\nu_i\right)+\sum_i\lambda_i p_i\mathbb E_{\nu_i}U\right\}.
\]

Every original law satisfies \(F(\mu)\ge C_\lambda(q)+R_\lambda(p)\), with exterior effort retained and exterior risk treated separately. This couples the same within-cell first moment into effort and estimation. The scalar control minimizer is a clipped affine function, so its Gaussian integrals are explicit.

The source cumulative functions remain convex even for varying frozen multipliers. The risk master is concave in the masses, and its risk-only representation uses one atom per cell. After replacing source terms by continuous piecewise-affine minorants on a common rational grid, a finite mass-vertex reduction is exhaustive. The multipliers must stay frozen across that cover; choosing a different complete master at every vertex would invalidate the argument.

Independent floating tests at the incumbent's induced masses give the following action-cell defects before global mass optimization:

| Cell width | Round 37 independent-cell defect | New mean-coupled defect |
|---:|---:|---:|
| 0.05 | 0.00781955 | 0.00121450 |
| 0.01 | 0.00171616 | 0.00004608 |
| 0.005 | 0.00086830 | 0.00001148 |

The finest test improves this particular defect about 75.6-fold. These are candidate diagnostics, not global objective brackets.

**5. A small shared source grid can touch all prescribed test quantiles.**

Interleave selected rational cumulative masses with bridge knots. Anchor the two segments adjoining each selected mass at that same mass, and lower their shared bridge values using verified supporting tangents. The result is a globally valid common-grid minorant that touches every source cumulative function at every selected mass.

A directed implementation with **500 bounded action cells, two exterior cells and 55 common mass knots** has source-envelope defect below \(1.858\times10^{-34}\) at its selected rational test-mass vector. An independent completed-square Gaussian implementation replayed all **54,108** tangent-node evaluations at 448 bits and matched every stored dyadic integer.

This is stronger than merely evaluating exact Gaussian source integrals at a policy: it supplies the minorant table needed by the exhaustive master. Its contact guarantee is restricted to the prescribed masses. It does not prove a uniform error away from them or compute the global minimum. An earlier 59-knot midpoint-tangent table lost about 0.002896 at candidate masses; the touching construction addresses that specific loss.

Proof and tables: `coupled_master/Mean_Dual_Continuous_Cell_Master.md`, `coupled_master/shared_control_step1_10_touch.json`, and `audit_math/Shared_Control_Independent_Audit.md`.

**6. A decoder-regret theorem makes the remaining cell error explicit.**

For coupled laws whose actions differ by at most \(r\), the Bayes decoder of the reference law has excess risk bounded by

\[
E_{\rm shift}(r)=\left[r+48^{1/4}\bigl(e^{3r^2}-3e^{r^2}+2\bigr)^{1/4}\right]^2.
\]

This whole-line estimate needs no positive lower bound on the output density. The proof uses an exact Gaussian likelihood-ratio fourth moment and the universal Bayes-residual fourth-moment bound.

For cell width at most \(d\), core mass \(m\), and midpoint reference \(\nu_p\), the exact fixed-mass optimum exceeds the computable mean-dual lower oracle by at most

\[
d\,\eta(p)+m\left[\frac{d^2C_2}{8}+\frac{d^3C_3(d/2)}{24}+E_{\rm shift}(d/2)\right],
\qquad
\eta(p)=\sum_i p_i\left|R'_{h_{\nu_p}}(c_i)+\lambda_i\right|.
\]

Source-envelope, pricing and exterior-tail allowances must be added where applicable. The zero-mismatch leading coefficient is \(6.956795678960\ldots\,d^2\); at \(d=.005\), the directed unit-core allowance is below \(0.000174079438217\). It is deliberately more conservative than the floating candidate diagnostic. A quadratic guarantee requires \(\eta(p)=O(d)\); the theorem does not hide a general first-order mismatch term.

Proofs and independent constants: `coupled_master/Quantitative_Mean_Dual_Error.md` and `audit_math/Quantitative_Mean_Dual_Independent_Audit.md`.

**7. A common-decoder polynomial representation is accurate but not yet a practical solver.**

Writing the Gaussian likelihood moments as \(p,b,c\), the nonnegative numerator \(N=pc-b^2\) gives the MMSE density \(N/p\). The identity

\[
\frac1p-\frac{1-R(p)^2}{p}=\frac{R(p)^2}{p}\ge0,
\quad R(0)=1,
\]

produces polynomial lower functionals. A Chebyshev/Fejer construction gives an explicit whole-line uniform error on bounded-second-moment laws. A local action window of radius nine, 59 density scales and degree-35 reciprocal polynomials gives uniform MMSE error below \(8.1\times10^{-17}\), with no candidate-support or symmetry assumption.

Independent audits confirm these statements. They also record their limits: free local mass makes the expression rational rather than polynomial; maxima need not be concave; successive Fejer orders are not automatically monotone; Gaussian-product kernels are not just finitely many raw moments. Moreover, the exact local MMSE already admits the quadratic epigraph \(zp\ge pc-b^2\). Thus tiny approximation error does not establish a computational advantage or solve the nonconvex likelihood consistency problem.

Proof: `new_global_dual/Polynomial_Common_Decoder_Lower.md`; audit: `audit_math/Polynomial_Oracle_Independent_Audit.md`.

**8. A sharper uniform bound on compact encoder complexity.**

Round 32 already proved an explicit uniform Jensen bound on the number of compact analytic encoder branches, with an audit in Round 33. This round sharpens that result by using the shared effort-plus-MMSE budget and by counting positive-curvature components with zero multiplicities.

For any competitive Bayes decoder, put

\[
R_h(u)=\mathbb E(u-h(u+Z))^2,\qquad A(u)=u+\frac{R_h'(u)}{2K}.
\]

The risk has an entire continuation obtained by integrating the real-axis decoder against a complex-shifted Gaussian. The decoder itself need not have an entire continuation. The common cost budget and positivity of the risk produce a point \(|x_0|<9\) with \(A'(x_0)\ge1/2\). This improves the old normalization region of radius 52. A uniform complex derivative bound and Jensen's formula then give explicit counts on every compact action interval.

On \([-36.1,36.1]\), the new directed certificate permits at most **5,903 critical zeros**, counting multiplicity, and hence at most **2,952 active analytic inverse branches** for a true encoder best response, apart from Gaussian-null boundary values. The earlier, broader-class theorem gave a conservative bound of 45,903 analytic pieces on this interval. The proof assumes neither symmetry nor the candidate's band locations. It also proves that a positive-curvature component can contribute at most one connected active branch, using the whole-line convex envelope.

This is a refinement of an existing structural theorem, not a new finite parametrization. The count remains large, the decoder and branch shapes remain unknown, and the whole-line branch count need not be finite. Proof and directed constants are in `compact_complexity/`; the independent 512-bit replay and analytic review are in `audit_math/compact_complexity_independent_audit.json` and `audit_math/Compact_Complexity_Independent_Audit.md`.

**9. Literature was used with its actual scope.**

The source-copy method follows the useful distinction in [Johnson, Malioutov and Willsky's Lagrangian-relaxation framework](https://arxiv.org/abs/0710.0013): independently optimized copies give a bound, while consistency is an additional requirement. [Sontag, Choe and Li](https://arxiv.org/abs/1210.4902) motivate strengthening such relaxations with additional consistency constraints. Their results do not certify this Witsenhausen calculation; the explicit integer witnesses and domain cover do.

[Ajorlou and Jadbabaie's local quantizer analysis](https://arxiv.org/html/1604.03806v5) does not provide the missing unrestricted entry theorem at the canonical parameters. A newly retrieved [transport/quantization paper](https://arxiv.org/pdf/2609.18992) also does not supply a usable global certificate here. `literature/New_Transport_Paper_Check.md` records the direct elementary check distinguishing a separated two-level upper construction from an asymptotically optimal family at fixed source variance. No unverified symmetry or support claim from that paper was imported.

**What is still missing.**

The new master has not been globally optimized over its masses and within-cell action laws. The structural theorem leaves a nonzero uncontrolled remainder and unknown cluster locations. The shared source table is exact at its selected masses but does not certify all competing mass configurations. The finite approximation inherited from earlier rounds still lacks a practical certified global minimization. These are the two original unresolved problems, despite the completed improvements above.

**Reproducibility.**

`Round38_State.json` records the authoritative fractions, receipt paths and hashes. The archive contains this round's proofs, producers, independent auditors and frozen witnesses, plus the unchanged Round 37 package containing its own Round 36 and Round 35 dependencies. `restore_prior_dependencies.py` verifies and restores the nested packages without overwriting differing files, then rebuilds the integer-oracle cache. A clean temporary restoration was successfully tested and recorded in `Dependency_Restore_Audit.json`. Python dependencies are numpy, scipy and python-flint; oracle recompilation uses g++.
