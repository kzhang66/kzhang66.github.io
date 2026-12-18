# A4 compact-strategy inequality audit

## Verdict

The common-law product inequality, the Hermite density upper envelope, and the
concavity-chord/constrained minimization are mathematically valid after their
hypotheses are stated precisely.  They do **not** by themselves certify the
reported compact value

\[
0.1663354485753>T_4:=\frac{83}{500}\frac{512}{511}
=\frac{10624}{63875}=0.1663248532289628\ldots .
\]

The archive still lacks two global, directed steps: (i) four affine lower
supports for the edge integrals on a domain large enough to make localization
noncircular, and (ii) an exhaustive outward-rounded cover of the resulting
compact finite-dimensional lower function.  A floating local minimizer is an
upper bound on the infimum of that lower function, not a lower certificate.

A recurring necessary hypothesis is

\[
\operatorname {essdiam}(Z)\le D.
\]

The scalar condition \(\operatorname {sd}(Z)\le D/2\) is a consequence, not a
substitute.  The product lemma, the oriented Hermite envelopes, and the
within-block \(\eta=e^{-D^2/4}\) credit may not be applied to a law known only
through its variance.

## 1. Common-law opposite-tail product lemma

### Theorem

Let \(EZ=0\), \(EZ^2=v\), and \(\operatorname {essdiam}(Z)\le D\).  Put

\[
R_+(u)=E e^{uZ-Z^2/2},\qquad R_-(u)=E e^{-uZ-Z^2/2}.
\]

Then, for every real \(u\),

\[
R_+(u)R_-(u)\ge P_6(u,v),
\]

where

\[
P_6(u,v)=e^{-v}+u^2v e^{v-D^2/2}+e^{-D^2}
\left(\cosh(u\sqrt{2v})-1-u^2v+\frac{u^4v^2}{6}
+\frac{u^6v^3}{30}\right).
\]

### Proof

