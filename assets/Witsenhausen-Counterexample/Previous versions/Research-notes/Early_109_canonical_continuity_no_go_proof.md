# Discontinuity of every canonical Witsenhausen optimizer

*Proof note, 11 August 2026. This is a new argument, not yet externally
peer-reviewed. Its identities, signs, rate comparisons, constants, and
quantifiers have been independently hostile-audited three times.*

This note records a self-contained proof architecture for the canonical
parameters

\[
X\sim N(0,25),\qquad Z\sim N(0,1),\qquad K=k^2=1/25.
\]

Let \(T\) be a team-global monotone Bellman representative, \(U=T(X)\),
\(Y=U+Z\), and

\[
h(y)=E[U\mid Y=y],\qquad
R(t)=E_Z\{t-h(t+Z)\}^2.
\]

**Theorem.** For the canonical parameters
\((k^2,\sigma^2)=(1/25,25)\), no globally optimal first-stage encoder has a
continuous representative.

It is enough to prove this for the monotone representative. Indeed, fixing
the controlled-state law fixes the second-stage cost, while monotone
rearrangement uniquely minimizes the quadratic first-stage transport cost
from the atomless Gaussian source. Equality at a global optimum therefore
identifies any optimal encoder almost everywhere with its monotone
representative. A continuous function cannot agree almost everywhere with a
monotone function having a jump.

The proof uses the established facts that an optimum exists and has a
strictly increasing, two-sided-unbounded monotone representative. Pointwise
Bellman optimality follows by holding the posterior decoder fixed; under the
contradiction hypothesis of continuity, its almost-everywhere form extends
to every source point. Bellman comparison with one fixed action gives linear
growth of \(T\), and the Gaussian posterior formula then gives linear growth
of \(h\). All remaining estimates are derived below.

## 1. Exact identities

For a competitor action \(t\), define the fixed-decoder Bellman slack

\[
\delta_x(t)=K(x-t)^2+R(t)-K\{x-T(x)\}^2-R(T(x)).
\]

Thus \(\delta_x(t)\ge0\). For any competing encoder \(S\), let
\(p_S\) and \(h_S\) denote its Gaussian output density and posterior mean.
Holding \(h\) fixed and then rematching the decoder gives the exact identity

\[
J(S)-J(T)
=E\delta_X(S(X))-\operatorname{FI}(p_S\Vert p), \tag{1}
\]

where the Gaussian score/posterior identity gives

\[
\operatorname{FI}(p_S\Vert p)
=\int p_S(y)\{h_S(y)-h(y)\}^2\,dy. \tag{2}
\]

Consequently, globality is exactly the inequality
\(\operatorname{FI}(p_S\Vert p)\le E\delta_X(S(X))\) for every \(S\).

If \((A,C)\) and \((x,u)\) are ordered selected graph points, \(x<A\) and
\(u<C\), comparison of the same actions at the two sources gives

\[
0\le \delta_x(C)\le 2K(A-x)(C-u). \tag{3}
\]

Finally, with \(e_C(z)=C-h(C+z)\), differentiation and Gaussian integration
by parts give the translated stationarity identity

\[
2E e_C(Z)+E\{Z e_C(Z)^2\}=R'(C)=2K(A-C). \tag{4}
\]

Also

\[
h'(y)=\operatorname{Var}(U\mid Y=y). \tag{5}
\]

## 2. Eventual half-gain

For all sufficiently large \(A>0\),

\[
T(A-)>A/2. \tag{6}
\]

Indeed, if \(T(A-)\le A/2\), replace \(T(x)\) by \(x\) on
\(E_A=[A-25/A,A]\), and replace the decoder by \(g(y)=y\) on
\(W_A=[3A/4,5A/4]\).  On \(E_A\), the first-stage saving is at least

\[
K\,P(E_A)(A/2-25/A)^2.
\]

The new second-stage cost on this slab is \(P(E_A)\{1+o(1)\}\).  Below the
slab, entering \(W_A\) requires \(Z\ge A/4\), so the total extra cost is
\(\operatorname{poly}(A)e^{-A^2/32}\).  Above the slab, charging the full
new error \(Z^2\) costs at most \(P(X>A)\).  Gaussian Mills scaling gives

\[
P(E_A)/P(X>A)\to e-1.
\]

