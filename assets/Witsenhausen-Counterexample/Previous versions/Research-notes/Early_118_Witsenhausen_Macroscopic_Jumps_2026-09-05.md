# Macroscopic jumps in optimal Witsenhausen policies

Research continuation, 5 September 2026. This note gives a proof of a tail-structure theorem for the original scalar Gaussian problem. It does not identify the exact globally minimizing branch, its thresholds, symmetry, or the optimal value. The proof is a new derivation in this research session; no claim of worldwide priority or external peer review is made.

## Statement

Let
\[
X\sim N(0,\sigma^2),\qquad Z\sim N(0,1),\qquad
J(T,h)=\mathbb E\{k^2(X-T(X))^2+(T(X)-h(T(X)+Z))^2\}.
\]
Write \(K=k^2\). Assume
\[
\boxed{\sigma>1,\qquad 0<k\le 1-\sigma^{-1}.}
\tag{1}
\]
This includes the canonical parameters \(\sigma=5,k=1/5\). The region (1) is sufficient; no sharp phase boundary is claimed.

**Tail-jump theorem.** There are constants \(L>1\), \(\eta>0\), and \(R_0<\infty\), depending only on \(k,\sigma\), such that every globally optimal monotone controlled-state map \(T\), at every \(R\ge R_0\), has a jump at some source location \(x\in[R/L,LR]\) satisfying
\[
\boxed{T(x+)-T(x-)\ge\eta R.}
\tag{2}
\]
The same assertion holds on the negative tail, with \(|x|\) in that annulus.

Thus every optimizer has infinitely many jumps in each tail. Their heights are unbounded, and a cofinal collection has heights bounded below by a positive fraction of its source locations. The number of jumps up to radius \(R\) is at least of logarithmic order. The constants in this proof are existential, not explicit.

This is not a prescribed geometric quantizer: it gives neither a common ratio for adjacent thresholds nor the locations or shapes of the analytic branches between them. It does not say that every jump has macroscopic size. The actual first control is \(u_1(x)=T(x)-x\), so it has exactly the same jumps as \(T\).

## 1. Structural and uniform bounds

