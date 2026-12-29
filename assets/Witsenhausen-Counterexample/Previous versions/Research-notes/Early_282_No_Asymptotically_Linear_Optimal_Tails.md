# Original optimizers cannot have asymptotically linear tails

Status: complete analytic derivation; independent audit requested. This result
concerns the original Gaussian problem, not a finite-source approximation.

Let
\[
 X\sim N(0,\sigma^2),\quad Z\sim N(0,1),\quad K>0,
\qquad
 J(T)=K\mathbb E(T(X)-X)^2+\operatorname{mmse}(T(X)\mid T(X)+Z).
\]
The decoder is reoptimized in the definition of \(J\). For the canonical
problem, \(\sigma^2=25\) and \(K=1/25\).

We prove two statements.

1. If \(\sigma^2>1/4\), every increasing finite-cost encoder that is even a
   local minimum of \(J\) in Gaussian \(L^2\) satisfies
   \[
   \limsup_{x\to+\infty}\frac{T(x)}x\ge1-\frac1{4\sigma^2}.
   \tag{A}
   \]
   The reflected statement holds at negative infinity. The canonical lower
   bound is exactly \(99/100\).
2. At any canonical global optimum, neither one-sided asymptotic slope
   \(\lim_{x\to+\infty}T(x)/x\) nor
   \(\lim_{x\to-\infty}T(x)/x\) exists, for the canonical increasing version.

The second statement rules out eventual affine tails and all other tails
with a limiting linear slope. It does not prove that the optimizer has
infinitely many action gaps or branches. It does not provide an exact
finite-parameter family containing an original optimizer.

## 1. A posterior growth lemma requiring only a second moment

Let \(\rho\) be any probability law with mean \(m\) and variance \(V<\infty\),
and let \(h_\rho(y)=\mathbb E[U\mid U+Z=y]\). Then, for every real \(y\),
\[
 \mathbb E[(U-y)^2\mid U+Z=y]\le (y-m)^2+V,
 \quad
 |h_\rho(y)|\le2|y|+|m|+\sqrt V.                 \tag{1}
\]
Indeed, put \(A_y=\int e^{-(u-y)^2/2}\rho(du)>0\). The posterior
\(\pi_y(du)=e^{-(u-y)^2/2}\rho(du)/A_y\) has finite moments of every order
about \(y\). Nonnegativity of relative entropy gives
\[
 0\le D(\pi_y\Vert\rho)
 =-\tfrac12\mathbb E_{\pi_y}(U-y)^2-\log A_y.
\]
Jensen's inequality gives
\(-2\log A_y\le\mathbb E_\rho(U-y)^2\). Cauchy--Schwarz and the triangle
inequality now give (1). All entropy expressions here are finite: the
posterior quadratic moment is finite and \(A_y>0\).

In particular, normalized restrictions of a fixed finite-second-moment
prior to events of probability tending to one have a common bound
\(|h_\rho(y)|\le2|y|+H\), with \(H\) independent of the restriction.

## 2. Rare-tail surgery, including the stronger threshold

Suppose \(T\) is increasing, \(\mathbb E T(X)^2<\infty\), and
\[
 \ell:=\limsup_{x\to+\infty}T(x)/x<1-\frac1{4\sigma^2}.
\]
Monotonicity implies \(\ell\ge0\). Choose
\[
 \ell<a<1-\frac1{4\sigma^2}.
\]
There is a finite \(C\ge0\) such that
\[
 T(x)\le ax+C\quad(x\ge0),\qquad T(x)\le T(0)\quad(x\le0).       \tag{2}
\]
Choose constants \(b,\gamma\) satisfying
\[
 \sqrt{a^2+\sigma^{-2}}<b<\gamma<2-a.             \tag{3}
\]
Such constants exist, because
\[
 a^2+\sigma^{-2}<(2-a)^2
 \quad\Longleftrightarrow\quad a<1-\frac1{4\sigma^2}.
\]
In particular, \(a<\gamma\), \(a<1\), and
\[
 (\gamma-1)^2<(1-a)^2.                           \tag{4}
\]

