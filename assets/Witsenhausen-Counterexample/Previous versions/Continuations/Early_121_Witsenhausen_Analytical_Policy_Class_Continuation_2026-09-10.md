# Witsenhausen: analytical policy-class continuation

10 September 2026. The objective is to characterize an informative class that provably contains a globally optimal policy for the original scalar Gaussian problem. Selecting its optimizing parameters is a separate task. No numerical policy optimization or improvement of cost bounds is used in this continuation.

There are two substantive analytical additions: an exact coupled test for unused supporting actions at a jump, and a strict source-shift theorem under a stated posterior-concentration condition. The finite-dimensional-class route was also audited more deeply. Its central reduction is justified, but the full strong-tail interface has not been independently closed. **This report does not claim a complete identification of the nonlinear optimal class or an exact canonical optimizer.**

## 1. The analytical class already established

Write
\[
X\sim N(0,\sigma^2),\quad Z\sim N(0,1),\quad U=T(X),\quad Y=U+Z,
\]
with independent source and noise, and minimize
\[
J(T,h)=K\mathbb E[(T(X)-X)^2]+\mathbb E[(T(X)-h(Y))^2].
\]
The canonical parameters are \(K=1/25,\sigma=5\). The first control is \(T(x)-x\); the controlled-state map is \(T\).

The existing compact entire-potential theorem is an exact optimizer-containing class. Its constants are fixed before optimization:
\[
B_0=\min\{K\sigma^2,\sigma^2/(1+\sigma^2)\},\quad B=B_0+1,
\]
\[
M_2=(\sigma+\sqrt{B/K})^2,\quad M_0=\max\{1,\sqrt{2M_2}\},
\quad C=K+54+48M_0^2.
\]
Let \(\mathcal A\) consist of real entire functions satisfying
\[
A(t)\ge Kt^2\quad(t\in\mathbb R),\qquad
|A(x+iy)|\le C(1+x^2+y^2)e^{y^2/2}.
\]
For each member use
\[
\boxed{T_A(x)=\max\arg\min_t\{A(t)-2Kxt\},}
\qquad
\boxed{h_A(y)=\mathbb E[T_A(X)\mid T_A(X)+Z=y].}
\tag{1}
\]
The retained theorem proves
\[
\min_{A\in\mathcal A}J(T_A,h_A)=J_*,
\]
with attainment. This is stronger than an approximation family: at least one unrestricted optimum belongs to it exactly. It is still an infinite-dimensional family, and its definition does not select the minimizing generator.

The proof takes the actual posterior of a bounded-cost policy, forms its entire frozen-decoder potential, performs pointwise Bellman minimization and posterior rematching, and uses compactness of the prescribed entire family. This conclusion does not depend on the later finite-tail chart machinery.

For an actual optimizer, its generator is constrained further:
\[
A_*(t)=Kt^2+R_{h_*}(t),\quad
R_h(t)=\int(t-h(y))^2\varphi(y-t)\,dy,\quad
G_* = A_*'/(2K).
\tag{2}
\]
The optimal controlled-state map satisfies \(G_*(T_*(x))=x\). It is strictly increasing, with locally finitely many analytic inverse branches and upward jumps. At regular points,
\[
T_*'(x)=1/G_*'(T_*(x))>0.
\]
The possible degenerate selected contacts have odd-root inverse exponents \(1/3,1/5,\ldots\). The action law has density
\[
f_*(t)=\varphi_\sigma(G_*(t))G_*'(t)
\]
on occupied bands and zero on open gaps. There are no action atoms or exactly flat controlled-state treads. The branches all come from one generator; their curves cannot be chosen independently.

