# Reflection geometry, the exact parity barrier, and why symmetrization does not select the nonlinear optimum

Write

\[
\mathcal J_{k,\sigma}(\mu)
=k^2W_2^2(\gamma_\sigma,\mu)+\operatorname{mmse}(\mu),
\qquad
\operatorname{mmse}(\mu)=\operatorname{mmse}(U\mid U+Z),
\]

where \(U\sim\mu\), \(Z\sim N(0,1)\), independently.

## 1. Exact quantile polarization

Let \(Q\) be the quantile of \(\mu\in\mathcal P_2(\mathbb R)\), and let

\[
\mu^-:=(-\operatorname{Id})_\#\mu,
\qquad Q^-(u)=-Q(1-u).
\]

Set

\[
Q_{\rm o}(u)=\frac{Q(u)-Q(1-u)}2,\qquad
Q_{\rm e}(u)=\frac{Q(u)+Q(1-u)}2.
\]

Both \(Q\) and \(Q^-\) are nondecreasing, hence
\(Q_{\rm o}=(Q+Q^-)/2\) is nondecreasing and is the quantile of
a symmetric law \(\mu^{\rm o}\). Moreover,
\[
Q=Q_{\rm o}+Q_{\rm e},\qquad Q^-=Q_{\rm o}-Q_{\rm e}.
\]

The source quantile \(Q_\sigma(u)=\sigma\Phi^{-1}(u)\) and
\(Q_{\rm o}-Q_\sigma\) are antisymmetric under \(u\mapsto1-u\),
whereas \(Q_{\rm e}\) is symmetric. Orthogonality in \(L^2(0,1)\)
gives

\[
\boxed{
W_2^2(\gamma_\sigma,\mu)
=W_2^2(\gamma_\sigma,\mu^{\rm o})
+\frac14W_2^2(\mu,\mu^-).}
\tag{1.1}
\]

More generally, let \(\mu_t\) be the displacement geodesic with quantile
\[
Q_t=(1-t)Q+tQ^-=Q_{\rm o}+(1-2t)Q_{\rm e}.
\]
Then
\[
\boxed{
W_2^2(\gamma_\sigma,\mu_t)
=W_2^2(\gamma_\sigma,\mu)
-t(1-t)W_2^2(\mu,\mu^-).}
\tag{1.2}
\]

Consequently,
\[
\boxed{
\mathcal J(\mu^{\rm o})-\mathcal J(\mu)
=\operatorname{mmse}(\mu^{\rm o})-\operatorname{mmse}(\mu)
-\frac{k^2}{4}W_2^2(\mu,\mu^-).}
\tag{1.3}
\]

If \(\mu\) is globally optimal, then for every \(0\le t\le1\),
\[
\boxed{
\operatorname{mmse}(\mu_t)-\operatorname{mmse}(\mu)
\ge k^2t(1-t)W_2^2(\mu,\mu^-).}
\tag{1.4}
\]
Thus an asymmetric optimum can occur only as an endpoint of a
reflection double well: the MMSE must rise along the reflection geodesic
by at least the exact quadratic transport saving.

## 2. What uniqueness would imply

Translation does not change MMSE. If \(m=\int t\,\mu(dt)\), translating
\(\mu\) by \(-m\) lowers \(W_2^2(\gamma_\sigma,\mu)\) by exactly \(m^2\).
Thus every global law is centered.

Reflection preserves \(\mathcal J\). Therefore:

- if the global law is unique, it is symmetric;
- its monotone transport from \(\gamma_\sigma\) is odd almost everywhere;
- its output density is even, its posterior-mean decoder is odd, and its
  canonical Schrödinger potential is even;
- if a global law is asymmetric, its distinct reflection is also global.

This is a dichotomy, not a proof of uniqueness or oddness.

## 3. Ordinary mixture symmetrization

Let
\[
\bar\mu=\frac12(\mu+\mu^-),\qquad
p=\varphi*\mu,\qquad \bar p=\frac12(p+p^-).
\]
Convexity of transport cost and Fisher information gives
\[
W_2^2(\gamma_\sigma,\bar\mu)\le W_2^2(\gamma_\sigma,\mu),
\qquad
\operatorname{mmse}(\bar\mu)\ge\operatorname{mmse}(\mu).
\]
Both inequalities are strict when \(\mu\ne\mu^-\). Strictness of the
first follows because the optimal quadratic coupling from the atomless
Gaussian source is deterministic, whereas the average of the two
distinct optimal couplings to \(\mu\) and \(\mu^-\) is not. Strictness
of the second follows from strict Fisher convexity and injectivity of
Gaussian deconvolution.

The MMSE penalty has the exact form
\[
\boxed{
\operatorname{mmse}(\bar\mu)-\operatorname{mmse}(\mu)
=\frac12\operatorname{FI}(p\Vert\bar p)
+\frac12\operatorname{FI}(p^-\Vert\bar p).}
\tag{3.1}
\]
Thus an asymmetric global law necessarily obeys
\[
\frac12\operatorname{FI}(p\Vert\bar p)
+\frac12\operatorname{FI}(p^-\Vert\bar p)
\ge
k^2\!\left[W_2^2(\gamma_\sigma,\mu)
-W_2^2(\gamma_\sigma,\bar\mu)\right].
\tag{3.2}
\]

