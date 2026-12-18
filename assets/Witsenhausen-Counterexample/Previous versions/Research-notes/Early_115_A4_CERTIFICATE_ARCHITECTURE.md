# A4 compact `[6,9]^4` certificate reconstruction

## Status and claim boundary

This note reconstructs the compact A4 five-variable surrogate and gives a
concrete directed branch-and-bound architecture.  It also records a floating,
outward-rounded engineering prototype.  **It is not yet a theorem
certificate.**  In particular, the prototype still imports the base floor,
reference point, and completed-square center as binary64 constants; its
quadratic box minimizer is not yet an Arb producer; and the affine edge
supports have not been replayed here with directed Hessian bounds.

The principal new simplification is a cancellation-resistant correction lower
bound that retains about 99% of the constrained-chord correction near the
floating minimizer.  With centered interval evaluation of one scalar surplus,
the diagnostic cover closes in a few thousand boxes instead of requiring a
five-dimensional Taylor model of every optimizer branch.

## Recovered finite source and target

Let `m=262144` and

\[
x_i=5m\{\phi(\Phi^{-1}(i/m))-\phi(\Phi^{-1}((i+1)/m))\}.
\]

The five original block lengths are `2048*(3,30,62,30,3)`.  A4 removes
`4*c_j` endpoints from block `j`, with delete-left count
`a=0,...,4*c_j` and delete-right count `4*c_j-a`.  Thus every retained block
has length `2044*c_j`, its normalized weight is exactly

\[
w=(3,30,62,30,3)/128,
\]

and the retained total mass is `511/512`.  The exact compact target is

\[
T={83\over500}{512\over511}={10624\over63875}
 =0.16632485322896282\ldots.
\]

The active source choices are `(12,120,124,0,0)` among respectively
`(13,121,249,121,13)` choices.  Their recovered floating moments are

| block | delete `(left,right)` | mean | variance | scalar projected cost |
|---:|---:|---:|---:|---:|
| 0 | `(12,0)` | `-11.793010808790092` | `2.7237219932656784` | `0.1047842466538613` |
| 1 | `(120,0)` | `-5.700333616587246` | `3.0421722800962452` | `0.11695198412858342` |
| 2 | `(124,124)` | `0` | `3.313474694810254` | `0.12737956797964026` |
| 3 | `(0,120)` | `5.700333616587246` | `3.0421722800962447` | `0.11695198412858342` |
| 4 | `(0,12)` | `11.793010808790092` | `2.7237219932656784` | `0.1047842466538613` |

An independent 160-bit Arb reconstruction gives weighted projected cost
`0.12143248236231145877510341019370253117009` with radius below `4.30e-42`
and definite clip classifications.  The scalar projection used to regenerate
every candidate cost is: set
`q=K/(K+eta)`, center the retained source samples as `xi`, set `t=q*xi`, find
`L` for which `mean(clip(t,L,L+D))=0`, and average

\[
K(d-\xi)^2+\eta d^2,\qquad d=\operatorname{clip}(t,L,L+D).
\]

This table is only a reconstruction aid.  The directed producer must regenerate
**all** source choices and prove the displayed active minima; inserting these
rounded rows as axioms would be circular.

## Seven-variable and five-variable surrogate

Use `D=23/100`, `K=1/25`, and
`eta=exp(-529/40000)`.  For four gaps `g`, let
`A[j,k]=1(k<j)` and `P_w=diag(w)-w*w^T`.  The exact gap matrix is

\[
Q=K A^T P_w A=
\begin{pmatrix}
15/16384&57/81920&99/409600&9/409600\\
57/81920&627/81920&1089/409600&99/409600\\
99/409600&1089/409600&627/81920&57/81920\\
9/409600&99/409600&57/81920&15/16384
\end{pmatrix}.
\]

At the recovered reference point

\[
g^0=(6.74543208,6.50250619,6.50413025,6.74514678),
\]
\[
s^0=(.05881144,.06340204,.06570010,.06339698,.05881002),
\]

the recovered combined edge/center linear gap coefficient is

\[
\ell=(3.14087163\,10^{-11},-3.52576579\,10^{-6},
4.61770859\,10^{-5},-1.10424126\,10^{-10}).
\]

