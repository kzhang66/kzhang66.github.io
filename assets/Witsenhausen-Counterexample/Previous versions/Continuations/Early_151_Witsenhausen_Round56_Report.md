# Witsenhausen continuation: Round56

The canonical problem remains

\[
X\sim N(0,25),\quad Z\sim N(0,1),\quad K=1/25,\qquad
J(T)=K\mathbb E(T(X)-X)^2+
\operatorname{mmse}(T(X)\mid T(X)+Z).
\]

**Neither requested exact canonical goal is solved.** A practical exact
finite-coordinate class containing an unrestricted global optimizer has not
been completed, and no exact unrestricted globally optimal canonical policy
has been identified.

This round establishes qualitative same-phase entry of original tails into
a strong physical transport chart, proves a sharp global Gaussian-reference
regret theorem and an exact affine-optimality criterion, and identifies exact
limitations of the retained numerical comparison architecture. It also
constructs a replacement with an explicit uniform global value-convergence
bound. An explicit admissible policy also improves the accepted upper bound by a very small
amount. These results do not erase the remaining canonical obligations.

## Accepted canonical interval

The complete Round55 lower certificate is unchanged:

\[
J^*\ge\frac{32652467450645350844710339}
{201326592000000000000000000}
>0.16218656028631007097517619033654530.
\]

The independently improved explicit-policy upper certificate is

\[
J^*\le\frac{2294162761067218230761764237}
{13743895347200000000000000000}
<0.16692231009563098128723244277352933.
\]

The remaining interval width is

\[
\frac{976314746547434196443076419}
{206158430208000000000000000000}
<0.00473574980932091031205625243698402.
\]

The upper improvement is exactly \(4\times10^{-17}\). It is mathematically
strict but does not materially close the gap. The new 292-piece encoder
retains the old exact policy on \(|x|\le41.5\) and uses constant actions
\(\pm46.4\) on the corresponding source tails. A comparison decoder uses the
old Bayes decoder on \(|y|\le42.1\) and the new tail actions outside; the new
policy's exact Bayes risk is no larger. A complete Gaussian-tail comparison,
without symmetry or stationarity, proves the gain. Two independent rational
implementations give a safe decrease exceeding \(4.07549\times10^{-17}\).

The interval is bound by round56/Final_Global_Ledger.json. Its lower endpoint
retains all 1,014 Round55 domains and the historical directed-table and source
transfer premises. No structural estimate, producer-only panel, floating
diagnostic or surrogate feasible value enters that original-cost ledger.
The old MPFR upper certificate remains an inherited premise of the new exact
comparison.

## A sharp theorem for Gaussian references

Let \(\nu=N(0,Q)\), let independent noise have variance \(N>0\), and let
\(\mu\) be any probability law with finite second moment. Write
\(\beta=Q/(Q+N)\), \(h_\nu(y)=\beta y\), and let \(h_\mu\) be the exact
Bayes decoder. The complete-observation regret satisfies

\[
\boxed{
R(\mu;\nu):=\mathbb E_\mu[h_\mu(U+Z)-h_\nu(U+Z)]^2
\le(1+\sqrt\beta)^2W_2(\mu,\nu)^2.}
\]

The constant is sharp, even on every positive-radius Wasserstein
neighborhood of \(\nu\). The upper proof uses simultaneous Gaussian heat
flows, relative entropy and relative Fisher information:

\[
D_t'=-I_t/2,\qquad
I_t'=-\mathbb E(f_t'')^2-2I_t/(Q+t).
\]

The entropy mixture bound \(D_s\le W_2^2/(2s)\), integrated Fisher decay and
the optimal split \(s=\sqrt{Q(Q+N)}-Q\) give the constant. Clipping and Fatou
extend the proof to every finite-second-moment law.

Sharpness uses the deterministic monotone modification \(U=V\) for \(V<R\)
and \(U=aV\) for \(V\ge R\), with \(V\sim N(0,Q)\) and
\(a>1/\sqrt\beta\). An explicit threshold decoder yields regret/displacement
ratio approaching \((1-\beta)^2a^2/(a-1)^2\). Taking \(R\to\infty\), then
\(a\downarrow1/\sqrt\beta\), matches the upper constant. Both complete tails
are included.

For an exactly matched affine policy \(T_0(x)=tx\), \(0<t<1\), source
variance \(\sigma^2\), and \(Q=t^2\sigma^2\), stationarity is
\(K(1-t)=t(1-\beta)^2\). Exact completion of the frozen quadratic gives the
necessary and sufficient unrestricted global criterion