For a matched decoder let
\[
\mu=T_\#\gamma_\sigma,\quad p=\varphi*\mu,\quad
h(y)=\mathbb E[U\mid U+Z=y],\quad U\sim\mu,
\]
\[
R_h(t)=\mathbb E[t-h(t+Z)]^2,\quad
A(t)=Kt^2+R_h(t),\quad C=A^{**}.
\]
Here \(A^{**}\) is the lower convex envelope on the whole real line. The Bellman and monotone-transport identities are
\[
T(x)\in\arg\min_t\{K(x-t)^2+R_h(t)\},
\tag{3}
\]
\[
F_\mu(t)=\Phi_\sigma(H(t)),\qquad H(t)=\frac{C'(t)}{2K},
\tag{4}
\]
\[
V(x):=\min_t\{K(x-t)^2+R_h(t)\}
=Kx^2-C^*(2Kx).
\tag{5}
\]
The convex envelope is differentiable. At occupied actions it agrees with \(A\); across an action gap it is the chord between endpoint contacts. These facts also follow directly from (3): the quadratic crossing inequality orders minimizers, and the derivative of the smooth function \(A\) fixes their source threshold. A corner of its convex envelope cannot occur at a smooth contact, or inside an affine gap.

The usual structural result gives a strictly increasing optimal representative with analytic inverse branches. See Wu and Verdú, [Witsenhausen's Counterexample: a View from Optimal Transport Theory](https://collaborate.princeton.edu/en/publications/witsenhausens-counterexample-a-view-from-optimal-transport-theory/). The argument below needs the Bellman/CDF identities and contact properties, rather than any assumed tail skeleton.

All bounds in this section are common to all optimizers at fixed parameters. The feasible policy \(T=h=0\) gives \(J^*\le K\sigma^2\), hence
\[
\mathbb E U^2\le4\sigma^2.
\]
Choose \(a\ge1\) with \(\mu([-a,a])\ge1/2\), uniformly. Then
\[
p(y)\ge\frac1{2\sqrt{2\pi}}e^{-(|y|+a)^2/2}.
\]
For \(|u|>4(|y|+a+1)\), comparison with this lower bound gives
\(\varphi(y-u)/p(y)\le2e^{-u^2/4}\). Splitting the conditional second moment inside and outside that interval yields
\[
\mathbb E[U^2\mid Y=y]
\le16(|y|+a+1)^2+8/e
\le32y^2+32(a+1)^2+8/e.
\tag{6}
\]
In particular \(|h(y)|\le B_h(1+|y|)\), and
\[
R_h(t)\le66t^2+B_R.
\tag{7}
\]
Bellman comparison with \(t=Kx/(K+66)\) therefore gives
\[
K(x-T(x))^2\le V(x)
\le\frac{66K}{K+66}x^2+B_R.
\]
Consequently there are common \(0<\alpha<\beta<\infty\) and \(B<\infty\) such that
\[
\alpha x-B\le T(x)\le\beta x+B\quad(x\ge0),
\tag{8}
\]
with reflected inequalities for negative \(x\). One may take
\(\alpha=1-\sqrt{66/(K+66)}\) and
\(\beta=1+\sqrt{66/(K+66)}<2\), enlarging \(B\).

Also
\[
Kt^2\le C(t)\le A(t)\le(K+66)t^2+B_R.
\tag{9}
\]
These inequalities will supply both compactness and convergence of the Bellman values.

## 2. What failure of the theorem would imply

Suppose (2) were false. For each integer \(n\ge2\) choose an optimizer \((T_n,h_n)\) and \(r_n\ge n^2\) for which every jump in
\([r_n/n,nr_n]\) has height less than \(r_n/n\).

The contact sets of the scaled potentials then become dense on every compact subinterval of \((0,\infty)\). To see this, an action gap containing \(r_nt\), for \(t\in[a_0,b_0]\subset(0,\infty)\), occurs at a source threshold \(x\) satisfying, by (8),
\[
\frac{r_na_0-B}{\beta}\le x\le\frac{r_nb_0+B}{\alpha}.
\]
For large \(n\), this lies in \([r_n/n,nr_n]\). The gap has length less than \(r_n/n\), and one of its contact endpoints is within that distance of the action in question. Thus
\[
\sup_{t\in[a_0,b_0]}
\operatorname{dist}\left(t,r_n^{-1}\{A_n=C_n\}\right)\longrightarrow0.
\tag{10}
\]
It suffices to show that no sequence of exact optimizers and diverging scales can satisfy (10).

## 3. Compact limits and the exact global comparison

To distinguish scaled objects, put
\[
\mathcal C_n(t)=C_n(r_nt)/r_n^2,\quad
F_n(y)=\frac{y^2}{2}+\frac{\log p_n(r_ny)}{r_n^2},\quad
P_n(y)=\frac{y^2}{2}-F_n(y).
\]
Both \(\mathcal C_n\) and \(F_n\) are convex. Their derivatives are
\[
\mathcal C_n'(t)=2K H_n(r_nt)/r_n,
\qquad F_n'(y)=h_n(r_ny)/r_n.
\]
Use (6), (8), and (9) to pass to locally uniform subsequential limits
\[
\mathcal C_n\to\mathcal C\quad\hbox{on }\mathbb R,
\qquad F_n\to F\quad\hbox{on }[0,\infty).
\]
Both limits vanish at zero, and \(\mathcal C\ge Kt^2\). Write
\(P(y)=y^2/2-F(y)\).

There are constants \(d,D>0\) such that
\[
dy^2\le F(y)\le Dy^2\quad(y>0).
\tag{11}
\]
For completeness, choose
\[
\delta=\min\{(4\beta)^{-1},\alpha/(\alpha^2+\sigma^{-2})\}.
\]
Restrict the source integral for \(p_n(r_ny)\) to a small relative interval near \(\delta r_ny\). The bounds (8), followed by shrinking that interval, give
\[
P(y)\le\left[\frac{\delta^2}{2\sigma^2}
+\frac{(1-\alpha\delta)^2}{2}\right]y^2
\le(1/2-\alpha\delta/2)y^2.
\]
This proves the lower bound in (11); the upper follows already from \(p_n\le(2\pi)^{-1/2}\). Convexity implies every one-sided derivative of \(F\) at \(y>0\) is between \(dy\) and \(4Dy\).

Quadratic coercivity in (9) and local uniform convergence imply local uniform convergence of the conjugates. Thus
\[
V_n(r_nx)/r_n^2\longrightarrow
\mathcal V(x):=Kx^2-\mathcal C^*(2Kx).
\tag{12}
\]
No convergence of a selected encoder at a jump is needed for this assertion.

**Remote-insertion inequality.** For any \(x,v>0\),
\[
\boxed{P(v)>\frac{x^2}{2\sigma^2}\quad\Longrightarrow\quad
K(v-x)^2\ge\mathcal V(x).}
\tag{13}
\]
Indeed, replace the original actions on the source slice
\([r_nx,r_nx+1/r_n]\) by the constant \(r_nv\). Its probability \(m_n\) has exponential rate \(x^2/(2\sigma^2)\). Patch the decoder to that same constant on a fixed observation window around \(r_nv\). Local uniform convergence of \(P_n\) makes the old output mass there exponentially smaller than \(m_n\). The conditional second-moment bound (6) controls the loss imposed on the unchanged inputs. Outside the window, the inserted inputs have normalized error bounded by a common Gaussian tail moment. First send \(n\) to infinity and then increase the window. The original slice cost, divided by \(m_nr_n^2\), tends to \(\mathcal V(x)\) by (12), proving (13).

This is a joint encoder/decoder deviation and uses unrestricted global optimality. It is not a person-by-person or infinitesimal test.

## 4. Contact density forces a continuous squared residual

At every differentiability point \(t>0\) of the convex function \(F\), let
\(m(t)=F'(t)\). Convergence of derivatives of convex functions implies
\[
\frac{h_n(r_nt_n)}{r_n}\longrightarrow m(t)
\quad\hbox{whenever }t_n\to t.
\]
The linear bound (6) permits dominated convergence in the Gaussian noise integral, so
\[
\frac{R_{h_n}(r_nt_n)}{r_n^2}\longrightarrow(t-m(t))^2.
\tag{14}
\]
Choose contact points \(t_n\to t\) using (10). Since \(A_n=C_n\) there,
\[
\mathcal C(t)=Kt^2+(t-F'(t))^2
\tag{15}
\]
at every differentiability point of \(F\). Hence the squared residual has the continuous extension
\(Q(t)=\mathcal C(t)-Kt^2\ge0\).

The residual itself could initially change sign across a posterior transition. The next step rules that out using (13); assuming its continuity would skip the central issue.

## 5. Balanced posterior transitions are globally impossible

Suppose \(F\) is not differentiable at \(y_0>0\). Put
\[
a=F'_-(y_0),\qquad b=F'_+(y_0),\qquad d_0=b-a>0.
\]
By (11), \(0<a<b<\infty\). Taking limits in (15) from the two sides gives
\[
(y_0-a)^2=(y_0-b)^2=Q(y_0).
\]
Therefore
\[
y_0=(a+b)/2,\qquad Q(y_0)=d_0^2/4.
\tag{16}
\]
This is precisely the balanced transition that a squared-residual argument alone cannot exclude.

Set \(j_0=P(y_0)-d_0^2/8\). For a fixed closed interval
\([t_1,t_2]\subset(a,b)\), the exact posterior change of measure at observation \(r_ny_0\) gives
\[
\mu_n(r_n[t_1,t_2])
\le\sqrt{2\pi}\,p_n(r_ny_0)
\exp\left\{\frac{r_n^2}{2}
\max_{u\in[t_1,t_2]}(y_0-u)^2\right\}.
\]
Its exponential rate is at least \(j_0+\varepsilon\), for some \(\varepsilon>0\).

In contrast, the right tail beyond \(r_nt_2\) has rate at most \(j_0\). Here are the concentration details needed for that assertion. At a differentiability point \(y\) of \(F\), exponential tilting gives
\[
\mathbb E[e^{r_n^2\lambda U/r_n}\mid Y=r_ny]
=e^{r_n^2(F_n(y+\lambda)-F_n(y))}.
\]
The differentiability of \(F\) and the Chernoff bound show that the posterior of \(U/r_n\) concentrates exponentially in every neighborhood of \(F'(y)\). In defining a local prior rate, first take the scale limit at a fixed action-neighborhood radius, and then let that radius decrease to zero. Changing back to the prior gives the local rate
\[
P(y)-\frac{(y-F'(y))^2}{2}.
\tag{17}
\]
Choose differentiability points \(y\downarrow y_0\) from the right. Their posterior means tend to \(b>t_2\), and the local rates (17) tend to \(j_0\). This supplies the claimed right-tail lower probability bound.

It follows that the mass between \(r_nt_1\) and \(r_nt_2\) is exponentially negligible compared with the tail beyond \(r_nt_2\). At differentiability points of \(\mathcal C\), the CDF identity (4) and Gaussian tail asymptotics give
\[
-r_n^{-2}\log\mu_n([r_nt,\infty))
\longrightarrow\frac1{2\sigma^2}
\left(\frac{\mathcal C'(t)}{2K}\right)^2.
\tag{18}
\]
The derivative is positive on the interval, by the inverse form of (8). Thus (18) is the same for every pair of such points in \((a,b)\). Convexity proves that \(\mathcal C\) is affine there, of slope \(2Kc\), where
\[
c>0,\qquad c^2/(2\sigma^2)\le j_0.
\tag{19}
\]

Now \(y_0\in(a,b)\), so the affine supporting line and (16) imply
\[
\mathcal V(c)
=K(c-y_0)^2+Q(y_0)
=K(c-y_0)^2+d_0^2/4.
\]
But
\[
P(y_0)=j_0+d_0^2/8>c^2/(2\sigma^2).
\]
Apply the global comparison (13) with source \(c\) and inserted action \(y_0\). It says
\(K(c-y_0)^2\ge K(c-y_0)^2+d_0^2/4\), a contradiction.

Therefore \(F\) is differentiable throughout \((0,\infty)\). Its derivative \(m\) is continuous and nondecreasing. By (11), it takes every positive action value. In particular (15) now holds everywhere, with continuous \(q(y)=y-m(y)\).

## 6. Recovering the true rate, including thin occupied bridges

For every \(u>0\), choose \(y>0\) with \(m(y)=u\). The Chernoff argument just used gives posterior concentration and the exact local prior rate
\[
j(u)=P(y)-(y-u)^2/2.
\tag{20}
\]
The expression is constant if several \(y\)'s have the same mean. Equivalently,
\[
\Gamma(u):=j(u)+u^2/2=F^*(u),\qquad
m(y)=u\ \Longleftrightarrow\ y\in\partial\Gamma(u).
\tag{21}
\]
Thus \(j\) is finite, locally Lipschitz, and semiconvex. Local probabilities and (8) imply \(j(u)\ge u^2/(2\sigma^2\beta^2)>0\). The lower quadratic bound for \(F\) gives \(j(u)\to0\) as \(u\downarrow0\). Finite covers and the Gaussian tail bound give
\[
-r_n^{-2}\log\mu_n([r_nt,\infty))
\longrightarrow j_*(t):=\inf_{u\ge t}j(u).
\tag{22}
\]
Continuity and coercivity make \(j_*\) continuous. Comparing (22) with (18) implies \(\mathcal C\in C^1\) and
\[
g(t):=\frac{\mathcal C'(t)}{2K}
=\sqrt{2\sigma^2j_*(t)}.
\tag{23}
\]

In fact \(j\) is nondecreasing. Otherwise it has an interior local maximum \(u_*\), strictly higher than a later value. A semiconvex function at a local maximum is differentiable with derivative zero. Conjugacy (21) then gives \(m(u_*)=u_*\), so \(q(u_*)=0\). But \(j_*\) is constant in a neighborhood of that maximum. By (23), \(g\) is constant there, and
\[
(q^2)'=2K(g-t)
\]
makes \(q^2\) a strictly concave quadratic with an interior zero. This contradicts its nonnegativity. Consequently
\[
j_*=j,\qquad j(t)=g(t)^2/(2\sigma^2).
\tag{24}
\]
This step proves, rather than assumes, equality of the local rate and the Gaussian tail-CDF rate. Exponentially small occupied mass was not discarded.

Monotonicity of \(j\) and posterior conjugacy imply \(m(y)\le y\), hence \(q\ge0\). Indeed an action \(u>y\) loses to \(u=y\) in minimizing \(j(u)+(y-u)^2/2\).

There are no positive zeros of \(q\). If \(q(u)=0\), the supporting inequality for \(\Gamma\) gives
\[
j(t)-j(u)\ge-(t-u)^2/2.
\]
For \(t<u\), monotonicity supplies the opposite bound zero. Since \((q^2)'(u)=0\), equation (23) gives \(g(u)=u\). Thus
\(g(u-s)=u+O(s^2)\) and \((q^2)'(u-s)=2Ks+O(s^2)\). Integrating up to the zero at \(u\) would make \(q^2(u-s)<0\). Therefore \(q>0\).

Now \(q\in C^1\), \(m=y-q\in C^1\), and
\[
g(t)=t+\frac{q(t)q'(t)}K.
\tag{25}
\]
The function \(g\) is locally Lipschitz. At almost every action \(t\), conjugacy gives
\[
y=t+\frac{g(t)g'(t)}{\sigma^2},\qquad
m(y)=t,\qquad
P(y)=\frac{g(t)^2}{2\sigma^2}+\frac{q(y)^2}{2}.
\tag{26}
\]
In particular \(g'>0\) almost everywhere, because \(q(y)>0\). It is a continuous strictly increasing map onto the positive halfline. Flat intervals of \(m\) are permitted.

## 7. A logarithmic-average contradiction

The value \(\mathcal V(x)\) is positive for every \(x>0\): its coercive minimum can vanish only at action \(t=x\), which would require \(q(x)=0\). Equation (13), with inserted action \(v=x\), therefore yields
\[
P(x)\le x^2/(2\sigma^2).
\tag{27}
\]
For an action \(t>0\), put
\[
w(t)=g(t)+\sqrt{(g(t)-t)^2+q(t)^2/K}.
\]
The supporting line at \(t\) gives
\(\mathcal V(g(t))=K(g(t)-t)^2+q(t)^2\). If
\(P(w(t))>g(t)^2/(2\sigma^2)\), inserting a slightly smaller action than \(w(t)\) in (13) would strictly improve that value. Hence
\[
P(w(t))\le g(t)^2/(2\sigma^2).
\tag{28}
\]

Define \(v(y)=q(y)/y\), \(r(t)=g(t)/t\). Conjugacy (20), (24), and (27) give
\[
0<v\le\sigma^{-1}<1,
\qquad 0<r\le(1-\sigma^{-1})^{-1}.
\tag{29}
\]
At almost every action, the observation in (26) has rate strictly greater than \(g(t)^2/(2\sigma^2)\). Since \(P'=q>0\), comparison with (28), followed by (25), gives
\[
\left(g^2-\frac{\sigma^2}{K}q^2\right)'
\ge\frac{2\sigma^2}{k}q\sqrt{1+q'^2/K}
\ge\frac{2\sigma^2}{k}q.
\tag{30}
\]

Let \(\langle f\rangle_S=S^{-1}\int_0^S f(e^\tau)\,d\tau\). Any fixed positive starting radius gives the same bounded-boundary estimates. Integrate (30) against \(dt/t^2\), then integrate its left side by parts and divide by \(2S\). Using (29) to bound endpoints gives
\[
\langle r^2\rangle_S
\ge\frac{\sigma^2}{K}\langle v^2\rangle_S
+\frac{\sigma^2}{k}\langle v\rangle_S+O(S^{-1}).
\tag{31}
\]

On the other hand, (26) gives \((g^2)'(z)=2\sigma^2q(y)\) at almost every action \(z=m(y)\). Integration by parts followed by this monotone change of variables yields
\[
\langle r^2\rangle_S
=\sigma^2\left\langle\frac{v}{1-v}\right\rangle_S+O(S^{-1})
\le\frac{\sigma^2}{1-\sigma^{-1}}\langle v\rangle_S+O(S^{-1}).
\tag{32}
\]
Here are the details of the correction term. Since \(z=y(1-v)\),
\[
d\log z=\left(1-\frac{\dot v}{1-v}\right)d\log y,
\qquad
\frac{v\dot v}{(1-v)^2}
=\frac{d}{d\log y}\left[\frac1{1-v}+\log(1-v)\right].
\]
This is a bounded endpoint contribution by (29); the logarithmic integration endpoints move by at most \(|\log(1-\sigma^{-1})|\). The map \(m\) is locally Lipschitz and nondecreasing. Its flat intervals contribute zero under \(dz=m'(y)dy\); their image values form a countable null set. More generally, the one-dimensional area formula handles its entire derivative-zero set. Thus no strictly positive lower bound on \(m'\) is assumed.

Combining (31) and (32) and using (1) forces
\(\langle v^2\rangle_S\to0\). This also holds at equality in (1). Cauchy--Schwarz then gives \(\langle v\rangle_S\to0\), and (32) gives \(\langle r^2\rangle_S\to0\).

Finally (25) implies
\[
r=1+K^{-1}(v^2+v\dot v),\qquad
\langle r\rangle_S=1+K^{-1}\langle v^2\rangle_S+O(S^{-1})\longrightarrow1.
\]
This contradicts \(\langle r^2\rangle_S\ge\langle r\rangle_S^2\).

The contact-density sequence (10) is impossible. The contradiction construction in Section 2 therefore proves the uniform tail-jump theorem (2). Reflection proves the other tail.

## 8. Quadratic posterior-variance peaks and narrow decoder transitions

The jump theorem has an immediate stronger consequence for the second controller. There are common constants \(L_h>1,c_h>0,R_1<\infty\) such that every optimizer and every \(R\ge R_1\) admit an observation \(y\in[R/L_h,L_hR]\) with
\[
\boxed{h'(y)=\operatorname{Var}(U\mid Y=y)\ge c_h R^2.}
\tag{33}
\]
The same holds on the negative tail. Together with (6), this shows quadratic-order posterior-variance peaks along a cofinal sequence, rather than merely an unbounded derivative.

Here is the exact gap inequality. If \((a,b)\) is a gap of the controlled-state law, then for every observation
\(\mathbb E[(U-a)(U-b)\mid Y=y]\ge0\). Consequently, whenever \(a<h(y)<b\),
\[
h'(y)\ge(h(y)-a)(b-h(y)).
\tag{34}
\]
The posterior mean is continuous, strictly increasing, and takes every real value, since the prior is unbounded in both directions. At the observation where \(h(y)=(a+b)/2\), equation (34) gives \(h'(y)\ge(b-a)^2/4\).

The observation and source scales are comparable uniformly. The upper bound on \(h\) is (6). For its lower bound, the same source-slice argument used for (11), with a source interval of fixed width, gives
\[
y^2/2+\log p(y)\ge d y^2-B_1y-B_2\quad(y>0).
\]
Convexity of this log partition function, whose derivative is \(h\), implies \(h(y)\ge dy-B_3\) for large \(y\). Thus the observation producing the midpoint of a gap at source location \(x\) is between positive constant multiples of \(x\), up to fixed additive constants. Applying (34) to the gap supplied by (2) proves (33).

Moreover, if \(d_1=b-a\) and \(y_-<y_+\) are defined by
\[
h(y_-)=a+d_1/4,\qquad h(y_+)=a+3d_1/4,
\]
integration of (34) gives
\[
\boxed{y_+-y_-\le\frac{2\log3}{d_1},\qquad
h(y_+)-h(y_-)=\frac{d_1}{2}.}
\tag{35}
\]
Thus the macroscopic gaps force decoder changes of order \(R\) on observation intervals of width at most a constant times \(R^{-1}\). These are exact posterior inequalities, with no assumed two-point approximation to the posterior.

## 9. What is settled by this argument, and what is still missing

At the canonical parameters the eventually continuous, persistently oscillating encoder-tail alternative is excluded by this proof. The exact encoder must have infinitely many literal jumps, with a macroscopic jump in every sufficiently broad multiplicative source window. Combined with the analytic inverse-branch theorem, this gives a necessary infinite-branch structure, with genuinely empty action gaps rather than merely extremely low-density bridges.

The proof does not select one member of that structure as the global optimizer. It does not prove oddness, uniqueness, explicit threshold ratios, exact branch formulas, or an effective modulus for computing a selected exact policy. Previously established certified finite-policy approximations can approximate the optimal value; that does not fill the exact-selection gap.

The decisive new step is Section 5. A balanced limiting posterior transition would leave the squared residual continuous, but would also make the Bellman envelope affine across the two corresponding action values. At their midpoint, a new signal is exponentially distinguishable and strictly lowers the team cost. This is why the balanced-transition loophole cannot be retained under asymptotically dense Bellman contacts.

This working theorem should be examined as a proof, not treated as an externally validated publication. In particular, its key assertions are the contact-density reduction, the two exponential probability comparisons in Section 5, and their use with the exact Bellman value in (13). No universal geometric skeleton or microscopic ownership assumption from earlier retracted arguments is used.