For \(R>0\), write \(q_R=\mathbb P(X>R)\), and modify only that source tail:
\[
 T_R(x)=\begin{cases}T(x),&x\le R,\\ \gamma R,&x>R.\end{cases}   \tag{5}
\]
This is increasing for all sufficiently large \(R\), because
\(T(R)\le aR+C<\gamma R\). More importantly, it is an admissible encoder
regardless of this extra property.

### 2.1. The old core can keep its own decoder

Let \(\mu_R\) be the subprobability law of \(T(X)\) on \(X\le R\), and let
\(h_R\) be the Bayes decoder of \(\mu_R/(1-q_R)\). Define the homogeneous
core risk
\[
 M_R=\inf_h\int\!\int (u-h(u+z))^2\phi(z)\,dz\,\mu_R(du).
\]
The original full MMSE is at least \(M_R\), since deleting nonnegative
terms from the objective before minimizing can only decrease its minimum.
By (1), \(|h_R(y)|\le2|y|+H\) for all sufficiently large \(R\), with one
constant \(H\): the normalized core second moments are uniformly bounded.

Use the following explicit decoder for (5):
\[
 g_R(y)=\begin{cases}h_R(y),&y\le bR,\\ \gamma R,&y>bR.\end{cases}
\]
Its squared error is at most \(M_R+F_R+N_R\), where
\[
 F_R=\mathbb E[(T(X)-\gamma R)^2\mathbf1_{\{X\le R,
                                      T(X)+Z>bR\}}],           \tag{6}
\]
\[
 N_R=q_R\mathbb E[(\gamma R-h_R(\gamma R+Z))^2
                        \mathbf1_{\{Z\le-(\gamma-b)R\}}].     \tag{7}
\]
The old core error on \(y>bR\) was discarded in this upper bound. There is
no assumption that the old full decoder remains optimal for the core.

### 2.2. Both classification losses are negligible at the saved-cost scale

By the uniform growth of \(h_R\), Gaussian tail moments give
\[
 N_R\le q_R\operatorname{poly}(R)e^{-(\gamma-b)^2R^2/2}
       =o(q_RR^2).                                             \tag{8}
\]
Here and below \(\operatorname{poly}(R)\) denotes a finite nonnegative
polynomial bound whose coefficients do not depend on \(R\).

For the part of (6) with \(X\le0\), monotonicity implies that the event
requires \(Z>bR-T(0)\). Independence and \(\mathbb E T(X)^2<\infty\) give
\[
 F_R^-\le\bigl(2\mathbb E[T(X)^2;X\le0]+2\gamma^2R^2\bigr)
                  \mathbb P(Z>bR-T(0)).                       \tag{9}
\]
This step does not assume a positive-tail upper bound on negative source
values, and needs no two-sided linear growth hypothesis.

For \(X>0\), (2) and \(T(X)\ge T(0)\) show that
\((T(X)-\gamma R)^2\le C_1(R^2+X^2+1)\), and the event in (6) requires
\(aX+Z>bR-C\). Put \(W=aX+Z\), with variance
\(V_a=1+\sigma^2a^2\). Dropping restrictions on \(X\) gives
\[
 F_R^+\le C_1\mathbb E[(R^2+X^2+1)\mathbf1_{\{W>bR-C\}}].      \tag{10}
\]
The exact conditional second moment is
\[
 \mathbb E[X^2\mid W=w]=\frac{\sigma^2}{V_a}
                         +\frac{\sigma^4a^2}{V_a^2}w^2.
\]
Gaussian zero- and second-tail moments in (10) therefore yield
\[
 F_R^+\le\operatorname{poly}(R)
              \exp\!\left[-\frac{(bR-C)^2}{2V_a}\right].      \tag{11}
\]
This direct conditional-moment estimate preserves the Gaussian exponent;
using an extra Cauchy--Schwarz inequality here would unnecessarily lose it.
By (3), \(b^2/V_a>1/\sigma^2\); also \(b^2>1/\sigma^2\). Since
\[
 q_R\sim\frac{\sigma}{R\sqrt{2\pi}}e^{-R^2/(2\sigma^2)},
\]
(9)--(11) imply \(F_R=o(q_RR^2)\). Together with (8),
\[
 \operatorname{mmse}(T_R(X))-
 \operatorname{mmse}(T(X))\le o(q_RR^2).                       \tag{12}
\]