Let \(Z'\) be an independent copy, \(\Delta=Z-Z'\), and
\(S_0=Z^2+Z'^2\).  Exchangeability gives

\[
R_+(u)R_-(u)=E\{e^{-S_0/2}\cosh(u\Delta)\}.
\]

The constant term satisfies

\[
E e^{-S_0/2}=(E e^{-Z^2/2})^2\ge e^{-v}
\]

by Jensen.  For \(v>0\), apply Jensen under the probability measure tilted by
\(\Delta^2/(2v)\).  Since

\[
E(\Delta^2S_0)=2E Z^4+2v^2,
\]

and \(|\Delta|\le D\) implies

\[
2E Z^4+6v^2=E\Delta^4\le D^2E\Delta^2=2D^2v,
\]

one obtains

\[
E(e^{-S_0/2}\Delta^2)
\ge 2v\exp\!\left(-\frac{D^2-2v}{2}\right).
\]

Centering and diameter also give \(|Z|\le D\), hence
\(e^{-S_0/2}\ge e^{-D^2}\).  The even moments obey

\[
E\Delta^{2k}\ge(E\Delta^2)^k=(2v)^k\quad(k\ge2),
\]

and the first two upgrades are

\[
E\Delta^4=2m_4+6v^2\ge8v^2,
\]

\[
E\Delta^6=2m_6+30vm_4-20m_3^2\ge32v^3.
\]

For the last inequality use
\(m_6\ge m_4^2/v\),
\(m_3^2\le v(m_4-v^2)\), and \(m_4\ge v^2\): the right side is at least
\((2x^2+10x+20)v^3\ge32v^3\), where \(x=m_4/v^2\ge1\).
Inserting these bounds term by term in the series for \(\cosh\) gives exactly
\(P_6\).  The case \(v=0\) follows directly (or by continuity).  No minimax
interchange or simultaneous extremizer assumption is used.

In the application, if \(c=w_2\phi(u)\), \(b_-=c\ell_-\), and
\(b_+=c\ell_+\), the valid density-product constraint is

\[
xy\ge p:=\max\{b_-b_+,c^2P_6(u,v)\}.
\]

It is essential that \(x\) and \(y\) are the two opposite-tail densities of
the **same** central law.  Minimizing over all \((x,y)\) satisfying the displayed
constraint enlarges the actual feasible set and is therefore safe for a lower
bound.

## 2. Uniform Hermite upper envelope

Let

\[
\rho=\sqrt{D^2-4v},\qquad L=\frac{D+\rho}{2},\qquad
S=\frac{D-\rho}{2};
\]

thus \(L+S=D\) and \(LS=v\).  If the centered support has essential endpoints
\(-a,b\), Bhatia--Davis and \(a+b\le D\) imply

\[
v\le ab\le b(D-b),\qquad v\le ab\le a(D-a),
\]

so \(a,b\le L\) and \(\operatorname {supp}Z\subset[-L,L]\).

For \(f_t(z)=e^{tz-z^2/2}\),

\[
f_t'''(z)=\{(t-z)^3-3(t-z)\}f_t(z)>0
\]

whenever \(t-D>\sqrt3\).  The quadratic Hermite interpolant through \(-S\)
with multiplicity two and through \(L\) with multiplicity one majorizes
\(f_t\) on \([-L,L]\), because its remainder has sign
\((z+S)^2(z-L)f_t'''(\xi)/6\le0\).  Its expectation depends only on
\(1,EZ,EZ^2\), so

\[
E f_t(Z)\le
\frac LD e^{-tS-S^2/2}+\frac SD e^{tL-L^2/2}.
\]

Consequently the archived

\[
U=c\left[\frac LD e^{-uS-S^2/2}+\frac SD e^{uL-L^2/2}\right]
\]

is a rigorous common upper bound for both reflected central densities.  For
\(D=0.23\) it holds uniformly on \(u\in[2,4.4]\), indeed for every
\(u\ge2\), because \(2-D=1.77>\sqrt3\).

The analogous posterior-displacement envelope needs the same argument for
\(h_t(z)=zf_t(z)\).  Here

\[
\frac{h_t'''(z)}{f_t(z)}
=3((t-z)^2-1)+z(t-z)((t-z)^2-3).
\]

It is positive uniformly for the application's \(2\le t\le7\) and
\(|z|\le0.23\).  For \(z\ge0\) this is immediate.  For \(z<0\), with
\(r=-z\) and \(a=t+r\), it is bounded below by

\[
q(a)=3(a^2-1)-D a(a^2-3),\qquad 2\le a\le7.23.
\]

The concave quadratic \(q'(a)=6a-3D(a^2-1)\) is positive at both endpoints,
and \(q(2)>0\).  Thus the density and numerator envelopes are uniform on the
whole stated box.  The edge routine must return a nonnegative **inward error
magnitude**.  If it instead returns a signed posterior mean, a formula such as
\(g-e_L-e_R\) has the wrong sign on the negative tail.  The archived event-2919
routine satisfies this condition: it uses `max(nup,0)/lo` on the positive tail
and `max(-nlo,0)/up` on the negative tail.  A later reconstruction helper that
returns the signed two-point posterior mean is therefore not faithful to that
routine.

## 3. Concavity chord and constrained minimizer

For

\[
H(a,x,q)=\frac{q^2ax}{a+x},
\]

the map \(x\mapsto H(a,x,q)\) is increasing and concave.  If
\(b_i\le x_i\le U_i\), its secant is a lower support on that interval:

\[
H(a_i,x_i,q_i)-H(a_i,b_i,q_i)
\ge\lambda_i(x_i-b_i),
\]

\[
\lambda_i=\frac{q_i^2a_i^2}{(a_i+b_i)(a_i+U_i)}.
\]

This is a chord, not a tangent: a tangent to a concave function is an upper
bound and would be invalid here.

Under \(x_1x_2\ge p\), the exact chord gain is obtained on

\[
I=\left[\max\{b_1,p/U_2\},\ \min\{U_1,p/b_2\}\right]
\]

by clipping

\[
\widehat x=\sqrt{\lambda_2p/\lambda_1}
\]

to \(I\), and evaluating

\[
\Gamma=\lambda_1(\widehat x-b_1)
+\lambda_2(p/\widehat x-b_2).
\]

Zero slopes and empty/inconsistent intervals must be handled explicitly and
fail closed.  The weaker formula

\[
\max\{0,2\sqrt{\lambda_1\lambda_2p}
-\lambda_1b_1-\lambda_2b_2\}
\]

is also safe by AM--GM.  It merely discards the box constraints.

If the nonlinear \(H\)'s are minimized directly, it suffices to check the
endpoints and, when it lies in the feasible interval,

\[
x_*=\frac{q_2a_1a_2\sqrt p-q_1a_1p}
{q_1a_1a_2-q_2a_2\sqrt p}.
\]

If the denominator interval contains zero, a directed implementation must
branch or use endpoint/derivative monotonicity; it may not divide the interval
ball naively.

## 4. Center/unary curvature split

Let \(W=\operatorname {diag}(w)\), \(P_w=W-ww^T\), let \(A\) be the
cumulative-gap map, and put

\[
C(g,m)=K(Ag-m)^TP_w(Ag-m),\qquad Q=KA^TP_wA.
\]

For every \(0<\alpha<1\), exact expansion about \((g_0,m_0)\), followed by
minimization of the unretained quadratic in \(\delta g\), gives

\[
\begin{split}
C(g,m)\ge{}&C_0+\nabla_gC_0\cdot\delta g
+\nabla_mC_0\cdot\delta m+\alpha\,\delta g^TQ\delta g\\
&-\frac{K\alpha}{1-\alpha}\,\delta m^TW\delta m.
\end{split}
\]

Indeed,
\(P_wA(A^TP_wA)^{-1}A^TP_w=P_w\): both sides act on the rank-four
mean-zero quotient, since the four cumulative-gap columns span it.  The exact
remainder after minimizing is
\(-K\alpha(1-\alpha)^{-1}\delta m^TP_w\delta m\), and replacing \(P_w\) by
\(W\) is safe because \(0\preceq P_w\preceq W\) and the coefficient is
negative.

For a block unary term

\[
U_j(s)=w_j\{K(\sigma_j-s)^2+\eta s^2\}
\]

and an affine edge slope \(p_j(s-s_{0j})\), every \(0<\beta<1\) gives

\[
U_j(s)+p_j\delta s\ge U_j(s_{0j})
-\frac{\ell_j^2}{4(1-\beta)w_j(K+\eta)}
+\beta w_j(K+\eta)\delta s^2,
\]

where

\[
\ell_j=2w_j\{(K+\eta)s_{0j}-K\sigma_j\}+p_j.
\]

This is just completion of the remaining \((1-\beta)\)-quadratic and is
globally valid.  The source mean and source variance belonging to one deletion
choice must remain paired when the finite source minimum is taken.  Freezing
the branch active at the floating reference, or minimizing its mean and
variance independently, is not valid.  Eliminating the two outer gaps is a
safe relaxation and produces the stated Schur complement

\[
Q_{\rm red}=Q_{II}-Q_{OI}^TQ_{OO}^{-1}Q_{OI}.
\]

Thus the center/unary algebra itself is sound; its use in the archived floor
still depends on genuinely global affine edge supports and outward source
intervals.

## 5. Fixed-domain localization: valid logic and circular failure mode

Suppose a previously proved global lower bound has the form

\[
F\ge F_0+\alpha\,\delta g^TQ_{\rm red}\delta g
+\sum_j\beta w_j(K+\eta)\delta s_j^2+\Gamma,
\qquad \Gamma\ge0.
\]

Then every point with \(F<T_4\) lies in the ellipsoid obtained by dropping
\(\Gamma\).  In particular,

\[
|\delta g_i|\le
\sqrt{\frac{T_4-F_0}{\alpha}(Q_{\rm red}^{-1})_{ii}},
\qquad
|\delta s_j|\le
\sqrt{\frac{T_4-F_0}{\beta w_j(K+\eta)}}.
\]

These projected radii must be computed outward, about the center after all
linear completions of squares.  Once this proves
\(g_1,g_2\ge6.4\), integrating the nonnegative common-law correction only on
\(u\in[2,4.4]\) is safe because
\(4.4\le\min(g_1-2,g_2-2)\).

The implication is circular if \(F_0\), \(Q_{\rm red}\), or the source floor
already uses affine edge supports known only on that same localized box.  One
must first certify the edge supports on the original compact domain (or prove
an independent outside-box lower bound), then localize, and only then invoke a
local Hessian/cover.  A targeted Hessian check near the candidate cannot supply
the missing global premise.

Other directed branches that must be explicit are the switches in
\(\max\{b_-b_+,c^2P_6\}\), the clipped chord minimizer, finite-source envelope
switches, \(\rho=\sqrt{D^2-4s^2}\) near \(s=D/2\), and every interval
min/max.  Floating quadrature, finite-difference gradients, and local
optimization do not certify the approximately \(1.06\times10^{-5}\) margin.

## 6. Correct symmetric trim-pair lemma

Consider \(m\) equally weighted source atoms.  Sort their controlled values as
\(a_1\le\cdots\le a_m\), retaining the corresponding source labels \(x_i\).
Define the symmetric greedy stop

\[
Q=\min\{q:\operatorname {diam}\{a_{q+1},\ldots,a_{m-q}\}\le D\},
\]

with the diameter of a set of at most one point taken as zero.  Then for every
\(r=1,\ldots,Q\),

\[
d_r:=a_{m+1-r}-a_r>D,
\]

and the middle set has diameter at most \(D\).

Reveal once, to the decoder, the partition label consisting of the \(Q\)
disjoint pairs \(\{r,m+1-r\}\) and the middle.  More information can only
decrease Bayes risk, while the control cost decomposes exactly.  Therefore

\[
J_m\ge \frac{m-2Q}{m}L_{\rm middle}
+\frac2m\sum_{r=1}^Q h_D(\Delta_r),
\qquad \Delta_r=|x_{m+1-r}-x_r|,
\]

provided \(L_{\rm middle}\) is a normalized lower bound for that exact
conditional middle source/subpolicy, and

\[
h_D(\Delta)=\inf_{d>D}
\left\{\frac K4(d-\Delta)^2+g_2(d)\right\}.
\]

For an equal-prior binary Gaussian channel, if \(p(Y)\) is the posterior
probability of one atom,

\[
g_2(d)=d^2E[p(1-p)]
\ge\frac{d^2}{2}E\min(p,1-p)
=\frac{d^2}{2}\Phi(-d/2).
\]

The pair control inequality follows from
\((u^2+v^2)/2\ge(u-v)^2/4\) and the reverse triangle inequality.  There is no
double counting because this is one disjoint partition and one genie.  It
would be invalid to add bounds obtained from separate, overlapping pair
reveals, or to let \(L_{\rm middle}\) include any cost already credited to the
pairs.

The symmetric stop \(Q\) is not the same as

\[
\tau=\min\{\text{number of arbitrary extreme deletions needed to leave
diameter }\le D\}.
\]

Only \(\lceil\tau/2\rceil\le Q\le\tau\) holds in general.  For example, with
\(D=1\) and controlled values

\[
(-10,-9,0,0.2,0.4,0.6,9,10),
\]

one has \(\tau=4\) but \(Q=2\).  Pairing \(\tau\) layers would additionally
pair \((0,0.6)\) and \((0.2,0.4)\), whose separations are not greater than
\(D\), so \(h_D\) cannot be invoked.  Conversely, taking merely
\(\lceil\tau/2\rceil\) need not leave a compact middle when the optimal
deletions are one-sided.

Finally, this lemma is a reduction, not global residual coverage by itself.
One must certify its right side for every possible \(Q\), action-order/source
pairing, and middle source set.  Either a monotone-rearrangement theorem is
needed to make the middle a contiguous source block, or
\(L_{\rm middle}\) must be uniform over arbitrary induced subsets.  Moreover
\(h_D(\Delta)\) can be very small for large \(\Delta\) (choose \(d\approx
\Delta\), when Gaussian overlap is tiny), and the middle weight can vanish.
Those cases require an additional directed finite minimization or another
complement bound.

## 7. Proof route that would support an A4 theorem

1. State the A4 class split using actual within-block essential diameters and
   retain the already separate noncompact complement.
2. Use the analytic product and Hermite lemmas above, eliminating any need to
   promote a pointwise panel check into a uniform theorem.
3. Certify four outward-rounded affine edge supports on the full original
   compact box.  If slopes are approximate, include their interval errors in
   the intercept loss.
4. Build the exact finite-source minimum with each mean/variance pair kept
   coupled; do not freeze the source branch active at the floating reference.
5. Perform the global base localization, then use the fixed \([2,4.4]\)
   correction only after its gap inclusion has been certified.
6. Directedly cover the remaining five variables, branching on every
   nonsmooth switch, and compare to the exact rational \(10624/63875\).
7. Replay the compact cover independently and merge it with the separately
   certified complement and the \(511/512\) retained-mass factor.

Until Steps 3--7 exist as checked artifacts, `0.1663354485753` is useful
floating evidence, not a compact A4 lower theorem.