For `alpha=2/5`, completing the gap square gives

\[
g_c=g^0-{Q^{-1}\ell\over2\alpha}
\approx(6.74496193,6.50618293,6.49476665,6.75130389).
\]

For a certified edge tangent `E0+p_g*dg+sum p_sj*ds_j`, the algebra producing
the base is as follows.  Split the center term with

\[
\|x-y\|^2\geq \alpha\|x\|^2-{alpha\over1-\alpha}\|y\|^2,
\qquad
\operatorname{Var}_w(\Delta\mu)\leq\sum_jw_j\Delta\mu_j^2.
\]

For source choice `(mu_j,sigma_j)` and `beta=1/2`, set

\[
a_j=w_j(K+\eta),\quad
u_{0j}=w_j\{K(\sigma_j-s_j^0)^2+\eta(s_j^0)^2\},
\]
\[
r_j=2w_j\{(K+\eta)s_j^0-K\sigma_j\}+p_{s,j}.
\]

The unary/tangent contribution is bounded by

\[
\beta a_j(s_j-s_j^0)^2+u_{0j}-{r_j^2\over4(1-\beta)a_j}.
\]

The remaining source-mean scalar

\[
C_{\mu,j}\Delta\mu_j-{K\alpha\over1-\alpha}w_j(\Delta\mu_j)^2
\]

is minimized over every finite deletion choice.  If `l=p_g+C_g`, the final
constant and center are

\[
B=E_0+C_0+\sum_j\min_{\rm source}(\cdots)
 -{1\over4\alpha}\ell^TQ^{-1}\ell,
\qquad
g_c=g^0-{1\over2\alpha}Q^{-1}\ell.
\]

The recovered floating floor is

\[
B\approx0.16629164148229159.
\]

Eliminating the two outer gaps over all of `R` is a lower relaxation.  The
exact Schur complement on `(g_1,g_2)` is

\[
Q_r=\begin{pmatrix}69/9760&9/3904\\9/3904&69/9760\end{pmatrix},
\quad
Q_r^{-1}=\begin{pmatrix}14720/93&-1600/31\\-1600/31&14720/93\end{pmatrix}.
\]

Its eigenvalues are `0.004764344262295082...` and `0.009375`.  Dropping the
two nonnegative outer-spread squares leaves the five-variable lower surrogate

\[
F=B+\alpha(g-g_c)^TQ_r(g-g_c)
 +\beta\sum_{j=1}^3w_j(K+\eta)(s_j-s_j^0)^2+C(g,s).
\]

## Correction formula

For `v in [0,D^2/4]`, put

\[
\rho=\sqrt{D^2-4v},\quad L=(D+\rho)/2,\quad S=(D-\rho)/2.
\]

The positive two-point law has values `(-L,S)` and probabilities `(S/D,L/D)`;
the negative law has values `(-S,L)` and probabilities `(L/D,S/D)`.  If

\[
d(t)=\sum_zp_z\phi(t-z),\qquad
e(t)={\sum_zp_z z\phi(t-z)\over d(t)},
\]

then at integration coordinate `u` define

\[
c=w_2\phi(u),\quad A_1=w_1d_+(g_1-u;s_1^2),
\quad A_2=w_3d_-(u-g_2;s_3^2),
\]
\[
b_-=c{d_-(-u;s_2^2)\over\phi(u)},\quad
b_+=c{d_+(u;s_2^2)\over\phi(u)},
\]
\[
q_1=g_1-e_+(g_1-u)-e_-(-u),\quad
q_2=g_2-e_+(u)-e_-(u-g_2).
\]

The moment-6 product lower bound is

\[
p_\ell(u,v)=e^{-v}+u^2ve^{v-D^2/2}
+e^{-D^2}\left\{\cosh(u\sqrt{2v})-1-u^2v
 +{u^4v^2\over6}+{u^6v^3\over30}\right\}.
\]

Let `P=max(b_-b_+,c^2 p_l)`.  A common density upper bound is `U=cR`, where

\[
R={L\over D}e^{-uS-S^2/2}+{S\over D}e^{uL-L^2/2}.
\]

For `H(A,z;q)=q^2Az/(A+z)`, concavity gives chord slopes

