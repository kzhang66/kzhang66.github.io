# Witsenhausen: further rigidity of the exact optimal policy class

**Analytical continuation — 5 September 2026**

The exact canonical optimal policy class has not been completely determined. The previous inverse-analytic description and finite-policy approximation algorithm did not settle its topology or select its globally optimal members. This continuation tackles those questions directly and proves additional restrictions on the exact optimizers. It contains no numerically optimized policy and makes no claim that a necessary condition is sufficient.

Throughout the canonical instance is
\[
X\sim N(0,25),\qquad Z\sim N(0,1),\qquad
U=T(X),\quad Y=U+Z,
\]
\[
J(T,h)=\frac1{25}\mathbb E(X-T(X))^2
+\mathbb E[T(X)-h(Y)]^2.
\]
The actual first controller is \(u_1(x)=T(x)-x\). Write \(\varphi\) for the standard Gaussian density, \(\Phi\) for its CDF, and \(\overline\Phi=1-\Phi\). All pointwise assertions use the monotone Bellman representative; changes on source-null sets do not affect the policy cost.

## New conclusions established in this continuation

1. **At least three density modes are compulsory.** Every canonical global optimizer has at least three distinct local maxima in its Gaussian observation density. Its controlled-state density cannot admit a representative with at most two alternating increasing/decreasing peaks. Its posterior decoder must satisfy \(h'(y)>1\) on at least two disjoint nonempty open intervals. This is proved by separating every one- or two-mode policy from an explicit lattice policy by the rational cost threshold \(3/16\).

2. **Tail-gain oscillation has a uniform positive amplitude.** On either tail, every exact canonical optimizer satisfies
\[
\limsup\frac{T(x)}x-\liminf\frac{T(x)}x>\frac{13}{1000}.
\]
The proof is self-contained and does not use the retracted geometric tail skeleton.

3. **Oscillations occur on every sufficiently remote multiplicative scale.** There exist \(L>1,\varepsilon>0,R_0<\infty\), common to all canonical global optimizers, such that
\[
\operatorname{osc}_{R/L\le x\le LR}\frac{T(x)}x\ge\varepsilon
\quad(R\ge R_0).
\]
These constants are existential. The proof excludes affine scaling limits, even for a sequence of different global optimizers. Gain total variation must grow at least logarithmically with the source radius. If an optimizer has finitely many jumps, its eventually continuous tail must have infinitely many gain turning points, with at least logarithmic growth in their count.

4. **A local density shape determines a matched law globally.** If two posterior-matched Bellman laws have proportional positive densities on one common occupied open interval, they are identical everywhere. Thus band weights cannot be independently changed while preserving even one occupied density shape exactly.

5. **Exact occupied density pieces cannot be finite Gaussian formulas.** For any nonlinear global optimizer, the entire continuation of its density on an occupied interval has infinite entire order. Consequently it cannot agree on that interval with a finite sum of Gaussian densities or an exponential of a polynomial. This refers to the controlled-state density, not the Gaussian-smoothed observation density.

6. **Finite mixing does not preserve exact solutions.** No nontrivial positive finite mixture of distinct posterior-matched Bellman laws is itself a matched Bellman law. In particular, mixing distinct global laws has cost strictly larger than the optimum. This closes the previously unexcluded flat ordinary-law-chord possibility; it does not exclude separated global minima or a nonlinear continuum of them.

The arguments were independently audited during this continuation. The scope is mathematical derivations checked here, not an established first-in-literature or peer-review claim. The structural starting point remains [Wu and Verdú's optimal-transport and analytic-inverse formulation](https://www.stat.yale.edu/~yw562/reprints/wasswitz.cdc11.pdf). Existing affine-phase and global approximation results are not being presented as solutions to the canonical class question.

## Why the finite analytical approximation family still does not settle the class

For a finite-mixture decoder \(h_a\), the previous continuation constructs its Bellman response
\[
b_a(x)\in\arg\min_t\{K(x-t)^2+R_{h_a}(t)\}.
\]
Because \(h_a\) is bounded, \(R_{h_a}(t)=t^2+O(1+|t|)\). Comparison with zero gives \(|b_a(x)|=O(1+|x|)\). Dividing the Bellman objective by \(x^2\), and taking any cluster point of \(b_a(x)/x\), reduces its minimization to
\[
\min_b\{K(1-b)^2+b^2\}.
\]
The unique minimizer therefore gives
\[
\lim_{x\to\pm\infty}\frac{b_a(x)}x
=\frac{K}{K+1}=\frac1{26}
\quad\text{at the canonical parameters}.
\]
The tail theorems below exclude this behavior for every exact canonical optimizer. Thus no finite member of that approximation family is an exact optimal encoder, even if its decoder is subsequently rematched. Approximation in cost or Gaussian \(L^2\) necessarily permits nonuniform behavior in the far tails. The constructive approximation theorem remains valid, but it is not a finite-parameter classification of the exact optimum.

## The exact unresolved class question

The remaining topological alternative is substantive:

- the encoder has infinitely many genuine range gaps and jumps; or
- some tail is eventually continuous and inverse analytic, with persistent oscillations in its gain and infinitely many turning points.

Neither the modal theorem nor the scaling theorem excludes the second possibility. Entire-function analyticity and the global Bellman envelope alone also permit it. Closing this distinction requires an additional posterior self-consistency argument. Uniqueness, oddness, the exact band arrangement, and selection of a particular canonical global law likewise remain unproved here. The proofs below should not be read as claiming those missing conclusions.


# Part I. At least three observation and controlled-state modes

This is an analytical restriction on the exact canonical class, not a determination of the exact optimum.

Throughout, \(X\sim N(0,25)\), \(Z\sim N(0,1)\) are independent, \(U=T(X)\), \(Y=U+Z\), and \(K=1/25\). Let \(p\) denote the density of \(Y\). Every finite-cost policy has a finite-second-moment controlled law.

## The theorem

**Every unrestricted globally optimal canonical policy has at least three distinct local maxima in its observation density.** More quantitatively, any policy with at most two observation modes has
\[
\boxed{J(T,h)>\frac3{16},}
\tag{M1}
\]
whereas the explicit lattice policy
\[
T_7(x)=7\operatorname{round}(x/7),\qquad
h_7(y)=7\operatorname{round}(y/7)
\tag{M2}
\]
has \(J(T_7,h_7)<3/16\).

The result requires neither symmetry of the unknown optimizer nor a numerically optimized feasible policy.

At least two intervening observation-density valleys also force the optimal posterior decoder to satisfy
\[
h_*'(y)=\operatorname{Var}(U_*\mid Y_*=y)>1
\tag{1a}
\]
on at least two disjoint nonempty open intervals. Indeed, near each local minimum of the positive analytic density, \((\log p_*)''>0\) on a nonempty interval (even if the minimum is degenerate), and Tweedie's formula gives (1a).

## 1. Fisher information controlled by peaks and valleys

Assume \(p\) has finitely many local maxima \(a_1<\cdots<a_m\). Since it is positive, analytic, and vanishes at both ends, its local minima separating consecutive maxima can be denoted \(b_i\in(a_i,a_{i+1})\). Degenerate stationary points that do not change monotonicity can be ignored. Write
\[
M_i=p(a_i),\qquad v_i=p(b_i).
\]

For a monotone segment from a peak of height \(M\) to an adjacent valley of height \(v\), set \(V=\log(M/p)\), so \(V\) runs from zero to \(A=\log(M/v)\). Gaussian posterior differentiation gives \(V''=1-\operatorname{Var}(U\mid Y=\cdot)\le1\). If the peak is at the left endpoint \(a\), then \(V(a)=V'(a)=0\) and \(V'\ge0\) on the segment, whence
\[
V'(x)^2=2\int_a^xV'(s)V''(s)\,ds\le2\int_a^xV'(s)\,ds=2V(x).
\]
Reflecting the coordinate proves the same assertion on the other side of a peak. Thus, without any log-concavity assumption,
\[
|V'|\le\sqrt{2V}.
\]
Consequently the Fisher contribution of the segment is at most
\[
M\int_0^A\sqrt{2s}\,e^{-s}\,ds
\le \sqrt{\frac\pi2}M(1-e^{-A})
=\sqrt{\frac\pi2}(M-v).
\tag{M3}
\]
The middle inequality follows because an exponential random variable conditioned to be at most \(A\) is stochastically dominated by an unconditioned exponential, whose expectation of \(\sqrt{2s}\) is \(\sqrt{\pi/2}\). On an outer tail, use \(v=0\) and \(A=\infty\).

Summing all monotone segments gives
\[
\boxed{
I(p)\le\sqrt{2\pi}\left(\sum_{i=1}^m p(a_i)-\sum_{i=1}^{m-1}p(b_i)\right).
}
\tag{M4}
\]
Equivalently this is \(I(p)\le\sqrt{\pi/2}\,\|p'\|_{L^1}\) for the present finite-mode class.

## 2. Elimination of the unknown valleys

For every fixed \(u\), the interlacing \(a_i<b_i<a_{i+1}\) implies
\[
\sum_i e^{-(u-a_i)^2/2}-\sum_i e^{-(u-b_i)^2/2}
\le\max_i e^{-(u-a_i)^2/2}.
\tag{M5}
\]
To verify this pointwise, choose an index \(j\) of a peak location nearest to \(u\). For \(i<j\), pair the term at \(a_i\) with the term at \(b_i\); then \(|u-b_i|\le|u-a_i|\). For \(i\ge j\), pair the term at \(a_{i+1}\) with the term at \(b_i\); then \(|u-b_i|\le|u-a_{i+1}|\). Every paired difference is nonpositive, and only the term at \(a_j\) remains.

Since \(\sqrt{2\pi}p(z)=\mathbb E e^{-(U-z)^2/2}\), (M4)–(M5) prove
\[
\boxed{
I(p)\le\mathbb E\exp\left[-\frac12d(U,\mathcal A)^2\right],
\qquad \mathcal A=\{a_1,\ldots,a_m\}.
}
\tag{M6}
\]
This is stronger than merely adding the peak heights: the valleys ensure a single nearest-peak bound, with no negative lower bound for the risk caused by overlapping Gaussian peaks.

## 3. Reduction to capped Gaussian quantization

For \(c=1-e^{-2}\) and \(\alpha=c/(4+25c)\), concavity of \(s\mapsto1-e^{-s/2}\) gives
\[
1-e^{-t^2/2}\ge c\min\{t^2/4,1\}.
\]
For any center \(a\), minimizing the sum of this bound and \(K(x-u)^2\) over \(u\) gives \(\min\{\alpha(x-a)^2,c\}\): one minimizes the two quadratic alternatives separately. Since \(e^2>6\), we have \(c>5/6\) and \(\alpha>1/30\). These inequalities give
\[
J(T,h)\ge\mathbb E\min\{\alpha d(X,\mathcal A)^2,c\}
\ge\frac1{30}\mathbb E\min\{d(X,\mathcal A)^2,25\}.
\tag{M7}
\]
For completeness, (M6) and Brown's identity lower-bound the estimation cost by \(\mathbb E[1-e^{-d(U,\mathcal A)^2/2}]\). Its pointwise sum with \(K(X-U)^2\) is at least
\[
\min_i\inf_u\{K(X-u)^2+1-e^{-(u-a_i)^2/2}\}
\ge\min_i\min\{\alpha(X-a_i)^2,c\},
\]
which is the first expression in (M7).

The set \(\{x:d(x,\mathcal A)\le r\}\) is a union of at most \(m\) intervals of total length at most \(2mr\). A centered Gaussian assigns maximal probability, among measurable sets of that length, to \([-mr,mr]\). Thus
\[
\Pr(d(X,\mathcal A)>r)\ge\Pr(|X|>mr).
\tag{M8}
\]
Integrating this tail inequality yields
\[
\boxed{
J(T,h)\ge\frac{5}{6m^2}\mathbb E\min\{G^2,m^2\},
\qquad G\sim N(0,1).
}
\tag{M9}
\]

For \(m=2\),
\[
\mathbb E\min\{G^2,4\}=1-4\varphi(2)+6\overline\Phi(2).
\]
Mills' lower bound \(\overline\Phi(x)>x\varphi(x)/(1+x^2)\) implies
\[
1-4\varphi(2)+6\overline\Phi(2)
>1-\frac85\varphi(2)>\frac9{10},
\tag{M10}
\]
where \(\varphi(2)<1/16\) follows, for example, from \(e^2>7\) and \(\sqrt{2\pi}>12/5\). Combining (M9)–(M10) gives \(J> (5/24)(9/10)=3/16\). A one-mode density is covered by allowing a repeated auxiliary center in the two-center bound, using the same two-center estimate.

## 4. A rigorously separated feasible lattice policy

For a centered Gaussian source and nearest-integer quantization with step \(d\), the Fourier series of the periodic squared quantization error gives
\[
\mathbb E\bigl(X-d\operatorname{round}(X/d)\bigr)^2
=\frac{d^2}{12}+
\frac{d^2}{\pi^2}\sum_{n\ge1}\frac{(-1)^n}{n^2}
e^{-2\pi^2\sigma^2n^2/d^2}
\le\frac{d^2}{12}.
\tag{M11}
\]
The inequality follows from the alternating-series bound; the absolute term magnitudes strictly decrease. At \(d=7\), the first-stage cost is at most \(49/300\).

Since \(T_7(X)\) is an integer multiple of seven, the second-stage error is exactly \(7\operatorname{round}(Z/7)\). The tail-sum identity for a nonnegative integer variable yields
\[
\mathbb E\bigl(T_7(X)-h_7(Y)\bigr)^2
=98\sum_{n\ge1}(2n-1)\overline\Phi\left(7(n-\tfrac12)\right).
\tag{M12}
\]
Two integrations by parts in the Gaussian tail give the valid upper bound
\[
\overline\Phi(x)<\varphi(x)\left(\frac1x-\frac1{x^3}+\frac3{x^5}\right).
\tag{M13}
\]
At \(x=7/2\), the factor in parentheses is \(4506/16807\), and the elementary estimate \(\varphi(7/2)<9/10000\) gives
\[
98\overline\Phi(7/2)<\frac{81108}{3430000}.
\tag{M14}
\]
One fully rational verification of the density estimate uses \(e>271/100\), \(e^{1/8}>9/8\), and \(\sqrt{2\pi}>5/2\): their product gives
\[
e^{49/8}\sqrt{2\pi}
>\left(\frac{271}{100}\right)^6\frac98\frac52
>\frac{10000}{9}.
\]

For the remaining terms, the simple Gaussian estimate \(\overline\Phi(x)\le\frac12e^{-x^2/2}\) gives
\[
\begin{aligned}
98\sum_{n\ge2}(2n-1)\overline\Phi(7(n-\tfrac12))
&\le49\cdot2^{-55}\sum_{j\ge0}(2j+3)2^{-98j}\\
&<196\cdot2^{-55}<\frac1{10^6}.
\end{aligned}
\tag{M15}
\]
Therefore the total cost of (M2) obeys the explicit rational certificate
\[
\boxed{
J(T_7,h_7)
<\frac{49}{300}+\frac{81108}{3430000}+\frac1{10^6}
<\frac3{16}.
}
\tag{M16}
\]
Together with (M1), this proves the theorem.

## 5. General finite-mode bound

For general \(K,\sigma>0\), any \(A>0\), and an observation density with at most \(m\) modes, put
\[
c_A=1-e^{-A/2},\quad
\alpha_A=\frac{Kc_A}{KA+c_A},\quad
b_{A,m}=\frac m\sigma\sqrt{\frac{c_A}{\alpha_A}}.
\]
The same reasoning gives
\[
\begin{aligned}
J(T,h)\ge L_{A,m}(K,\sigma)
:={}&\frac{\alpha_A\sigma^2}{m^2}
\left[1-2\left(b_{A,m}\varphi(b_{A,m})+
\overline\Phi(b_{A,m})\right)\right]\\
&+2c_A\overline\Phi(b_{A,m}).
\end{aligned}
\tag{M17}
\]
This is an explicit analytical hierarchy of lower bounds for classes with a bounded number of observation modes. It does not identify the number of modes at the true optimizer, beyond the proved canonical lower bound of three.

## 6. The controlled-state density also needs at least three modes

The relevant form of Gaussian variation diminution has a short proof that handles unbounded modal heights by approximation. Say a density has at most \(m\) modes if it admits an almost-everywhere representative whose monotonicity alternates across at most \(m\) increasing/decreasing peaks; flat intervals are permitted.

First suppose that density \(f\) is bounded. Its distributional derivative \(df\) is then a finite signed measure with at most \(2m-1\) sign changes. Write
\[
(\varphi*f)'(y)=\frac{e^{-y^2/2}}{\sqrt{2\pi}}L(y),
\qquad L(y)=\int e^{yu}\,\nu(du),
\quad \nu(du)=e^{-u^2/2}\,df(u).
\tag{M18}
\]
All exponential moments and their polynomially weighted versions are finite. Multiplication by the positive Gaussian weight preserves sign changes.

We use the following elementary Laplace-transform fact: a nonzero signed measure \(\nu\) with at most \(n\) sign changes and all exponential moments has a Laplace transform with at most \(n\) distinct real zeros. For \(n=0\) the transform has a fixed strict sign. For the induction step, let \(a\) be the first sign-change boundary. The signed measure \((u-a)\nu(du)\) has at most \(n-1\) sign changes, because multiplication flips the first sign block and merges it with the second. Its transform is
\[
(\partial_y-a)L(y)=e^{ay}\frac d{dy}\bigl(e^{-ay}L(y)\bigr).
\]
If \(L\) had \(n+1\) distinct zeros, Rolle's theorem would force this transform to have at least \(n\), contradicting the induction hypothesis. If the differentiated measure is zero, then \(L\) is a nonzero scalar multiple of \(e^{ay}\), which has no zero, so that exceptional case causes no problem.

Applied to (M18), this proves that \((\varphi*f)'\) has at most \(2m-1\) zeros. An integrable positive analytic density with \(m+1\) local maxima would have at least \(2m+1\) intervening derivative zeros, which is impossible.

For an unbounded density, set
\[
f_N=\frac{\min(f,N)}{\int\min(f,N)}.
\]
Truncating modal heights creates no additional mode, and \(f_N\to f\) in \(L^1\). Therefore \(\varphi'*f_N\to\varphi'*f\) uniformly. If the latter density had more than \(m\) strict local maxima, choose a finite ordered sequence of derivative-sign witnesses around them. Uniform derivative convergence would reproduce those witnesses for sufficiently large \(N\), contradicting the bounded-density result.

Consequently Gaussian convolution cannot increase this mode count. Since every exact optimal controlled law is known to be absolutely continuous, the observation theorem implies that **no optimal controlled-state density can have at most two modes**, including densities with unbounded modal heights. This is a statement about density shape; the theorem does not require the optimizer to have a globally bounded density.

The classical variation-diminishing principle is due to [Schoenberg, *On Variation-Diminishing Integral Operators of the Convolution Type* (1948)](https://pubmed.ncbi.nlm.nih.gov/16588800/). The elementary argument above is included to make the precise regularity extension used here explicit.

## Boundaries of the conclusion

The theorem counts modes of the Gaussian observation density and excludes one- or two-mode controlled-state densities in the sense stated in Section 6. It does not by itself count encoder jumps or controlled-law support gaps. No finite upper bound on the total number of modes is asserted. A nonlinear exact optimizer could have infinitely many tail modes. The complete global-selection problem remains open in this continuation.

# Part II. Explicit positive tail-gain oscillation width

Working research continuation, 5 September 2026. This note does **not** prove literal tail gaps, uniqueness, or identify the exact canonical optimizer. It uses neither the retracted geometric skeleton nor any microscopic posterior-ownership assertion.

## Statement

Consider the original Gaussian Witsenhausen problem with
\[
X\sim N(0,\sigma^2),\quad Z\sim N(0,1),\quad
J(T,h)=\mathbb E[K(X-T(X))^2+(T(X)-h(T(X)+Z))^2].
\]
Take the monotone Bellman representative of a global optimizer and set
\[
\ell=\liminf_{x\to\infty}T(x)/x,\qquad
u=\limsup_{x\to\infty}T(x)/x.
\]
The previously established Bellman linear envelope makes these finite. Monotonicity and unboundedness give \(0\le\ell\le u\).

**Theorem.** At \(K=1/25\), \(\sigma=5\),
\[
\boxed{u-\ell>13/1000.}
\]
The same bound holds for the negative-tail gain cluster. Thus the failure of a tail-gain limit is quantitatively uniform: it cannot be hidden in oscillations of arbitrarily small relative amplitude.

## 1. Two elementary tail bounds

### 1.1 The lower cluster endpoint satisfies \(\ell\le1\)

Let
\[
V(x)=\inf_t\{K(x-t)^2+R(t)\},\qquad
R(t)=\mathbb E(t-h(t+Z))^2\ge0.
\]
The value function is locally absolutely continuous and, almost everywhere,
\(V'(x)=2K(x-T(x))\). If \(\ell>1\), some \(\eta>0\) gives
\(V'(x)\le-2K\eta x\) almost everywhere on a tail, contradicting \(V\ge0\).

### 1.2 The upper cluster endpoint satisfies \(u\ge1-1/(4\sigma^2)\)

The one-sided bound \(T(x)\le(u+o(1))x\) implies
\[
\limsup_{y\to\infty}y^{-2}\log p(y)
\le-\frac1{2(1+u^2\sigma^2)},\qquad p=\varphi*(T_\#\gamma_\sigma).
\tag{T1}
\]
For example, split the Gaussian source at a fixed large positive cutoff. On the positive tail use \(x\ge T(x)/(u+\varepsilon)\), complete the square in
\(x^2/(2\sigma^2)+(y-T(x))^2/2\), and retain a small fraction of the source Gaussian as an integrable majorant. The bounded/negative source portion has at least the exponent \(1/2\). Then let the cutoff and \(\varepsilon^{-1}\) tend to infinity. This proof also covers \(u=0\) by taking \(\varepsilon>0\) first.

Put \(s=\sqrt{u^2+\sigma^{-2}}\). A source slice
\(I_x=[x,x+x^{-1}]\) has mass
\(m_x=\exp[-x^2/(2\sigma^2)+o(x^2)]\). For any fixed \(v>s\), moving this slice to action \(vx\) produces an inserted Gaussian which exponentially dominates the old output on every fixed window about \(vx\).

For clarity, this observation gives the following **remote insertion inequality** without differentiating any score:
\[
K(v-1)^2\ge
\limsup_{x\to\infty}\frac1{m_xx^2}
\int_{I_x}\{K(z-T(z))^2+R(T(z))\}\,\gamma_\sigma(dz),
\qquad v>s.
\tag{T2}
\]
If the right limit does not exist, the displayed limsup follows by applying the construction along a maximizing subsequence.

Here is the decoder construction. On \([vx-M,vx+M]\), replace the old decoder by the constant \(vx\); leave it unchanged elsewhere. The increase in loss from the unchanged source inputs is \(o(m_xx^2)\), because the old density on this fixed window is exponentially smaller than \(m_x\). The bound \(\mathbb E[U^2\mid Y=y]\le C(1+y^2)\) controls that increase. This elementary posterior bound follows by putting positive prior mass on one fixed bounded interval and comparing the Gaussian-weighted posterior tail with its denominator; it requires no tail regularity. The inserted source slice has zero decoding loss on the window. Its normalized loss outside the window is at most a constant times \(\Pr(|Z|>M)+\mathbb E[Z^2\mathbf1_{|Z|>M}]\), by the corresponding linear growth bound for \(h\). First let \(x\to\infty\), then \(M\to\infty\). Global optimality proves (T2).

If \(u<1\) and \(2-u>s\), choose
\(\max\{1,s\}<v<2-u\). Then (T2) contradicts
\(K(z-T(z))^2\ge (K(1-u)^2-o(1))x^2\).
Consequently \(2-u\le s\) whenever \(u<1\), and squaring gives
\[
u\ge1-\frac1{4\sigma^2}.
\tag{T3}
\]
For \(u\ge1\), (T3) is immediate. In the canonical case, \(u\ge0.99\).

## 2. A posterior enclosure from a narrow tail-gain interval

Suppose \(0<\ell\le u\) and
\[
\sigma^2\ell(u-\ell)<1.
\tag{T4}
\]
Define
\[
D_a=(1+a^2\sigma^2)^{-1},\qquad \theta_u=1-D_u,
\]
and
\[
c(\ell,u)=D_u-\sqrt{\theta_u(D_\ell-D_u)}
=\frac{1-u\sigma^2\sqrt{(u^2-\ell^2)/(1+\ell^2\sigma^2)}}{1+u^2\sigma^2}.
\tag{T5}
\]
Then
\[
\limsup_{y\to\infty}h(y)/y\le1-c(\ell,u).
\tag{T6}
\]

To prove this, choose scaled source coordinate
\(a_*=\ell\sigma^2/(1+\ell^2\sigma^2)\). Condition (T4) gives \(ua_*<1\). On a small fixed interval about \(a_*\), the tail-gain bounds imply
\(\ell a\le T(ya)/y\le ua<1\), with arbitrarily small endpoint errors. Integrating over this interval gives
\[
\liminf_{y\to\infty}y^{-2}\log p(y)\ge-D_\ell/2.
\tag{T7}
\]
Conversely, for a positive controlled value \(t=by\), its source coordinate is at least \(by/(u+o(1))\). Its joint exponent is therefore at least
\[
\frac{b^2}{2u^2\sigma^2}+\frac{(1-b)^2}{2}
=\frac{D_u}{2}+\frac{(b-\theta_u)^2}{2\theta_u}.
\tag{T8}
\]
Equations (T7)–(T8) show exponential posterior exclusion of
\(b>\theta_u+\sqrt{\theta_u(D_\ell-D_u)}+\varepsilon\).
The uniform conditional second-moment bound gives uniform integrability of the scaled posterior first moments. Taking the conditional mean, then \(\varepsilon\downarrow0\), proves (T6). All gain bounds may first be enlarged to \(\ell-\varepsilon,u+\varepsilon\), so no uniform convergence or continuity of \(T\) is assumed.

If \(c(\ell,u)>0\), (T6) and a fixed-noise-window lower bound give
\[
\liminf_{t\to\infty}R(t)/t^2\ge c(\ell,u)^2.
\tag{T9}
\]
Apply (T2), discard the old nonnegative first-stage cost, and let \(v\downarrow s\). Whenever \(s\ge1\),
\[
\boxed{\sqrt K\bigl(\sqrt{u^2+\sigma^{-2}}-1\bigr)
\ge\ell\,c(\ell,u).}
\tag{T10}
\]
This is an explicit necessary inequality for any global optimizer with a narrow positive gain cluster. It comes from a genuine team-policy improvement, not merely person-by-person stationarity.

## 3. Exact rational contradiction at width \(13/1000\)

Suppose \(u-\ell\le\delta=13/1000\). Equations (T3) and \(\ell\le1\) give
\[
0.977\le\ell\le1,\qquad0.99\le u\le1.013.
\tag{T11}
\]
Condition (T4) holds because \(25\ell(u-\ell)\le25\delta<1\).

For fixed \(u\), \(c(\ell,u)\) increases with \(\ell\), hence
\(c(\ell,u)\ge c(u-\delta,u)\). On the range in (T11), the latter decreases with \(u\). Indeed, write
\[
c(u-\delta,u)=\frac{1-\sqrt{Q(u)}}{1+25u^2},\qquad
Q(u)=\frac{625\delta u^2(2u-\delta)}{1+25(u-\delta)^2}.
\]
The logarithmic derivative satisfies
\[
\frac{Q'(u)}{Q(u)}
=\frac2u+\frac2{2u-\delta}
-\frac{50(u-\delta)}{1+25(u-\delta)^2}
>\frac{u-3\delta}{u(u-\delta)}>0.
\]
Also \(Q(u)<1\) throughout this interval, as follows from its upper endpoint below. Thus the numerator is positive and decreasing and the denominator increasing. Therefore
\[
c(\ell,u)\ge c(1,1.013).
\]
At \(u=1.013\), set \(w=25u^2=25.654225\). Exact rational arithmetic gives
\[
\frac{w(w-25)}{26}<(0.804)^2,\qquad 1+w<26.655.
\]
Consequently
\[
\ell c(\ell,u)
>\frac{0.977\cdot0.196}{26.655}>0.007.
\tag{T12}
\]
On the other hand, since \(\sqrt K=0.2\),
\[
\sqrt K\bigl(\sqrt{u^2+1/25}-1\bigr)
\le0.2\bigl(\sqrt{1.066169}-1\bigr)<0.0066,
\tag{T13}
\]
where the last inequality is simply \(1.066169<(1.033)^2\).
Equations (T12)–(T13) contradict (T10), proving the theorem. Reflection proves the negative-tail statement.

## Scope of the advance

This strengthens qualitative tail-gain nonconvergence to a concrete universal oscillation width, using independent, self-contained arguments. It does **not** show that these oscillations occur by jumps: an everywhere continuous inverse-analytic tail might still oscillate by smooth steep transitions. Hence the finite-versus-infinite literal-gap classification remains unresolved by this argument.

# Part III. No affine scaling limits and oscillations on every tail scale

Working analytical continuation, 5 September 2026. This result does not assume the retracted universal geometric tail skeleton and does not prove literal tail gaps.

## Theorem

For the canonical Witsenhausen problem \(K=1/25\), \(\sigma=5\), there exist constants \(L>1\), \(\varepsilon>0\), and \(R_0<\infty\), common to all globally optimal monotone controlled-state maps, such that
\[
\boxed{\operatorname{osc}_{R/L\le x\le LR}\frac{T(x)}x\ge\varepsilon
\quad\text{for every }R\ge R_0.}
\tag{S1}
\]
Reflection gives the same result on the negative tail. In particular, nonlinear tail structure cannot be separated by arbitrarily long multiplicative windows of nearly constant gain.

The constants in (S1) are existential in this proof; no effective values or modulus are claimed.

## 1. Uniform bounds used

Use the common feasible upper cost \(C=K\sigma^2=1\). Every optimizer satisfies the previously proved Bellman envelope
\[
|T(x)|\le2|x|+B
\]
with one explicit common finite constant \(B\). Its prior second moment is bounded by \((\sigma+\sqrt{C/K})^2\). The elementary Gaussian posterior bound therefore yields one common constant \(C_0\) such that
\[
\mathbb E[U^2\mid U+Z=y]\le C_0(1+y^2),\qquad
|h(y)|^2\le C_0(1+y^2).
\tag{S2}
\]
These bounds are sufficient to control all tails in the following scaling arguments. The priors and decoders may vary with the scaling index.

## 2. No affine blow-down

**Lemma.** There cannot exist globally optimal maps \(T_n\), scales \(r_n\to\infty\), and a number \(a\ge0\) for which
\[
T_n(r_nx)/r_n\longrightarrow ax
\]
locally uniformly on \(x>0\).

**Proof.** Let \(p_n\) and \(h_n\) be the associated output densities and Bayes decoders, and put \(D=(1+25a^2)^{-1}\). For fixed \(b>0\), Gaussian Laplace concentration in the source coordinate gives
\[
\frac{\log p_n(r_nb)}{r_n^2}\to-\frac{Db^2}{2},\qquad
\frac{h_n(r_nb)}{r_n}\to(1-D)b.
\tag{S3}
\]
The assertions also hold locally uniformly in \(b>0\). Indeed, the scaled joint exponent on the positive source half-line converges to
\[
\frac{x^2}{50}+\frac{(b-ax)^2}{2},
\]
whose minimizer is \(x_*=25ab/(1+25a^2)\). Negative source coordinates have controlled value at most \(T_n(0)=O(1)\), and therefore cannot beat this minimizer. When \(a=0\), the minimizer is zero and the uniform linear envelope controls a shrinking neighborhood of zero. Retaining part of the source quadratic gives equicoercivity, and the conditional second-moment bound (S2) gives uniform integrability of the scaled posterior first moments.

Writing \(R_n(t)=\mathbb E[t-h_n(t+Z)]^2\), (S2)–(S3) imply
\[
R_n(r_nb)/r_n^2\to D^2b^2
\tag{S4}
\]
locally uniformly for \(b>0\). For arbitrary signed sequences \(t_n/r_n\to0\), bound (S2) gives \(R_n(t_n)/r_n^2\to0\); thus the zero-action limit also applies if \(T_n(r_n)/r_n\) approaches zero from below.

Bellman optimality at source \(r_n\), followed by division by \(r_n^2\), gives
\[
K(1-a)^2+D^2a^2\le K(1-b)^2+D^2b^2
\quad\text{for every }b>0.
\]
Thus
\[
a=\frac K{K+D^2}\in(0,1),\qquad
K(1-a)=\frac a{(1+25a^2)^2}.
\tag{S5}
\]

Now use a source slice \(I_n=[r_n,r_n+r_n^{-1}]\), whose probability has exponent \(-r_n^2/50\). If
\(v>\sqrt{a^2+1/25}\), (S3) shows that an inserted Gaussian at action \(vr_n\) dominates the old output on every fixed observation window around that action. Patch the decoder to the constant \(vr_n\) on this window and leave it unchanged elsewhere. Bound (S2) makes the disturbance to unchanged inputs negligible relative to \(\Pr(I_n)r_n^2\); sending the window radius to infinity removes the inserted slice's normalized decoding error. This is precisely the direct team-policy construction proved in Part II, equation (T2), and remains uniform when \(T_n\) varies.

If \(a<0.99\), then
\[
2-a>\sqrt{a^2+1/25}.
\]
Choose \(\max\{1,\sqrt{a^2+1/25}\}<v<2-a\). The inserted slice has limiting first-stage cost \(K(v-1)^2\), strictly smaller than its old first-stage cost \(K(1-a)^2\); its old decoding cost is nonnegative. This contradicts globality. Hence \(a\ge0.99\).

Finally, for \(a\in[0.99,1]\), the two sides of (S5) satisfy
\[
K(1-a)\le\frac1{2500},\qquad
\frac a{(1+25a^2)^2}\ge\frac1{676}.
\]
The second inequality follows because \(a/(1+25a^2)^2\) decreases on this interval and equals \(1/676\) at \(a=1\). Since \(1/2500<1/676\), (S5) is impossible. This proves the lemma. \(\square\)

## 3. Compactness proves oscillation on every annulus

If (S1) were false, for each integer \(n\ge2\) one could find an optimizer \(T_n\) and \(R_n\ge n^2\) such that
\[
\operatorname{osc}_{R_n/n\le x\le nR_n}\frac{T_n(x)}x<\frac1n.
\]
The values \(a_n=T_n(R_n)/R_n\) are bounded by the common envelope. Pass to a subsequence with \(a_n\to a\ge0\). For every fixed compact \([c,d]\subset(0,\infty)\), its points lie in \([1/n,n]\) for all sufficiently large \(n\), and hence
\[
\sup_{c\le x\le d}\left|\frac{T_n(R_nx)}{R_n}-ax\right|
\le d\bigl(n^{-1}+|a_n-a|\bigr)\to0.
\]
This is the forbidden affine blow-down. Therefore (S1) holds with constants uniform over the exact global class.

## 4. Logarithmic growth of gain variation

Set \(g(x)=T(x)/x\) and choose \(r_0\) sufficiently large. The disjoint intervals
\([r_0L^{2j},r_0L^{2j+2}]\) each have gain oscillation at least \(\varepsilon\). Since a monotone \(T\) makes \(g\) locally of bounded variation,
\[
\boxed{\operatorname{TV}\bigl(g;[r_0,R]\bigr)
\ge\varepsilon\left\lfloor\frac{\log(R/r_0)}{2\log L}\right\rfloor.}
\tag{S6}
\]
This is a lower bound on actual exact-policy oscillation, not on a numerical approximation.

If an optimizer has only finitely many positive-tail jumps, its eventually continuous gain must therefore have infinitely many turning points. The inverse-analytic structure makes the possible turning points locally finite: writing the analytic left inverse as \(G\), regular turning points satisfy
\(G(t)-tG'(t)=0\). An inverse singularity \(G'(t)=0\) does not create a gain extremum on a positive occupied branch, because the inverse derivative is positive and unbounded there. A nonzero entire function has only finitely many zeros on each compact interval. Together with the uniform bound on \(g\), (S6) forces at least logarithmically many gain turning points if there are eventually no jumps.

## Exact limitation

The theorem establishes persistent scale-by-scale tail oscillation. It leaves two possibilities: infinitely many literal jumps, or eventually continuous but persistently oscillatory inverse-analytic tails. Excluding the latter still requires an argument using posterior self-consistency beyond the large-deviation scaling proved here. The theorem does not justify a prescribed geometric jump skeleton.

# Part IV. Exact density-germ and mixture rigidity

Analytical continuation, 5 September 2026. This note proves a new restriction on the optimizer set. It does **not** prove uniqueness, symmetry, the existence of gaps, or identify the canonical optimizer.

## Statement

Let \(K>0\), \(\sigma>0\), and let
\[
\mathcal J(\mu)=K W_2^2(\gamma_\sigma,\mu)+\operatorname{mmse}(\mu).
\]
Suppose \(\mu_0\ne\mu_1\) are two global minimizers for the original scalar Gaussian Witsenhausen problem. Then
\[
\boxed{\mathcal J((1-\theta)\mu_0+\theta\mu_1)>J^*
\qquad(0<\theta<1).}
\tag{R1}
\]
In particular, there is no nontrivial flat ordinary-law chord of global minimizers, even if all relevant density-ratio extrema escape to infinity or are beyond all orders. The earlier finite-order central singularity argument is unnecessary for this exclusion.

The proof in fact uses only the structural properties of posterior-matched Bellman solutions, so no strict mixture of two distinct such solutions can be a third such solution under the established finite-moment analytic-band structure.

## Structural input and growth

For a posterior-matched Bellman law \(\mu\), define
\[
h(y)=\mathbb E[U\mid U+Z=y],\quad
R_h(t)=\int(t-h(y))^2\varphi(y-t)\,dy,
\quad G(t)=t+\frac{R_h'(t)}{2K}.
\]
The recovered structural theorem gives:

1. \(G\) is entire, real on the real axis, and \(G(T(x))=x\).
2. The controlled law has locally finitely many analytic occupied intervals and open zero-density intervals; on an occupied interval,
   \(F_\mu(t)=\Phi_\sigma(G(t))\) and \(f_\mu(t)=\varphi_\sigma(G(t))G'(t)\).
3. \(T\) is strictly increasing and unbounded in both directions.
4. \(G\) determines \(\mu\) uniquely: with \(A'=2KG\), the law CDF is \(\Phi_\sigma((A^{**})'/(2K))\). Adding a constant to \(A\) does not affect this formula.

We also need two elementary growth properties that follow from the same Gaussian risk representation:
\[
G\text{ has finite entire order at most }2,
\qquad |G(t)|\le C(1+t^2)\quad(t\in\mathbb R).
\tag{R2}
\]
Indeed, the posterior bound \(|h(y)|\le C(1+|y|)\) follows from a finite second-moment prior (the existing note proves explicit constants). Write
\(R_h(t)=t^2-2tH_1(t)+H_2(t)\), with \(H_1=\varphi*h\) and \(H_2=\varphi*h^2\). Differentiating the Gaussian kernels gives \(H_1,H_1'=O(1+|t|)\), \(H_2,H_2'=O(1+t^2)\) on the real line, proving the second assertion. For \(z=u+iv\),
\[
|\varphi(y-z)|=e^{v^2/2}\varphi(y-u).
\]
The same representation and its differentiated kernels bound \(|G(z)|\) by \(e^{v^2/2}\) times a polynomial in \(|u|+|v|\). This proves finite order at most two.

If \(G\) is a polynomial, (R2) gives degree at most two. Since \(G(T(x))=x\) and \(T\) tends to the two different infinities with \(x\), its degree must be one with positive slope. Thus polynomial \(G\) means a globally affine encoder and a Gaussian controlled law.

## Lemma 1: three exponentials with finite-order data

Let \(a_0,a_1,a_2\) be nonzero finite-order meromorphic functions and \(g_0,g_1,g_2\) finite-order entire functions. If
\[
a_0e^{g_0}+a_1e^{g_1}+a_2e^{g_2}=0,
\tag{R3}
\]
then every difference \(g_i-g_j\) is a polynomial.

**Proof.** Divide by \(a_2e^{g_2}\) and put
\[
A=a_0/a_2,\quad B=a_1/a_2,\quad
\alpha=g_0-g_2,\quad\beta=g_1-g_2.
\]
Then
\[
Ae^\alpha+Be^\beta=-1,
\]
and differentiating gives
\[
(A'+A\alpha')e^\alpha+(B'+B\beta')e^\beta=0.
\]
All four coefficients are finite-order meromorphic. If the two-by-two determinant is not identically zero, Cramer's rule expresses both exponentials as quotients of finite-order meromorphic functions. Hence they have finite order. If the determinant vanishes identically, the second row is a meromorphic multiple \(\lambda\) of the first. The equations give \(0=-\lambda\), hence both entries of the second row vanish. Consequently \(Ae^\alpha\) and \(Be^\beta\) are nonzero constants, so the exponentials again have finite order. A zero-free entire function of finite order has the form \(e^P\) for a polynomial \(P\), by Hadamard factorization. Therefore \(\alpha,\beta\) are polynomials. ∎

The two-term version is immediate: if \(a_0e^{g_0}+a_1e^{g_1}=0\), then \(e^{g_0-g_1}=-a_1/a_0\) has finite order, so the exponent difference is polynomial.

The nonzero-coefficient assumption matters: a proper two-term cancelling subsum would leave a zero remaining term, which is excluded. The determinant argument does not assume any additional minimality.

## Lemma 2: polynomial square differences

Let \(f,g\) be finite-order entire functions, real on \(\mathbb R\), with polynomial growth on the whole real axis. If \(f^2-g^2\) is a polynomial, then either \(f=g\), \(f=-g\), or both \(f,g\) are polynomials.

**Proof.** The zero-polynomial case gives \((f-g)(f+g)=0\), hence \(f=\pm g\). Otherwise the two factors have only finitely many zeros. Hadamard factorization and reality allow representations
\[
f+g=P_+(z)e^{Q(z)},\qquad f-g=P_-(z)e^{-Q(z)},
\]
where \(P_+,P_-\) are real polynomials up to harmless nonzero real constants, and \(Q\) is a polynomial real on the real axis. If \(Q\) were nonconstant, it would tend to either \(+\infty\) or \(-\infty\) along at least one real half-line. One of these two factors would then violate polynomial real-axis growth. Hence \(Q\) is constant and both factors, and therefore \(f,g\), are polynomials. ∎

## Proof of the strict mixture theorem

Suppose to the contrary that \(\mu_\theta=(1-\theta)\mu_0+\theta\mu_1\) is global for some \(0<\theta<1\). Write \(G_0,G_1,G_\theta\) for the three entire inverse functions. Choose a small interval \(I\) occupied by \(\mu_0\). By local finiteness and analyticity, shrink \(I\) so that \(G_0'>0\) there and either \(\mu_1\) has strictly positive analytic density throughout \(I\), or has zero density throughout \(I\). The mixture has positive density on \(I\), so it too is occupied there and \(G_\theta'>0\).

### Case A: both endpoint laws occupy \(I\)

The CDF identity on \(I\) is
\[
\Phi_\sigma(G_\theta)
=(1-\theta)\Phi_\sigma(G_0)+\theta\Phi_\sigma(G_1).
\]
All terms are entire functions of the action variable, so the identity theorem extends it to \(\mathbb C\). Differentiating and canceling the Gaussian normalizing constant gives
\[
G_\theta'e^{-G_\theta^2/(2\sigma^2)}
-(1-\theta)G_0'e^{-G_0^2/(2\sigma^2)}
-\theta G_1'e^{-G_1^2/(2\sigma^2)}=0.
\tag{R4}
\]
Lemmas 1 and 2 imply that either all \(G_i\) are polynomials, or all coincide up to signs. In the latter case their positive derivatives on \(I\) force the same sign, hence \(G_0=G_1=G_\theta\). Property 4 then gives \(\mu_0=\mu_1\), a contradiction.

In the polynomial case all three encoders are affine and all three laws Gaussian. A nontrivial ordinary mixture of two distinct Gaussian laws is not Gaussian. For completeness, compare their moment generating functions: a positive sum of two exponentials of real quadratic polynomials cannot equal one such exponential unless all quadratic and linear coefficients agree, as follows by taking \(s\to\pm\infty\). Thus again the endpoint laws agree.

### Case B: the second endpoint law has zero density on \(I\)

Its CDF is a constant \(c\) there. Thus
\[
\Phi_\sigma(G_\theta)
=(1-\theta)\Phi_\sigma(G_0)+\theta c
\]
extends to an entire identity. Differentiating gives the two-term version of (R4), so \(G_\theta^2-G_0^2\) is polynomial. Lemma 2 says that either both inverse functions are polynomial, or \(G_\theta=\pm G_0\). Positive derivatives on \(I\) rule out the negative sign. The positive sign would give \(\Phi_\sigma(G_0)=c\) on \(I\), contradicting positive density.

If both are polynomial, both are affine with positive slope. Taking the entire CDF identity along the real line to \(-\infty\) gives \(c=0\), whereas taking it to \(+\infty\) gives \(c=1\), again a contradiction.

Both cases are impossible. Every mixture is an admissible law, so \(\mathcal J(\mu_\theta)\ge J^*\); the exclusion of equality proves (R1). ∎

## Scope

This closes the flat-chord alternative from the recovered exact-nonuniqueness taxonomy without a tail-likelihood hypothesis. Any two hypothetical distinct globals have a **strict ordinary-mixture barrier at every interior mixture weight**, including the common-support case. The original nonuniqueness question is still open: two separated equal-depth minima, or a nonlinear continuum whose chords leave the optimizer set, are fully compatible with this theorem. It cannot legitimately be advertised as global uniqueness or selection.

## Finite convex-mixture extension

The same exclusion holds for any finite number of laws:
\[
\boxed{\mu=\sum_{i=1}^n\lambda_i\mu_i,\quad
\lambda_i>0,\quad\sum_i\lambda_i=1,
\quad \mu,\mu_1,\ldots,\mu_n\text{ all matched Bellman laws}
\ \Longrightarrow\ \mu_i=\mu\text{ for every }i.}
\tag{R5}
\]
Consequently every exact global law is an extreme point of the ordinary convex hull of the global optimizer set. If at least two global laws in such a finite mixture differ, the mixture has cost strictly above \(J^*\).

Here and in Lemma 1, finite meromorphic order means Nevanlinna order. The finite-order meromorphic functions form a differential field \(\mathscr F\): addition, multiplication, nonzero division, and differentiation preserve finite order.

**Exponential-group lemma.** Given finite-order entire \(g_1,\ldots,g_n\), place two indices in the same group when \(g_i-g_j\) is a polynomial. In every relation
\(\sum_i a_i e^{g_i}=0\) with \(a_i\in\mathscr F\), the sum over each group vanishes identically.

To prove this, absorb within-group factors \(e^{g_i-g_j}\in\mathscr F\) into the coefficients. It remains to show that exponentials with pairwise nonpolynomial exponent differences are linearly independent over \(\mathscr F\). Otherwise choose a dependence with the fewest nonzero terms, divide by one term, and write
\[
1+\sum_{i=1}^{r-1}B_i e^{\alpha_i}=0.
\]
Differentiation yields a dependence with at most \(r-1\) terms. Minimality forces every coefficient \(B_i'+B_i\alpha_i'\) to vanish. Thus \(B_i e^{\alpha_i}\) is a nonzero constant, and \(e^{\alpha_i}\in\mathscr F\), forcing \(\alpha_i\) polynomial. This contradicts the different-group assumption and proves the lemma.

**Proof of (R5).** Choose an interval occupied by \(\mu\) and shrink it so that every component law is either occupied with strictly positive analytic density throughout that interval, or has zero density throughout. Local finiteness permits this simultaneously for the finitely many laws. Let \(S\) be the nonempty set of occupied components. The analytic continuation of the density identity gives
\[
G'e^{-G^2/(2\sigma^2)}
-\sum_{i\in S}\lambda_iG_i'e^{-G_i^2/(2\sigma^2)}=0.
\]
All \(G_i'\) and \(G'\) are positive on the selected real interval. In the exponential-group lemma, a group lacking the first term would have only strictly negative terms on this interval and could not vanish. Hence every active component belongs to the same exponent group as the mixture, and \(G_i^2-G^2\) is polynomial for every \(i\in S\).

If \(G\) is not polynomial, Lemma 2 and positivity of derivatives give \(G_i=G\) for every \(i\in S\). The inverse function determines the law, so these \(\mu_i\) equal \(\mu\). The displayed density identity then gives \(\sum_{i\in S}\lambda_i=1\). Since all weights are positive, there are no inactive components, and (R5) follows.

If \(G\) is polynomial, it is affine, and \(G_i^2-G^2\) polynomial forces every active \(G_i\) polynomial and therefore affine. The analytically continued density identity is then a finite Gaussian density identity on the whole real line. Integrating it gives \(\sum_{i\in S}\lambda_i=1\), again excluding inactive components. A positive finite mixture of Gaussian laws can itself be Gaussian only if all its components are that Gaussian, proving (R5). ∎

## A related exact local exclusion

**Unnormalized density-germ rigidity.** If two matched Bellman laws have proportional positive densities on a common open occupied interval, they are the same law. In fact, \(f_1=c f_0\), \(c>0\), yields the entire identity
\[
G_1'e^{-G_1^2/(2\sigma^2)}
=cG_0'e^{-G_0^2/(2\sigma^2)}.
\]
The two-term exponential lemma and Lemma 2 force the inverse functions to agree, or both to be affine. The first case gives the same law by convex-envelope reconstruction. In the second case the laws are Gaussian, and proportionality of their analytic densities on an interval extends globally; normalization forces equality. Thus knowing the positive density shape on just one occupied interval, even without its multiplicative weight, uniquely determines a matched law if such a law exists. This excludes a literal relative-weight change that leaves any occupied density shape exactly unchanged. It does not exclude merely asymptotically proportional shapes.

For every nonlinear global optimizer, the analytic density formula on any occupied interval has an entire continuation
\[
\widetilde f(z)=\frac{1}{\sigma\sqrt{2\pi}}
G'(z)e^{-G(z)^2/(2\sigma^2)}.
\]
This continuation has **infinite entire order**. Otherwise \(e^{-G^2/(2\sigma^2)}=\sigma\sqrt{2\pi}\,\widetilde f/G'\) would have finite meromorphic order, hence finite entire order, forcing \(G^2\) to be a polynomial. The entire function \(G\) would then be polynomial and the encoder globally affine, a contradiction.

Consequently no occupied density interval of a nonlinear optimizer can agree exactly with any finite-order entire density expression, including a finite sum of Gaussian densities or an exponential of a polynomial. This is a local analytic exclusion; it does not infer the presence of real gaps. The entire continuation need not be nonnegative outside its occupied interval, so it must not be interpreted as a probability density on the entire real line unless full support has separately been proved.

## Correction to a recovered affine-PbP calculation

In `prior_research/law_space_uniqueness_obstructions_witsenhausen.tex`, equations (6.4)–(6.7) use the wrong posterior gain. For \(T(x)=ax\), the posterior decoder is
\[
h(y)=\frac{25a^2}{1+25a^2}y,
\]
not \(25a/(1+25a^2)\). The correct Bellman fixed-point equation is
\[
a=\frac{K}{K+(1-b)^2},\qquad
b=\frac{25a^2}{1+25a^2}.
\]
At \(K=1/25\), it reduces to
\[
(25a^2-25a+1)(1-a-25a^3)=0.
\]
Thus three positive affine fixed points still exist: \(a_\pm=(5\pm\sqrt{21})/10\) and the unique positive root of \(25a^3+a-1=0\). The former two have exact cost \(24/25\); the middle root is the affine local maximum. None is globally optimal because an explicit nonlinear policy has cost below \(9/20\). The old quintic and its sign-table intervals must not be reused.
