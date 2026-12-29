# A parameter range with no asymptotically linear optimal tails

Status: complete analytic derivation; independent audit requested.

Let \(X\sim N(0,s)\), \(Z\sim N(0,1)\), where \(s>1/4\), and consider
\[
 J(T)=K\mathbb E(T(X)-X)^2+\operatorname{mmse}(T(X)\mid T(X)+Z).
\]
If
\[
 0<K\le\frac{4s-1}{(1+s)^2},                            \tag{1}
\]
then the canonical increasing representative of any attained original
global optimizer has no limiting ratio \(T(x)/x\) at either infinity.
This is an original Gaussian-source statement, not a finite-source claim.

Only the existence of the optimizer under discussion is assumed. The
canonical moment bound \(\mathbb E U^2<50\) is not used here.

**Proof.** A finite-cost encoder has finite second moment since \(X\) does.
For a global optimizer, the Bayes decoder \(h\) satisfies the finite-moment
posterior growth bound proved in Section 1 of
`No_Asymptotically_Linear_Optimal_Tails.md`. Thus \(r_h(0)<\infty\).
The pointwise global best-response comparison with the trial action zero
gives
\[
 K(T(x)-x)^2\le Kx^2+r_h(0),\qquad
 |T(x)|\le2|x|+\sqrt{r_h(0)/K}                         \tag{2}
\]
on the full-measure contact set, and hence for a canonical monotone
version. The monotone version follows from pairwise scalar best-response
comparisons, exactly as in the canonical proof.

The general rare-tail surgery theorem gives
\[
 \limsup_{x\to+\infty}T(x)/x\ge\tau:=1-\frac1{4s}>0.  \tag{3}
\]
If a finite positive-tail limit \(\alpha\) existed, (2)--(3) would imply
\(\tau\le\alpha\le2\). The source-coordinate Laplace lemma, valid for
general source variance \(s\), gives
\[
 h(y)/y\to\beta=\frac{s\alpha^2}{1+s\alpha^2},
 \qquad r_h(u)/u^2\to(1-\beta)^2.
\]
Dividing scalar global-contact comparisons against \(u=tx\) by \(x^2\)
forces
\[
 \alpha=\frac{K}{K+(1+s\alpha^2)^{-2}}<1.
\]
Consequently,
\[
 \alpha<\frac{K}{K+(1+s)^{-2}}
 \le\frac{4s-1}{4s}=\tau,                             \tag{4}
\]
where the weak inequality is exactly (1). This contradicts (3).
Reflection proves the negative-tail conclusion, with no symmetry assumed
for the optimizer. The boundary case of equality in (1) is included
because the first inequality in (4) is strict.

The same subsequential rescaling argument as in
`No_Regularly_Varying_Optimal_Tails.md` excludes regular variation of any
finite index throughout (1): for index one, choose a limsup sequence with
limiting ratio at least \(\tau\) and repeat (4); the other indices are
excluded by dyadic growth comparisons. Likewise the bounded-definable
function argument excludes o-minimal tail formulas in this parameter
range.

At the canonical variance \(s=25\), condition (1) is
\[
 0<K\le\frac{99}{676},
\]
which contains \(K=1/25\). No uniform quantitative oscillation amplitude
over this entire parameter region is asserted here. This extension does
not construct an exact optimizer-containing family or compute the original
global value.
