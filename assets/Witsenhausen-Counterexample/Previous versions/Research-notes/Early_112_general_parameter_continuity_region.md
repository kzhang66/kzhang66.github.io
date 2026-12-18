# A parameter region forcing discontinuity in Witsenhausen's problem

*Proof note, 11 August 2026. This arbitrary-parameter extension is new and
not yet externally peer-reviewed. Its algebra, adjacent-slab construction,
and uniform small-bridge argument have been independently rederived and
hostile-audited.*

Consider the scalar Witsenhausen problem with

\[
X\sim N(0,\sigma^2),\qquad Z\sim N(0,1),\qquad
K=k^2>0.
\]

This note records the arbitrary-parameter form of the remote-owner and
owner-adjacent-slab contradiction. Write

\[
a_\sigma:=\frac{2\sigma}{\sqrt{1+4\sigma^2}},\qquad
v_\sigma:=1-a_\sigma,
\qquad
\rho_\sigma:=1-\frac1{2\sigma},
\]

and, when \(\sigma>1/2\),

\[
\chi_\sigma:=2-\frac1{a_\sigma}
=2-\frac{\sqrt{1+4\sigma^2}}{2\sigma}>0,
\]

\[
\kappa_\sigma:=
\frac{\sqrt{1+\chi_\sigma\sigma^2(4-\chi_\sigma)}-1}
     {2\chi_\sigma\sigma^2}.
\]

The optimized argument proves the following sufficient theorem:

\[
\boxed{
\sigma>\frac12,\qquad
0<K<\min\left\{\frac{2\sigma-1}{4\sigma},\ \kappa_\sigma\right\}
\quad\Longrightarrow\quad
\text{no globally optimal first-stage encoder has a continuous representative}.}
\tag{T}
\]

It suffices to rule out continuity of the monotone representative: for a
fixed controlled-state law, monotone rearrangement uniquely minimizes the
quadratic transport cost from the atomless Gaussian source, while leaving
the second-stage cost unchanged.

For \(\sigma=5\), the two upper bounds are \(0.45\) and
\(0.1548412321\ldots\), respectively.  Thus the canonical value
\(K=1/25=0.04\) lies strictly inside the region.

## 1. Optimized tail gain

For every \(g<\rho_\sigma\), an optimal monotone controlled-state map obeys

\[
T(A-)>gA
\]

for all sufficiently large \(A\).  Suppose instead that \(T(A-)\le gA\).
Because \(g<1-1/(2\sigma)\), choose

\[
g+\frac1\sigma<r<2-g
\]

and then choose \(\epsilon>0\) so that
\(r-\epsilon-g>1/\sigma\).  On

\[
E_A=[A-\sigma^2/A,A]
\]

replace the controlled state by \(rA\), and use decoder \(y\) on
\([(r-\epsilon)A,(r+\epsilon)A]\), retaining the incumbent decoder outside.
The first-stage saving is

\[
K\left\{(1-g)^2-(r-1)^2+o(1)\right\}A^2P(E_A),
\]

whose coefficient is positive because \(r<2-g\).  The new second-stage
cost on \(E_A\) is \(P(E_A)(1+o(1))\), and the complete source tail above
\(A\) costs \(O(P(X>A))=O(P(E_A))\).  Below \(E_A\), entry into the new
decoder window requires

\[
Z>(r-\epsilon-g)A>A/\sigma.
\]

Consequently that leakage is

\[
\operatorname{poly}(A)e^{-(r-\epsilon-g)^2A^2/2}
=o\left(e^{-A^2/(2\sigma^2)}\right)=o(P(E_A)).
\]

The order-\(A^2P(E_A)\) saving contradicts globality.  Reflection gives
the corresponding negative-tail result.  The two strict inequalities

\[
r-g>1/\sigma,\qquad |r-1|<1-g
\]

are simultaneously feasible exactly when \(g<1-1/(2\sigma)\), so
\(\rho_\sigma\) is the sharp constant for this visible-slab competitor.

If \(\rho_\sigma>2K\), choose \(g\) with \(2K<g<\rho_\sigma\).  The
remote-owner edge

\[
c-b\le 2K(a-x)
\]