The order-\(A^2P(E_A)\) saving therefore dominates, contradicting globality.
Reflection gives \(T(-A+)<-A/2\).  Bellman comparison with one fixed action
also gives

\[
T(A)\le2A+O(1) \quad(A\to+\infty). \tag{7}
\]

## 3. Pinning and the remote-owner edge

At a positive contact \((A,C)\), clamp the complete source tail \(x\ge A\)
to \(C\).  The clamped controlled state is at most \(C\), has an atom of
mass \(Q_A=P(X\ge A)\) at \(C\), and its posterior mean is at most \(C\).
The exact fixed-decoder/Fisher identity and (3) yield

\[
Q_A E(e_C^-)^2
\le \operatorname{FI}(p_{\rm clamp}\Vert p)
\le2K\int_A^\infty(x-A)\{T(x)-C\}\gamma_5(x)\,dx. \tag{8}
\]

The linear action bound and the exact Gaussian tail moments imply

\[
E(e_C^-)^2=O(1). \tag{9}
\]

The linear posterior bound then gives, for contacts on any scale \(r\),

\[
E\{|Z|(e_C^-)^2\}=o(r). \tag{10}
\]

Now suppose positive contacts satisfy

\[
A_n/r_n\to a>0,\quad C_n/r_n\to c>0,\quad
R(C_n)/r_n^2\to d^2>0.
\]

Set \(v_n=e_{C_n}/r_n\).  By (9), the negative parts of \(v_n\) vanish in
Gaussian \(L^2\).  Divide (4) by \(r_n^2\).  Linear growth and (10) justify
the limit and give

\[
E\{Z v(Z)^2\}=0
\]

for every subsequential nonnegative decreasing limit \(v\).  Gaussian
covariance is strictly negative for a nonconstant decreasing function, so
\(v\equiv d\).  Consequently

\[
e_{C_n}/r_n\to d,\qquad h(C_n+z)/r_n\to b:=c-d \tag{11}
\]

locally uniformly and in Gaussian \(L^2\).

By (5), integration over a fixed observation window supplies bounded
\(z_n\) such that

\[
\operatorname{Var}(U\mid Y=C_n+z_n)=o(r_n).
\]

Thus \(U/r_n\to b\) in conditional \(L^2\) at that observation.  Half-gain,
reflection, and linear growth restrict the relevant sources/actions to an
\(O(r_n)\) rectangle.  Partition it into physical unit source/action bins.
One positive-mass interval \(E_n\) has conditional posterior fraction
\(e^{-o(r_n^2)}\), and after subselection

\[
s/r_n\to x,\qquad T(s)/r_n\to b
\]

uniformly on \(E_n\).

Write \(m_n=P(X\in E_n)\). Bayes' formula at
\(y_n=C_n+z_n\) gives

\[
p(y_n)\le m_n
       \exp\{-d^2r_n^2/2+o(r_n^2)\}. \tag{12}
\]

Now make the single collapse competitor \(S_n=C_n\) on \(E_n\) and
\(S_n=T\) off \(E_n\). On every fixed window translated by \(C_n\), the
new atom-like contribution \(m_n\varphi(y-C_n)\) exponentially dominates
the old output by (12), while score integration transfers (12) from
\(y_n\) to that whole fixed window. Hence there

\[
h_{S_n}(C_n+z)/r_n\to c,
\qquad h(C_n+z)/r_n\to b
\]

locally uniformly. Formula (2), first on \(|z|\le M\) and then with
\(M\to\infty\), yields

\[
\liminf_n\frac{\operatorname{FI}(p_{S_n}\Vert p)}{m_nr_n^2}\ge d^2.
\]

On the other hand, (1), (3), and the uniform coordinates of \(E_n\) give

\[
\limsup_n\frac{\operatorname{FI}(p_{S_n}\Vert p)}{m_nr_n^2}
\le2K(a-x)d.
\]

Dividing by \(d>0\) yields the owner edge

\[
d=c-b\le2K(a-x). \tag{13}
\]

The half-gain inequalities imply that this owner satisfies

\[
0<x<a,\qquad0<b<c. \tag{14}
\]

For if \(b\le0\), then \(x\le0\), \(b\le x/2\), while \(c\ge a/2\);
(13) would imply

\[
0<c-2Ka\le b-2Kx\le(1/2-2K)x\le0.
\]