## 4. Rigorous canonical counterexample

Take
\[
(k,\sigma)=(0.2,5),\qquad
\mu=\frac15\delta_{-24/5}+\frac45\delta_{6/5}.
\tag{4.1}
\]
This law is centered. Both standard symmetric replacements have strictly
larger cost.

We use one elementary estimation bound. If a finite alphabet has minimum
spacing \(d\), posterior probabilities \(\pi_i(y)\), posterior maximum
\(M(y)\), and posterior MAP error \(e(y)=1-M(y)\), then
\[
\operatorname{Var}(U\mid Y=y)
=\sum_{i<j}\pi_i(y)\pi_j(y)(u_i-u_j)^2
\ge d^2M(y)e(y).
\tag{4.2}
\]
For a binary alphabet of spacing \(d\), MMSE is at most the hard-MAP
risk \(d^2P_{\rm e}^{\rm MAP}\).

For (4.1), the MAP boundary is
\[
t_b=-\frac{54/5+\log4}{6},
\]
and
\[
P_{ {\rm e},b}
=\frac15\bar\Phi(t_b+24/5)
+\frac45\Phi(t_b-6/5)
=0.001055718099\ldots.
\]
Thus
\[
\operatorname{mmse}(\mu)\le36P_{ {\rm e},b}<0.038006.
\tag{4.3}
\]

### 4.1 Displacement midpoint

The symmetric displacement midpoint is
\[
\nu=\mu^{\rm o}
=\frac15\delta_{-3}+\frac35\delta_0+\frac15\delta_3.
\]
Its positive MAP boundary is
\[
c_3=\frac{9/2+\log3}{3},
\]
so
\[
P_{ {\rm e},3}
=\frac35\,2\bar\Phi(c_3)
+\frac25\Phi(c_3-3)
=0.08858372365\ldots.
\]
Here \(d=3\) and \(M(y)\ge1/3\). Therefore
\[
\operatorname{mmse}(\nu)\ge3P_{ {\rm e},3}>0.265751.
\tag{4.4}
\]
The exact transport saving from (1.1) is
\[
W_2^2(\gamma_5,\mu)-W_2^2(\gamma_5,\nu)
=\frac{54}{25}=2.16.
\]
Combining (4.3)--(4.4),
\[
\boxed{
\mathcal J_{0.2,5}(\nu)-\mathcal J_{0.2,5}(\mu)>0.1413.}
\tag{4.5}
\]
Thus \(\mathcal J\) is not displacement convex even along a reflection
geodesic.

### 4.2 Arithmetic reflection mixture

Let
\[
\bar\mu
=\frac1{10}\delta_{-24/5}
+\frac25\delta_{-6/5}
+\frac25\delta_{6/5}
+\frac1{10}\delta_{24/5}.
\]
Its positive MAP boundary is
\[
c_4=\frac{54/5+\log4}{18/5},
\]
and
\[
P_{ {\rm e},4}
=\frac45\left[\Phi(-6/5)+\bar\Phi(c_4-6/5)\right]
+\frac15\Phi(c_4-24/5)
=0.1193181241\ldots.
\tag{4.6}
\]

Its posterior maximum is uniformly larger than \(0.49\). By symmetry
take \(y\ge0\). On \(0\le y\le c_4\), the component at \(6/5\) is
largest, and the sum of the other likelihoods divided by it is
\[
e^{-12y/5}
+\frac14e^{18y/5-54/5}
+\frac14e^{-6y-54/5}.
\]
This is convex on \([0,c_4]\), and its endpoint values are below
\(1.001\). On \(y\ge c_4\), the component at \(24/5\) is largest and
the analogous ratio is
\[
4e^{-18y/5+54/5}
+4e^{-6y+54/5}
+e^{-48y/5},
\]
which is decreasing and is below \(1.001\) at \(c_4\). Hence
\(M(y)>1/2.001>0.49\) everywhere. Since \(d=12/5\), (4.2) gives
\[
\operatorname{mmse}(\bar\mu)
\ge0.49\left(\frac{12}{5}\right)^2P_{ {\rm e},4}
>0.336763.
\tag{4.7}
\]

Let \(a=-\Phi^{-1}(1/5)\), \(b=\Phi^{-1}(9/10)\). Direct quantile
integration gives
\[
W_2^2(\gamma_5,\mu)-W_2^2(\gamma_5,\bar\mu)
=72\varphi(b)+24\varphi(0)-60\varphi(a)
=5.412779404\ldots.
\tag{4.8}
\]
Equations (4.3), (4.7), and (4.8) yield
\[
\boxed{
\mathcal J_{0.2,5}(\bar\mu)-\mathcal J_{0.2,5}(\mu)>0.0822.}
\tag{4.9}
\]
Thus ordinary mixture symmetrization also raises the objective.

The decimals above are outward-rounded enclosures of explicit
expressions in \(\Phi,\varphi,\log\), and the margins are much larger
than the enclosure errors. The companion verification script reproduces
every constant at high precision and checks the conservative margins.