\[
\boxed{
T_0\text{ is globally optimal}
\iff \frac Kt\ge(1+\sqrt\beta)^2
\iff t\ge2\sqrt\beta-\beta.}
\]

If this condition fails, arbitrarily small source-\(L^2\) tail changes
improve the policy. The sufficiency includes equality. A positive
regular-direction Gaussian Hessian alone therefore does not establish
unrestricted local optimality.

No canonical affine policy is optimal: for \(t\le1/2\), its control cost is
at least \(1/4\); for \(t\ge1/2\), its estimation cost is at least \(25/29\).
The accepted nonlinear policy is strictly better. The Gaussian-reference
theorem cannot be applied to that non-Gaussian policy by substitution:
the sign of the relative-Fisher derivative is then uncontrolled.

Proofs are in round56/global_certificate/. Independent reviews are
round56/audit/Gaussian_Reference_And_LoPE_Independent_Audit.md and
round56/root/Sharp_Gaussian_Regret_Independent_Audit.md.

## The low-power literature point resolved precisely

Uniformly over all measurable original first controls with effort at most
\(P\), the new comparison proves

\[
\inf_{\mathbb E d(X)^2\le P}
\operatorname{mmse}(X+d(X)\mid X+d(X)+Z)
=\frac{QN}{Q+N}
-2\left(\frac N{Q+N}\right)^2\sqrt{QP}+O(P).
\]

The linear displacement achieves this unrestricted leading coefficient.
Binary LoPE, \(d=-\sqrt P\,\operatorname{sign}(X)\), achieves only
\(\sqrt{2/\pi}\) of the leading gain. Both policies have derivative tending
to negative infinity with respect to \(P\); equal infinite slopes do not
imply equal leading performance. The literal infinite-slope theorem in the
LoPE paper is distinct from a claim of matching leading coefficients.
The direct explained-second-moment derivative also corrects the sign used
in its Appendix B argument.