\[
\lambda_i={q_i^2A_i^2\over(A_i+b_i)(A_i+U)}.
\]

### Cancellation-resistant surplus lemma

Suppose the two unknown densities satisfy

\[
x\geq b_-,\quad y\geq b_+,\quad x,y\leq U,\quad xy\geq P.
\]

Writing `dx=x-b_-` and `dy=y-b_+`,

\[
P-b_-b_+\leq xy-b_-b_+
=x\,dy+b_+\,dx\leq U(dx+dy).
\]

Therefore the chord gain has the explicit lower bound

\[
\lambda_1dx+\lambda_2dy
\geq {\min(\lambda_1,\lambda_2)\over U}(P-b_-b_+). \tag{1}
\]

For the opposite middle orientations, the two baseline ratios are exactly the
same:

\[
r(u,v)={S\over D}e^{-uL-L^2/2}+{L\over D}e^{uS-S^2/2},
\quad b_-=b_+=cr.
\]

Thus (1) becomes the branch-free nonnegative integrand

\[
G_0={c\min(\lambda_1,\lambda_2)\over R}
\max\{0,p_\ell-r^2\}. \tag{2}
\]

Numerically, integrating (2) retains about `99.0%` of the exact constrained
chord correction at the critical point (`4.5401e-5` versus `4.5855e-5`).

The small difference `h=p_l-r^2` must not be evaluated by a natural interval
subtraction.  On a panel `X` with midpoint `m`, use the mean-value form

\[
h(X)\subset h(m)+\partial_u h(X)(X_u-m_u)
                    +\partial_v h(X)(X_v-m_v), \tag{3}
\]

with interval automatic differentiation.  Formula (3), followed by positive
factor multiplication in (2), is the key to the practical cover.

## Ellipsoid localization

Since `C>=0`, every point satisfying

\[
\alpha(g-g_c)^TQ_r(g-g_c)
+\beta\sum_{j=1}^3w_j(K+\eta)(s_j-s_j^0)^2\geq T-B
\]

is already certified.  Using the floating recovered floor gives
`T-B=3.321174667123006e-5`.  The exact coordinate extrema of the containing
ellipsoid give the diagnostic root box

| variable | interval |
|---|---|
| `g1` | `[6.391545013001212, 6.620820850770918]` |
| `g2` | `[6.380128736012360, 6.609404573782066]` |
| `s1` | `[.046788998181321255, .080015081818678750]` |
| `s2` | `[.054143929497682625, .077256270502317370]` |
| `s3` | `[.046783938181321254, .080010021818678750]` |

For gaps, the half-width formula is

\[
r_i=\sqrt{ {T-B\over\alpha}(Q_r^{-1})_{ii}};
\]

for spreads it is

\[
r_j=\sqrt{ {T-B\over\beta w_j(K+\eta)}}.
\]

In particular `min(g1-2,g2-2)>4.3801287` on this floating box, so the exact
rational `u_*=219/50=4.38` is admissible throughout.  Restricting the original
correction integral to `[2,219/50]` only discards a nonnegative tail.

The floating minima on this fixed interval are:

| correction | minimum surrogate | margin over `T` |
|---|---:|---:|
| exact constrained product | `0.1663359951118` | `1.11419e-5` |
| constrained chord | `0.1663359766024` | `1.11234e-5` |
| unconstrained AM-GM chord | `0.1663265023436` | `1.64911e-6` |

The full variable-upper constrained-chord minimum was
`0.1663366868212`, with margin `1.18336e-5`.

## Prototype diagnostics

`fivevar_reconstruction.py` reproduces the floating surrogate and optimizers.
`interval_cover_prototype.py` implements binary64 outward intervals and (3).

The original natural interval extension of the constrained minimizer was not
practical: even at a point, its correction lower bounds were approximately

| `u` panels | correction lower |
|---:|---:|
| 8192 | `9.46e-6` |
| 16384 | `2.587e-5` |
| 32768 | `3.435e-5` |
| 65536 | `3.859e-5` |

and broad five-variable boxes returned zero.  This is dependency/cancellation,
not evidence against the inequality.

