# Witsenhausen research continuation: Round28

16 September 2026. Canonical instance: \(k=0.2\), \(X\sim N(0,25)\), independent \(Z\sim N(0,1)\).

## Status of the two requested problems

Neither requested goal is fully solved. The exact optimizer-containing class from Round27 has additional proved restrictions and an executable mechanism for excluding entire regions of arbitrary policy shapes. It has not produced a demonstrated superior numerical optimizer or a completed global search. A specific globally optimal original policy remains unidentified.

The achieved original-model bounds are unchanged in this round:

\[
\frac{194456177076275135174312620265}
{1267650600228229401496703205376}
\le J_*<0.16692231011399.
\]

The lower fraction is approximately \(0.15339887587420776793\). A safely rounded decimal display is

\[
\boxed{0.15339887587420776\le J_*<0.16692231011399.}
\]

The remaining unrestricted gap is approximately \(0.01352343423978223\). A regional exclusion, an auxiliary relaxation ceiling, and numerical evidence of local stability do not close this gap.

## 1. An executed comparison over arbitrary within-band shapes

Write \(F(\mu)=K W_2^2(\gamma_5,\mu)+M(\mu)\), with \(K=1/25\), where \(M(\mu)\) is the unit-noise Gaussian MMSE. The reference law is an explicitly specified asymmetric deformation of the saved feasible encoder, with nine narrow action bands and constant endpoint extensions on both infinite source tails. Its original cost is approximately \(0.16693438621\).

Let \(m_{jr}\) be the mass-weighted Chebyshev moment of degree \(r\) in band \(j\), and \(m^0_{jr}\) its reference value. The completed certificate proves

\[
\boxed{
|m_{jr}-m^0_{jr}|\le0.00002
\quad(j=1,\ldots,9;\ r=0,\ldots,6)
\ \Longrightarrow\
F(\mu)>0.166923038900
}
\]

for every probability law supported on these nine specified bands. This exceeds the feasible upper bound by more than \(7.2878601\times10^{-7}\).

The law may be atomic, continuous, or mixed; masses and arbitrary within-band profiles vary simultaneously. Symmetry is not imposed. Every coordinate radius is 20,000 times the first successfully certified radius \(10^{-9}\). This factor describes a particular neighborhood, not global coverage or an improvement in the unrestricted objective bound.

The improvement uses a single valid transport dual across all bands. Consecutive quadratic target potentials are joined at the reference source cuts. Ordered crossings identify their minimum on the entire source line, so changes in band masses require no separate uncertain-rank penalty.

For the reference Bayes decoder \(h_0\), put \(R_0(u)=E(u-h_0(u+Z))^2\). The exact decoder-rematching identity and transport dual give

\[
F(\mu)\ge F(\mu_0)-D_0
+\int(P+R_0)\,d(\mu-\mu_0)
-\int\frac{\left[\int(u-h_0(y))\varphi(y-u)
\,d(\mu-\mu_0)(u)\right]^2}{p_\mu(y)}\,dy.
\]

Approximating the sum \(P+R_0\) preserves cancellation between transport and estimation gradients. The last term is bounded quadratically from moment discrepancies, with a Jensen bound where a rare band's mass can vanish. Degree-six interpolation, interval integration, and explicit Gaussian tail bounds cover arbitrary profiles.

The final radius-\(2\times10^{-5}\) certificate reuses conservative nonlinear allowances from a containing radius-\(3\times10^{-5}\) calculation. Only the linear moment penalty is rescaled. The larger box itself fails exclusion and is not reported as successful.

An independent analytical review checked the joined dual, moment cancellation, remainders, variable masses, and tails. A separate fresh execution reproduced the final outward rational lower endpoint. Independently implemented reference-cost calculations use conditional noise moments rather than the producer's action moments.

Detailed proof and frozen receipts: global/Glued_Transport_Quadratic_Rematching.md, global/Independent_Glued_Dual_Audit.md, and global/restricted_box_0p00002_receipt.json.

### Removing every assumption on the infinite source tails

The bounded-support certificate has also been extended to original policies with arbitrary exterior behavior. Let

\[
D=[-30.973264204340637,\ 32.973264204340637].
\]

Require only that the encoder sends this source core into the same nine bands, and that its unnormalized core moments lie within \(0.00002\) of the full reference moments. Both source tails may use any actions, and the decoder is arbitrary. Then the completed certificate proves