## 4. Cofinal subquadratic contacts

Start at typical Bellman points with source coordinate \(r_n+o(1)\). By
(6)-(7), after normalization their actions lie
in a fixed interval \([1/2,L]\).  If its risk has a positive quadratic
limit, apply the owner construction.  Iterate at finite depth.  If
\((a_j,c_j)\) are the normalized descendants, (13) telescopes:

\[
c_0-c_j\le2K(a_0-a_j)\le2K. \tag{15}
\]

By (14), every descendant remains positive, and hence

\[
c_j\ge1/2-2K=0.42. \tag{16}
\]

At each fixed depth, pass to a nested subsequence on which the normalized
risk has a limit. If all descendants in this fixed annulus had risk at
least \(\epsilon r_n^2\), every owner drop would be at least
\(\sqrt\epsilon\), contradicting (15) after finitely many steps. Letting
\(\epsilon\downarrow0\) and taking the standard diagonal of these finite
depth subsequences gives contacts
\((A_n,C_n)\) in fixed positive source/action annuli such that

\[
R(C_n)=o(C_n^2). \tag{17}
\]

## 5. The output-rate lemma

Normalize (17) by \(C_n\), and choose among graph-limit points with action
coordinate one the smallest source coordinate \(a\).  Actual graph points
converging to \((a,1)\) differ in action from the old contacts by \(o(C_n)\).
The two-contact inequalities imply that (17) is retained.  Left minimality
has the following compactness consequence: for every \(\delta>0\), some
\(\epsilon>0\) satisfies, eventually,

\[
|T(x)/C_n-1|<\epsilon\quad\Longrightarrow\quad
x/C_n\ge a-\delta. \tag{18}
\]

From (17), monotonicity of \(C_n-h(C_n+z)\), and (5), choose bounded
\(z_n\) such that

\[
U/C_n\to1
\quad\text{in conditional }L^2
\quad\text{given }Y=C_n+z_n. \tag{19}
\]

Let a fixed-physical-width source slab be centered at \(sC_n\).  Partition
its \(O(C_n)\)-wide action image into physical unit bins and retain a
heaviest bin.  Its source mass is

\[
\exp\{-s^2C_n^2/50+o(C_n^2)\}.
\]

If its normalized action tends to \(u\ne1\), its output contribution at
\(C_n+z_n\) is at least

\[
\exp\left[-C_n^2\left\{s^2/50+(1-u)^2/2\right\}
           +o(C_n^2)\right]. \tag{20}
\]

On the other hand, (18) bounds the complete near-one contribution by

\[
\exp\{-(a-\delta)^2C_n^2/50+o(C_n^2)\}. \tag{21}
\]

Conditional concentration (19) says that the *total* far contribution is
\(o(1)\) relative to the near-one contribution. Hence the one far bin in
(20) cannot be exponentially larger than the complete near-one upper bound
in (21). Comparing their exponents and then sending \(\delta\downarrow0\)
proves the exact output-rate inequality

\[
\boxed{\frac{s^2}{50}+\frac{(1-u)^2}{2}\ge\frac{a^2}{50}.} \tag{22}
\]

No large-deviation principle is assumed here; the only rates are the bare
Gaussian source rate and the Gaussian likelihood of one physical bin.

## 6. A uniform superidentity margin

At a subquadratic contact, (4), monotonicity of \((e_C^+)^2\), (10), and
Cauchy-Schwarz give

\[
R'(C_n)\le2\sqrt{R(C_n)}+E\{|Z|(e_{C_n}^-)^2\}=o(C_n).
\]

Therefore \(a\le1\).  Write \(\eta=1-a\).  Fix \(0<\gamma<a\), take a
source slab at \((a-\gamma)C_n\), and retain a heaviest action bin.  Left
minimality makes its limiting action \(1-j\) with \(j>0\).  Equation (22)
and Bellman comparison with the outer contact give, respectively,

\[
j^2\ge\frac{2a\gamma-\gamma^2}{25},\qquad
j\le2(\gamma+\eta). \tag{23}
\]

Putting \(t=\gamma/a\) and maximizing over \(0<t<1\) yields

\[
\frac{1-a}{a}\ge\frac{\sqrt{101}}{10}-1.
\]

Consequently

