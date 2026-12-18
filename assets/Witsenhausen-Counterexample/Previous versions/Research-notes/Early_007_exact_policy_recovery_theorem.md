# Exact policy recovery from finite global programs

**Status:** rigorous addendum for the scalar Gaussian Witsenhausen problem  
**Parameters:** arbitrary \(k,\sigma>0\); the canonical case is \((k,\sigma)=(0.2,5)\)

This note strengthens the finite value hierarchy in
`Witsenhausen_global_selection_addendum_2026-07-31.md`.  It shows that finite
programs recover the *entire global-policy set* in Hausdorff distance and gives
a precise, uniquely selected global encoder as an \(L^2\)-limit of finite
policies.  It also records why this does not, without an additional isolation
theorem, amount to a finite symbolic formula or an effective digit-by-digit
algorithm.  Accordingly, the result below is called **exact set recovery and
canonical selection**, not a solution of effective global-branch
identification.

## 1. Compact exact policy domain

For a nondecreasing controlled-state map \(T\), write

\[
 \mathcal J(T)
 =k^2\mathbb E(X-T(X))^2
  +\operatorname{mmse}(T(X)\mid T(X)+Z).
\]

Let \(\overline J\) be any feasible upper bound and let \(C\) be the explicit
constant from the universal Bellman envelope,

\[
 |T^*(x)|\le 2|x|+C                                      \tag{1.1}
\]

for every global Bellman representative.  Fix any \(D>C\), and define

\[
 \mathscr E_D
 =\{T:\mathbb R\to\mathbb R:\ T\text{ is nondecreasing and }
             |T(x)|\le 2|x|+D\},                         \tag{1.2}
\]

where maps are identified in \(L^2(\gamma_\sigma)\).

### Lemma 1.1 (compactness)

\(\mathscr E_D\) is compact in \(L^2(\gamma_\sigma)\).

#### Proof

On every bounded interval, a sequence in \(\mathscr E_D\) is uniformly
bounded and monotone.  Helly selection on successively larger intervals and a
diagonal argument give a subsequence converging at every continuity point of a
nondecreasing limit \(T\).  Such points have full Lebesgue, hence full
\(\gamma_\sigma\), measure.  The common envelope
\((2|x|+D)^2\in L^1(\gamma_\sigma)\) and dominated convergence then give
convergence in \(L^2(\gamma_\sigma)\).  The limit has a nondecreasing
representative satisfying (1.2), so the class is sequentially compact and
therefore compact. \(\square\)

The next lemma is useful beyond the present problem.

### Lemma 1.2 (weak continuity of unit-Gaussian-channel MMSE)

If \(\mu_n\Rightarrow\mu\) weakly and all laws have finite second moment, then

\[
 \operatorname{mmse}(\mu_n)\longrightarrow
 \operatorname{mmse}(\mu).                              \tag{1.3}
\]

No convergence or uniform-integrability assumption on the input second
moments is needed.

#### Proof

