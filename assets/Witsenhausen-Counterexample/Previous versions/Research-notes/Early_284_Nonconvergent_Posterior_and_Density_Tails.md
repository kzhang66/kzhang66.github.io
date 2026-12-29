# No quadratic asymptotic tail rate for the optimal observation density

This corollary concerns every original canonical global optimizer. Its
analytic derivation has passed independent review. It uses the frozen
proofs `No_Asymptotically_Linear_Optimal_Tails.md` and
`Unbounded_Potential_Inflections.md`.

Write \(U=T(X)\), \(Y=U+Z\), let \(p\) be the strictly positive density
of \(Y\), let \(h(y)=\mathbb E[U\mid Y=y]\), and put
\(Q(u)=Ku^2+r_h(u)\). None of the following limits exists at either
positive or negative infinity:
\[
 \frac{Q(u)}{u^2},\qquad \frac{r_h(u)}{u^2},\qquad
 \frac{h(y)}y,\qquad \frac{\log p(y)}{y^2}.              \tag{1}
\]

Here are the positive-tail arguments; reflection gives the other tail.
The growth bounds \(Ku^2\le Q(u)\le C(1+u^2)\) mean that a limit of
\(Q(u)/u^2\), if it existed, would be finite and at least \(K>0\).
The scalar contact argument in `Unbounded_Potential_Inflections.md`
would then force \(T(x)/x\) to converge to \(K/A\), where
\(A=\lim Q(u)/u^2\). This contradicts the main theorem. Since
\(r_h(u)/u^2=Q(u)/u^2-K\), the risk ratio cannot converge either.

The posterior growth bound \(|h(y)|\le2|y|+H\) excludes an infinite
limit of \(h(y)/y\). A finite limit \(\beta\) would give
\[
 r_h(u)/u^2=\mathbb E\left(1-\frac{h(u+Z)}u\right)^2
       \longrightarrow(1-\beta)^2,
\]
by dominated convergence, contradicting the preceding paragraph.

Finally, define the smooth convex function
\[
 H_0(y)=\log\mathbb E e^{yU-U^2/2}
       =\log p(y)+\frac{y^2}{2}+\frac12\log(2\pi).
\]
Differentiation is legitimate because Gaussian tilting makes every
polynomial integrable, and \(H_0'(y)=h(y)\). Completing the square gives
\(H_0(y)\le y^2/2\). Jensen's inequality gives
\(H_0(y)\ge y\mathbb E U-\mathbb E U^2/2\). Hence
\[
 0\le\liminf_{y\to\infty}H_0(y)/y^2
   \le\limsup_{y\to\infty}H_0(y)/y^2\le\tfrac12.
\]
If \(\log p(y)/y^2\) had a limit, then \(H_0(y)/y^2\to c\) for some
\(c\in[0,1/2]\). Convexity gives, for every \(0<\varepsilon<1\),
\[
 \frac{H_0(y)-H_0((1-\varepsilon)y)}{\varepsilon y}
 \le h(y)\le
 \frac{H_0((1+\varepsilon)y)-H_0(y)}{\varepsilon y}.
\]
Divide by \(y\), send \(y\to\infty\), and then send
\(\varepsilon\downarrow0\). The resulting bounds force
\(h(y)/y\to2c\), a contradiction. This proves (1).

The density statement excludes a single quadratic logarithmic decay
coefficient for the observation density. It is not a claim that the
density lacks Gaussian upper or lower envelopes. It provides no explicit
oscillation amplitude, no finite tail cutoff, and no proof of infinitely
many occupied action bands. It also does not exclude every possible
finite-parameter family with oscillatory tails.