\[
\frac12\le a\le a_*:=\frac{10}{\sqrt{101}},\qquad
1-a\ge v_*:=1-\frac{10}{\sqrt{101}}>0. \tag{24}
\]

The lower bound \(a\ge1/2\) follows from (7).

## 7. Continuity gives the forbidden bridge

Assume now that \(T\) is continuous. Since it is strictly increasing and
unbounded, it is a homeomorphism of \(\mathbb R\). Fix
\(u=v_*/2\). The action

\[
t_n=(1-u)C_n
\]

must be occupied.  Let its selected source satisfy
\(A_{t,n}/C_n\to a_t\le a\).

Bellman comparison at the outer contact gives the risk cliff

\[
\liminf\frac{R(t_n)}{C_n^2}
\ge Ku\{2(1-a)-u\}
\ge Ku(2v_*-u)>0. \tag{25}
\]

Apply the remote-owner theorem to this bridge contact.  Its owner has
normalized action \(b=1-u-q\) and source \(x<a_t\), where

\[
q\ge q_0:=\sqrt{Ku(2v_*-u)},\qquad
q\le2K(a_t-x)\le2Ka. \tag{26}
\]

Both \(x\) and \(b\) are positive by (14).  A source slab at the midpoint
\(m=(x+a_t)/2\) maps, by monotonicity, into actions between \(b\) and
\(1-u\).  Retain a heaviest physical action bin with normalized action
\(w\).  Then

\[
m\le a-\frac{q}{4K},\qquad 1-w\le u+q.
\]

Applying (22) to this midpoint bin forces

\[
D_a(u,q):=
\frac{(a-q/(4K))^2-a^2}{50}+\frac{(u+q)^2}{2}\ge0. \tag{27}
\]

For \(K=1/25\), however,

\[
D_a(u,q)=\frac{41}{32}q^2+\left(u-\frac a4\right)q+\frac{u^2}{2}. \tag{28}
\]

This is convex in \(q\), so its maximum on the interval in (26) occurs at
an endpoint.  At the upper endpoint,

\[
\frac{D_a(u,2a/25)}{a^2}
=\frac12(u/a)^2+\frac{2}{25}(u/a)-\frac{59}{5000}<0,
\]

because \(u/a\le2v_*<1/100\).  At the lower endpoint,

\[
\frac{D_a(u,q_0)}{q_0}
\le\left(\frac{41}{160}+1+\frac52\right)v_*-\frac18
<0.
\]

Thus \(D_a(u,q)<0\) throughout (26), contradicting (27).

This contradiction proves the theorem. In particular, the canonical
monotone optimal map has at least one jump (the stronger construction gives
such obstructions cofinally in both tails, but that strengthening is not
needed here).

## 8. Audit of assumptions

1. No oddness or uniqueness is used.  Reflection is applied to a reflected
   global optimizer only to obtain the negative half-gain needed to locate
   posterior owners.
2. Continuity is used only in Section 7 to ensure that \((1-u)C_n\) is an
   occupied action.  If Bellman optimality was initially known only almost
   everywhere, continuity extends it to every source by density and
   continuity of the fixed-decoder loss.
3. Analyticity of the inverse is not used.
4. The proof is specific to the canonical numerical pair
   \((K,\sigma^2)=(1/25,25)\).  The same architecture gives an explicit
   parameter inequality in place of (28), but that inequality need not have
   the same sign for all parameters.
5. Continuous encoders remain dense in value.  The conclusion is a
   nonattainment/rigidity theorem, not a positive objective gap between
   continuous and discontinuous policy classes.

## References establishing the prior frontier

- Y. Wu and S. Verdú, [*Witsenhausen's Counterexample: A View from Optimal
  Transport Theory*](https://www.stat.yale.edu/~yw562/reprints/wasswitz.cdc11.pdf),
  CDC-ECC 2011. Their Theorem 2 proves strict increase, unboundedness,
  piecewise real analyticity, and a real-analytic left inverse; their
  accompanying remark explicitly notes that this does not imply continuity.
- A. Ajorlou and A. Jadbabaie, [*Local Optimality of Almost Piecewise-Linear
  Quantizers for Witsenhausen's Problem*](https://arxiv.org/pdf/1604.03806),
  2019 version, pp. 2–3. They explicitly list continuity among the unknown
  topological properties and repeat that an analytic left inverse does not
  imply it.