then cannot descend from the positive tail to the origin: action drops
while the source coordinate remains positive telescope to at most \(2K\),
whereas the starting action is at least \(g\).  This produces cofinal
positive contacts with subquadratic decoder risk.  The first restriction
in (T) is precisely \(\rho_\sigma>2K\).

## 2. General rate and superidentity bounds

Normalize a left-minimal subquadratic contact to action one, and denote its
normalized source by \(a\).  Posterior concentration gives, for any bare
source/action bin with normalized coordinates \((s,w)\), \(w\ne1\),

\[
\frac{s^2}{2\sigma^2}+\frac{(1-w)^2}{2}
\ge \frac{a^2}{2\sigma^2}.
\tag{1}
\]

Apply (1) to a source slab at \(a-\gamma\), whose heaviest action bin is
\(1-j\).  Bellman comparison gives

\[
j^2\ge\frac{2a\gamma-\gamma^2}{\sigma^2},
\qquad
j\le2\{\gamma+(1-a)\}.
\]

After writing \(t=\gamma/a\) and maximizing, one obtains

\[
\frac{1-a}{a}\ge
\max_{0<t<1}\left\{\frac{\sqrt{2t-t^2}}{2\sigma}-t\right\}
=\frac{\sqrt{1+4\sigma^2}}{2\sigma}-1.
\]

The universal upper gain \(T(x)\le2x+O(1)\) supplies the other endpoint:

\[
\boxed{\frac12\le a\le a_\sigma,\qquad 1-a\ge v_\sigma.}
\tag{2}
\]

## 3. General owner-adjacent-slab polynomial

Assume continuity.  For fixed \(0<u\le v_\sigma\), the bridge action
\((1-u)C\) is occupied.  Its Bellman risk cliff and posterior owner give a
drop \(q\) satisfying

\[
q\ge q_0(u):=\sqrt{Ku(2v_\sigma-u)}.
\tag{3}
\]

If \(a_t\le a\) is the bridge source and \((x,1-u-q)\) its owner, then

\[
q\le2K(a_t-x).
\tag{4}
\]

Although the owner cell itself may be exponentially thin, a full physical
source slab immediately to its right has the same normalized source
coordinate \(x\).  It remains a macroscopic distance to the left of the
bridge source because \(a_t-x\ge q/(2K)>0\).  Monotonicity maps this slab
into actions between the owner action \(1-u-q\) and the bridge action
\(1-u\).  Its Gaussian source rate is therefore the bare rate at \(x\), and

\[
x\le a_t-\frac{q}{2K}\le a-\frac{q}{2K}.
\]

Applying (1) to its heaviest action bin forces

\[
D_a(u,q):=
\frac{(a-q/(2K))^2-a^2}{2\sigma^2}
+\frac{(u+q)^2}{2}\ge0.
\tag{5}
\]

Equivalently,

\[
\boxed{
D_a(u,q)=Aq^2+(u-Ba)q+\frac{u^2}{2},\quad
A=\frac12+\frac1{8K^2\sigma^2},\quad
B=\frac1{2K\sigma^2}.}
\tag{6}
\]

## 4. Refined owner cap and the exact uniform small-\(u\) condition

The coarse consequence of (4) is \(q\le2Ka\).  A strictly better one comes
from the universal upper gain at the positive owner:

\[
1-u-q\le2x.
\]

Since (T) implies \(K<1\), (4) therefore gives

\[
\boxed{q\le\bar q(a,u):=\frac{K(2a-1+u)}{1-K}.}
\tag{7}
\]

At \(u=0\), the positive root of \(D_a(0,q)\) is

\[
r_a:=\frac{Ba}{A}=\frac{4Ka}{1+4K^2\sigma^2},
\]

and

\[
D_a(0,q)=Aq(q-r_a).
\]

Moreover

\[
\frac{\bar q(a,0)}{r_a}
=\frac{1+4K^2\sigma^2}{4(1-K)}
 \left(2-\frac1a\right).
\tag{8}
\]

The right side increases with \(a\), so it is uniformly below one on the
whole interval (2) exactly when

\[
\boxed{
\chi_\sigma(1+4K^2\sigma^2)<4(1-K).}
\tag{9}
\]