\[
\boxed{J(T,h)>0.166922712091>0.16692231011399.}
\]

Equivalently, a symmetric radius \(0.0000199996\) box around the reference core's own moments is excluded. Variable core band masses and all within-band shapes are retained.

The proof uses MMSE superadditivity for subprobability measures to lower-bound full cost by the core contribution. The earlier moment and decoder-rematching bounds remain valid for the core submeasure. Its missing total mass creates one additional explicit source-tail term in the transport comparison. Directed Gaussian integration bounds that term by \(3.268081709\times10^{-7}\), leaving a strict exclusion margin above \(4.0197701\times10^{-7}\).

This removes the bounded-support limitation for the regional exclusion. The core support and moment restrictions remain assumptions; the certificate does not exclude every other core configuration. Proof, independent audit, and scalar replay are under global/Global_Exterior_Extension_And_Obstruction.md, global/Independent_Arbitrary_Exterior_Audit.md, and global/extend_to_arbitrary_source_tails.py.

## 2. Stronger necessary restrictions on every exact optimizer

These results concern an exact original global optimizer, not every low-cost approximation. They use the attained entire-potential representation established in Round27 and require no symmetry, finite number of bands, or prescribed tail form.

Let \(U=T(X)\), \(h(y)=E[U\mid U+Z=y]\), \(v(y)=\operatorname{Var}(U\mid U+Z=y)=h'(y)\), and \(M=Ev(Y)\). The stationary inverse relation implies

\[
S:=E\!\left[\frac1{T'(X)}\right]
=1+25E(1-v(Y))^2.
\]

The ordinary derivative is used away from the null set of source jumps. The optimal action law has a density on its analytic support bands. Consequently

\[
\|f_U\|_2^2\le\frac{S}{5\sqrt{2\pi}}.
\]

A further stationarity equation improves the numerical constant. Keep the optimal decoder fixed and vary the encoder from \(T\) to \(cT\). With \(V=EU^2\), \(r=EXU\), and \(e=E[v(Y)^2]\), differentiation at \(c=1\) gives

\[
K(V-r)+M-e=0.
\]

Conditioning on \(Y\) proves this identity directly; a separate differentiability theorem for the optimized MMSE is unnecessary. If \(C=K E(U-X)^2\) and \(J=C+M\), the identity and Cauchy–Schwarz yield

\[
(e-J)^2\le C,\qquad e\le J+\sqrt C.
\]

The Gaussian noise supplies a second envelope. For any \(\lambda\ge0\),

\[
e\le\lambda M+E(Z^4-\lambda Z^2)_+.
\]

Using the fixed rational threshold \(a=14/5\), \(\lambda=a^2\), and \(J<0.16692231011399\), maximizing the minimum of these two scalar envelopes is explicit. Independent directed arithmetic gives

\[
\boxed{
18.35046093464527<S<36.141327,\qquad
\|f_U\|_2^2<2.883661.
}
\]

In particular, a measurable action set of finite length \(w\) carrying positive mass \(p\) must satisfy \(w>0.3467814\,p^2\). For disjoint bands, the sum of mass-squared divided by width is below \(2.883661\).

This gives a convex test on the retained moment coordinates. If \(G_j\) is the ordinary Lebesgue Gram matrix of the Chebyshev polynomials in band \(j\), then

\[
\boxed{\sum_j m_j^{\mathsf T}G_j^{-1}m_j<2.883661.}
\]

The Gram matrices are explicit and rational for rational band widths. A moment box violating this inequality cannot contain an exact optimizer. No division by a potentially vanishing band mass is needed.

Proofs: structure/Original_Optimal_Shape_Restrictions.md, structure/Scaling_Stationarity_Sharpens_Shape_Bounds.md, and density_lower/L2_Density_Cap_And_Original_Lower_Bounds.md. The first note's earlier constant \(3.848315\) is superseded by the scaling refinement. Scalar replay: independent/scale_density_constants.py.

## 3. Why finite polynomial reconstruction cannot be exact

If an optimal encoder satisfied a nonzero polynomial relation \(P(x,T(x))=0\) on a positive-measure source set, the entire inverse relation \(G(T(x))=x\) would force \(P(G(z),z)\equiv0\). An entire algebraic function is polynomial; the real quadratic growth bound then makes the Bellman potential quadratic and the encoder globally affine.

But every affine encoder has cost at least \(24/25\), much larger than the existing feasible value. Thus an exact optimizer has no algebraic graph branch on a positive-measure source set.

Consequently, minimizing transport alone subject to finitely many local moments cannot reproduce the exact optimal within-band shape. At an interior moment vector its finite multipliers impose just such an algebraic relation. Approximation and certified error bounds remain valid; an exact reconstruction must retain additional information from the estimation objective.

The no-piecewise-linear special case is prior knowledge, attributed to Wu and Verdú in [Ajorlou and Jadbabaie's paper](https://arxiv.org/pdf/1604.03806). No historical novelty is asserted for the broader corollary derived here.

## 4. Executed limits of proposed global lower-bound routes

The following calculations construct feasible witnesses for auxiliary minimizations. A feasible witness upper-bounds that auxiliary minimum; it is not a new original upper or lower bound.

| Auxiliary problem | Certified ceiling on its minimized value | Consequence |
|---|---:|---|
| Spacing-\(2.5\) source-residue genie, retaining every source index and both infinite tails | \(<0.15793883390464\) | Exact solution of this same genie cannot certify the incumbent. |
| Specified 41-node original-source finite relaxation, including its transfer subtraction | \(<0.162890259989\) | This fixed discretization cannot close the gap. |
| Specified 81-node version | \(<0.165819276470\) | More resolution or a sharper transfer is necessary. |
| Exact Gaussian transport plus the Gaussian-affinity pair-kernel MMSE lower bound, imposing \(\|f\|_2^2\le2.883661\) | \(<0.13795199078394\) | The density restriction does not repair the estimation information lost by this kernel bound. |

The full-source genie ceiling has an independent evaluation using a telescoping decoder-risk formula and an extended explicit sum over source tails. All decoder cells, including unbounded cells, are retained.

The final row uses a diffuse monotone quantizer with slope \(1/40\), spacing \(6.5\), and exact density norm squared \(4/\sqrt\pi<2.883661\). Its obstruction survives the improved density cap and is not an atomic-limit artifact.

Proofs and exact witnesses are under lower/ and density_lower/. These calculations rule out specific relaxations as complete certificates; they do not rule out all possible strengthenings.

## 5. The asymmetric numerical lead did not produce a better policy

An initial floating Hessian calculation around a saved piecewise-affine approximation suggested a negative asymmetric mode. The audit found that discontinuous CDF perturbations require a feasibility argument; moving support endpoints adds a residual-dependent second-variation term.

On a smoother degree-five reference, the largest computed response-to-transport ratio was approximately \(0.999999906055\), weakly below one. The mode nearly shifts the quantizer pattern as a whole and is not removed by centering the law. Actual feasible perturbations tested around the affine reference increased cost.

A separate person-by-person numerical search allowed asymmetric central profiles and moving source cuts. Three shifted initializations were continued for 300 iterations. Their checked floating costs were:

| Initial phase | Final centered cost |
|---:|---:|
| 1 | 0.16692240880310 |
| 2 | 0.16692262371003 |
| 3.3 | 0.16692278340087 |

None improves the certified incumbent. These are numerical diagnostics with frozen outer branches and omitted tiny floating tail terms, not interval-certified original bounds or evidence of global optimality. The spectral sign was not promoted into a rigorous instability claim.

Analytical audits and diagnostic records are preserved under structure/, moments/, global/, and independent/.

## Verification and remaining obligation

The archive distinguishes directed arithmetic certificates, independent mathematical audits, inherited certificates, and floating diagnostics. Its replay entrypoint checks current calculations in temporary copies, preserving frozen receipts.

The original lower fraction depends on six earlier endpoint dynamic-program values. Their full costly computations were not rerun during this continuation; the Round27 replay and recovered cumulative archive record that dependency. The incumbent upper policy and its certification are also inherited. Integrity hashes establish file identity, not the correctness of a mathematical premise.

What is missing is an executed comparison covering every admissible competing core law, or another argument establishing a particular original policy as globally optimal. The density and moment restrictions reduce the admissible search, and the new comparison excludes a specified near-incumbent region. They do not establish that all remaining regions are inferior. Neither the unexecuted exhaustive search nor the tight regional bounds meet that obligation.