This is a uniform zero-power result, not a solution of the canonical
finite-weight problem. The primary paper is Zhao, Le Treust and Oechtering,
[arXiv:2509.02381v1](https://arxiv.org/abs/2509.02381v1).
The Gaussian relative-Fisher restriction is consistent with Wibisono's
[COLT 2025 extended abstract](https://proceedings.mlr.press/v291/wibisono25a.html).
Our proof supplies its own constants and control consequences; those are not
attributed to that abstract.

The focused check also revisits Zhu,
[arXiv:2609.18992](https://arxiv.org/abs/2609.18992), distinguishing its local
remark from stronger global-threshold language elsewhere. An exact rational
one-tail countercheck is retained in
round56/global_certificate/Zhu_Threshold_Exact_Tail_Countercheck.md.
The complete primary-source scope report is
round56/global_certificate/Focused_Primary_Literature_Check_20260927.md.
Vector, extended, restricted-Gaussian and person-by-person results remain
separate from unrestricted scalar canonical optimality.

## Original-tail progress and exact scope

These results concern actual unrestricted original optimizers, conditional
on the explicitly retained original full-band, contact, geometric-profile
and complete-likelihood estimates. They are not imposed on proxy minimizers.
Here \(r_Q(u)=\mathbb E[(u-h_Q(u+Z))^2]\) and \(D=K+r_Q''/2\).

The compact-core inverse-CDF Fredholm architecture, positive phase on each
signed tail and first universal drift were already present in R25/R45.
R56 adds a checked next inverse-log correction,
\(\psi\approx18.0963763693376\). Even an all-orders asymptotic expansion
alone would not establish the required stronger entry.

The differential argument uses exact cell-averaged Euler equations:

\[
\mathbb E_i r'_Q(U)=-2K(a_i-\mu_i),\qquad
a_i=\mathbb E_iU,\quad
\mu_i=\mathbb E[X\mid\text{source cell }i].
\]

Centering cancels the first moment of the within-cell remainder. Complete
tilted moments, derived from the original early-source slope and the
remaining whole-cell Gaussian tail, give actual operator-norm estimates
for centered shape derivatives. Gaussian integration by parts transfers
them to inverse-source \(C^0\) tangents without incorrectly assuming their
distributional derivatives are dominated by the original law.

Physical tail coordinates use monotone action transports \(u\mapsto u+v_i(u)\),
with norm

\[
\max_i\{a_i\|v_i\|_\infty,\|v_i'\|_\infty\}.
\]

For mean-zero shapes,
\(|v_i(u)|\le\|v_i'\|(|u-a_i|+\mathbb E_i|U-a_i|)\).
The centered shape response is small in this same norm. Direct binary
integral differentiation and complete-cell comparison give

\[
D(u)\asymp1+\Delta_i^2(d_i+u-a_i)\phi(d_i+u-a_i),
\qquad |D'(u)|/D(u)\le C d_i
\]

on the whole remote band, with small endpoint extensions. These relative
curvature estimates keep coarse mean/cut response bounded in physical
coordinates; raw inverse-source bounds would grow.

The exact coarse Euler and Maxwell rows share a leading likelihood-crossing
term. It must be canceled by the specified bounded row operation before
eliminating cuts. Their hazard-scale principal operator is

\[
P=(I-q^2S)(I-\theta q^2S),\qquad
q^2>1,\quad0<\theta q^2<.54.
\]

Here \(q\in(1.07,1.08)\) is the retained adjacent-anchor ratio, and
\(\theta\) is the derivative ratio specified by the retained scalar
tail recurrence.

With one fixed head value and one free first tail value, its Green inverse
exists on both bounded sequences and
\(X_\tau=\{\alpha:\sup_n\tau^{-n}|\alpha_n|<\infty\}\), with \(\tau=1.09\).
Conservative inverse bounds are 16 and 40. Uniqueness in \(X_\tau\)
identifies an actual comparison with the bounded-space solution, without
assuming bounded hazard displacement in advance. Phase-only
\(o(q^{2n})\) growth would not suffice under unspecified vanishing errors.

For two original tails with the same phase, interpolate means, cuts and
centered conditional quantiles. This admissible segment preserves the
tilted moments and full omitted-cell likelihood estimates. Exact row
normalizations remain fixed at one endpoint. At intermediate nonstationary
connectors, an exact completed square controls the endpoint error;
stationarity is never asserted there. Integrated equations have a remainder
small in both sequence norms, mapping bounded sequences into \(c_0\), and
forcing in \(c_0\). The two-space inverse gives

\[
a_n^0(a_n^1-a_n^0)\to0,\qquad
c_n^0(c_n^1-c_n^0)\to0.
\]

An independent whole-cell Gaussian quantile lemma includes the rare upper
source endpoints. Together with relative curvature and exact Euler
equations, it upgrades the result to qualitative physical \(C^1\) capture:

\[
a_n^0\|\Phi_n-\mathrm{Id}\|_\infty\to0,\qquad
\|\Phi_n'-1\|_\infty\to0.
\]

This is stronger than the old asymptotic-value statement. It is qualitative
and fixed-phase: it supplies no practical onset, uniform global chart or
compact-head support-birth theorem. The consolidated statement is
round56/tail_entry/Qualitative_Same_Phase_Original_Tail_Entry_Theorem.md;
the independent assembly is
round56/audit/Actual_Coarse_Segment_And_Physical_Entry_Independent_Audit.md.

The ordinary conditional-mean projection after unconstrained branch best
response is bounded and has the same coarse principal row as averaged Euler.
The tempting curvature-weighted mean-multiplier projection is unbounded on
rare connectors and is explicitly excluded.

The final targeted review also closes a narrower nonlinear gate: with the
middle law, initial cuts and phases fixed, the original-centered tail
equations define a real Fréchet \(C^1\) map on an open physical transport
ball, with a same-space Fredholm derivative. Uniform off-solution tilted
moments, relative-curvature estimates and second parameter derivatives
justify the strong remainder; this is not inferred from the derivative at
one optimizer. The branch derivative identity cancels the large inverse
source derivative. The theorem and explicit finite interface conventions
are in round56/audit/Open_Physical_Tail_Map_Real_C1_Independent_Audit.md.
Complex analyticity is not asserted. Varying the middle law and phases,
handling compact support changes and obtaining a practical global evaluator
remain separate obligations.

## Additional structural checks

Using retained actual profile ratios in the Round55 boundary inequality
improves its conditional essential Hessian gap to greater than \(723/1000\).
The exact rational checker uses macroscopic limits and the old Euler
inequality, not an unproved microscopic limit or an effective onset.

An exact weighted-sequence counterexample shows that an analytic objective
with positive invertible Hilbert Hessian can have nonclosed gradient range
in a stronger Banach chart. Same-space inverse hypotheses in analytic or
semismooth implicit theorems cannot be replaced by Hilbert Fredholmness.

A pointwise frozen-slack Cauchy-Schwarz/Schur factor diverges logarithmically
at a genuine first-response switch. This invalidates that diagonal
sufficient test; it does not show the actual grouped regret/slack ratio
diverges. Cumulative-mass or grouped-switch comparisons remain possible.

## Exact numerical-method ceilings

Independent exact replay gives feasible values of the unchanged finite
LOWER surrogates:

| Phase | Exact feasible surrogate value |
|---|---:|
| fine899 | \(90570085533/549755813888\) |
| midpoint916 | \(181752034119/1099511627776\) |

For the retained sum of separate phase infima and fixed transfer debts,
these give a certificate-method ceiling of \(0.16380935088619414\).
The separately optimized assignments are not jointly interlaced. This
scope issue was corrected during independent review.

A third witness uses identical labels on both grids. Independent
reconstruction verifies all 176 original source positions, \(5/32\) spacing
and jointly nondecreasing labels. Even with all within-phase and cross-phase
action-order consistency, the unchanged summed objectives and transfer have
the rigorous ceiling

\[
\frac{8447367437769110991500674909}
{51539607552000000000000000000}
<0.163900499809710135.
\]

This constrains those particular objectives and constraints retaining the
exhibited assignment. It does not constrain stronger common-decoder
objectives, newly justified constraints excluding it, or original \(J^*\).
The assignments are not original-policy costs. Further subdivision and
order multipliers alone cannot close the canonical gap in this architecture.

The fine witness's floating Bayes-risk diagnostic separates approximately
\(0.00062216\) of within-fibre M4 loss from \(0.00242188\) of decoder loss
caused by revealing the fibre label. The latter cannot simply be added to
the old tail allocation: tails can change the pooling deficit.

A new joint cost-density DP support is valid, but promising tests at the
conditional budget \(0.1648\) did not survive the relevant internal budget
\(0.16814\). On the original domain, density/reference ratios were
\(27.50,7.24,6.99,16.95\) at four overlaps. Those independent pointwise
denominators remain too loose. Apparent local Monge structure near one
assignment also fails on the genuine conditional label box. Neither screen
was promoted to an original global certificate.

There is also a structural obstruction to a fixed-positive-weight binary
matrix correction. For a fixed binary source partition assigning the entire
far positive tail to one label, the original stationarity Cauchy bound is
strict at every original optimizer:

\[
D>\frac{K^2d_0^2}{H_{00}},\qquad H_{00}>0.
\]

Equality would require the difference of the two conditional posterior
means to be a constant multiple of \(1-h'\). That difference tends to
infinity on the positive observation tail. A positive multiplier would
force negative posterior variance; a negative multiplier would force
\((\log p)''\ge1\) eventually, contradicting density integrability.
Consequently this fixed-partition, fixed-positive-weight relaxation stays
strictly below \(J^*\), even with arbitrarily fine observation bins.
This does not cover weights tending to zero, different information
partitions, or corrections retaining more of the common decoder.
The proof and independent audit are retained with the matrix-oracle work.

## A repair with a uniform global convergence bound

The final construction avoids that strict loss. Keep the same auxiliary
decoder \(h\) in every term and retain, separately in every observation
bin and source label,

\[
P_{fj}=\Pr(F=f,Y\in B_j),\qquad
z_{fj}=\mathbb E[(U-h(Y))1_{\{F=f,Y\in B_j\}}],
\quad C_\Pi=\sum_{f,j}\frac{z_{fj}^2}{P_{fj}}.
\]

These are actual moments of the common law and decoder, not free arrays.
For every auxiliary decoder, \(C_\Pi\) is a projection approximation to
\(D_h=R_h-R_F\). Refinement increases it to \(D_h\); this statement does
not require stationarity, analyticity, or division by \(1-h'\).

The original optimizer lies in the explicit envelope
\(\mathbb EU=0\), \(\mathbb EU^2\le50\), \(\mathbb EU^4\le150000\).
The last bound follows from the retained source/action envelope and
\(\mathbb EX^4=1875\). Use the closed, locally Lipschitz decoder class

\[
|h(y)|\le2|y|+\sqrt{50},\qquad
0\le h'(y)\le y^2+50\quad\text{a.e.}
\]

It contains the relevant common Bayes decoders. Let \(\pi_{\min}>0\) be
the smallest fixed source-label probability, \(M_2=\sqrt{150000/\pi_{\min}}\),
and let the central observation bins have width at most \(\delta\) on
\([-L,L]\), with both complete unbounded end bins retained. Uniformly on
this envelope,

\[
0\le D_h-C_\Pi\le
\varepsilon(L,\delta):=
(3L^2+2M_2+50)^2\delta^2+
\frac{(250+8M_2)(150000+6\sqrt{150000}+3)}{L^2}.
\]

For \(0\le\theta\le1\), let \(L_\Pi\) be the global infimum of

\[
K\mathbb E(U-X)^2+(1-\theta)R_h+\theta R_F+\theta C_\Pi
\]

over the declared joint-law and decoder envelope. Then

\[
\boxed{J^*-\theta\varepsilon(L,\delta)\le L_\Pi\le J^*.}
\]

The lower inequality holds for every proxy by comparing its frozen
common-decoder cost with an original monotone transport. The upper
inequality uses the actual original optimizer, which lies in the envelope.
Thus exhaustive nested bins with \(L\to\infty\) and
\(\delta=o(L^{-2})\) give monotone global value convergence. This closes
the limit-of-global-infima gap for this declared unweighted construction,
rather than only proving convergence at one fixed law.

The same-law moments are affine during a frozen-\(h\) source-hat reduction.
The quartic cap costs at most one additional atom; the stated bookkeeping
bound is \(M_{\rm endpoint}+F+2Fk+3\), with any separately added cap counted
separately. The source-grid bridge has an explicit Wasserstein effort debt.
All source and observation tails remain accounted for.

The constants are too coarse to be a practical solver by themselves.
No coupled level \(L_\Pi\) has been globally evaluated, the decoder envelope
is still infinite dimensional, and no optimal policy has been extracted.
This construction cannot be added as an independent positive increment
to the old fibre ledger. Its proof is
round56/matrix_oracle/Unweighted_Residual_Global_Hierarchy.md.

Two independently reviewed rate refinements make this more useful. Every
Gaussian-channel Bayes decoder satisfies the universal energy bound
\(\int p(h')^2\le3\), by conditional Jensen applied to
\(h'(Y)=\operatorname{Var}(Z\mid Y)\). Retaining this bound for the auxiliary
decoder replaces the central worst-case derivative estimate with an
integrated estimate. The original-compatible action cap
\(\mathbb E\exp(U^2/800)\le2\) gives the exact identity
\(\mathbb E\exp(Y^2/802)=\sqrt{401/400}\,\mathbb E\exp(U^2/800)\).
Consequently, for \(L\ge\sqrt{802}\), the uniform error can be reduced to

\[
\varepsilon_S(L,\delta)=
\frac{12}{\pi^2}\exp\!\bigl((2L+\sqrt{2M_2})\delta\bigr)\delta^2
+2\sqrt{401/400}\,(50L^2+8M_2+200)e^{-L^2/802}.
\]

When \((2L+\sqrt{2M_2})\delta\le1\), the central term is less than
\(4\delta^2\). The same global squeeze holds with \(\varepsilon_S\).
These bounds include both unbounded observation bins and do not assume
stationarity at a proxy. The source-transfer debts are unchanged.

A final common-law synthesis projects each labelled residual onto
\(\operatorname{span}\{1,1-h'\}\) within each bin. The actual two-by-two
Gram matrix and its actual residual vector give a correction that dominates
both the weighted and unweighted corrections, without adding them. It
inherits the uniform rate above, including at singular Gram matrices.
Preserving its five moments per label/bin gives the frozen-decoder core
bound \(M_{\rm endpoint}+F+5Fk+4\) when the quartic and exponential caps
are retained; the Sobolev energy is already determined by those moments.
This remains a value-convergent construction with no globally evaluated
level or extracted canonical optimizer. The rate proofs, final synthesis
and independent reviews are included in the archive.

## What remains for the two exact goals

The fixed-middle, fixed-phase real tail map is now established. Finite
coordinates still require its compatible assembly with the varying
compact core, its support changes and the phase parameters.
A phase-dependent evaluator must be specified independently of an unknown
original optimizer. Effective onsets, practical parameter bounds and
compact-head support changes remain essential. The inherited effective
bound \(e^{420}\) and qualitative later support bounds do not constitute a
practical finite search class.

For global identification, the new residual hierarchy is globally
consistent, but its coupled optimization has not been solved or turned into
an exact policy certificate. A stationary-map theorem or local tail inverse
also does not compare every competing head and phase. The exact old-method
ceilings explain why repeating unchanged numerical refinement cannot
substitute for this missing global computation and dominance proof.

## Continuity and verification

The cumulative archive retains every Round55 archive member byte for byte
and adds Round56 proofs, code, receipts and state. Restored R45 inputs are
explicitly hash-bound; the incomplete older archive recovery is not
described as a complete restored archive.

Historical novelty is explicit: compact inverse-CDF Fredholm architecture
is R25; signed phase and drift are R45; whole-line CDF/Bregman comparison is
R46; affine-plus-bounded descent is R48. The new sharp Gaussian constant
combines an independently checked upper theorem with the rare-tail mechanism.

Content manifests bind bytes, not mathematical truth. Accepted numerical
claims are selected by the ledger and independent receipts. Structural
claims retain their listed original-tail premises; these reviews are not
a recursive reproof of every historical input. No proxy is silently given
original stationarity, and no local or conditional theorem is called global
canonical optimality.