Solving the quadratic inequality (9) for \(K>0\) gives
\(K<\kappa_\sigma\), the second restriction in (T).

Here is the uniformity argument, including \(a\downarrow1/2\).  Under the
strict inequality (9), choose \(R<1\) such that

\[
\bar q(a,0)\le Rr_a\qquad(1/2\le a\le a_\sigma).
\]

Since

\[
r_a\ge r_{1/2}=\frac{2K}{1+4K^2\sigma^2}>0,
\]

all sufficiently small fixed \(u>0\) satisfy

\[
\bar q(a,u)\le R'r_a
\]

uniformly in \(a\), for some \(R'<1\).  Any feasible owner obeys
\(q_0(u)\le q\le\bar q(a,u)\); otherwise (3) and (7) already contradict
one another.  For such a \(q\),

\[
\frac{D_a(u,q)}q
\le -A(1-R')r_{1/2}+u+\frac{u^2}{2q_0(u)}.
\]

As \(u\downarrow0\), the last two terms tend to zero because
\(q_0(u)\asymp\sqrt u\).  Thus a sufficiently small fixed
\(0<u\le v_\sigma\) makes \(D_a(u,q)<0\) for every possible \(a,q\), in
contradiction with (5).

## 5. Where this proof stops

There are two independent failure surfaces.

1. If \(\rho_\sigma\le2K\), the universal owner-edge telescope no longer
   prevents a positive owner chain from reaching the origin.  The proof then
   does not produce the required cofinal subquadratic contacts.
2. If (9) fails, then at \(a=a_\sigma\) the allowed upper owner cap reaches
   or exceeds the positive root of \(D_a(0,\cdot)\).  The known scalar
   inequalities therefore permit an owner with \(D_a\ge0\).  This is an
   obstruction to this argument, not evidence that a continuous optimum
   exists.

Using only the coarser cap \(q\le2Ka\) together with a midpoint source slab
replaces the optimized owner-adjacent calculation by

\[
K<\frac{\sqrt3}{4\sigma}.
\]

The owner-adjacent slab and refined cap (7) are strictly stronger for the
large-\(\sigma\) regime; for \(\sigma=5\), they raise the coarse midpoint
threshold from \(0.08660254\ldots\) to \(0.15484123\ldots\).

## 6. Numerical interpretation and scope

In the conventional parameter \(k=\sqrt K\), selected cross-sections of the
proved open region are

| \(\sigma\) | proved range \(0<k<k_{\max}(\sigma)\) |
|---:|---:|
| \(0.6\) | \(k<0.288675\) |
| \(1\) | \(k<0.500000\) |
| \(2\) | \(k<0.575798\) |
| \(5\) | \(k<0.393499\) |
| \(10\) | \(k<0.286030\) |

For the frequently studied scaling \(k=1/\sigma\), condition (T) holds for
\(\sigma>1.686141\ldots\), including the canonical point
\((k,\sigma)=(0.2,5)\). As \(\sigma\to\infty\),

\[
\kappa_\sigma\sim\frac{\sqrt3}{2\sigma}.
\]

Outside (T), this proof is inconclusive. Failure of either scalar condition
does **not** imply that a continuous optimum exists. No nondegenerate
positive \((k,\sigma)\) region of exact affine or continuous global
optimality is currently established. An earlier project claim of an exact
affine phase must be withdrawn: it depended on a relative
Fisher--Wasserstein contraction inequality that fails. The degenerate
boundaries \(k=0\), \(\sigma=0\), or zero observation noise are separate.

## References for the prior frontier

- Y. Wu and S. Verdú, [*Witsenhausen's Counterexample: A View from Optimal
  Transport Theory*](https://skoge.folk.ntnu.no/prost/proceedings/cdc-ecc-2011/data/papers/1145.pdf),
  CDC-ECC 2011. They prove the analytic-left-inverse structure and explicitly
  leave continuity, as well as universal strict affine suboptimality, open.
- A. Ajorlou and A. Jadbabaie, [*Local Optimality of Almost Piecewise-Linear
  Quantizers for Witsenhausen's Problem*](https://arxiv.org/pdf/1604.03806),
  2019 version. Their segmented policies are local minima, not certified
  global optimizers.