Put \(p_n=\varphi*\mu_n\), \(p=\varphi*\mu\), and
\(s_n=p_n'/p_n\).  Since every derivative of the Gaussian kernel is bounded
and continuous, weak convergence plus equicontinuity gives

\[
 p_n^{(r)}\longrightarrow p^{(r)}
 \quad\text{locally uniformly for every }r\ge0.          \tag{1.4}
\]

In particular, \(s_n^2p_n\to s^2p\) locally uniformly because \(p\) is
strictly positive.

If \(Y_n=U_n+Z\), the score identity gives

\[
 s_n(Y_n)=-\mathbb E[Z\mid Y_n].
\]

Conditional Jensen therefore yields the uniform fourth-moment bound

\[
 \int |s_n|^4p_n
 \le \mathbb E|Z|^4=3.                                  \tag{1.5}
\]

The output laws are uniformly tight because \(\mu_n\Rightarrow\mu\).  Hence

\[
 \int_{|y|>R}s_n(y)^2p_n(y)\,dy
 \le \sqrt3\,\mathbb P(|Y_n|>R)^{1/2}\longrightarrow0   \tag{1.6}
\]

uniformly in \(n\), after harmlessly absorbing finitely many initial terms.
Equations (1.4)--(1.6) prove
\(I(p_n)\to I(p)\).  Brown's identity
\(\operatorname{mmse}(\mu)=1-I(\varphi*\mu)\) proves
(1.3). \(\square\)

### Proposition 1.3 (compact exact reformulation)

The functional \(\mathcal J\) is continuous on \(\mathscr E_D\), and

\[
 J^*_{k,\sigma}=\min_{T\in\mathscr E_D}\mathcal J(T).   \tag{1.7}
\]

Consequently

\[
 \mathscr K
 :=\operatorname*{Argmin}_{\mathscr E_D}\mathcal J     \tag{1.8}
\]

is a nonempty compact set consisting exactly of the globally optimal
monotone representatives.

#### Proof

If \(T_n\to T\) in \(L^2(\gamma_\sigma)\), the first-stage quadratic term
converges.  Also \((T_n)_\#\gamma_\sigma\Rightarrow
T_\#\gamma_\sigma\), so Lemma 1.2 gives convergence of the MMSE term.
Thus \(\mathcal J\) is continuous.

For every controlled-state law, monotone rearrangement is the optimal
transport from \(\gamma_\sigma\), leaves MMSE unchanged, and cannot increase
the first-stage term.  Thus restriction to nondecreasing maps loses nothing.
The envelope theorem puts every global monotone representative in
\(\mathscr E_D\).  This proves (1.7); compactness and continuity prove the
last assertion. \(\square\)

## 2. Finite nets recover the whole optimizer set

Here is an explicit net construction.  Given \(\delta>0\), first choose
\(R>0\) so that

\[
 4\int_{|x|>R}(2|x|+D)^2\,d\gamma_\sigma(x)<(\delta/3)^2.                \tag{2.1}
\]

Set \(B=2R+D\).  Partition \([-R,0]\) and \([0,R]\) into finitely many
intervals, each of \(\gamma_\sigma\)-mass at most \(h\), where

\[
 2B\sqrt h<\delta/3.                                                     \tag{2.2}
\]

On a negative cell use the value of \(T\) at its right endpoint; on a
positive cell use the value at its left endpoint.  These are the endpoints
closest to zero.  Use \(T(0)\) on the cells incident to zero and extend the
two outermost values constantly to the tails.  The resulting step map
\(S_T\) is nondecreasing and still satisfies the envelope: on each cell the
quantity \(2|x|+D\) is smallest at the sampling endpoint, and it only grows
toward the outer endpoint or into a tail.

For a mesh \(\eta<\delta/3\), apply to every step value the monotone
toward-zero quantizer

\[
 Q_\eta(t)=
 \begin{cases}
 \eta\lfloor t/\eta\rfloor,&t\ge0,\\
 \eta\lceil t/\eta\rceil,&t<0.
 \end{cases}                                                            \tag{2.3}
\]

It preserves monotonicity, satisfies \(|Q_\eta(t)|\le |t|\), and changes a
value by less than \(\eta\).  Thus every quantized step map remains in
\(\mathscr E_D\).  The set of all monotone assignments from the finite value
grid \(\eta\mathbb Z\cap[-B,B]\) to the fixed cells that satisfy the
cellwise envelope constraints is finite, and it contains every approximation
just constructed.

The monotone-variation estimate on this cell partition is

\[
 \sum_j\int_{I_j}|T(x)-T(x_j)|^2\,d\gamma_\sigma(x)
 \le h\left(\sum_j\operatorname{osc}_{I_j}T\right)^2
 \le 4B^2h.                                             \tag{2.4}
\]

On either tail,

\[
 |T(x)-S_T(x)|^2\le4(2|x|+D)^2.                         \tag{2.5}
\]

Minkowski's inequality, (2.1), (2.2), (2.4), and the output quantization
bound give \(\|T-Q_\eta\circ S_T\|_2<\delta\).  Thus the procedure gives an
explicit finite \(\delta\)-net
\(\mathscr D_\delta\subset\mathscr E_D\).  Every member is a finite monotone
step encoder.  Its first-stage term consists of truncated Gaussian moments;
its controlled-state law is finite atomic; and its MMSE is the one-dimensional
Gaussian-mixture integral appearing in the earlier finite hierarchy.  Hence
its objective can be enclosed to arbitrary accuracy by interval arithmetic.

Let \(\delta_n\downarrow0\), let \(\mathscr D_n\) be a finite
\(\delta_n\)-net, and define the uniform continuity modulus

\[
 \omega_{\mathcal J}(r)
 =\sup\{|\mathcal J(S)-\mathcal J(T)|:
             S,T\in\mathscr E_D,\ \|S-T\|_2\le r\}.     \tag{2.6}
\]

Compactness and Proposition 1.3 imply \(\omega_{\mathcal J}(r)\downarrow0\).
Choose any

\[
 \varepsilon_n\downarrow0,
 \qquad \varepsilon_n\ge2\omega_{\mathcal J}(\delta_n),                 \tag{2.7}
\]

and set

\[
 m_n=\min_{T\in\mathscr D_n}\mathcal J(T),
 \qquad
 \mathscr K_n
 =\{T\in\mathscr D_n:\mathcal J(T)\le m_n+\varepsilon_n\}.             \tag{2.8}
\]

Even before policy recovery, the finite minimum gives the direct certified
value enclosure

\[
 \boxed{
 m_n-\omega_{\mathcal J}(\delta_n)
 \le J^*_{k,\sigma}\le m_n.}                                           \tag{2.9}
\]

Indeed the upper inequality follows from
\(\mathscr D_n\subset\mathscr E_D\), while approximating any global
\(T^*\) by a net point gives
\(m_n\le J^*+\omega_{\mathcal J}(\delta_n)\).  The explicit upper modulus
in (2.18) turns (2.9) into finite interval-arithmetic bounds without a
separate source-tail truncation.

### Theorem 2.1 (finite-to-exact policy-set convergence)

In the \(L^2(\gamma_\sigma)\) Hausdorff metric,

\[
 \boxed{\quad d_H(\mathscr K_n,\mathscr K)\longrightarrow0.\quad}       \tag{2.10}
\]

Thus the finite programs recover all and only exact global policies, not just
the global value.

#### Proof

For \(T^*\in\mathscr K\), choose \(T_n\in\mathscr D_n\) with
\(\|T_n-T^*\|_2\le\delta_n\).  Then

\[
 \mathcal J(T_n)
 \le J^*+\omega_{\mathcal J}(\delta_n)
 \le m_n+\varepsilon_n,
\]

because \(m_n\ge J^*\).  Hence \(T_n\in\mathscr K_n\), proving

\[
 \sup_{T^*\in\mathscr K}\operatorname{dist}(T^*,\mathscr K_n)
 \le\delta_n.                                           \tag{2.11}
\]

For the reverse inclusion, suppose along a subsequence there are
\(S_n\in\mathscr K_n\) a fixed positive distance from \(\mathscr K\).
Compactness gives a further subsequence \(S_n\to S\in\mathscr E_D\).
The net property gives \(m_n\to J^*\), and (2.8) gives
\(\mathcal J(S_n)\to J^*\).  Continuity yields
\(\mathcal J(S)=J^*\), so \(S\in\mathscr K\), a contradiction. \(\square\)

For completeness, an explicit (though conservative) modulus in (2.6) is
available.  Put

\[
 L_1=\|\varphi'\|_\infty,\qquad
 L_2=\|\varphi''\|_\infty,\qquad
 B_0=2\sigma+D,\qquad M=\sqrt2B_0.                                    \tag{2.12}
\]

Every controlled-state law in \(\mathscr E_D\) puts at least half its mass in
\([-M,M]\).  Therefore, on \(|y|\le R\), every corresponding output density
satisfies

\[
 p(y)\ge c_R:=\tfrac12\varphi(R+M).                                   \tag{2.13}
\]

If \(d=\|T-S\|_2\), the displayed coupling of the two controlled states gives
\(W_1(\mu_T,\mu_S)\le d\), and hence

\[
 \|p_T-p_S\|_\infty\le L_1d,
 \qquad
 \|p_T'-p_S'\|_\infty\le L_2d.                                      \tag{2.14}
\]

Using also \(\|p_T'\|_\infty,\|p_S'\|_\infty\le L_1\), integration over
\([-R,R]\) gives

\[
 \int_{-R}^R
 \left|\frac{(p_T')^2}{p_T}-\frac{(p_S')^2}{p_S}\right|dy
 \le 2R\left(\frac{2L_1L_2}{c_R}+\frac{L_1^3}{c_R^2}\right)d.         \tag{2.15}
\]

Outside the window, (1.5) gives

\[
 \int_{|y|>R}s^2p
 \le\sqrt3\,\mathbb P(|T(X)+Z|>R)^{1/2}.                              \tag{2.16}
\]

For \(R>D\), the envelope and a union bound yield the common explicit tail

\[
 \mathbb P(|T(X)+Z|>R)
 \le\Theta_D(R)
 :=2\overline\Phi\!\left(\frac{R-D}{4\sigma}\right)
   +2\overline\Phi\!\left(\frac{R-D}{2}\right).                      \tag{2.17}
\]

Finally,

\[
\begin{aligned}
|\mathcal J(T)-\mathcal J(S)|
\le{}& k^2(6\sigma+2D)d\\
&+2R\left(\frac{2L_1L_2}{c_R}+\frac{L_1^3}{c_R^2}\right)d
 +2\sqrt3\,\Theta_D(R)^{1/2}                                         \tag{2.18}
\end{aligned}
\]

for every \(R>D\).  Taking the infimum over \(R\) gives an explicit modulus
tending to zero with \(d\) (choose \(R\) to grow sufficiently slowly with
\(\log(1/d)^{1/2}\)).  Thus every finite evaluation and near-minimizer filter
is certifiable in principle.

## 3. An exact, uniquely selected global encoder

Theorem 2.1 recovers a compact set if nonlinear uniqueness is unavailable.  A
single member can nevertheless be selected without assuming uniqueness.

Let \((e_j)_{j\ge1}\) be a fixed separating orthonormal basis of
\(L^2(\gamma_\sigma)\), for example the Haar basis after the probability
transform \(u=\Phi_\sigma(x)\).  Put

\[
 \ell_j(T)=\langle T,e_j\rangle_{L^2(\gamma_\sigma)}.
\]

Starting with \(\mathscr K^{(0)}=\mathscr K\), recursively define

\[
 a_j=\min_{T\in\mathscr K^{(j-1)}}\ell_j(T),
 \qquad
 \mathscr K^{(j)}
 =\{T\in\mathscr K^{(j-1)}:\ell_j(T)=a_j\}.             \tag{3.1}
\]

Every \(\mathscr K^{(j)}\) is nonempty and compact.

### Theorem 3.1 (canonical exact selector)

There is exactly one element in the nested intersection:

\[
 \boxed{\quad \{T^\dagger\}=\bigcap_{j=0}^{\infty}\mathscr K^{(j)}.\quad}  \tag{3.2}
\]

The selected \(T^\dagger\) is a globally optimal Witsenhausen encoder.  It is
not an infinite-dimensional argmax left unselected: (3.1)--(3.2) specify one
policy uniquely by a fixed sequence of scalar global decisions.  The
selection is still countably recursive; it is not being claimed as a finite
branch-identification algorithm.

#### Proof

Nested compactness makes the intersection nonempty.  If \(S,T\) both belong
to it, then \(\ell_j(S-T)=0\) for all \(j\).  Completeness of the basis gives
\(S=T\) in \(L^2(\gamma_\sigma)\).  Membership in \(\mathscr K\) proves
global optimality. \(\square\)

Moreover,

\[
 \operatorname{diam}\mathscr K^{(j)}\longrightarrow0.                  \tag{3.3}
\]

Otherwise two sequences a fixed distance apart would have cluster points in
the singleton intersection.

The finite recovery is also exact.  The elementary near-minimizer lemma used
in Theorem 2.1 says: if finite sets \(A_n\to A\) in Hausdorff distance and
\(f\) is continuous, then, with a vanishing tolerance dominating the modulus
of \(f\), the finite near-minimizers of \(f\) over \(A_n\) converge in
Hausdorff distance to \(\operatorname{Argmin}_A f\).  Apply this successively
to \(\ell_1,\ell_2,\ldots\).  For every fixed \(j\) one obtains finite sets
\(\mathscr K_n^{(j)}\) such that

\[
 d_H(\mathscr K_n^{(j)},\mathscr K^{(j)})\to0.                           \tag{3.4}
\]

Choose a diagonal \(n(j)\) for which the distance in (3.4) is at most
\(1/j\), and choose any \(T_j\in\mathscr K_{n(j)}^{(j)}\).  Equations
(3.3)--(3.4) give the finite-policy representation

\[
 \boxed{\quad T_j\longrightarrow T^\dagger
          \quad\text{in }L^2(\gamma_\sigma).\quad}                     \tag{3.5}
\]

Every \(T_j\) is obtained from a finite monotone-grid problem plus finitely
many scalar linear tie-breaks.

If \(\mu_j=(T_j)_\#\gamma_\sigma\) and
\(\mu^\dagger=(T^\dagger)_\#\gamma_\sigma\), then

\[
 W_2(\mu_j,\mu^\dagger)
 \le\|T_j-T^\dagger\|_{L^2(\gamma_\sigma)}\to0.                         \tag{3.6}
\]

Consequently the Gaussian-smoothed densities and all of their derivatives
converge locally uniformly.  The canonical potentials therefore satisfy

\[
 q_{\mu_j}\longrightarrow q_{\mu^\dagger}
 \quad\text{in }C^\infty_{\mathrm{loc}}(\mathbb R).                    \tag{3.7}
\]

At every continuity point of the monotone representative \(T^\dagger\), the
monotone approximants in (3.5) converge pointwise as well.

### 3.1 Selected free-boundary branch and global certificate

Let

\[
\begin{gathered}
\mu^\dagger=(T^\dagger)_\#\gamma_\sigma,\qquad
p^\dagger=\varphi*\mu^\dagger,\qquad
q^\dagger=-4\frac{(\sqrt{p^\dagger})''}{\sqrt{p^\dagger}},\\
c^\dagger=\varphi*q^\dagger,\qquad
A^\dagger(t)=k^2t^2-c^\dagger(t),\qquad
H^\dagger(t)=\frac{((A^\dagger)^{**})'(t)}{2k^2}.
\end{gathered}                                                          \tag{3.8}
\]

Then the selected objects solve the exact obstacle/free-boundary system

\[
 \mu^\dagger=d(\Phi_\sigma\circ H^\dagger),\qquad
 p^\dagger=\varphi*\mu^\dagger,\qquad
 T^\dagger=(H^\dagger)^{-1}_{\mathrm{gen}},                            \tag{3.9}
\]

with the Maxwell equal-slope conditions on every noncontact interval.  Unlike
the unselected fixed-point system, (3.8)--(3.9) is now tied to one precise
global branch by (3.1)--(3.5).

Its exact global certificate is

\[
 \operatorname{FI}(p_S\|p^\dagger)
 \le\mathbb E\,\delta_X^\dagger(S(X))
 \qquad\text{for every finite-energy competitor }S.                   \tag{3.10}
\]

Conversely, any free-boundary solution satisfying (3.10) lies in
\(\mathscr K\); imposing the scalar conditions (3.1) then forces it to equal
\(T^\dagger\).  Thus (3.8)--(3.10), together with the lexicographic scalar
selection, are a necessary-and-sufficient exact recursive representation of
the selected global policy.  They remain countably recursive rather than a
finite closed form.

For the strict nonlinear canonical instance, \(T^\dagger\) inherits every
proved global structural result: strict increase and unboundedness, analytic
left inverse, atomless law, and failure of a finite tail-gain limit on either
side.

## 4. What is and is not computationally settled

Theorems 2.1 and 3.1 are stronger than convergence of values:

* they give an exact finite-program limit for the full optimizer set;
* they select one exact global encoder even if several global encoders exist;
* they give convergence of the law and canonical dual potential, not merely
  of the scalar cost;
* globality of the limit follows from compactness and continuity, with the
  finite lower/upper value enclosures providing the limit certificate.

They do **not** justify saying that the nonlinear encoder has a finite tuple of
parameters or that its decimal digits are already effectively computable.
There are two distinct missing ingredients.

### 4.1 Value convergence does not select a branch

If \(\mathscr K\) has more than one member, a sequence of exact or approximate
finite minimizers may alternate between separated global branches.  The
near-minimizer sets of Theorem 2.1 converge, but an arbitrary chosen member
need not.  The nested selector in Section 3 resolves this mathematically, at
the cost of nested global tie-breaks.

### 4.2 Effective digits require an isolation modulus

Even if a global optimizer is unique, compactness only gives the positive
qualitative gap

\[
 \alpha(r)
 =\min_{\substack{T\in\mathscr E_D\\
             \|T-T^*\|_2\ge r}}
       [\mathcal J(T)-J^*] >0                           \tag{4.1}
\]

for each \(r>0\).  A digit-by-digit certified algorithm needs an effective
lower bound on \(\alpha(r)\), or the analogous separation moduli for all the
lexicographic stages.  Neither the present theory nor the claimed contraction
arguments supply such a bound.

There is a further, conditional reason not to expect a quadratic isolation
bound.  Suppose a global monotone representative has a range gap, equivalently
a jump at some source point \(x_0\), with left and right controlled-state
limits \(t_-<t_+\).  Let

\[
 C_x(t)=k^2(x-t)^2+R_p(t)
\]

be its fixed-decoder Bellman objective.  Both \(t_-\) and \(t_+\) minimize
\(C_{x_0}\).  For small \(\epsilon>0\), move the interval
\((x_0-\epsilon,x_0)\) prematurely to the upper branch:

\[
 S_\epsilon(x)=
 \begin{cases}
 t_+,&x_0-\epsilon<x<x_0,\\
 T(x),&\text{otherwise}.
 \end{cases}                                                            \tag{4.2}
\]

This is still nondecreasing and, because \(D>C\), belongs to
\(\mathscr E_D\) for all sufficiently small \(\epsilon\).  If
\(v(x)=\min_tC_x(t)\), coercivity bounds all relevant minimizers locally, so
both \(v(x)\) and \(C_x(t_+)\) are locally Lipschitz in \(x\).  Their equality
at \(x_0\) gives

\[
 0\le C_x(t_+)-C_x(T(x))=C_x(t_+)-v(x)
 \le L|x-x_0|.                                                          \tag{4.3}
\]

The exact Fisher-slack identity and globality then imply

\[
\begin{aligned}
0\le\mathcal J(S_\epsilon)-J^*
&\le\mathbb E\,\delta_X(S_\epsilon(X))=O(\epsilon^2),\\
\|S_\epsilon-T\|_2^2
&=(t_+-t_-)^2\varphi_\sigma(x_0)\epsilon+o(\epsilon).                  \tag{4.4}
\end{aligned}
\]

Thus along this sequence

\[
 \mathcal J(S_\epsilon)-J^*=O(\|S_\epsilon-T\|_2^4),                  \tag{4.5}
\]

which rules out any local or global quadratic growth condition around a
jumping optimizer.  The existence of a range gap for the exact canonical
optimizer has not been proved, so this is an explicitly conditional
obstruction.

### 4.3 A claimed contraction cannot supply uniqueness

In particular, rescaling a product norm cannot turn a noncontraction into a
contraction: for any scalar \(c>0\),

\[
 \frac{c\|F(x)-F(y)\|}{c\|x-y\|}
 =\frac{\|F(x)-F(y)\|}{\|x-y\|}.                        \tag{4.6}
\]

There is also a direct obstruction in the canonical instance.  A Gaussian
affine person-by-person fixed point has gain \(a>0\) satisfying

\[
 k^2(1-a)=\frac{a}{(1+a^2\sigma^2)^2},                  \tag{4.7}
\]

equivalently

\[
 a=\frac{k^2}{k^2+(1+a^2\sigma^2)^{-2}}.
\]

For \((k,\sigma)=(0.2,5)\), (4.7) has positive solutions near

\[
 a\approx0.04174243,\qquad0.30319605,\qquad0.95825757.  \tag{4.8}
\]

This multiplicity needs no floating-point root finder.  Clearing denominators
in (4.7) gives

\[
 P(a)=(1-a)(1+25a^2)^2-25a
 =1-26a+50a^2-50a^3+625a^4-625a^5.                     \tag{4.9}
\]

Direct rational evaluation gives

\[
\begin{array}{c|rrrrrr}
a&0.0417&0.0418&0.3031&0.3033&0.9582&0.9583\\ \hline
\operatorname{sgn}P(a)&+&-&-&+&+&-
\end{array}                                                              \tag{4.10}
\]

For example,
\(P(417/10000)=148791149948143/160000000000000000>0\) and
\(P(418/10000)=-6307287415049/5000000000000000<0\); the other four signs
are

\[
\begin{aligned}
P(3031/10000)&=-519191244234151/160000000000000000,\\
P(3033/10000)&= 562526645259607/160000000000000000,\\
P(4791/5000)&= 144776191000049/5000000000000000,\\
P(9583/10000)&=-3416004879578143/160000000000000000.
\end{aligned}
\]

The intermediate-value theorem on the three disjoint rational intervals
therefore proves the existence of at least three distinct fixed gains
exactly.

There cannot be a fourth positive solution.  Any solution lies in \((0,1)\)
and solves

\[
 \frac{a}{(1-a)(1+25a^2)^2}=\frac1{25}.
\]

The logarithmic derivative of the left side has the sign of

\[
 g(a)=1-75a^2+100a^3.
\]

Since \(g'(a)=150a(2a-1)\), while
\(g(0)>0\), \(g(1/2)<0\), and \(g(1)>0\), it has exactly two zeros in
\((0,1)\).  The left side is therefore monotone on exactly three consecutive
intervals, so a horizontal line has at most three intersections.  Together
with the rational sign brackets, this proves that (4.7) has exactly three
positive solutions.

Each is a genuine fixed point of the two-controller best-response map: its
Gaussian posterior decoder makes the first-controller Bellman objective a
strict quadratic whose unique minimizer has precisely the gain on the
right-hand side of (4.7).  Therefore no contraction can hold on any domain
containing these three fixed points.  Person-by-person uniqueness is
false, independently of nonlinear global uniqueness.

## 5. Exact conclusion

The strongest rigorous constructive statement presently available is

\[
 \boxed{
 \begin{gathered}
 \mathscr K=\lim_{n\to\infty}^{d_H}\mathscr K_n,\\
 \{T^\dagger\}=\bigcap_{j\ge0}\mathscr K^{(j)},\\
 T_j\to T^\dagger\text{ in }L^2(\gamma_\sigma),\quad
 (T_j)_\#\gamma_\sigma\to(T^\dagger)_\#\gamma_\sigma\text{ in }W_2.
 \end{gathered}}
\]

This genuinely selects and certifies an exact globally optimal policy as a
limit of finite global programs.  A stronger claim--a finite symbolic policy,
a finite terminating exact algorithm, or a certified decimal expansion with
an a priori rate--requires a new rigidity or effective-isolation theorem and
cannot be inferred from value convergence, Bellman/KKT self-consistency, or a
norm-rescaling contraction argument.