With the surplus lemma, mean-value surplus form, 256 fixed `u` panels, and a
longest-normalized-side split rule, the diagnostic cover closes after 6,890
generated children, with 3,446 certified leaves and no unresolved leaf.  On
the exact intended upper endpoint `4.38`, its weakest binary64 interval lower
is `0.16632485854645512`, about `5.32e-9` above `T`.  An earlier run using
upper endpoint `4.380128736...` gave `0.16632485907824754`.

This narrow *interval-proof* margin is distinct from the much larger true
floating minimum margin: box dependency consumes most of the slack.  Raising
precision and/or using first-order centered forms for `lambda_i` is advisable
for the final producer.

## Directed certificate producer

The following order avoids circular localization.

1. **Global edge supports.**  On the original compact domain, certify each
   affine edge support independently of the five-variable root box.  Use Arb
   interval Hessians or a Taylor-residual subdivision.  A local support may be
   added later only as the maximum of supports already proved on a stated
   domain.
2. **Source ledger.**  Generate the quantile centroids and every A4 deletion
   row with Arb.  Certify means, variances, scalar projection costs, and the
   finite source scalar minima.  Do not select `(12,120,124,0,0)` from rounded
   data.
3. **Surrogate assembly.**  With exact `alpha=2/5`, `beta=1/2`, exact `Q`, and
   Arb balls for all transcendental constants, produce a directed lower ball
   for `B` and coefficient balls for the uncompleted quadratic.  Completing a
   square with uncertain coefficients must enlarge the center and lower the
   constant, or be avoided by retaining the polynomial form.
4. **Outer elimination.**  Apply the exact rational Schur complement.  This is
   a relaxation over `R^2`; no box assumption on eliminated gaps is needed.
5. **First localization.**  Use only the already certified lower polynomial and
   `C>=0`.  If the center is a ball, enlarge every coordinate bound by its
   radius.  Use the lower endpoint of `B`, not its midpoint.  Prove with
   directed comparison that `219/50 <= g1-2,g2-2` on the resulting box.
6. **Correction prerequisites.**  Independently certify the moment-6 product
   lemma, the common upper density `U=cR`, the baseline lower densities, and
   the chord inequalities.  These are pointwise analytic statements and may
   not assume the desired final lower bound.  Then (1) is exact algebra.
7. **Panel bounds.**  Partition `[2,219/50]` by rational endpoints.  Evaluate
   (2) with Arb, using (3) for `p_l-r^2`.  If the surplus interval straddles
   zero, replace that panel contribution by zero.  Every retained panel lower
   is multiplied by its exact rational width and summed downward.
8. **Box lower.**  Minimize the exact two-gap SPD quadratic on a rectangle by
   checking its interior center and the stationary point clipped to each of
   four faces.  Minimize each spread square by distance to its center interval.
   Add the panel correction lower.  A leaf is certified only if the lower
   endpoint is at least `10624/63875`.
9. **Splitting.**  A simple effective priority is normalized width with weights
   `(1.10,1.10,.90,1.35,.90)` for `(g1,g2,s1,s2,s3)`.  A stronger producer
   should split the variable maximizing
   `r_i*rad(grad_i)+r_i*sum_j rad(H_ij)*r_j`; unresolved surplus panels give an
   extra priority to `s2`, then the adjacent gap, then `s1/s3`.
10. **Fail closed and replay.**  Store every root endpoint, panel endpoint,
    child split, lower ball, and comparison.  Check exact leaf-volume coverage
    (or replay the binary split tree), reject NaNs/indeterminate comparisons,
    and emit no success marker if a depth/node limit is reached.

## Validity chain

Each reduction has the correct direction: the edge functions lie above their
certified affine supports; source selection is a finite exact minimum; the
`alpha` and `beta` splits are lower bounds; square completion is an identity
plus directed rounding; outer-gap elimination and outer-spread deletion lower
the objective; the ellipsoid discards only points already certified using
`C>=0`; the fixed integration interval discards only a nonnegative tail; (1)
is pointwise; (3) encloses the scalar surplus; and the leaf boxes partition the
localized root.  Once all prerequisites above are produced and independently
replayed with directed arithmetic, the minimum of the leaf lower endpoints is
a valid certificate.  The present scripts demonstrate feasibility but do not
yet discharge those prerequisites.