### 2.3. A strict control saving, and Gaussian-L2 proximity

Conditionally on \(X>R\), \(X/R\to1\) in every fixed finite moment.
Consequently,
\[
 \mathbb E[(\gamma R-X)^2;X>R]
       =\bigl((\gamma-1)^2+o(1)\bigr)q_RR^2.                 \tag{13}
\]
For large \(R\), (2) implies \(X-T(X)\ge(1-a)X-C>0\) on \(X>R\), so
\[
 \mathbb E[(T(X)-X)^2;X>R]
       \ge\bigl((1-a)^2+o(1)\bigr)q_RR^2.                   \tag{14}
\]
Equations (4), (12)--(14) prove
\[
 J(T_R)-J(T)
 \le-K\bigl((1-a)^2-(\gamma-1)^2+o(1)\bigr)q_RR^2<0         \tag{15}
\]
for every sufficiently large \(R\). On the positive tail,
\(T(0)\le T(X)\le aX+C\), and hence
\[
 \|T_R-T\|_{L^2(P_X)}^2=O(q_RR^2)\longrightarrow0.
\]
This proves (A), including its local-minimum version. Applying the same
argument to \(\widetilde T(x)=-T(-x)\) proves the negative-tail statement.

## 3. Posterior asymptotics from a positive limiting encoder slope

We next establish the exact asymptotic information needed for contact
equations. Suppose \(T\) is increasing,
\(|T(x)|\le L|x|+B\), and
\[
 T(x)/x\longrightarrow\alpha>0\qquad(x\to+\infty).
\]
Then, for its full Bayes decoder,
\[
 \frac{h(y)}y\longrightarrow
 \beta:=\frac{\sigma^2\alpha^2}{1+\sigma^2\alpha^2}
 \qquad(y\to+\infty).                                      \tag{16}
\]
No action density or continuity of \(T\) is assumed.

Indeed, work directly in source coordinates. The conditional source law
given \(Y=y\) has a density proportional to
\[
 \exp\!\left[-\frac{x^2}{2\sigma^2}-\frac{(y-T(x))^2}{2}\right].
\]
For \(s=x/y\), define
\[
 I_y(s)=\frac{s^2}{2\sigma^2}
                  +\frac12\left(1-\frac{T(ys)}y\right)^2.
\]
On each compact positive interval bounded away from zero, \(I_y\) converges
uniformly to
\[
 I_\alpha(s)=\frac{s^2}{2\sigma^2}+\frac{(1-\alpha s)^2}{2}.
\]
Its unique minimum on the positive half-line is at
\[
 s_* =\frac{\sigma^2\alpha}{1+\sigma^2\alpha^2}>0,
 \qquad I_* =\frac1{2(1+\sigma^2\alpha^2)}<\frac12.            \tag{17}
\]

For completeness, the following estimates justify the elementary Laplace
argument and its moment passage. On a sufficiently small fixed interval
about \(s_*\), uniform convergence gives a denominator lower bound
\(c_\eta e^{-y^2(I_*+\eta)}\) for every \(\eta>0\) and large \(y\).
For \(s\le0\), monotonicity gives \(T(ys)\le T(0)\), and thus
\(I_y(s)\ge s^2/(2\sigma^2)+(1-T(0)/y)^2/2\), once \(y>T(0)\).
This region has a strictly larger exponential rate than (17). For
\(0<s\le\delta\), the asymptotic slope bound gives
\(T(ys)/y\le(\alpha+\eta)\delta+C_\eta/y\), again giving a rate close to
\(1/2\) when \(\delta\) is small. On any remaining compact interval,
uniform convergence and the unique minimum of \(I_\alpha\) give a strict
rate gap outside any fixed neighborhood of \(s_*\). Finally
\(I_y(s)\ge s^2/(2\sigma^2)\); choosing a sufficiently large compact
interval makes its exterior exponentially negligible, even after
multiplication by \(1+s^2\). These facts prove concentration of \(X/y\)
at \(s_*\) and uniform integrability of its first two moments. The assumed
linear growth and the positive-tail slope limit then imply
\(\mathbb E[T(X)/y\mid Y=y]\to\alpha s_*=\beta\), proving (16).

