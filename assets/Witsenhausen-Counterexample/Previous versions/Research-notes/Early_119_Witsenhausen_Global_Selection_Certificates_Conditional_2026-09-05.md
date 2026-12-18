# Conditional routes toward exact Witsenhausen policy selection

Research continuation, 5 September 2026.

This companion preserves calculations aimed at selecting an exact global policy. The sufficient certificate in Part I has not been verified on any specified canonical neighborhood. Part II requires explicit microscopic concentration and ownership assumptions. Part III proves a local structural statement and supplies a nonglobal example showing why those local conditions do not imply global selection. None of these parts identifies the canonical optimizer.

The historical unconditional geometric-cycle assertion remains retracted. Its symbol q_* in Part II denotes an additional hypothesized cycle; it is unrelated to the rigorously derived tail-bound constant q_sigma in the companion unconditional note.

## Part I. A sufficient isolation certificate and its missing estimate

Research continuation, 5 September 2026. This note does not establish the certificate for the canonical optimizer. Its purpose is to state a genuinely sufficient estimate in coordinates that accommodate both moving thresholds and analytic branches, and to identify quantitatively why a macroscopic-gap theorem does not establish that estimate.

Let \(X\sim N(0,\sigma^2)\), \(K=k^2>0\). For a controlled-state law \(\mu\), write
\[
\mathcal E(\mu)=K W_2^2(\gamma_\sigma,\mu)+1-I(p_\mu),
\qquad p_\mu=\varphi*\mu.
\]
Here \(\varphi\) is the standard Gaussian density. The canonical parameters are \(K=1/25,\sigma=5\). Let \(F\) denote the CDF of \(\mu\), \(H=\Phi_\sigma^{-1}\circ F\), and \(s=p_\mu'/p_\mu\).

### 1. Exact Hessian in CDF coordinates

For another law \(\nu\), let \(D=F_\nu-F_\mu\), \(F_\tau=F_\mu+\tau D\), and \(\mu_\tau=(1-\tau)\mu+\tau\nu\). Thus this is an ordinary mixture path of laws, not a displacement path. Put \(p_\tau=\varphi*\mu_\tau\), \(s_\tau=p_\tau'/p_\tau\), and \(H_\tau=\Phi_\sigma^{-1}\circ F_\tau\).

The Gaussian source gives the exact transport formula
\[
W_2^2(\gamma_\sigma,\mu)
=\sigma^2+\int t^2\,d\mu(t)
-2\sigma\int_{\mathbb R}\varphi(\Phi^{-1}(F(t)))\,dt.                 \tag{1}
\]
Indeed, the monotone coupling has
\(\mathbb E[XU]=\sigma\int\varphi(\Phi^{-1}(F(t)))\,dt\), by integrating the Gaussian upper-tail first moment across the action thresholds. Since the second moment is linear along the mixture path, differentiating (1) twice gives
\[
\frac{d^2}{d\tau^2}W_2^2(\gamma_\sigma,\mu_\tau)
=2\int\frac{D(t)^2}{\varphi_\sigma(H_\tau(t))}\,dt.                 \tag{2}
\]

Integration by parts gives
\[
\dot p(y)=\int\varphi'(y-t)D(t)\,dt,
\qquad
\dot p'(y)=\int\varphi''(y-t)D(t)\,dt.
\]
Direct differentiation of \(I(p)=\int p'^2/p\) gives
\[
\frac{d^2}{d\tau^2}I(p_\tau)
=2\int\frac{(\dot p'-s_\tau\dot p)^2}{p_\tau}\,dy.
\]
Consequently
\[
\boxed{\frac{d^2}{d\tau^2}\mathcal E(\mu_\tau)
=2K\int\frac{D(t)^2}{\varphi_\sigma(H_\tau(t))}\,dt
-2\int\frac{\left[\int\{\varphi''(y-t)-s_\tau(y)\varphi'(y-t)\}D(t)\,dt\right]^2}{p_\tau(y)}\,dy.}       \tag{3}
\]

For compactly supported CDF differences these identities follow directly by domination. They extend to laws in the envelope class below by truncation, or by differentiating first on compact subintervals of \(0<\tau<1\). On such subintervals, \(p_\tau\) dominates a fixed positive multiple of each endpoint density, so the Fisher Hessian is integrable using \(I(p_\mu),I(p_\nu)\le1\). The Gaussian CDF tails similarly dominate the transport Hessian. At the initial endpoint it suffices that the candidate is a matched Bellman law with a two-sided linear inverse envelope; this makes its first variation finite for the competitors considered here.

Unlike a parametrization by moving branch boundaries, (3) has no singularity caused solely by the presence of a literal jump. On an action gap, \(F\) and \(H\) are constant, and a threshold-mass variation is represented by a constant \(D\) on that gap.

### 2. A genuine sufficient local isolation theorem

Let \(\mathcal U\) be a convex set of CDFs, containing a matched Bellman law \(\mu\). Assume their monotone Gaussian transports satisfy a common bound
\[
|T(x)|\le\beta |x|+B,\qquad \beta>0,\ B\ge0.
\tag{4}
\]
Define
\[
w(t)=\sigma\sqrt{2\pi}\exp\!\left(\frac{(|t|-B)_+^2}{2\beta^2\sigma^2}\right),
\qquad M_w=\int\frac{t^2}{w(t)}\,dt<\infty.
\tag{5}
\]
Writing \(a=\beta\sigma\), the constant is explicit:
\[
M_w=\frac{2}{\sigma\sqrt{2\pi}}
\left[\frac{B^3}{3}+\sqrt{\frac\pi2}(a^3+B^2a)+2Ba^2\right].
\tag{6}
\]

**Sufficient estimate.** Suppose there exists \(\varepsilon>0\) such that, for every \(\nu\in\mathcal U\) and almost every \(\tau\in(0,1)\),
\[
\int\frac{\left[\int\{\varphi''(y-t)-s_\tau(y)\varphi'(y-t)\}D(t)\,dt\right]^2}{p_\tau(y)}\,dy
\le(1-\varepsilon)K\int\frac{D(t)^2}{\varphi_\sigma(H_\tau(t))}\,dt.
\tag{7}
\]
Then
\[
\boxed{\mathcal E(\nu)-\mathcal E(\mu)
\ge\varepsilon K\int w(t)D(t)^2\,dt
\ge\frac{\varepsilon K}{16M_w}W_2(\mu,\nu)^4.}                 \tag{8}
\]
In particular, \(\mu\) is the unique minimum in \(\mathcal U\), and (8) is an explicit modulus for recovering its policy in \(L^2(\gamma_\sigma)\) from cost accuracy, provided membership in \(\mathcal U\) is already certified.

**Proof.** A monotone transport satisfying (4) has \(T(0)\in[-B,B]\). For \(t>B\), \(T(X)>t\) implies \(X>(t-B)/\beta\); the reflected statement holds for \(t<-B\). Therefore every CDF in \(\mathcal U\), and every mixture segment, satisfies
\[
\frac1{\varphi_\sigma(H_\tau(t))}\ge w(t).
\]
By (3) and (7), the second derivative is at least
\(2\varepsilon K\int wD^2\). The first directional derivative at \(\mu\) is nonnegative: the Bayes decoder is matched, and its fixed-decoder objective is globally minimized by the Bellman encoder. Integrating the second derivative on \([0,1]\) proves the first inequality in (8).

For the second inequality, for any real \(a,b\),
\[
(a-b)^2\le4\int_{\min(a,b)}^{\max(a,b)}|t|\,dt.
\]
Integrating over the quantile coupling gives
\[
W_2(\mu,\nu)^2\le4\int|t|\,|D(t)|\,dt
\le4\sqrt{M_w}\left(\int wD^2\right)^{1/2}.
\]
Squaring proves (8). \(\square\)

A stronger, linear-operator version of (7) is a norm bound on the kernel
\[
\mathsf C_\tau(y,t)
=\sqrt{\frac{\varphi_\sigma(H_\tau(t))}{Kp_\tau(y)}}
\{\varphi''(y-t)-s_\tau(y)\varphi'(y-t)\}.
\tag{9}
\]
A uniform bound \(\|\mathsf C_\tau\|_{L^2(dt)\to L^2(dy)}^2\le1-\varepsilon\) implies (7). It is stronger than necessary because not every signed function is an admissible CDF direction. It is nevertheless a real sufficient certificate, not a stationarity equation. To make it verifiable, one must enclose the compact part of this operator and prove an effective bound on its tail part and on their interaction.

There is also a **candidate-free version**. Suppose \(\mathcal U\) is a specified nonempty compact convex set of CDFs and (7) holds along every segment between members of \(\mathcal U\). Then \(\mathcal E\) has a unique constrained minimizer \(\mu_{\mathcal U}\), and (8) holds with that minimizer even before it has been specified. Indeed, (3) gives strong convexity in the weighted CDF distance. A constrained minimizer has nonnegative one-sided derivatives along feasible segments, which is the only first-variation fact used in the proof. If \(\mathcal U\) is effectively compact in \(W_2\), its objective can be evaluated effectively, and the constants are computable, then a constrained policy of cost at most \(\delta\) above the constrained minimum has distance at most
\[
W_2(\nu,\mu_{\mathcal U})\le
\left(\frac{16M_w\delta}{\varepsilon K}\right)^{1/4}.
\]
Consequently finite global optimization over \(\mathcal U\) computes the uniquely selected exact constrained policy with an explicit Cauchy modulus. This implication uses the spectral certificate; effective compactness and a computable value alone do not supply it.

**Global promotion.** If a independently certified number \(\Delta>0\) satisfies
\[
\inf_{\nu\notin\mathcal U}\mathcal E(\nu)\ge\mathcal E(\mu)+\Delta,
\tag{10}
\]
over a class known to contain every global law, then (8) and (10) establish that \(\mu\) is the unique global law. Conversely, neither (7) nor (10) has been established for a specified canonical candidate. This note does not claim to have produced such a candidate or certificate.

In the candidate-free version, it suffices instead to give a feasible incumbent \(\nu_0\in\mathcal U\) and to certify \(\inf_{\nu\notin\mathcal U}\mathcal E(\nu)>\mathcal E(\nu_0)\). Then every global law lies in \(\mathcal U\), so its uniquely computable constrained minimum is the unique global law. The unresolved task is constructing a canonical neighborhood for which these strict inequalities can actually be proved.

### 3. Why an \(L^2\) quadratic-growth certificate is inappropriate at a jump

Suppose a matched global encoder has a jump at source \(x_0\), with left and right actions \(a<b\) and \(d=b-a\). For \(\delta>0\), replace its action by \(a\) on \([x_0,x_0+\delta]\), leaving the rest unchanged, and rematch the decoder. This is an admissible monotone competitor, although it has a short constant segment.

If \(V(x)=\inf_t\{K(x-t)^2+R_h(t)\}\), the old-decoder excess cost on this interval is
\[
\int_{x_0}^{x_0+\delta}\{K(x-a)^2+R_h(a)-V(x)\}\varphi_\sigma(x)\,dx.
\]
The integrand in braces vanishes at \(x_0\) and has derivative
\(2K(T(x)-a)\) almost everywhere. Consequently
\[
0\le\mathcal E(\mu_\delta)-\mathcal E(\mu)
\le Kd\varphi_\sigma(x_0)\delta^2+o(\delta^2),
\]
while
\[
\|T_\delta-T\|_{L^2(\gamma_\sigma)}^2
=d^2\varphi_\sigma(x_0)\delta+o(\delta).
\tag{11}
\]
Thus no lower growth estimate \(c\|T_\delta-T\|_2^q\), with fixed \(c>0\) and \(q<4\), can hold in a neighborhood of an optimizer with a jump. The fourth power in (8) is consistent with this exact threshold geometry; a quadratic \(L^2\) isolation argument is not.

This observation does not establish (8). In particular, a vanishing threshold Hessian could make actual growth even flatter than fourth order.

### 4. Macroscopic separation does not control the missing weighted spectral gap

The following exact rare-transition example isolates a microscopic quantity that is invisible to leading macroscopic gap geometry. It is not a Bellman-matched Witsenhausen optimizer and is not a counterexample to uniqueness. It shows why macroscopic gap size by itself cannot supply the norm estimate needed in Section 2.

Fix a large Gaussian source threshold \(x\), let
\[
\epsilon_x=1-\Phi_\sigma(x),\qquad w_x=1-\epsilon_x,
\]
and consider a two-point controlled-state law with probabilities \(w_x,\epsilon_x\) at actions \(a,b\), with gap \(d=b-a>0\). Translation is immaterial; one can take \(a=-\epsilon_xd,b=w_xd\) to center the law.

Let
\[
p(y)=w_x\varphi(y-a)+\epsilon_x\varphi(y-b),
\quad Q_x=\int p(y)\left[\frac{d}{dy}\frac{\varphi(y-a)-\varphi(y-b)}{p(y)}\right]^2dy.
\]
For a perturbation of the lower mass, the transport Hessian coefficient is
\(Kd/\varphi_\sigma(x)\), while the Fisher coefficient is \(Q_x\). The normalized ratio is therefore
\[
\lambda_x=\frac{\varphi_\sigma(x)Q_x}{Kd}.                  \tag{12}
\]

Let \(y_0\) be the observation where the two posterior weights are equal, and set \(L=y_0-b\). Exactly,
\[
L=\frac{\log(w_x/\epsilon_x)}{d}-\frac d2.
\tag{13}
\]
With \(z=d(y-y_0)\), the lower posterior probability is
\(\pi(z)=(1+e^z)^{-1}\), and direct differentiation yields
\[
Q_x=\frac{d\varphi(L)}{w_x^2\epsilon_x}
\int_{\mathbb R}\frac{e^z}{(1+e^z)^3}
\exp\!\left(-\frac{Lz}{d}-\frac{z^2}{2d^2}\right)dz.                 \tag{14}
\]
If \(d\to\infty\) and \(L/d\to0\), the integral tends to \(1/2\). For example, when \(|L|/d\le1/2\), the integrand is dominated by the integrable function \(e^{|z|/2}e^z/(1+e^z)^3\). Gaussian Mills asymptotics then give
\[
\boxed{\lambda_x\sim\frac{x\varphi(L)}{2K\sigma^2}.}                 \tag{15}
\]

For any prescribed \(\lambda>0\), choose, for sufficiently large \(x\),
\[
L_x=\sqrt{2\log\frac{x}{2K\sigma^2\lambda\sqrt{2\pi}}},
\qquad
d_x=\sqrt{L_x^2+2\log(w_x/\epsilon_x)}-L_x.
\tag{16}
\]
Then (13) holds exactly and
\[
d_x\sim x/\sigma,\qquad L_x/d_x\to0,\qquad\lambda_x\to\lambda.
\tag{17}
\]
Hence the identical leading macroscopic relation \(d_x/x\to1/\sigma\) is compatible with every limiting normalized curvature ratio, including ratios arbitrarily close to one from below. The correction of order \(\sqrt{\log x}\), and especially its smaller constant-order refinement through \(\varphi(L_x)\), controls stability.

Even exponentially small interaction between distinct far-separated gaps would not by itself give a strict uniform operator gap: each individual gap may already have normalized diagonal ratio tending to one. In the actual Witsenhausen problem, excluding that behavior requires a quantitative posterior-matching estimate at each transition, in addition to macroscopic separation.

### 5. Precisely what would close this route

The sufficient route is now explicit:

1. Specify a matched canonical candidate and a neighborhood \(\mathcal U\).
2. Prove (7), or an adequate active-direction refinement with the Bellman obstacle term retained, uniformly in the neighborhood. A finite core calculation must be accompanied by a strict tail estimate, not merely decay of interaction between separate gaps.
3. Certify (10), the global cost margin outside the neighborhood.

Step 2 would supply an effective fourth-power policy isolation modulus. Step 3 would select the global branch. Neither follows from the new macroscopic-jump geometry. The concrete missing tail information is a uniform separation of the normalized transition and band response operator from one; formula (15) exhibits the transition-depth scale on which that separation must be decided.


## Part II. Conditional microscopic matching at a switch

Research calculation, 5 September 2026. Every narrow-well, two-owner, and critical-cycle hypothesis below is an additional assumption. None is asserted to follow from the macroscopic-jump theorem. In particular, the previously retracted unconditional geometric-tail claim is not reinstated.

The result is that, **within an explicitly specified two-well slope-branch regime**, first-order Bellman matching determines the Gaussian transition depth through its constant-order term. The normalized switch curvature then need not approach one. Under the further critical-cycle assumption, it approaches
\[
\lambda_* =\frac{q_*^2}{(q_*+\eta)(q_*+1)}<1,
\qquad \eta=(1+K)^{-1/2}.
\tag{1}
\]
At the canonical parameters this is about \(0.27\). This is a conditional switch-diagonal result, not yet a contraction theorem for all tail branch modes.

### 1. Geometry and exact Bellman equations

Consider a sequence of actual matched Bellman jumps at source thresholds \(x_n\to\infty\), with left and right action limits \(a_n<b_n\). Let \(c_n<a_n\) be the preceding posterior well. Write
\[
D_n=b_n-c_n,\qquad d_n=b_n-a_n.
\]
Assume \(D_n\asymp x_n\), \(b_n=O(x_n)\), and that the relevant posterior transition is at
\[
y_n=b_n-L_n,\qquad L_n\to\infty,\quad L_n/D_n\to0.
\tag{2}
\]
The distinction between \(a_n\) and \(c_n\) is essential. The left action is on a continuous slope branch above the preceding decoder well. Treating both jump endpoints as the two posterior atoms gives the wrong Bellman geometry.

For the matched decoder \(h_n\), let
\[
R_n(t)=\mathbb E(t-h_n(t+Z))^2.
\]
At a genuine Bellman jump, smoothness of \(R_n\) gives the exact endpoint equations
\[
2K(a_n-x_n)+R_n'(a_n)=0,
\qquad
2K(b_n-x_n)+R_n'(b_n)=0,
\tag{3}
\]
and exact equality of the two Bellman values:
\[
K(x_n-a_n)^2+R_n(a_n)
=K(x_n-b_n)^2+R_n(b_n).
\tag{4}
\]

### 2. Two distinct microscopic concentration hypotheses

The first-order calculation and the switch Fisher integral probe different scales. Both need control.

#### A. Gaussian endpoint scale \(1/L_n\)

On the left branch assume
\[
R_n(a_n)=(a_n-c_n)^2+o(D_n^2),
\qquad R_n'(a_n)=2(a_n-c_n)+o(D_n).
\tag{5}
\]
These express posterior ownership by the preceding well near the left action.

For the right endpoint, set
\[
q_n(v)=\frac{b_n-h_n(b_n-L_n+v/L_n)}{D_n},
\quad w_n(v)=\exp\left(v-\frac{v^2}{2L_n^2}\right).
\]
Assume the following weighted endpoint limits:
\[
\int w_n(v)q_n(v)\,dv\to1,\qquad
\int w_n(v)q_n(v)^2\,dv\to1,
\qquad
\int \frac{|v|}{L_n^2}w_n(v)q_n(v)^2\,dv\to0.
\tag{6}
\]
These are explicit tail-tightness requirements, not merely local convergence of the decoder. They hold for the exact two-point logistic decoder because
\(q_n(v)=(1+\exp(D_nv/L_n))^{-1}\), and they remain valid under an approximation whose errors vanish in the displayed weighted norms. Pointwise convergence alone is not enough.

Since \(z=-L_n+v/L_n\), (6) gives
\[
R_n(b_n)=\frac{D_n^2\varphi(L_n)}{L_n}(1+o(1)).
\tag{7}
\]
Differentiating the Gaussian convolution without differentiating the decoder gives the exact identity
\[
R_n'(b_n)=2\mathbb E[b_n-h_n(b_n+Z)]
+\mathbb E[Z(b_n-h_n(b_n+Z))^2].
\]
The same substitution and (6) therefore give
\[
R_n'(b_n)
=\frac{2D_n\varphi(L_n)}{L_n}(1+o(1))
-D_n^2\varphi(L_n)(1+o(1))
=-D_n^2\varphi(L_n)(1+o(1)).
\tag{8}
\]
In particular \(R_n(b_n)=o(D_n^2)\).

#### B. Posterior transition scale \(1/D_n\)

Let \(m_n\) denote the mass of the new narrow well and assume
\[
m_n\sim\overline\Phi_\sigma(x_n).
\tag{9}
\]
Assume, locally uniformly for real \(z\),
\[
\frac{p_n(y_n+z/D_n)}{m_n\varphi(L_n)}\longrightarrow 1+e^{-z},
\qquad
\frac{s_n(y_n+z/D_n)}{D_n}
\longrightarrow-\frac1{1+e^z},
\tag{10}
\]
where \(s_n=p_n'/p_n\).

Finally, require tightness of the switch-response norm on this scale. With
\[
Q_n=\int p_n(y)\left[\frac{d}{dy}
\frac{\varphi(y-a_n)-\varphi(y-b_n)}{p_n(y)}\right]^2dy,
\]
the precise condition is
\[
\lim_{M\to\infty}\limsup_{n\to\infty}
\frac{m_n}{D_n\varphi(L_n)}
\int_{|D_n(y-y_n)|>M}p_n(y)
\left[\frac{d}{dy}
\frac{\varphi(y-a_n)-\varphi(y-b_n)}{p_n(y)}\right]^2dy=0.
\tag{11}
\]
This condition rules out an additional response contribution elsewhere, for example from a smooth posterior ancestor. It cannot be omitted from a proof based only on (10).

### 3. First-order matching pins the depth

From (3) and (5),
\[
a_n=\frac{Kx_n+c_n}{K+1}+o(D_n).
\tag{12}
\]
Substitution into (4), using (7), gives
\[
\frac{K}{K+1}(x_n-c_n)^2
=K(x_n-b_n)^2+o(D_n^2).
\]
Equation (8) and the right equation in (3) imply \(b_n>x_n\) eventually. The ordering \(c_n<a_n\) and (12), together with the preceding equality, select the other positive distance. Thus
\[
x_n-c_n=\frac{D_n}{1+\eta}+o(D_n),
\qquad b_n-x_n=\frac{\eta D_n}{1+\eta}+o(D_n),
\tag{13}
\]
and
\[
a_n-c_n=(1-\eta)D_n+o(D_n),
\qquad d_n=\eta D_n+o(D_n).
\tag{14}
\]

The right endpoint stationarity equation now gives the nontrivial microscopic consequence
\[
\boxed{D_n\varphi(L_n)\longrightarrow
\frac{2K\eta}{1+\eta}.}
\tag{15}
\]
Equivalently,
\[
\boxed{L_n^2
=2\log D_n-2\log\left(\frac{2K\eta\sqrt{2\pi}}{1+\eta}\right)+o(1).}
\tag{16}
\]
Thus within this regime the arbitrary transition-depth tuning of an unmatched two-point example disappears. The square-root logarithmic depth and its constant-order correction are fixed by Bellman matching.

### 4. Consequence for the normalized switch curvature

By (14), the lower endpoint Gaussian is negligible compared with the upper one in every compact scaled transition window:
\[
\frac{\varphi(y_n+z/D_n-a_n)}{\varphi(y_n+z/D_n-b_n)}
=\exp\{-d_n^2/2+d_nL_n-d_nz/D_n\}\to0.
\]
Combining (10) with the explicit derivative in the definition of \(Q_n\), the normalized integrand tends to
\[
\frac{e^z}{(1+e^z)^3}.
\]
Its integral is \(1/2\), and (11) justifies passage from compact transition windows to the full integral. Hence
\[
Q_n\sim\frac{D_n\varphi(L_n)}{2m_n}.
\tag{17}
\]

The exact normalized switch coefficient is
\[
\lambda_n=\frac{\varphi_\sigma(x_n)Q_n}{K d_n}.
\]
Using (9), Gaussian Mills asymptotics, (14), and (15),
\[
\boxed{\lambda_n
\sim\frac{x_n}{\sigma^2(1+\eta)D_n}.}
\tag{18}
\]
This is the conclusion without any geometric-cycle assumption. First-order matching determines the depth but leaves the limiting macroscopic ratio \(D_n/x_n\) relevant. In particular, a strict lower bound
\[
\liminf D_n/x_n>\frac1{\sigma^2(1+\eta)}
\]
would give a strict diagonal stability margin under hypotheses (5)--(11). The weak global switch test \(\lambda_n\le1\), if these are global optimizers, gives only the corresponding non-strict lower bound. It does not by itself supply a uniform margin.

### 5. Separate, further conditional critical-cycle corollary

Assume additionally that there is exactly one well per scale, with new wells \(C_n\), preceding wells \(C_{n-1}\), and no competing smooth posterior ancestor, and that the critical two-owner rate balance holds:
\[
c_n=C_{n-1},\quad b_n=C_n+o(C_n),\quad
\frac{x_n^2-x_{n-1}^2}{\sigma^2}=D_n^2+o(D_n^2).
\tag{19}
\]
Assume the well ratios converge to the critical cycle \(q_*>1\) satisfying
\[
(q_*+\eta)^2(q_*+1)
=\sigma^2q_*^2(1+\eta)^2(q_*-1).
\tag{20}
\]
These assumptions are precisely among the missing historical reductions; no unconditional claim about them is made here.

Equations (13) and (18) give
\[
\lambda_n\longrightarrow
\frac{q_*+\eta}{\sigma^2(1+\eta)^2(q_*-1)}
=\frac{q_*^2}{(q_*+\eta)(q_*+1)}<1.
\tag{21}
\]
The final equality uses (20). The strict inequality is immediate because \((q_*+\eta)(q_*+1)>q_*^2\).

This calculation suggests a strict tail switch margin, rather than saturation at one, within the critical narrow-well regime. It does not establish that every true global tail enters that regime.

### 6. What this does and does not say about the whole tail operator

A strict limit for individual diagonal coefficients is not a norm bound for the whole switch operator. For example, it would become a tail norm bound if the normalized response functions localized on disjoint transition windows with square-summable leakage. Indeed, deleting those leakage functions would give an orthogonal family; the deleted tail would have Hilbert--Schmidt norm tending to zero. Under that additional estimate the squared tail operator norm would tend to the value in (21).

Neither the square-summable leakage estimate nor the analogous bound for every analytic-band perturbation is proved here. Macroscopic separation plausibly helps the former, but the local limits in (10) and norm tightness in (11) only give individual convergence, not a uniform infinite-dimensional estimate. The continuous slope branches in (12) also remain present. Thus this note resolves the normalized single-switch calculation conditional on explicit microscopic hypotheses; it does not assert a full contraction, isolation, or global-selection theorem.


## Part III. Continuous arcs and the limitation of local conditions

Working derivation, 5 September 2026. This note does not prove staircase collapse or select an exact optimizer.

### Local strict-convexity theorem

Use the scaled convex Bellman envelopes and log partition functions from the macroscopic-jump proof:

\[
\mathcal C_n(t)=C_n(r_nt)/r_n^2\to\mathcal C(t),\qquad
F_n(y)=y^2/2+r_n^{-2}\log p_n(r_ny)\to F(y).
\]

Suppose that on an open positive action interval \(I\), the limiting envelope \(\mathcal C\) is continuously differentiable and strictly convex. Put
\[
g(t)=\mathcal C'(t)/(2K),\qquad t\in I.
\]
Then:

1. \(F\) is differentiable throughout \(I\), with continuous nondecreasing derivative \(m=F'\).
2. The squared limiting residual satisfies
   \[
   \mathcal C(t)=Kt^2+(t-m(t))^2.
   \]
3. The decoder strictly underestimates each action in that interval:
   \[
   q(t):=t-m(t)>0\qquad(t\in I).
   \]
4. Consequently \(q\in C^1(I)\), and the local encoder-inverse equation is
   \[
   \boxed{g(t)=t+q(t)q'(t)/K.}
   \]

These conclusions do not show that \(I\) must be empty.

#### Dense contacts follow locally

If a subsequence contained action gaps of a fixed positive scaled length inside a compact subinterval of \(I\), their convex-envelope chords would produce an affine subinterval in \(\mathcal C\), contradicting strict convexity. Hence scaled contacts become dense locally. At each differentiability point of \(F\), convergence of convex derivatives and the uniform posterior second-moment bound give the limiting risk identity. Thus \((t-F'(t))^2\) has a continuous extension on \(I\).

#### Posterior phase transitions cannot lie in the arc

Suppose \(F\) had an upward derivative jump at \(y_0\in I\), from \(a\) to \(b>a\). Continuity of the squared residual gives \(y_0=(a+b)/2\). The interval-versus-tail exponential comparison of the balanced-transition proof then makes \(\mathcal C\) affine throughout \((a,b)\). This contains a neighborhood of \(y_0\), contradicting strict convexity on \(I\). Only local contact density around \(y_0\) is needed to obtain the balanced equality; the CDF identity and posterior tilting give the affine conclusion globally across the two phase values. Therefore no posterior transition can occur in \(I\).

#### The local prior rate is known on a strictly increasing arc

For \(t\in I\), define local prior rates by taking \(n\to\infty\) at fixed action-window radius, then shrinking that radius. The CDF identity and strict increase of \(g\) give
\[
\begin{aligned}
\mu_n([r_n(t-\varepsilon),r_n(t+\varepsilon)])
&=Q(H_n(r_n(t-\varepsilon))/\sigma)
  -Q(H_n(r_n(t+\varepsilon))/\sigma),\\
j(t)&=g(t)^2/(2\sigma^2).
\end{aligned}
\]
The two tail exponents are distinct at fixed \(\varepsilon\), so their difference retains the smaller exponent. This argument does not discard a thin bridge; it is restricted to a genuinely increasing continuous inverse arc.

At observation \(t\), a posterior action at least \(t+\varepsilon\) has prior rate at least \(g(t+\varepsilon)^2/(2\sigma^2)>j(t)\), while actions arbitrarily close to \(t\) furnish output rate at most \(j(t)\). Thus the posterior puts exponentially vanishing mass above \(t+\varepsilon\); uniform moment bounds imply \(m(t)\le t\).

#### A zero residual contradicts nonnegativity on its left

If \(q(t_0)=0\), posterior concentration at \(t_0\), together with its local prior rate, gives \(P(t_0)=j(t_0)\), where \(P(y)=y^2/2-F(y)\). For nearby actions \(s\), their contribution to this output gives
\[
j(s)+(t_0-s)^2/2\ge j(t_0).
\]
Since \(j\) is nondecreasing, for \(s<t_0\),
\[
0\le j(t_0)-j(s)\le(t_0-s)^2/2.
\]
At the zero of the nonnegative \(C^1\) function \(q^2=\mathcal C-Kt^2\), its derivative is zero, so \(g(t_0)=t_0\). Hence
\[
g(t_0-u)=t_0+O(u^2),\qquad
(q^2)'(t_0-u)=2Ku+O(u^2).
\]
Integrating up to the zero would make \(q^2(t_0-u)<0\), a contradiction. Thus \(q>0\), and taking its positive square root gives the stated regularity and inverse equation.

### Why these local equations do not eliminate continuous arcs

A flat limiting decoder \(m(t)=a\) gives
\[
g(t)=t+(t-a)/K,
\qquad
f(x)=\frac{Kx+a}{K+1}.
\]
Thus the equations naturally admit nonzero-slope continuous encoder arcs. The following explicit example shows that even matching the full scaled posterior, minimizing the Bellman objective at the arc sources, and imposing every strict-rate insertion inequality at those sources does not by itself exclude the mechanism.

This example is **not** a global optimizer and is **not** asserted to satisfy global Bellman or insertion conditions at other sources. Its role is to identify the limitation of a local argument.

At canonical parameters, define a monotone scaled profile on the whole line by
\[
f(z)=\begin{cases}
(19/20)z,&z\le9/10,\\
1,&9/10<z\le1,\\
(z+25)/26,&1<z\le26/25,\\
(26/25)z,&z>26/25.
\end{cases}
\]
For Gaussian source scaling, define the exact Laplace output rate
\[
P(y)=\inf_z\{z^2/50+(y-f(z))^2/2\}.
\]
The interval on which \(f=1\) has lower source endpoint \(9/10\), so its candidate rate is
\[
P_1(y)=81/5000+(y-1)^2/2.
\]
For every \(y\in[19/20,11/10]\), this candidate strictly beats all other pieces:

- On the first affine piece, the constrained minimizer is \(z=9/10\), with action \(171/200\). Its rate exceeds \(P_1\) by
  \[
  (29/200)(y-371/400)>0.
  \]
- On the continuous arc, the source-rate excess is at least \(1/50-81/5000=19/5000\). The largest possible likelihood saving on this observation interval is less than \((1/650)(1/10)=1/6500\).
- On the last affine piece, the constrained minimizer is \(z=26/25\), with action \(676/625\). Its rate exceeds \(P_1\) by
  \[
  0.00876128-0.0816(y-1)\ge0.00060128>0.
  \]
  These terminating decimals are exact rational numbers.

Consequently,
\[
P(y)=81/5000+(y-1)^2/2,
\qquad m(y)=y-P'(y)=1
\]
on that entire observation interval.

For every source \(x\in[1,26/25]\), the Bellman minimizer is exactly
\[
f(x)=(x+25)/26,
\qquad V(x)=(x-1)^2/26.
\]
Indeed inside the displayed decoder interval this is the unique minimizer of \(K(x-t)^2+(t-1)^2\). Outside it, first-stage cost alone is at least \(K(1/20)^2=1/10000\), while the claimed value is at most \((1/25)^2/26=1/16250<1/10000\). Therefore no behavior of the decoder outside that interval can invalidate this Bellman conclusion.

Finally suppose an inserted action could improve its first-stage part:
\[
K(v-x)^2<V(x).
\]
Since \(K=1/25\), this implies
\[
|v-x|<\frac{x-1}{\sqrt{1+K}}<x-1,
\qquad 1<v<2x-1\le27/25.
\]
On this whole candidate set,
\[
P(v)\le81/5000+2(x-1)^2\le97/5000<1/50\le x^2/50.
\]
Thus no candidate that would improve first-stage cost meets the strict distinguishability premise \(P(v)>x^2/50\). Every global-insertion inequality restricted to these arc sources is satisfied.

The explicit profile violates other global requirements, including the causal constraint at its earlier jump. Therefore it establishes only a precise obstruction to **local** staircase-exclusion arguments. A successful exclusion must use consistency with the preceding branches, or a genuinely stronger deviation, and cannot follow merely from the local posterior, Bellman, and source-insertion equations written above.


