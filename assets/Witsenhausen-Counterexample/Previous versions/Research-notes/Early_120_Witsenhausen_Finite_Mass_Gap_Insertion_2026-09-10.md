# Witsenhausen continuation: a uniform finite-mass gap-insertion theorem

10 September 2026. Canonical parameters: \(K=1/25\), \(\sigma=5\), and unit observation-noise variance.

**Result and status.** This continuation addresses the specific unresolved finite-amplitude calculation at the front of the recovered research record. Under the actual-tail estimates explicitly stated below, inserting any mass up to the entire previously chosen source slice at the posterior-midpoint observation increases the fully rematched, centered original objective. The estimate is uniform in insertion mass, including masses tending arbitrarily quickly to zero. A more precise calculation gives an explicit transition from quadratic decoder response to logarithmic growth of decoder gain per unit inserted mass.

This is a conditional research theorem with a proof supplied here. The conditions are inherited from the retained tail analysis; this note does not independently re-establish that entire analysis. It does not identify the globally optimal encoder, prove symmetry, resolve central branch selection, or provide a globality certificate for a named nonlinear candidate. No claim of external novelty is made.

## 1. Recovered problem and the step being continued

Let \(X\sim N(0,25)\), \(Z\sim N(0,1)\), independently, and let \(U=T(X)\). Write
\[
J(T)=K\mathbb E(T(X)-X)^2+
\mathbb E[U-\mathbb E(U\mid U+Z)]^2.
\]
For an action law \(\mu\), increasing transport gives
\[
\mathcal J(\mu)=K W_2^2(N(0,25),\mu)+\operatorname{mmse}(\mu).
\]
Let
\[
p=\varphi*\mu,\qquad h(y)=\mathbb E_\mu[U\mid U+Z=y],\qquad
R(t)=\mathbb E(t-h(t+Z))^2.
\]
The first action is \(T(x)-x\); \(T\) itself is the controlled-state map.

Assume the reference is centered and simultaneously posterior/Bellman matched. Put
\[
A(t)=Kt^2+R(t),\quad C=A^{**},\quad O=A-C.
\]
For \(F=F_\mu\), \(H=F_\nu\), define
\[
\Psi(v)=-\sigma\varphi(\Phi^{-1}(v)),\qquad
D_\Psi(v,w)=\Psi(w)-\Psi(v)-\Psi'(v)(w-v).
\]
The recovered exact comparison is
\[
\boxed{\mathcal J(\nu)-\mathcal J(\mu)
=\int O\,d\nu+2K\int D_\Psi(F,H)\,dt-I(\varphi*\nu\Vert p).}
\tag{1}
\]
Here
\[
I(q\Vert p)=\int q(y)\left[\partial_y\log\frac{q(y)}{p(y)}\right]^2dy
=\int q(y)(h_\nu(y)-h(y))^2dy.
\]
Thus the last term is the gain from updating the second controller.

The preceding note established, at fixed remote gap \(i\) and then \(\varepsilon\downarrow0\), that the Fisher quadratic coefficient is much larger than the source-CDF quadratic coefficient. It explicitly left open the regime in which \(\varepsilon\) depends on the gap and is comparable to the source-slice mass. Extrapolating that Taylor expansion to such masses is the step examined here.

## 2. Explicit inherited inputs

Indices \(i\) are suppressed in proofs. Constants are independent of sufficiently remote gaps.

Let the actual action gap be \((a,b)\), with source threshold \(c\). Let \(d\) be the preceding owner-band landing action, and set
\[
D=b-d,\qquad z=b-L,\qquad h(z)=\frac{a+b}{2}.
\]
The quantity \(D\) is the spacing between adjacent owner levels; it is not the gap width \(b-a\).

The required inputs are:

1. **Geometry and source mass.** There are fixed positive comparison constants such that
\[
D\asymp b,\quad z-a\asymp b,\quad c\asymp b,\quad b-c\asymp b,\quad
L^2=2\log b+O(1).
\]
Writing \(\rho=\rho_5(c)\), set
\[
E=[c,c+b^{-1}],\quad E'=[c+b^{-1},c+2b^{-1}],\quad r=\Pr(X\in E).
\]
Then
\[
r\asymp \rho/b,\qquad \Pr(X\in E')\asymp r.
\]

2. **Landing of both slices.** The action images of \(E\cup E'\) lie in
\[
[b,b+\eta_b],\qquad \eta_b=O((b^2L)^{-1}).
\]
Let \(\xi\) be the conditional action law on \(E\). Hence \(r\xi\le\mu\).
The controlled map is strictly increasing (up to the choice of values at jumps), so the actions of \(E'\) lie to the right of those of \(E\).

3. **Actual neighboring output components.** Denote their subprobability output densities by \(p_-\) and \(p_+\), with owner levels \(d\) and \(b\). Their action supports are respectively at most \(a\) and at least \(b\). At \(z\),
\[
P:=p_+(z)\asymp \rho/b^2\asymp r/b,\qquad
\kappa_b:=p_-(z)/p_+(z)\in[\kappa_0,\kappa_1]\subset(0,\infty).
\]
For some fixed \(\delta>0\), on \(|y-z|\le\delta b\), the weighted atomization estimates give
\[
\frac{p_\pm'(y)}{p_\pm(y)}
=b_\pm-y+O((b^2L)^{-1}),\qquad b_-=d,\quad b_+=b.
\]
Their conditional posterior means are
\[
h_\pm(y)=b_\pm+O((b^2L)^{-1}).
\]
All other components, including their first two weighted moments, are exponentially small relative to these two owner components on this interval. In particular, uniformly for \(0\le w\le\delta b\),
\[
|h(z+w)-b|\le Cb e^{-(D-o(1))w}+C\eta_b,
\]
\[
|h(z-w)-d|\le Cb e^{-(D-o(1))w}+C\eta_b.
\tag{2}
\]
Polynomial factors multiplying an exponentially small error are absorbed into the displayed errors after reducing the exponent. These are estimates of the actual finite-noise law, not an assumption that its bands are atoms.

4. **Global and landing risk bounds.**
\[
|h(y)|\le C(1+|y|),\qquad
R_\xi:=\int R(u)\,\xi(du)\le Cb/L,\qquad R(b)\le Cb/L.
\tag{3}
\]
The risk bound on the slice follows from the retained landing-risk and local inverse-branch estimates. It is listed explicitly to expose this dependency.

These inputs are supplied in the recovered record by the actual cofinal landing analysis and weighted-band atomization. The present argument uses the two-sided neighborhood in item 3, not merely the pointwise midpoint estimates stated at the front of the earlier gap-insertion note. This is a stronger inherited input than those pointwise estimates alone.

The retained canonical geometry specifies
\[
\eta=5/\sqrt{26},\qquad
(q+\eta)^2(q+1)=25q^2(1+\eta)^2(q-1),\quad q>1.
\]
Numerically,
\[
q\approx1.077293389681204,\qquad D/b\to1-q^{-1}\approx0.071747761957471.
\]
These constants are used only to illustrate the scale; the proof below needs the comparison estimates above.

## 3. Perturbation and main uniform theorem

For every \(0<\varepsilon\le r\), form
\[
\mu_\varepsilon=\mu+\varepsilon(\delta_z-\xi).
\tag{4}
\]
This is a probability law, including at \(\varepsilon=r\). Its increasing Gaussian quantile transport is a feasible deterministic encoder. Write
\[
m=z-\int u\,\xi(du)=-L+O(\eta_b),
\]
and center the competitor:
\[
\widetilde\mu_\varepsilon
=(u\mapsto u-\varepsilon m)_\#\mu_\varepsilon.
\tag{5}
\]
No randomization of the original controller is needed.

**Theorem 1 (uniform finite-mass cost).** Under the inputs in Section 2,
\[
\boxed{
\sup_{0<\varepsilon\le r_i}
\left|
\frac{\mathcal J(\widetilde\mu_{i,\varepsilon})-\mathcal J(\mu)}
{\varepsilon D_i^2}-\frac12
\right|
=O\!\left(\frac{\log b_i}{b_i}\right).
}
\tag{6}
\]
Consequently, for all sufficiently remote gaps and every \(0<\varepsilon\le r_i\),
\[
\mathcal J(\widetilde\mu_{i,\varepsilon})-\mathcal J(\mu)
\ge \frac14\varepsilon D_i^2>0.
\tag{7}
\]
The threshold implicit in “sufficiently remote” is not made numerical here.

The conclusion does not assume global optimality of \(\mu\). It follows from simultaneous matching and the listed tail estimates, so it is not a restatement that deviations from a global optimizer cannot improve its cost.

### 3.1 A deletion estimate valid at the full endpoint

Let \(p_E=r(\varphi*\xi)\), and let \(p_{E'}\) be the output density generated by the second source slice.

For two positive submeasures with ordered action supports, the ratio of their Gaussian output densities is monotone in the observation. Indeed, each log-density derivative equals its conditional mean action minus the observation; the difference of these derivatives has the sign imposed by the support order.

At \(z\), the narrow-slice estimates give
\[
p_E(z)\asymp r\varphi(L),\qquad p_{E'}(z)\asymp r\varphi(L),
\]
while \(p_-(z)\asymp r/b\) and \(\varphi(L)\asymp b^{-1}\).
Thus both \(p_E(z)/p_{E'}(z)\) and \(p_E(z)/p_-(z)\) are uniformly bounded.

For \(y\ge z\), the first ratio can only decrease because \(E'\) has larger actions. For \(y\le z\), the second ratio can only decrease because the preceding owner band has smaller actions. These comparison submeasures are disjoint from \(E\). Therefore, for some \(\gamma>0\),
\[
p_E(y)\le (1-\gamma)p(y)\quad\hbox{for every }y.
\tag{8}
\]
This bound remains valid when the entire slice is removed. If \(v(y)=\varphi(y-z)\), then
\[
q_\varepsilon=p-\varepsilon(\varphi*\xi)+\varepsilon v
\ge \gamma p+\varepsilon v,\qquad 0\le\varepsilon\le r.
\tag{9}
\]

### 3.2 Exact decoder response

Put
\[
n_z(y)=(z-h(y))\varphi(y-z),\qquad
n_\xi(y)=\int(u-h(y))\varphi(y-u)\,\xi(du).
\]
Direct subtraction of posterior numerators gives
\[
h_\varepsilon(y)-h(y)
=\frac{\varepsilon[n_z(y)-n_\xi(y)]}{q_\varepsilon(y)}.
\]
Hence, without a Taylor expansion,
\[
\boxed{
I(q_\varepsilon\Vert p)
=\varepsilon^2\int
\frac{[n_z(y)-n_\xi(y)]^2}
{p(y)+\varepsilon[v(y)-(\varphi*\xi)(y)]}\,dy.
}
\tag{10}
\]

Cauchy–Schwarz inside the conditional \(\xi\) integral, followed by \(p\ge r(\varphi*\xi)\), gives
\[
\int\frac{n_\xi^2}{p}\,dy\le R_\xi/r.
\tag{11}
\]
The pure insertion term obeys
\[
\varepsilon^2\int\frac{n_z^2}{q_\varepsilon}\,dy
\le\varepsilon\int(z-h(y))^2v(y)
\min\!\left\{1,\frac{rv(y)}{\gamma p(y)}\right\}\,dy.
\tag{12}
\]

For \(y=z-u\), \(u\ge0\), all actions of the preceding band are at most \(a\), so
\[
p_-(z-u)\ge p_-(z)\exp((z-a)u-u^2/2).
\]
It follows that
\[
\frac{r\varphi(u)}{\gamma p(z-u)}
\le Cb e^{-cb u}.
\tag{13}
\]
Using the global decoder envelope, the negative-observation half of (12) is at most
\[
C\varepsilon\int_0^\infty(b^2+u^2)\varphi(u)
\min\{1,Cb e^{-cb u}\}\,du
\le C\varepsilon b\log b.
\tag{14}
\]
To verify the last bound, split at \(u_0=\log(Cb)/(cb)\); the first interval contributes \(O(b\log b)\), and the exponential remainder contributes \(O(b)\).

For \(y=z+w\), \(w\ge0\), (2) gives
\[
|z-h(z+w)|\le L+Cb e^{-(D-o(1))w}+C\eta_b
\]
up to \(w=\delta b\). Its Gaussian squared integral is \(O(L^2+b)\). Beyond that point the global envelope gives an exponentially small Gaussian remainder. Thus the positive half of (12) is at most \(C\varepsilon(L^2+b)\).

Combining these estimates, (9), (11), and
\((n_z-n_\xi)^2\le2n_z^2+2n_\xi^2\), yields
\[
\boxed{
0\le I(q_\varepsilon\Vert p)\le C\varepsilon b\log b,
\qquad 0<\varepsilon\le r.
}
\tag{15}
\]
The removal contribution is bounded by \(C\varepsilon^2R_\xi/r\le C\varepsilon b/L\). No constant in (15) depends on \(\varepsilon\).

### 3.3 Source-CDF remainder at finite mass

The CDF difference is
\[
F_{\mu_\varepsilon}-F=\varepsilon\Delta,\qquad
\Delta=F_{\delta_z}-F_\xi.
\]
It is supported on \([z,b+\eta_b]\), lies between zero and one, and equals one on \([z,b)\).

Where \(\Delta(t)\ne0\), the ranks of both CDFs lie between \(\Phi_5(c)\) and \(\Phi_5(c+b^{-1})\). On the image of \(E\), write
\[
F(t)=\Phi_5(c)+r F_\xi(t).
\]
Then
\[
F_{\mu_\varepsilon}(t)
=\Phi_5(c)+\varepsilon+(r-\varepsilon)F_\xi(t),
\]
which proves the asserted rank bound even at \(\varepsilon=r\). On the gap it is immediate.

Since \(\Psi''(v)=1/\rho_5(\Phi_5^{-1}(v))\), and the Gaussian densities on that source interval are comparable to \(\rho\), Taylor's integral remainder gives the nonasymptotic estimate
\[
\boxed{
0\le 2K\int D_\Psi(F,F_{\mu_\varepsilon})\,dt
\le C\varepsilon^2L/\rho.
}
\tag{16}
\]
In particular, its ratio to \(\varepsilon D^2\) is at most \(CL/b^3\), using \(\varepsilon\le r\asymp\rho/b\).

### 3.4 Exact obstacle charge and its leading coefficient

The removed slice is supported on occupied actions, where \(O=0\). Thus
\[
\int O\,d\mu_\varepsilon=\varepsilon O(z).
\tag{17}
\]
Because the supporting affine segment has slope \(2Kc\) and touches at \(b\),
\[
O(z)=R(z)-R(b)+K[(z-c)^2-(b-c)^2].
\tag{18}
\]

The posterior transition estimates (2) permit replacement of \(h(z+Z)\), inside the risk integral only, by \(d\) for \(Z<0\) and \(b\) for \(Z>0\), with an \(O(b)\) risk error. To check this error, integrate the products of the \(O(b)\) residual and the \(O(b e^{-(D-o(1))|Z|})\) mean error; their integral is \(O(b^2/D)=O(b)\). Conditional-band errors and the distant Gaussian tail are smaller.

Therefore
\[
R(z)=\tfrac12(D-L)^2+\tfrac12L^2+O(b).
\tag{19}
\]
Using (3) in (18),
\[
\boxed{O(z)=\frac{D^2}{2}+O(bL).}
\tag{20}
\]
The coefficient involves \(D=b-d\). Replacing it by the action-gap width would give the wrong coefficient.

### 3.5 Centering and completion

For a centered Gaussian source and any law of mean \(\varepsilon m\), translating that law by \(-\varepsilon m\) preserves MMSE and decreases its squared transport cost by \(\varepsilon^2m^2\). This follows directly from shifting its increasing transport and using \(\mathbb EX=0\). Hence
\[
\mathcal J(\widetilde\mu_\varepsilon)
=\mathcal J(\mu_\varepsilon)-K\varepsilon^2m^2.
\tag{21}
\]
Insert (15)–(20) into (1), then use (21):
\[
\mathcal J(\widetilde\mu_\varepsilon)-\mathcal J(\mu)
=\frac{\varepsilon D^2}{2}
+O(\varepsilon bL)
+O(\varepsilon b\log b)
+O(\varepsilon^2L/\rho)
+O(\varepsilon^2L^2).
\]
After division by \(\varepsilon D^2\), the last two errors are at most \(CL/b^3\) and \(CrL^2/b^2\); the dominant error is \(C\log b/b\). This proves (6) and (7).

## 4. A sharper decoder-response law

The preceding elementary bound already proves the cost theorem. The actual neighboring-component estimates also identify the entire transition in decoder response.

Define
\[
\lambda=\frac{\varepsilon\varphi(0)}{P},\qquad
G(\lambda)=\frac{(1+\lambda)\log(1+\lambda)-\lambda}{\lambda}.
\tag{22}
\]
Here \(P=p_+(z)\), the upper owner component's output density at the insertion observation. It is not the complete density \(p(z)\).

**Theorem 2 (uniform response transition).** Under the same inputs,
\[
\boxed{
I(q_{i,\varepsilon}\Vert p)
=\varepsilon D_i\varphi(0)G(\lambda_{i,\varepsilon})[1+o(1)],
\quad 0<\varepsilon\le r_i,
}
\tag{23}
\]
where the relative \(o(1)\) is uniform over that entire mass interval as \(i\to\infty\). In particular, it allows \(\lambda\downarrow0\). This statement concerns the uncentered response; centering of the full cost is handled exactly by (21).

### 4.1 The local integral

Choose a fixed \(c_0>0\) such that \((z-a)/D\ge c_0\) for all sufficiently remote gaps, which follows from Section 2. Fix \(M>\max\{3,3/c_0\}\). Set \(w=y-z\), \(s=Dw\). On
\[
-M\log b\le s\le\tfrac14\log b,
\]
the component estimates yield, uniformly,
\[
p(y)=P(1+t)[1+o(1)],\quad
t=\kappa_b e^{-s},
\]
\[
z-h(y)=D\frac{t}{1+t}[1+o(1)],\qquad
\varphi(w)=\varphi(0)[1+o(1)].
\tag{24}
\]
For the residual approximation, the omitted term \(-L\) is negligible uniformly: the retained leading residual is at least a constant times \(b^{3/4}\). Component-mean errors are smaller. Log-density changes of the upper component are \(O(L\log b/b)\).

The removed slice satisfies \((\varphi*\xi)(z+w)=O(b^{-1})\) on this window. Since
\[
\varepsilon/P=\lambda/\varphi(0),
\]
its contribution to the denominator relative to \(P(1+t+\lambda)\) is \(O(b^{-1})\), uniformly even when \(\lambda\asymp b\). Consequently,
\[
q_\varepsilon(y)=P(1+t+\lambda)[1+o(1)].
\tag{25}
\]

First retain only \(n_z\) in (10). Changing variables from \(s\) to \(t\) gives
\[
\varepsilon^2\int_{\rm window}\frac{n_z^2}{q_\varepsilon}\,dy
=\frac{\varepsilon^2D\varphi(0)^2}{P}[1+o(1)]
\int_{\text{window in }t}
\frac{t}{(1+t)^2(1+t+\lambda)}\,dt.
\tag{26}
\]
The bounds on \(\kappa_b\) make the lower and upper integration endpoints comparable to \(b^{-1/4}\) and \(b^M\).

The full integral is elementary:
\[
\boxed{
\int_0^\infty\frac{t}{(1+t)^2(1+t+\lambda)}\,dt
=\frac{(1+\lambda)\log(1+\lambda)-\lambda}{\lambda^2}
=\frac{G(\lambda)}{\lambda}.
}
\tag{27}
\]
For example, with \(u=1+t\), use
\[
\frac{u-1}{u^2(u+\lambda)}
=\frac{1+\lambda}{\lambda^2}\left(\frac1u-\frac1{u+\lambda}\right)
-\frac1{\lambda u^2}.
\]

### 4.2 Uniform control of the discarded parts

These details are necessary because taking \(\varepsilon\to0\) at fixed \(i\) would not prove (23).

First, \(0<\lambda\le Cb\). The elementary bounds
\[
G(\lambda)\asymp\lambda\quad(0<\lambda\le1),\qquad
G(\lambda)\asymp\log(1+\lambda)\quad(\lambda\ge1)
\tag{28}
\]
will be used only up to \(\lambda=Cb\).

The omitted low-\(t\) portion of (27) is at most
\(Cb^{-1/2}/(1+\lambda)\); its ratio to the whole integral tends uniformly to zero. The omitted high-\(t\) portion is at most \(Cb^{-M}\), with the same conclusion.

For the actual integral to the left of the observation window, (13), with \((z-a)/D\ge c_0>0\), gives an upper bound of order
\[
(\varepsilon^2 b/P)b^{-Mc_0}.
\]
Relative to the scale in (26)–(28), this tends uniformly to zero for \(\lambda\le Cb\). The choice of \(M\) makes the additional factor from \(\lambda\le Cb\) harmless.

For the actual integral to the right of the window, let \(w_0=(\log b)/(4D)\).
When \(0<\lambda\le1\), use \(q_\varepsilon\ge\gamma p_+\) and the exact support inequality
\[
p_+(z+w)\ge P\exp(Lw-w^2/2),\qquad w\ge0.
\]
Together with (2), this bounds the right remainder by
\[
C\varepsilon^2P^{-1}(L+b^{1/2+o(1)}),
\]
which is negligible relative to \(\varepsilon^2D/P\).
When \(\lambda\ge1\), use \(q_\varepsilon\ge\varepsilon\varphi(w)\) instead. The right remainder is bounded by
\[
C\varepsilon(L^2+b^{1/2+o(1)}),
\]
which is negligible relative to \(\varepsilon D G(\lambda)\).
The interval \(w>\delta b\) is controlled by the global decoder envelope and the same upper-band support inequality, giving an exponentially small remainder. Thus these estimates cover the full observation line.

Finally, the removal term has squared weighted norm at most
\[
C\varepsilon^2R_\xi/r\le C\varepsilon^2b/(rL).
\]
Relative to the main scale \(M=\varepsilon D\varphi(0)G(\lambda)\), this is at most
\[
C\frac{\lambda}{bL G(\lambda)}
\le
\begin{cases}
C/(bL),&0<\lambda\le1,\\
C/[L\log(1+b)],&1\le\lambda\le Cb.
\end{cases}
\tag{29}
\]
Both bounds tend to zero. Cauchy–Schwarz makes the insertion/removal cross term negligible as well. Equations (26)–(29) prove (23).

Both theorems therefore use only the explicit inputs in Section 2. The more precise canonical endpoint ratio \((z-a)/D\to\eta\) is consistent with the cutoff argument but is not needed for it.

## 5. Why the earlier quadratic extrapolation fails

The response function satisfies
\[
G(\lambda)=\frac{\lambda}{2}-\frac{\lambda^2}{6}+O(\lambda^3)
\quad(\lambda\downarrow0),
\]
and
\[
G(\lambda)=\log\lambda-1+O((\log\lambda)/\lambda)
\quad(\lambda\to\infty).
\]
Thus (23) becomes
\[
I(q_\varepsilon\Vert p)
\sim\frac{\varepsilon^2D\varphi(0)^2}{2P}
\quad\hbox{when }\varepsilon\ll P,
\tag{30}
\]
and
\[
I(q_\varepsilon\Vert p)
\sim\varepsilon D\varphi(0)
\left(\log\frac{\varepsilon\varphi(0)}{P}-1\right)
\quad\hbox{when }\varepsilon/P\to\infty.
\tag{31}
\]

The scales explain the obstruction:

| Quantity | Order |
|---|---:|
| Upper owner density \(P\) at \(z\) | \(\rho/b^2\) |
| Entire removable source-slice mass \(r\) | \(\rho/b\) |
| Quadratic response coefficient | \(b^3/\rho\) |
| Obstacle per unit inserted mass | \(D^2/2\asymp b^2\) |
| Full-mass decoder gain per unit mass | \(O(b\log b)\) |

Balancing the old quadratic gain against the linear obstacle suggests an insertion mass of order \(\rho/b\). But the quadratic approximation already changes behavior at order \(\rho/b^2\), a factor of \(b\) earlier. At the suggested mass, the exact gain is too small by order \((\log b)/b\).

The earlier unbounded Fisher-to-source-Bregman ratio is compatible with this result. The obstacle was absent from that ratio. Here it is retained exactly.

## 6. Numerical diagnostics and their limits

The scalar integral (27) was checked by independent adaptive quadrature after the substitution \(t=e^s\), at \(\lambda\) from \(10^{-8}\) to \(10^8\). The largest observed relative discrepancy was \(2.6\times10^{-12}\). The proof of (27) is the partial-fraction calculation; the floating-point checks are only arithmetic diagnostics.

A second diagnostic used a genuine two-atom prior with owner separation \(D=(1-q^{-1})b\), \(L=\sqrt{2\log b}\), and fixed posterior odds at \(z\). It evaluated the exact three-atom decoder after insertion, using logarithmic density arithmetic, and compared the response to (23). This is a diagnostic model, not the actual Witsenhausen encoder.

| \(b\) | Ratio at \(\lambda=0.01\) | Ratio at \(\lambda=1\) | Ratio at \(\lambda=0.02b\) |
|---:|---:|---:|---:|
| \(10^3\) | 0.946203 | 0.961927 | 0.981623 |
| \(10^4\) | 0.993579 | 0.995655 | 0.998053 |
| \(10^5\) | 0.999290 | 0.999527 | 0.999747 |
| \(10^6\) | 0.999923 | 0.999949 | 0.999968 |

Each ratio is the evaluated decoder gain divided by the leading expression in (23). Finite Gaussian integration cutoffs were used in these floating-point diagnostics; they are not directed interval certificates and are not used in the theorem.

## 7. What this advances, and what is still missing

The continuation establishes a uniform original-objective calculation that the latest checkpoint explicitly lacked. It supplies the full-denominator estimate at complete slice removal, the finite-mass source-CDF bound, the correct obstacle coefficient, exact centering, and the response transition function.

Its scope is one specified family: remove mass from the first source slice after a remote jump and insert it at that gap's posterior-midpoint observation. It does not treat arbitrary insertion locations, coordinated edits to many bands, changes of the core and tails together, or every competitor law. The cost theorem therefore does not justify reducing global selection to a finite central problem.

The requested exact optimizer remains unselected. In particular, this continuation does not:
- exhibit a fully matched nonlinear whole-line candidate;
- determine the central branch configuration or the two tail phases;
- prove the all-competitor inequality in (1) for any named candidate;
- improve the certified global lower or upper numerical bounds.

The next global proof must establish the sign of (1) for a sufficiently complete competitor class. This note closes the specific proposed negative-tail mechanism rather than substituting it for that global comparison.

## 8. Source and proof provenance

The recovered source was the version-10 record titled “Witsenhausen: directional comparison and the indispensable cost of gap insertion,” stored under the earlier filename Witsenhausen_Scaling_Rigidity_and_Global_Selection_2026-09-08.md. The relevant sections inspected here were:
- the front statement of the original-objective identity and gap-insertion obstruction;
- Appendix 160, weighted band atomization and phase;
- Appendices 170–171, the fixed-gap insertion calculation and its centering audit;
- the retained endpoint and landing formulas reproduced in Appendix 2.

This note leaves that source intact and records its new derivations separately. The record's much longer foundational tail analysis has not been fully independently audited in this continuation. Accordingly, the mathematical claims here are implications of the explicit inputs in Section 2, without claiming an independent verification of those inputs.

The primary-literature check also revisited the [2025 change-of-measure paper](https://arxiv.org/abs/2509.11013), whose abstract discusses coupled person-by-person integral equations, and the [2026 decentralized-control approximation paper](https://arxiv.org/abs/2605.00160). Neither is used as a source for Theorems 1 or 2. No conclusion about external priority follows from this limited check.