By (1), \(|h(y)|\le2|y|+H\). Dominated convergence with respect to \(Z\)
therefore gives, for the risk of this fixed decoder,
\[
 r_h(u):=\mathbb E[(u-h(u+Z))^2],\qquad
 \frac{r_h(u)}{u^2}\longrightarrow(1-\beta)^2
                   \quad(u\to+\infty).                     \tag{18}
\]
For example, for \(u\ge1\) the integrand divided by \(u^2\) is bounded
by a constant multiple of \((1+|Z|)^2\), while it converges pointwise to
\((1-\beta)^2\). No derivative asymptotics are used.

## 4. The original contact equation forbids the existence of a tail slope

For a canonical global optimizer, use its increasing best-response version
and its Bayes decoder \(h\). The inherited original-optimizer results give
\(\mathbb E T(X)^2<50\), \(|T(x)|\le2|x|+4.4\), and, for almost every \(x\),
\[
 K(T(x)-x)^2+r_h(T(x))
       \le K(u-x)^2+r_h(u)\qquad\text{for every }u\in\mathbb R. \tag{19}
\]
The full-measure set in (19) can be chosen simultaneously for all actions:
first use a countable dense action set, then continuity of \(r_h\).
Pairwise comparisons in (19) imply that distinct source points in this
set have ordered actions. A monotone version follows. No symmetry or
odd-policy assumption is made.

Suppose a positive-tail limit \(\alpha\) exists. Monotonicity and the growth
bound imply \(0\le\alpha\le2\). Section 2 actually forces
\(\alpha\ge99/100\), so in particular \(\alpha>0\). Apply (16)--(18).
For any fixed \(t>0\), put \(u=tx\) in (19), divide by \(x^2\), and let
\(x\to+\infty\) within its full-measure set. The result is
\[
 K(\alpha-1)^2+(1-\beta)^2\alpha^2
       \le K(t-1)^2+(1-\beta)^2t^2\qquad(t>0).
\]
The right side is a strictly convex quadratic whose unique minimizer is
positive. Hence
\[
 \alpha=\frac{K}{K+(1-\beta)^2}
        =\frac{K}{K+(1+25\alpha^2)^{-2}}<1.                 \tag{20}
\]
Since \(\alpha<1\),
\[
 (1+25\alpha^2)^{-2}>\frac1{676},\qquad
 \alpha<\frac{1/25}{1/25+1/676}
        =\frac{676}{701}<\frac{99}{100}.                   \tag{21}
\]
The last comparison is exact: \(67600<69399\). Equations (A) and (21)
contradict one another. This proves nonexistence of the positive-tail
limit. Reflection proves the negative-tail claim.

These conclusions apply to the canonical increasing representative;
arbitrary modifications of an encoder on a source-null set do not have a
meaningful pointwise asymptotic slope. Equivalently, the conclusion can be
formulated using essential limits and essential limsups.

## 5. Consequences and remaining obstruction

At every original canonical global optimum,
\[
 \limsup_{x\to+\infty}T(x)/x\ge.99,
 \qquad
 \limsup_{x\to-\infty}T(x)/x\ge.99,
\]
and neither corresponding limit exists. In particular, a finite-core
description with an affine or merely asymptotically affine tail cannot
contain an original global optimizer. The obstruction uses the full
global-contact equation of the optimizer, unlike a counterexample lying
only in a moment-constrained feasible class.

This proof gives no uniform finite location for the tail surgeries, no
positive numerical lower bound on the oscillation amplitude of \(T(x)/x\),
and no characterization of the nonconvergent tail. It therefore does not
settle exact finite-parameter closure or global solution of the canonical
problem.

Prior dependencies: the original monotone best-response, moment, and
growth facts used in Section 4 are the inherited facts also recorded in
`Witsenhausen_Round42_Work/tail_closure/Remote_Cluster_Moment_Obstruction.md`
and `Witsenhausen_Round42_Work/posterior_global/Tail_Contact_Check.md`.
Sections 1--3 are proved directly above.