Strict monotonicity and an analytic left inverse are established prior results of [Wu and Verdú, CDC–ECC 2011](https://collaborate.princeton.edu/en/publications/witsenhausens-counterexample-a-view-from-optimal-transport-theory/). The precise compact family and additional geometric statements above are retained research results with their existing proofs. They are not new claims of this continuation, and no literature-priority claim is made.

The retained tail theorem adds two infinite geometric staircases, with one regular occupied branch between sufficiently remote jumps. That substantial theorem has its own dependencies. It has not determined the central pattern, forced oddness, or identified the two exact tail phases. Leading tail asymptotics alone do not determine the whole policy.

## 2. New coupled restriction on central supporting contacts

Let \(p\) and \(h\) be the observation density and posterior decoder of a centered global optimum. Suppose the actual controlled-state map jumps from \(a\) to \(b\) at source \(c\), and a third action \(d\in(a,b)\) attains the same globally supporting Bellman value at \(c\). The action \(d\) is unused by the original policy except for a possible null-set convention.

Define
\[
L=d-a,\quad R=b-d,\quad D=b-a,\quad \rho=\varphi_\sigma(c),
\]
\[
\ell_t(y)=(t-h(y))\varphi(y-t),\qquad
\langle f,g\rangle_p=\int f(y)g(y)/p(y)\,dy,
\]
\[
u=\ell_b-\ell_a,\qquad
w=\ell_d-\frac RD\ell_a-\frac LD\ell_b.
\]
Then global optimality requires the exact matrix inequality
\[
\boxed{
\begin{pmatrix}
KD/\rho-KD^2-\|u\|_p^2 & \langle u,w\rangle_p\\
\langle u,w\rangle_p & KLR/(\rho D)-\|w\|_p^2
\end{pmatrix}\succeq0.
}
\tag{3}
\]

The two variables move the old source threshold and create a small new cell at \(d\). The decoder is then exactly rematched and the controlled law recentered. If the diagonal entries are \(\alpha,\gamma\) and the off-diagonal entry is \(\beta\), the necessary conditions include
\[
\beta^2\le\alpha\gamma.
\]
When \(\alpha>0\) but \(\gamma-\beta^2/\alpha<0\), a combined threshold movement and cell opening explicitly lowers the original objective. Checking each change separately can miss this improving direction.

The proof works at degenerate endpoint contacts and uses no tail approximation. It appears in Appendix A, followed by an independent internal audit. The matrix is an analytical restriction on admissible central configurations. No proof here shows that every triple contact violates it. In particular, symmetry can make \(\beta=0\); the determinant test does not by itself settle a symmetric central tie.

## 3. Strict curvature under a precise concentration condition

For a centered global optimizer write
\[
a=\frac{\mathbb E[XT(X)]}{\sigma^2},\quad
C_X(y)=\operatorname{Cov}(T(X),X\mid Y=y),\quad
v(y)=\operatorname{Var}(T(X)\mid Y=y).
\]
The centered source-shift family is
\[
T_\epsilon(x)=T(x+\epsilon)-\mathbb E[T(X+\epsilon)],
\]
with the decoder rematched for each \(\epsilon\). Its exact second-order condition is
\[
\frac12\frac{d^2}{d\epsilon^2}J(T_\epsilon)\bigg|_{0}
=K a(1-a)-\sigma^{-4}\mathbb E[C_X(Y)^2]\ge0.
\tag{4}
\]

The new strictness theorem assumes an unbounded sequence \(y_i\to+\infty\) on which
\[
v(y_i)\to0,\qquad h(y_i)-y_i\ge-M
\tag{5}
\]
for one finite \(M\). Under (5), the inequality in (4) is strict.

The key is an exact equality-case argument, not an estimated Hessian. If equality held, polarization against compact source changes would force
\[
\boxed{
\frac{C_X(y)}{\sigma^2}
=K(1-a)\frac{\int_y^\infty z p(z)\,dz}{p(y)}.
}
\tag{6}
\]
The quotient is the Stein kernel of the centered observation law. The likelihood-ratio identity makes it grow at least proportionally to \(y_i\) under the second condition in (5). But Gaussian source domination gives
\[
\mathbb E[X^2\mid Y=y]\le4\sigma^2\log\frac1{\sqrt\pi p(y)}=O(1+y^2).
\]
Conditional Cauchy–Schwarz and \(v(y_i)\to0\) therefore give \(C_X(y_i)=o(y_i)\), contradicting (6).

The abstract theorem is proved from actual global optimality and (5). The application to canonical optimizers inherits (5) from the retained strong weighted tail estimates at remote band endpoints; this is a stated dependency, not a new proof of the entire tail theory. This rules out one particular neutral source-shift direction. It does not establish rigidity of every change in branch shape or determine the unknown tail phases.

## 4. The finite-dimensional-class issue

The stronger retained program proposes finitely many analytic coordinates for the full optimal set. A fresh audit checked the relevant off-root equations and found no concrete defect in the normalization, border, or finite-projection algebra. It also supplied a direct analytic reduction of the core equations with the exterior law fixed and the posterior allowed to readapt.

That fixed-exterior core lemma is not a finite-dimensional solution of the original problem: the exterior law is itself infinite-dimensional. Moreover, fixing an occupied density interval already determines any fully matched law by the retained analytic rigidity theorem. The core trial family still has to satisfy the exterior matching equations.

The decisive additional interface is uniform control of the complete tail-response operator over a strong \(C^1\) unit ball, together with common complex-parameter bounds and coverage of actual optimizers in that topology. The Hilbert-space essential-spectrum estimate does not establish those stronger claims by itself. Appendix E records the exact estimates and the portions that were checked. This continuation does not promote the full finite-dimensional claim to an independently established theorem.

## 5. What the continuation accomplishes

The target has shifted fully to analytical policy structure. The compact entire-potential family remains a valid exact containing class. The new results restrict the allowed central ties and one neutral source-shift direction using actual joint policy deviations. They do not yet reduce every nonlinear optimizer to a specified central pattern or an explicit finite list of admissible parameters.

The remaining structural questions include whether all central contacts are regular, whether every jump has exactly two supporting actions, whether an odd optimum exists, and which posterior-consistent generators are globally minimizing. Neither a numerical staircase nor necessary matching equations alone answer these questions. The following appendices give the complete new arguments and their qualifications.


---

# Appendix A: Triple-contact joint variation

Source note: Triple_Contact_Joint_Variation_2026-09-10.md  
SHA-256: 349744accd05473861d21cf5318365083c57226f23ba9431b1c3b7e3c904b9be

## Triple supporting contacts: an exact joint-variation obstruction

10 September 2026. Analytical continuation for the original scalar Gaussian Witsenhausen problem. This note proves a necessary two-dimensional matrix inequality for an unused supporting contact inside an actual jump. A violated inequality gives an explicit improving policy. It does not prove that every triple contact violates that inequality, and therefore does not exclude all triple contacts or solve the remaining central policy classification.

### 1. Setting

Let X have centered Gaussian density rho, let Z be an independent standard Gaussian, and use the original objective

\[
J(T,h)=K\mathbb E(T(X)-X)^2+\mathbb E(T(X)-h(T(X)+Z))^2.
\]

Let (T,h) be a centered actual optimum, with h its posterior decoder and T the monotone Bellman representative. Write

\[
p(y)=\mathbb E\varphi(y-T(X)),\qquad
\ell_t(y)=(t-h(y))\varphi(y-t),
\qquad
\langle f,g\rangle_p=\int\frac{f(y)g(y)}{p(y)}\,dy.
\]

Suppose T has a jump from a to b at source c, and an unused action d satisfies

\[
a<d<b,\qquad C_h(c,a)=C_h(c,d)=C_h(c,b)=V(c),
\]

where

\[
C_h(x,t)=K(t-x)^2+\mathbb E(t-h(t+Z))^2,\quad
V(x)=\min_tC_h(x,t).
\]

Set

\[
A=d-a,\quad B=b-d,\quad D=A+B,\quad \rho_c=\rho(c)>0.
\]

The argument allows degenerate contact orders at a or b: it uses their one-sided limiting actions and the envelope derivative, not a finite inverse-branch slope.

### 2. Feasible two-bin CDF directions

Fix real numbers h1<=h2. For small positive epsilon, make a monotone source reassignment in an O(epsilon)-probability neighborhood of c, using the tied actions a,d,b. Its first-order action-law variation is

\[
\eta=h_1\delta_a+(h_2-h_1)\delta_d-h_2\delta_b.
\tag{1}
\]

Negative endpoint coefficients in (1) mean removal of source mass immediately beside the corresponding endpoint; the removed action values converge to that endpoint. There is no removal of a nonexistent endpoint atom. The middle coefficient is nonnegative and creates a cell at d.

An explicit implementation is easiest in source-rank coordinates z=F_X(x)-F_X(c). If 0<=h1<=h2, replace the old upper-branch actions on z in [0,epsilon h1] by a and on [epsilon h1,epsilon h2] by d. If h1<=h2<=0, use the analogous left interval, assigning d first and b last. If h1<=0<=h2, move the left amount -epsilon h1 and right amount epsilon h2 to d. These encoders are nondecreasing and agree with T elsewhere.

The corresponding first CDF variation is h1 on (a,d), h2 on (d,b), and zero outside [a,b]. Every vector in R^2 either satisfies h1<=h2 or its negative does. Since a quadratic form is even, one-sided feasibility will force its nonnegativity on the entire two-dimensional space.

### 3. Exact quadratic coefficient

The envelope expansion and the three supporting equalities imply

\[
\boxed{
J(T_\varepsilon,h)-J(T,h)
=\frac K{\rho_c}\bigl(Ah_1^2+Bh_2^2\bigr)\varepsilon^2+o(\varepsilon^2).
}
\tag{2}
\]

For example, if 0<=h1<=h2, the regret against the old upper branch is, to first order in rank z, 2KD z/rho_c for action a and 2KB z/rho_c for action d. Integration over the two reassigned rank intervals gives exactly (2). The other sign cases yield the same coefficient.

The posterior-rematching gain is exactly

\[
J(T_\varepsilon,h)-J(T_\varepsilon,h_\varepsilon)
=\int\frac{(m_\varepsilon-hp_\varepsilon)^2}{p_\varepsilon}\,dy,
\]

where p_epsilon and m_epsilon are the perturbed observation density and first-moment numerator. Consequently,

\[
\boxed{
J(T_\varepsilon,h)-J(T_\varepsilon,h_\varepsilon)
=\varepsilon^2\|h_1(\ell_a-\ell_d)+h_2(\ell_d-\ell_b)\|_p^2+o(\varepsilon^2).
}
\tag{3}
\]

All changed action values remain in a fixed compact set. Gaussian domination, the usual linear real growth of the posterior, and a fixed compact mass anchor for the unchanged law justify the quadratic limit in (3). In particular, the squared kernel numerators divided by the observation density have a common integrable Gaussian envelope. This is an actual rematching calculation, not a fixed-decoder approximation.

The mean changes by

\[
\mathbb ET_\varepsilon(X)=-(Ah_1+Bh_2)\varepsilon+o(\varepsilon).
\]

Translate the perturbed encoder and its posterior to mean zero. The estimation cost is invariant, and the control cost decreases by K times the squared mean. The centered quadratic coefficient is therefore

\[
\boxed{
Q(h_1,h_2)=\frac K{\rho_c}(Ah_1^2+Bh_2^2)
-K(Ah_1+Bh_2)^2
-\|h_1(\ell_d-\ell_a)+h_2(\ell_b-\ell_d)\|_p^2.
}
\tag{4}
\]

Global optimality requires Q>=0 for every h1,h2 in R. No symmetry of T or h is assumed.

### 4. Threshold shift and mean-preserving cell birth

Use coordinates

\[
h_1=s-\frac BD z,\qquad h_2=s+\frac AD z.
\]

Here z>=0 opens the new cell; s shifts the existing source threshold. Define

\[
u=\ell_b-\ell_a,\qquad
w=\ell_d-\frac BD\ell_a-\frac AD\ell_b.
\]

The second vector is the decoder response to barycentric, mean-preserving insertion of the action d. Equation (4) becomes

\[
Q=\alpha s^2+2\beta sz+\gamma z^2,
\]

with

\[
\boxed{
\alpha=\frac{KD}{\rho_c}-KD^2-\|u\|_p^2,
\quad\beta=\langle u,w\rangle_p,
\quad\gamma=\frac{KAB}{\rho_cD}-\|w\|_p^2.
}
\tag{5}
\]

Thus a triple contact at an actual centered optimum necessarily obeys

\[
\boxed{
\alpha\ge0,\qquad\gamma\ge0,\qquad\beta^2\le\alpha\gamma.
}
\tag{6}
\]

If alpha>0 and gamma-beta^2/alpha<0, choose any small positive cell-opening coefficient z and s=-beta z/alpha. The source reassignment from Section 2, followed by exact posterior rematching and recentering, has strictly negative leading cost change. This explicitly excludes that configuration. If alpha=0 but beta is nonzero, a suitable finite s with z>0 also gives a negative coefficient.

The determinant condition retains coupling between cell birth and movement of the pre-existing threshold. Checking those changes separately would retain only alpha>=0 and gamma>=0 and could miss an improving combined deviation.

### 5. An unconditional jump-width corollary

The threshold-shift calculation does not require a third contact. At every genuine jump of a centered global optimum,

\[
\frac{KD}{\rho(c)}-KD^2\ge\|\ell_b-\ell_a\|_p^2>0,
\]

and hence

\[
\boxed{(b-a)\rho(c)<1.}
\tag{7}
\]

Strictness follows without any tail approximation: at y=(a+b)/2, the two Gaussian kernels agree and

\[
\ell_b(y)-\ell_a(y)=(b-a)\varphi((b-a)/2)>0.
\]

This is a necessary width restriction, not a uniform upper bound on remote jumps because the Gaussian source density tends to zero.

### 6. Scope of the result

No checked argument forces the matrix (5) to be indefinite solely from the three supporting equalities. In particular, the symmetric case a=-b,d=0 with odd posterior has beta=0 by parity, so coupling to threshold movement supplies no additional exclusion there. It would be incorrect to promote (6) to a universal no-triple-contact theorem.

This calculation provides a finite, exact analytical test for individual central configurations, including simultaneous encoder, decoder, and centering changes. It leaves open the sign required to eliminate every unused third contact. It does not exclude odd-root occupied singularities, which have the separate retained localized-perturbation barriers.


---

# Appendix B: Independent triple-contact audit

Source note: Triple_Contact_Joint_Variation_Audit_2026-09-10.md  
SHA-256: b1bc3cace0d35cea4484fd7489d96adfbf2e1a4592ae2ea08936e846b88ebea4

## Independent audit of the triple-contact joint variation

10 September 2026. Audited file: `Triple_Contact_Joint_Variation_2026-09-10.md`.

**Verdict:** The stated necessary matrix inequality and strict jump-width corollary are valid under the stated hypotheses: a centered global optimum with its posterior decoder and a monotone Bellman representative, with finite endpoint actions at a genuine jump. The argument does not establish universal exclusion of triple contacts or a complete global policy class.

### 1. Source-rank feasibility

For `0 <= h1 <= h2`, the specified intervals create mass `epsilon*h1` at `a` and `epsilon*(h2-h1)` at `d`, removing total mass `epsilon*h2` from values converging to `b`. Monotonicity holds because unchanged actions to the left are at most `a` and those to the right are at least `b`.

For `h1 <= h2 <= 0`, an explicit version of the analogous construction is: assign `d` on `[epsilon*h1, epsilon*h2]` and `b` on `[epsilon*h2,0]`. The old actions on both intervals converge to `a`. For `h1 <= 0 <= h2`, assigning `d` throughout `[epsilon*h1,epsilon*h2]` gives the stated law variation. Thus equation (1) holds in all three cases. No endpoint atom is removed.

The feasible cone `h1 <= h2` and its negative cover the plane. Consequently, nonnegativity of an even quadratic form on this cone implies positive semidefiniteness on the entire plane.

### 2. Frozen-decoder coefficient, including degenerate contacts

At a jump with left and right limits `a,b`, the one-sided envelope derivatives are `V'_-(c)=2K(c-a)` and `V'_+(c)=2K(c-b)`. These follow directly from monotone limiting Bellman minimizers and do not require inverse-branch derivatives.

For positive rank `z`, `x-c=z/rho(c)+o(z)`. The frozen-decoder regret for assigning `a` is `2K(b-a)z/rho(c)+o(z)`; for assigning `d` it is `2K(b-d)z/rho(c)+o(z)`. Integrating over the specified intervals yields `K[A h1^2+B h2^2] epsilon^2/rho(c)+o(epsilon^2)`.

For the negative case write `h1=-u,h2=-v`, with `u>=v>=0`. The two integrals give `K[A(u^2-v^2)+D v^2]/rho(c)=K[A h1^2+B h2^2]/rho(c)`. The mixed-sign case gives the two separate squared terms. Hence (2) has the correct factors and remains valid at degenerate endpoint contacts.

### 3. Exact decoder rematching and domination

The posterior projection identity gives exactly the displayed rematching gain. The first-order residual numerator is

`h1*(ell_a-ell_d)+h2*(ell_d-ell_b)`.

All changed actions stay in a fixed compact interval. An unchanged compact source set of positive probability supplies an observation-density lower bound

`p_epsilon(y) >= c0 exp[-(|y|+R)^2/2]`

uniformly for sufficiently small epsilon. The residual numerator divided by epsilon is bounded by a constant times

`(1+|y|) exp[-(|y|-M)_+^2/2]`.

This uses only linear growth of the fixed reference posterior, which can be proved directly. If the reference action law puts mass `q>0` on `[-R,R]`, take `R>=1` and `L=4(|y|+R+1)`. The conditional contribution of `|U|<=L` is at most `L`. On `|U|>L`, the likelihood divided by the compact-mass lower bound is at most `q^{-1} exp(-U^2/4)`, so the absolute conditional first-moment contribution is at most `q^{-1} sup_{r>=0} r exp(-r^2/4)`. Thus `|h(y)| <= C(1+|y|)` without an additional prior-tail assumption.

Squaring the residual envelope and dividing by the density lower bound leaves a polynomial times `exp[-y^2/2+C|y|]`, which is integrable. Dominated convergence therefore proves (3) with the asserted `o(epsilon^2)` remainder.

### 4. Centering and signs

For any feasible encoder, translation by minus its mean leaves the estimation cost invariant when the decoder is translated accordingly. Because `E X=0`, its control cost decreases by exactly `K*(E T)^2`. Every global optimum is therefore centered.

The first-order perturbed mean is `-(A h1+B h2)*epsilon+o(epsilon)`. Subtracting its squared-mean cost gives precisely (4), including the negative sign of the rank-one centering term.

Under `h1=s-B*z/D`, `h2=s+A*z/D`, the residual numerator is `-s*u+z*w`. Hence the negative rematching norm contributes `+2<s*u,z*w>`, and the sign `beta=<u,w>_p` in (5) is correct. The diagonal coefficients are also correct. Positive semidefiniteness gives exactly (6), including its degenerate case `alpha=0`.

### 5. Strict jump-width restriction

Taking `h1=h2=s` is simply a threshold displacement and does not use `d`. Global optimality gives

`K*D/rho(c)-K*D^2 >= ||ell_b-ell_a||_p^2`.

The right side is strictly positive: at `y=(a+b)/2`, cancellation of the posterior term leaves `D*phi(D/2)>0`; continuity makes the integral positive. Dividing by `K*D>0` yields `D*rho(c)<1`. This is a local density-weighted width restriction, not a uniform bound on far-tail jump lengths.

### 6. Limits of the conclusion

Neither positivity of the individual decoder-response norms nor the three supporting equalities force the determinant to be negative. The note correctly leaves this sign question unresolved. For an odd reference decoder and symmetric contacts `a=-b,d=0`, `u` is even and `w` is odd, so `beta=0`. The asserted parity caveat is valid.

No numerical premise is used in the proof above. The result is an analytical necessary condition for actual global optima; it is not sufficient for global optimality.


---

# Appendix C: Strict source-shift theorem and direct source perturbations

Source note: STRICT_SOURCE_SHIFT_CURVATURE.md  
SHA-256: 02596dcfb4dac8c33f51d26b3cd953ea8c619eb2679d2ae7306624493d300306

## A strict source-shift restriction for globally optimal Witsenhausen policies

Analytical continuation, 10 September 2026. No numerical optimization or numerical evidence is used in this note.

### Result and exact scope

Let X be N(0,sigma^2) with sigma>0, Z be independent N(0,1), U=T(X), Y=U+Z, and let K>0 be the first-stage cost coefficient. Let T be an actual globally optimal encoder, in its centered monotone posterior/Bellman representative. The standard monotone/Bellman structure is used below; no abstract source-Hilbert closure theorem is assumed. Define

\[
a=\frac{\mathbb E[XU]}{\sigma^2},\qquad
C(y)=\operatorname{Cov}(U,X\mid Y=y),\qquad
v(y)=\operatorname{Var}(U\mid Y=y),\qquad
q(y)=p_Y(y).
\]

Direct admissible source perturbations give

\[
\mathcal Q(1)=K a(1-a)-\frac{\mathbb E[C(Y)^2]}{\sigma^4}\ge0.
\tag{1}
\]

The strengthening established here is the following.

**Theorem.** Suppose there is a sequence y_i tending to positive infinity such that

\[
v(y_i)\longrightarrow0,
\qquad m(y_i)-y_i\ge-M_0,
\quad m(y)=\mathbb E[U\mid Y=y],
\tag{2}
\]

for one finite constant M_0. Then the inequality in (1) is strict:

\[
\boxed{K a(1-a)>\frac{\mathbb E[C(Y)^2]}{\sigma^4}.}
\tag{3}
\]

Consequently, for the mean-corrected source-shift path

\[
T_\epsilon(x)=T(x+\epsilon)-\mathbb E[T(X+\epsilon)],
\]

with its decoder rematched, the second derivative of cost at epsilon=0 is strictly positive, namely 2 Q(1). This rules out a neutral constant source-shift mode at any such actual optimizer. It does not prove oddness, identify the central gap pattern, prove uniqueness, or provide a global policy selection certificate.

The retained canonical actual-tail estimates imply (2) at y_i=b_i, the upper action endpoints of remote macrogaps. Thus the theorem gives strictness for actual canonical optimizers **conditional on that inherited tail theorem**. The abstract theorem itself uses only actual global optimality, (2), and Gaussian-channel identities; it does not assume the detailed tail spacing or logarithmic corrections.

### 1. Direct source perturbations, including all jumps

Write rho for the source Gaussian density and nu(dx)=rho(x)dT(x), including all jump atoms. Let

\[
w=c+v,\qquad c\in\mathbb R,\quad v\in C_c^\infty(\mathbb R),\qquad
f_\epsilon(x)=x+\epsilon w(x).
\]

For every fixed w and sufficiently small absolute epsilon, f_epsilon is an increasing diffeomorphism of the real line. Thus T composed with f_epsilon is an admissible encoder in the original problem. The following expansion is obtained directly:

\[
J\!\left(T\circ f_\epsilon-\mathbb E[T(f_\epsilon(X))]\right)-J(T)
=\epsilon^2\mathcal Q(w)+o(\epsilon^2),
\]

\[
\mathcal Q(w)=K\int w^2\,d\nu
-K\left(\int w\,d\nu\right)^2
-\|Lw\|_{L^2(q)}^2,
\tag{4}
\]

where every J uses the rematched posterior decoder and

\[
(Lw)(y)=\operatorname{Cov}\left(U,\frac{Xw(X)}{\sigma^2}-w'(X)\mid Y=y\right).
\tag{5}
\]

Here is a derivation which does not approximate jump displacements by smooth encoder perturbations. Fix the matched decoder m, write R_m(t)=E[(t-m(t+Z))^2], and let V(x)=min_t{K(t-x)^2+R_m(t)}. The Bellman representative satisfies V'(x)=2K(x-T(x)) almost everywhere. The envelope is locally absolutely continuous. Consequently the following frozen-decoder regret identity is exact:

\[
K(T(f_\epsilon(x))-x)^2+R_m(T(f_\epsilon(x)))-V(x)
=2K\int_x^{f_\epsilon(x)}[T(f_\epsilon(x))-T(s)]\,ds.
\tag{4a}
\]

For positive displacement, Stieltjes Fubini writes the integral on the right, before its factor 2K, as

\[
\int_{(x,f_\epsilon(x)]}(t-x)\,dT(t).
\]

For negative displacement it is instead

\[
\int_{(f_\epsilon(x),x]}(x-t)\,dT(t).
\]

Integrate against rho(x) dx, interchange the nonnegative integrals, and divide by epsilon squared. At every fixed t, the inner x integral converges to rho(t)w(t)^2/2. This includes an atom of dT at a source jump. Since w is bounded and |x-t| is at most |epsilon| times its bound, the quotient is dominated by C exp(-c_0 t^2), which is integrable against dT using the linear encoder envelope. Thus the frozen-decoder coefficient is K integral w^2 dnu.

For completeness, let r_epsilon be the density of f_epsilon(X) relative to rho. Its first variation is

\[
\left.\partial_\epsilon r_\epsilon(x)\right|_0
=\frac{xw(x)}{\sigma^2}-w'(x)=S_w(x).
\]

Integration by parts in Stieltjes form gives the mean derivative E[U S_w(X)]=integral w dnu. Exact recentering therefore subtracts K epsilon^2(integral w dnu)^2+o(epsilon^2).

The posterior numerator residual is

\[
n_\epsilon(y)=\int[T(x)-m(y)]\,[r_\epsilon(x)-1]\rho(x)\varphi(y-T(x))\,dx.
\]

Its first derivative is q(y)Lw(y), while rematching subtracts exactly integral n_epsilon(y)^2/q_epsilon(y) dy. Dominated convergence gives the epsilon-squared coefficient ||Lw||^2. An explicit domination argument also handles the noncompact constant part of w: for small |epsilon|,

\[
|\log r_\epsilon(x)|\le C|\epsilon|(1+|x|),\qquad
\frac{(r_\epsilon(x)-1)^2}{\epsilon^2r_\epsilon(x)}
\le C(1+x^2)e^{C\epsilon_0(1+|x|)}.
\]

Conditional Cauchy-Schwarz bounds n_epsilon(y)^2/(epsilon^2 q_epsilon(y)) by the Gaussian integral of [T(x)-m(y)]^2 times the displayed envelope. Because T and m have linear growth, its integral over x and y is finite. This proves the coefficient directly, without Hilbert-space extension or closure.

The needed linear bounds are standard consequences of a compact prior-mass anchor and the Bellman inequality. In particular m(y) is at most linear; R_m(0) is finite; and comparison with action zero gives

\[
|T(x)|\le |x|+\sqrt{x^2+R_m(0)/K}.
\]

Global optimality implies Q(w)>=0 for every w=c+v. Gaussian integration by parts gives nu(R)=a, and L1=C/sigma^2, so (4) proves (1). Because T is strictly increasing and nonconstant, C(y)>0 for every real y. Hence (1) already implies 0<a<1.

Assume for contradiction that Q(1)=0. For any compactly supported smooth w, the directly admissible fields 1+t w give Q(1+t w)>=0 for every real t. Polarization therefore gives zero cross form:

\[
K(1-a)\int w\,d\nu=\langle L1,Lw\rangle_{L^2(q)}.
\tag{6}
\]

This implication uses full local minimality, not just the scalar inequality (1).

Let Q_1 denote the first variation of output density for T(X+epsilon), before recentering. Changing source variables in its exact Gaussian integral gives

\[
Q_1(y)=\frac1{\sigma^2}\int x\varphi(y-T(x))\rho(x)\,dx,
\qquad
B(y)=\frac{Q_1(y)}{q(y)}=\frac{\mathbb E[X\mid Y=y]}{\sigma^2}.
\tag{7}
\]

Gaussian-channel differentiation gives

\[
B'(y)=\frac{C(y)}{\sigma^2}=L1(y).
\tag{8}
\]

Put s=q'/q and Rcal=B''+sB'. For a general source field w let Q_w be the output-density variation. Integration by parts in y gives

\[
\langle L1,Lw\rangle
=-\int \mathcal R(y)Q_w(y)\,dy.
\tag{9}
\]

There is a regular occupied source interval on which the following calculation can be localized. Indeed the analytic Bellman inverse generator

\[
G(t)=t+R_m'(t)/(2K)
\]

satisfies G(T(x))=x. Its derivative cannot vanish identically. Away from its isolated critical points and the monotone encoder's countably many source jumps, the inverse-function theorem therefore provides a regular inverse branch with G'>0. Restrict w to a compact subinterval of such a source branch. On that interval, source integration by parts and the chain rule transform the right side into

\[
-\int w(x)(\varphi*\mathcal R')(T(x))\,d\nu(x).
\tag{10}
\]

Combining (6) and (10) proves

\[
(\varphi*\mathcal R')(t)=K(a-1)
\tag{11}
\]

on one open occupied action interval. The Gaussian posterior moment bounds make this convolution entire and the unconvolved functions polynomially bounded on the real line. These bounds follow from a compact mass anchor, the source Gaussian tails, and the linear encoder envelope just established; differentiating the Gaussian posterior formula produces finite sums of such conditional moments. Analytic continuation, followed by injectivity of Gaussian convolution on tempered distributions, gives

\[
\mathcal R'(y)=K(a-1).
\tag{12}
\]

Thus Rcal(y)=K(a-1)y+d. Since (qB')'=q Rcal and qB' tends to zero at both real infinities, integration over the line shows d=0: Y is centered. Integrating instead from y to infinity proves the exact identity

\[
\boxed{
\frac{C(y)}{\sigma^2}
=K(1-a)\tau_q(y),\qquad
\tau_q(y)=\frac{\int_y^\infty zq(z)\,dz}{q(y)}.
}
\tag{13}
\]

Here tau_q is the one-dimensional Stein kernel of the centered output law. Equality in the source-shift curvature is therefore much more restrictive than one averaged covariance equality.

The linear encoder envelope makes the action and observation laws sub-Gaussian, so q times each polynomially bounded response derivative tends to zero at real infinity. No source-Hilbert closure theorem is needed. These steps do not assume q is Gaussian, a finite mixture, or symmetric.

### 2. A universal bound on the posterior second source moment

The Gaussian likelihood never exceeds 1/sqrt(2pi), so the posterior source density satisfies

\[
\frac{p_{X\mid Y=y}(x)}{\rho(x)}
\le \frac1{\sqrt{2\pi}\,q(y)}.
\]

Jensen's inequality and the source Gaussian exponential moment give

\[
\begin{aligned}
\mathbb E[X^2\mid Y=y]
&\le4\sigma^2\log\mathbb E[e^{X^2/(4\sigma^2)}\mid Y=y]\\
&\le4\sigma^2\log\frac1{\sqrt\pi\,q(y)}.
\end{aligned}
\tag{14}
\]

Choose any finite A for which p_0=P(|U|<=A)>0. For y>=0,

\[
q(y)\ge p_0\varphi(y+A),
\]

and therefore

\[
\mathbb E[X^2\mid Y=y]
\le2\sigma^2(y+A)^2+4\sigma^2\log(\sqrt2/p_0).
\tag{15}
\]

This bound needs no detailed tail classification of T.

By conditional Cauchy-Schwarz,

\[
\frac{C(y)^2}{\sigma^4}
\le\frac{v(y)}{\sigma^4}\mathbb E[X^2\mid Y=y].
\tag{16}
\]

At the sequence in (2), (15)-(16) show C(y_i)/sigma^2=o(y_i).

### 3. A lower bound on the Stein kernel at posterior concentration points

The exact Gaussian likelihood ratio identity is

\[
\frac{q(y+s)}{q(y)}
=e^{-s^2/2}\mathbb E[e^{s(U-y)}\mid Y=y].
\tag{17}
\]

For 0<=s<=1, Jensen and m(y_i)-y_i>=-M_0 imply

\[
\frac{q(y_i+s)}{q(y_i)}
\ge e^{-M_0s-s^2/2}.
\]

For all sufficiently large i, y_i>0, and hence

\[
\tau_q(y_i)
\ge\int_0^1(y_i+s)\frac{q(y_i+s)}{q(y_i)}\,ds
\ge c_{M_0}y_i,
\quad
c_{M_0}=\int_0^1e^{-M_0s-s^2/2}\,ds>0.
\tag{18}
\]

Since 0<a<1, (13) contradicts (16) and (18). This proves strictness (3).

There is a quantitative form of the contradiction. If equality in (1) held and m(y_i)-y_i>=-M_0, then (13), (15), (16), and (18) would force

\[
\liminf_{i\to\infty}v(y_i)
\ge\frac{\sigma^2}{2}K^2(1-a)^2c_{M_0}^2>0.
\tag{19}
\]

Thus a source-shift-neutral global minimizer cannot have arbitrarily concentrated posteriors along an unbounded sequence whose posterior residual is bounded below.

### 4. Why the retained actual canonical tails satisfy the hypothesis

This subsection inherits the strong actual-tail results; it is not a new independent proof of that chain. The required inputs appear in `actual_weighted_atomization_and_phase.md`, preserved in the long research record around lines 33860-34020 (and duplicated in its later audit block), together with actual landing and midpoint estimates.

For the band U in [b_i,a_{i+1}], write its output contribution as

\[
q_i(y)=m_i\varphi(y-b_i)Z_i(y).
\]

The retained weighted atomization yields, throughout the relevant observation window,

\[
Z_i=1+O((b_iL_i)^{-1}),\quad
m_i^{\rm post}(y)=b_i+O((b_i^2L_i)^{-1}),\quad
v_i^{\rm post}(y)=O((b_i^2L_i)^{-2}).
\tag{20}
\]

Here m_i^{post} denotes the posterior mean conditional on belonging to this band; it is distinct from band probability m_i. At the actual adjacent-owner transition z_i=b_i-L_i, the two owner weights are comparable, and L_i tends to infinity. Their action means differ by a positive constant times b_i. Since the derivative of the log output-density ratio is the difference of those conditional action means, integration from z_i to b_i suppresses the old owner's posterior weight by exp(-c b_i L_i). All other owners have the inherited exp(-c b_i^2) exclusion, including polynomially weighted moments.

Consequently, at y=b_i,

\[
m(b_i)-b_i\longrightarrow0,
\qquad v(b_i)\longrightarrow0.
\tag{21}
\]

The within-band term follows from (20), and the between-band variance terms are polynomial factors times the displayed owner suppression. Thus (2) holds with any fixed positive M_0 for all sufficiently remote i. The source-shift strictness theorem applies.

### 5. Consequence for an analytical policy class

Every canonical global optimizer covered by the retained actual-tail theorem belongs to the strict class

\[
\left\{T:\quad
K a(1-a)>\sigma^{-4}\mathbb E[\operatorname{Cov}(T(X),X\mid T(X)+Z)^2]\right\}.
\]

In particular, the explicitly defined centered source-shift path cannot be a family of exact optima near zero.

This excludes neutrality of the constant source-shift direction; it does not eliminate other neutral fields, select the source alignment or remote tail phases, prove that all symmetric central-gap configurations are saddles, or replace the unresolved comparison with arbitrary competing policies. No external novelty claim is made.


A useful exact check is the matched affine case T(x)=a x. If s=1+a^2 sigma^2, then C=a sigma^2/s and matching gives K(1-a)=a/s^2. Hence Q(1)=0 exactly, as it must: recentering T(x+epsilon) returns T(x). The concentration hypothesis fails because its posterior variance is the positive constant a^2 sigma^2/s. Thus the strict theorem distinguishes the nonlinear concentrating tails from this affine equality case.

Independent proof audit: `research_sources/Strict_Source_Shift_Curvature_Audit_2026-09-10.md`. The audit checked the direct source-diffeomorphism expansion, jump terms, rematching domination, neutral identity, and concentration contradiction; the canonical tail implication retains its inherited conditional scope.


---

# Appendix D: Independent strict source-shift audit

Source note: Strict_Source_Shift_Curvature_Audit_2026-09-10.md  
SHA-256: 486db607716e9b41e7caa928366d2c5fc89cf565d1089b5d884ebcaa67e75fcb

## Independent audit: strict source-shift curvature

10 September 2026. Audited note: `candidate_global_search/STRICT_SOURCE_SHIFT_CURVATURE.md` (the original version and the direct-source-variation revision communicated to its author).

**Verdict.** The Stein-identity contradiction and its quantitative bound are correct. The full source-Hilbert-closure assumption is unnecessary: direct source diffeomorphisms for fields equal to a constant outside a compact set prove every second-variation inequality used in the argument. The application to canonical tail endpoints remains conditional on the separately retained tail results. The theorem does not characterize the entire global policy class or establish symmetry.

Throughout assume sigma>0 and K>0, finite-cost admissibility, and a centered global optimum with its posterior decoder and monotone Bellman representative.

### A. Elementary regularity sufficient for the argument

A fixed compact set of positive prior action mass gives the usual Gaussian lower bound on the observation density. Splitting the posterior action integral at `4(|y|+R+1)` shows directly that the posterior decoder has linear real growth, without an action-tail assumption. Therefore `R_h(0)=E[h(Z)^2]` is finite. Bellman comparison with action zero gives

`K(T(x)-x)^2 <= K x^2+R_h(0)`

and hence

`|T(x)| <= |x|+sqrt(x^2+R_h(0)/K)`.

Thus the optimal action is bounded by a linear function of the Gaussian source. The observation density has a pointwise sub-Gaussian upper bound: split at `|U|<=|y|/2` and use the Gaussian density on this event and the sub-Gaussian tail probability on its complement.

Every conditional source moment has polynomial real growth. Indeed the posterior source density is at most `C exp[(|y|+A)^2/2-x^2/(2 sigma^2)]`. Split at `|x|=4 sigma(|y|+A+1)`; the inner contribution is polynomial in `|y|`, and the outer density is bounded by a fixed Gaussian in `x`. The encoder envelope gives the same conclusion for all mixed source/action moments. Gaussian-channel derivative identities then show that `B`, the score, `Rcal`, and their required derivatives have polynomial real growth.

There is at least one open regular occupied action interval. The function `theta(t)=t+R_h'(t)/(2K)` is real analytic, and Bellman stationarity gives `theta(T(x))=x`. In particular T is strictly increasing, and `theta'` cannot vanish identically. Its zeros are isolated. Choose a source point outside the countable set of jumps and preimages of those zeros. The occupied action has `theta'>0`, and the inverse function theorem provides a regular branch. This avoids assuming an inherited global branch-classification theorem.

### B. Direct source variations replace Hilbert closure

Let `w=c+v`, where c is a real constant and `v` is smooth with compact support. For sufficiently small positive or negative epsilon,

`f_epsilon(x)=x+epsilon*w(x)`

is an increasing diffeomorphism. Set the uncentered perturbed encoder to `T(f_epsilon(x))`.

The envelope derivative is `V'(x)=2K(x-T(x))` almost everywhere. A direct calculation gives the exact frozen-decoder regret identity

`C_h(x,T(f_epsilon(x)))-V(x)`

`=2K integral_[x,f_epsilon(x)] [T(f_epsilon(x))-T(s)] ds`,

with an oriented integral. If `f_epsilon(x)>x`, the inner integral is

`integral_(x,f_epsilon(x)] (t-x) dT(t)`;

if `f_epsilon(x)<x`, it is

`integral_(f_epsilon(x),x] (x-t) dT(t)`.

Stieltjes Fubini and division by epsilon squared give the limit

`(1/2) integral rho(t) w(t)^2 dT(t)`.

For each fixed t this is the elementary triangular-kernel limit. A common integrable domination follows from bounded w, the Gaussian density on a fixed-width neighborhood of t, and the linear growth of the monotone T. Thus the frozen-decoder cost coefficient is exactly `K integral w^2 dnu`, where `dnu=rho dT`. This calculation includes all jump atoms and does not require differentiability of T at its jumps.

The pushed source-density derivative is

`-(rho*w)' = rho*(x*w/sigma^2-w')`.

The mean derivative is `integral w dnu`. The first-order posterior residual is exactly `q Lw`, with L as in the note. Rematching subtracts `||Lw||^2 epsilon^2`, and recentering subtracts `K(integral w dnu)^2 epsilon^2`. Consequently the displayed form Q is nonnegative for every field `c+v` directly, without completion of a source Hilbert space.

For completeness, rematching domination can be established entirely at the source level. Put `r_epsilon=(f_epsilon#rho)/rho`. Uniformly for small epsilon,

`|log r_epsilon(x)| <= C|epsilon|(1+|x|)`

and

`(r_epsilon-1)^2/(epsilon^2 r_epsilon) <= C(1+x^2) exp[C epsilon_0(1+|x|)]`.

Conditional Cauchy-Schwarz bounds the squared residual divided by the perturbed output density and epsilon squared by

`integral (T(x)-h(y))^2 [(r_epsilon(x)-1)^2/(epsilon^2 r_epsilon(x))] rho(x) phi(y-T(x)) dx`.

The preceding bounds, linear T and h, and Gaussian X and Z make this an integrable common envelope in y. Dominated convergence therefore proves the required second-order rematching limit.

Since the class of constant-plus-compact fields is a vector space, Q(1)=0 immediately implies vanishing cross form between 1 and every compactly supported smooth field. No closure result is involved.

### C. Stein identity: signs and analytic steps

Writing `Q_w` for the output-density variation and `B_w=Q_w/q`, Gaussian-channel differentiation gives `B_w'=Lw`. Thus

`<L1,Lw> = integral q B' B_w' = -integral (B''+(q'/q)B') Q_w`.

The minus sign in equation (9) is correct. On a regular occupied source interval, source integration by parts then gives

`-integral w(x) (phi*Rcal')(T(x)) dnu(x)`.

The equality cross form consequently forces `(phi*Rcal')(t)=K(a-1)` on an open occupied action interval, with the sign used in the note. Polynomial growth makes this Gaussian convolution entire. The identity theorem extends the equality to the line, and injectivity of Gaussian convolution on tempered distributions yields `Rcal'=K(a-1)`.

The bounds in A show that `qB'` vanishes at both infinities. Integrating `(qB')'=q Rcal` gives the affine integration constant zero because the output law is centered. Integrating from y to infinity gives precisely

`C(y)/sigma^2 = K(1-a) tau_q(y)`.

For nonconstant monotone T, `C(y)>0` for every y: use the independent-pair covariance identity under the posterior source distribution, which has a positive density everywhere. The basic inequality gives `0<a<1`.

### D. Concentration-sequence contradiction

The posterior exponential-moment estimate (14), its compact-mass consequence (15), and the Cauchy-Schwarz estimate (16) are correct, including their constants and powers of sigma. Under `v(y_i)->0`, these give `C(y_i)/sigma^2=o(y_i)`.

The Gaussian likelihood-ratio identity and Jensen inequality give `tau_q(y_i)>=c_M y_i` whenever `m(y_i)-y_i>=-M`. The Stein identity is then impossible since `K(1-a)>0`. The quantitative bound

`liminf v(y_i) >= (sigma^2/2) K^2 (1-a)^2 c_M^2`

also has the correct scaling.

### E. Scope and wording

The direct proof makes the abstract strictness theorem independent of a retained source-flow closure result. Its concentration-sequence hypothesis remains essential to this argument. The canonical application inherits the claimed tail concentration; this audit does not establish that separate tail theorem.

Any assertion about an analytic family of minimizers should specify source-reparameterization families having the constant source field as first-order displacement and enough uniform differentiability for the second-order expansion. Ordinary L2 tangency of encoders with moving jumps is not an interchangeable notion. The clean unconditional conclusion of this note is strict positive curvature along the explicitly stated centered source-shift path.


---

# Appendix E: Finite-parameter class interface audit

Source note: Finite_Parameter_Class_Interface_Audit_2026-09-10.md  
SHA-256: d7f5f1b3b9f370ea1f43a64dfbcd7ecb8bd599a51b0bab856ad31e5b8991941d

## Finite-parameter policy classes: the verified core reduction and the tail interface

10 September 2026. Analytical continuation and bounded dependency audit. This note does not identify a globally optimal canonical policy or claim an unconditional finite-dimensional characterization of the full optimizer set. Its purpose is to separate an independently verifiable central reduction from the additional infinite-tail estimates that a full finite-parameter class needs.

### 1. Sources inspected and conclusion

The inspected record consists of the finite-class and finite-atlas portions of `Witsenhausen_Scaling_Rigidity_and_Global_Selection_2026-09-08.md`, and Appendices 1–3, especially Sections 1–4 and 6–10 of Appendix 2, of `Witsenhausen_Effective_Matching_Charts_and_Computability_2026-09-07.md`.

**No concrete algebraic or functional-analytic defect was found in the off-root projection argument, given its stated strong posterior estimates.** In particular, the construction correctly:

- Divides the branch row by the regenerated posterior generator derivative, thereby avoiding a noncompact multiplication error at unmatched centers.
- Retains the endpoint residual term in the Maxwell derivative away from a matching root.
- Keeps tangent functions on fixed real reference domains, rather than assuming norm continuity of varying composition operators on \(C^1\).
- Retains the noncompact coarse-to-profile block in the principal operator.
- Uses a genuine finite-rank projection and a high-coordinate contraction, with a finite border whose range is retained in the projection.
- Treats degenerate central contacts through analytic densities and moving integration endpoints, without dividing by a vanishing density or inverse-generator derivative.

This verifies the stated implications. It does not independently prove every whole-band response estimate or the common complex contour bounds imported by that construction. In particular, the Hilbert essential-spectrum result alone does not justify Fredholmness in the stronger \(c_0(C^1)\) coordinate space.

### 2. A direct finite-core reduction using the actual posterior

The following lemma isolates the part of finite-dimensionality that can be proved without the strong tail-Fredholm theorem. The exterior law is held fixed; the posterior decoder is not frozen.

Let \(K>0\), \(\sigma>0\), and let a matched reference controlled law have a bounded core \([L,R]\), finitely many gap slots, and a fixed positive exterior measure \(\tau\). Assume \(\tau\) has positive mass in bounded sets lying strictly to both sides of the real parts of a complex disk \(D_r\) containing the core and all its permitted moving endpoints. For an actual canonical optimizer with two unbounded tails, such exterior sets can be selected after fixing any finite disk.

Let \(w\in A(D_r)\) be the analytically continued core density and \(e=(a_j,b_j)_j\) the finite endpoint vector. Define the raw law by oriented integration,
\[
\mu_{w,e}=\tau+w(t)1_{[L,R]}(t)\,dt
 -\sum_j w(t)1_{[a_j,b_j]}(t)\,dt.
\]
For complex parameters this notation means integrals of holomorphic primitives along paths inside the disk. It does not assert that off-root complex or unordered parameters are probability laws. Its complete posterior quantities are
\[
p_{w,e}(y)=\int\varphi(y-t)\,d\mu_{w,e}(t),\qquad
n_{w,e}(y)=\int t\varphi(y-t)\,d\mu_{w,e}(t),\qquad
h_{w,e}=n_{w,e}/p_{w,e},
\]
\[
G_{w,e}(t)=t+\frac1{2K}\frac{d}{dt}
\int (t-h_{w,e}(y))^2\varphi(y-t)\,dy.
\]
The density-matching equation is
\[
\mathcal F(w,e):=w-\mathcal C(w,e)=0,
\qquad
\mathcal C(w,e)=\rho_\sigma(G_{w,e})G_{w,e}'.
\tag{1}
\]

**Lemma.** Near a specified matched reference, the **core-matched** solutions of (1), with this fixed exterior and this finite contact pattern, are reconstructed analytically from finitely many Taylor coefficients of \(w\) and the finite endpoint vector. The remaining core density-matching conditions and core anchors/Maxwell conditions are finite analytic equations. This conclusion does not require simple contacts or an invertible full central Hessian. Exterior matching equations have not been imposed on these trial cores.

#### Proof: posterior denominator and analytic smoothing

Write \(p_*\) for the positive real reference observation density. The two fixed exterior mass sets imply constants \(C,\delta>0\) such that
\[
\sup_{z\in D_r}
\frac{|\varphi(y-z)|+|z\varphi(y-z)|}{p_*(y)}
\le C e^{-\delta |y|},\qquad y\in\mathbb R.
\tag{2}
\]
For positive \(y\), use a bounded exterior set whose actions are strictly larger than every real part in \(D_r\). Comparing the Gaussian exponents gives the negative linear term in \(y\). For negative \(y\), use the left exterior set. Enlarging \(C\) covers bounded \(y\).

Holomorphic primitives and (2) show that sufficiently small complex changes of \(w,e\) satisfy
\[
|(p_{w,e}-p_*)/p_*|<1/2
\]
uniformly for real \(y\). Thus the posterior quotient is defined on one common complex parameter neighborhood. The reference posterior has the usual linear real-axis growth bound; (2) preserves an integrable polynomial bound for the perturbed quotient. Gaussian integration therefore makes \(G_{w,e}\) jointly analytic in the parameters and entire in the action argument.

Consequently, for any fixed larger action disk \(D_{r'}\), \(r'>r\), shrinking the parameter neighborhood if necessary makes \(\mathcal C\) analytic and locally bounded with values in \(A(D_{r'})\). In particular its derivative in \(w\), at the reference, has some finite norm
\[
\|D_w\mathcal C\|_{A(D_r)\to A(D_{r'})}\le M.
\tag{3}
\]
The factor \(\rho_\sigma(G)G'\) is analytic even at a degenerate occupied contact. No reciprocal of \(G'\) or of the density occurs.

#### Proof: explicit finite projection

Let \(P_N\) retain Taylor coefficients through degree \(N\), with \(Q_N=I-P_N\). Cauchy coefficient bounds imply
\[
\|Q_N D_w\mathcal C\|_{A(D_r)\to A(D_r)}
\le
M\frac{(r/r')^{N+1}}{1-r/r'}.
\tag{4}
\]
Choose \(N\) so the right side is less than \(1/2\). In the decomposition
\[
w=w_*+v+z,\quad v\in\operatorname{ran}P_N,
\quad z\in\operatorname{ran}Q_N,
\]
the equation \(Q_N\mathcal F=0\) is solved by a contraction in \(z\) on a sufficiently small neighborhood. Equivalently, its derivative in the high coordinate is invertible by a Neumann series. The analytic implicit-function theorem gives a unique analytic reconstruction \(z=z(v,e)\).

Only the finite equations
\[
P_N\mathcal F(w_*+v+z(v,e),e)=0
\]
remain from density matching. The source anchors, endpoint generator equalities, and Maxwell equal-area conditions are also finite analytic equations. This proves the lemma. Multiple contacts may make that finite zero set singular or positive dimensional; they do not invalidate the reduction. \(\square\)

The lemma uses the whole posterior of \(\tau\) plus the varying core. It is stronger than a fixed-decoder central best-response calculation. It is nevertheless a **fixed-exterior local theorem for core matching only**. The regenerated decoder can change whether the fixed exterior obeys its own Bellman/rank equations. Consequently the finite coordinates above are not asserted to describe free variations among fully matched policies with that exterior. Indeed, the retained matched-law density-germ rigidity theorem already says that fixing one occupied exterior density interval determines a fully matched law uniquely. That uniqueness is consistent with the larger core-matched trial family: imposing all exterior matching equations can collapse its admissible fully matched locus to the reference. The exterior measure remains an infinite-dimensional datum, so the lemma alone is not a finite-dimensional class for the original global problem. Its core smoothing mechanism is also consistent with, rather than a replacement for, the retained compact-core module.

### 3. The precise infinite-tail interface

The effective matching package uses
\[
E_0=c_0(\mathbb N;\mathbb C)
\oplus\left(\bigoplus_{i\ge N}C^1(I_i)\right)_{c_0},
\qquad
\|u_i\|_i=b_i\|u_i\|_\infty+\|u_i'\|_\infty,
\]
together with the two phase coordinates and finitely many core/cut coordinates. After exact off-root normalization, its derivative is
\[
D\widehat{\mathcal F}=I-\widetilde B+\mathcal E.
\]
The endpoint error \(\mathcal E\) has a vanishing output-tail bound. Let \(P\) collect the hazard and landing-value coarse coordinates, let \(J\) be a bounded coarse lift, and put \(Q=I-JP\). The crucial additional estimates are the package's Eq. (8):
\[
\|P\widetilde B-MP\|_{\text{output }i}\le\varepsilon_i,
\qquad
\|\widetilde BQ\|_{\text{output tail }i\ge n}
\le C\sup_{i\ge n}\varepsilon_i,
\qquad \varepsilon_i\to0.
\tag{5}
\]
These must hold over the **whole strong input unit ball**, on complete occupied bands, uniformly on a common complex phase/fine-parameter neighborhood. Pointwise kernel convergence, separate response-column limits, or a Hilbert-space norm estimate does not imply (5).

The specified limiting coarse matrix is
\[
M(S)=
\begin{pmatrix}
\lambda(I-S)&-eS\\
-h_*(I-S)&qS
\end{pmatrix},
\]
\[
\lambda=\frac{q^2}{(q+\eta)(q+1)},\quad
e=\frac{q+\eta}{1+\eta},\quad
h_*=\frac{q}{\sigma^2(q-1)}.
\]
The coarse-to-profile block \(Q\widetilde BJ\) is retained exactly. Given (5), the remaining operator is compact by output-tail truncation, followed by smoothing on finitely many output bands. The explicit stable/unstable Green construction supplies the finite border, and the primal projection then reconstructs all high coordinates from finitely many low ones. The high-coordinate contraction algebra and its recovery of the original finite equations were checked and found consistent.

The common complex neighborhood matters separately from (5). Phase changes move infinitely many observation transitions; a zero-free fixed real-observation strip cannot simply be assumed. The retained construction instead invokes an action-aligned observation contour and Gaussian-summable bounds. Those exact complex estimates, including the full nonowner sum, are needed to justify the strong analytic map and the uniform bounds used in Cauchy differentiation.

Finally, coverage of actual optimizers requires the actual/reference corrections to belong to this \(c_0(C^1)\) realization, with the stated phase and band estimates, and optimizer-relative compactness in that topology. Finite core regularity and leading geometric spacing do not by themselves supply this stronger coverage.

### 4. What can responsibly be concluded

The fixed-exterior finite-core lemma above is independently justified. The off-root algebra shows exactly how the full finite-parameter reconstruction follows **if** the complete strong-response and common complex-contour estimates hold, with their stated coverage theorem. No concrete contradiction to those retained estimates was found in this bounded audit, but they were not all independently reconstructed here. Their validity cannot be supplied merely by calling earlier audits successful.

The remaining distinction is therefore not whether an analytic core has finitely many jumps or whether its ordinary Taylor series is finite. It is whether the infinitely many exterior profiles are uniquely controlled in the stipulated strong topology after finitely many low coordinates and phase data have been supplied. Eq. (5) and the common complex-posterior bounds are the exact bridge that must be verified for that claim.

A proposed Hölder improvement of the retained finite-jet inverse would additionally need a quantitative regularity estimate for chart-to-law reconstruction. The current package explicitly guarantees only weak/mass/second-moment continuity of exterior laws at that interface. No Hölder inverse, and no unconditional finite-dimensional optimizer theorem, is asserted on that basis in this note.