## 5. Smooth atomless persistence

Let \(\mu_\varepsilon=\mu*\gamma_\varepsilon\). It has a positive
analytic density and its monotone transport from \(\gamma_5\) is
strictly increasing. As \(\varepsilon\downarrow0\),
\(\mu_\varepsilon\to\mu\) in \(W_2\). Reflection mixing commutes with
this convolution, and the reflection-displacement midpoints converge
in \(W_2\) to \(\nu\).

The map \(\eta\mapsto\operatorname{mmse}(\eta)\) is continuous in
\(W_2\). Indeed, write \(\operatorname{mmse}=1-I(\varphi*\eta)\).
Under an \(L^2\) coupling, smoothed densities and first derivatives
converge uniformly on compact sets, while
\[
\int_{|y|>R}p_\eta(y)|s_\eta(y)|^2dy
\le \mathbb E[Z^2\mathbf1_{\{|U+Z|>R\}}]
\]
is uniformly small on \(W_2\)-compact sets. Thus the Fisher
informations converge. Both strict inequalities (4.5) and (4.9)
therefore persist for all sufficiently small \(\varepsilon>0\).

Hence neither displacement convexity nor mixture symmetrization can
force symmetry even on positive analytic atomless laws with strictly
increasing transports.

## 6. Reflection also saturates the Fisher-slack identity tautologically

Let \(T\) be any self-consistent fixed-decoder best response, not
necessarily a global optimum. Put
\[
T^-(x)=-T(-x),\qquad p^-=\varphi*(T^-_\#\gamma_\sigma).
\]
The original team objective is reflection invariant, so
\(\mathcal J(T^-)=\mathcal J(T)\). The universal slack identity therefore
specializes to the equality
\[
\boxed{
\mathbb E\,\delta_X^p(T^-(X))
=\operatorname{FI}(p^-\Vert p).}
\tag{6.1}
\]
This is not an equality-rigidity signature of global optimality. It is
automatic. Directly, the expected first-stage difference vanishes by
reflection, while the projection identity gives
\[
\int R_p\,d(T^-_\#\gamma_\sigma)
=\operatorname{mmse}(T^-_\#\gamma_\sigma)
+\operatorname{FI}(p^-\Vert p)
=\operatorname{mmse}(T_\#\gamma_\sigma)
+\operatorname{FI}(p^-\Vert p).
\]
Thus applying the exact slack certificate to the reflected competitor
cannot force \(p=p^-\): it is saturated even by an asymmetric,
suboptimal self-consistent candidate.

More generally, if two self-consistent candidates have the same team
cost, each candidate's slack identity is saturated by the other. The
two resulting equalities do not produce a strict monotonicity relation;
their decoder-risk terms reduce to the corresponding relative Fisher
projection identities.

## 7. The dual reflection segment has an exact inward slope

There is also an optimizer-specific obstruction in the
Schrödinger--Bellman dual. Let \(p\) be an output density, let
\[
q_p=-4\frac{(\sqrt p)''}{\sqrt p},
\]
and write \(p^-(y)=p(-y)\), \(q_p^-(y)=q_p(-y)=q_{p^-}(y)\).
The Fisher ground-state identity gives, for every other smooth positive
density \(r\),
\[
I(r)-\int r q_p
=\operatorname{FI}(r\Vert p).
\tag{7.1}
\]
Taking \(r=p\) and the potential \(q_{p^-}\), and using
\(I(p^-)=I(p)\), yields
\[
\boxed{
\int p\,(q_p^- -q_p)
=-\operatorname{FI}(p\Vert p^-).}
\tag{7.2}
\]

For a maximizing potential \(q_p\), its Bellman selector is unique
outside a Gaussian-null set, so the directional derivative of the dual
functional is
\[
D\mathcal B(q_p)[r]=\int p\,r.
\]
Consequently,
\[
\boxed{
D\mathcal B(q_p)[q_p^- -q_p]
=-\operatorname{FI}(p\Vert p^-)<0}
\tag{7.3}
\]
whenever \(p\) is asymmetric. The reflected endpoint has the analogous
strict inward slope. Hence, if an asymmetric maximizing potential
exists, the reflection segment
\[
t\longmapsto\mathcal B((1-t)q_p+tq_p^-)
\]
is a symmetric convex curve with equal maximal endpoint values and
strictly decreasing inward derivative at either endpoint. Averaging the
two potentials moves toward a dual valley, not toward another maximizer.

Thus even the canonical-potential structure and the exact dual
first-variation formula reinforce the same reflection-double-well
geometry; they do not force an even maximizing potential.

## 8. Consequence

Uniqueness would imply odd/even structure, but uniqueness cannot be
obtained from reflection invariance, displacement convexity, quantile
odd projection, arithmetic reflection mixing, or separate convexity of
Fisher information and transport. The canonical objective has a
quantitatively certified reflection-double-well obstruction in the
smooth atomless class. Any nonlinear uniqueness or oddness theorem
must use an optimizer-specific global property beyond these mechanisms.
