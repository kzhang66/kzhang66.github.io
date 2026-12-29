# Unbounded sign changes of the optimal potential's third derivative

This is a corollary of the independently audited theorem in
`No_Asymptotically_Linear_Optimal_Tails.md`. It concerns every original
canonical global optimizer and makes no symmetry assumption. The present
derivation has also passed independent analytic review.

Let \(h\) be its Bayes decoder and
\[
 Q(u)=Ku^2+r_h(u),\qquad
 r_h(u)=\mathbb E[(u-h(u+Z))^2],\qquad K=1/25.
\]
The inherited entire-potential result implies that \(Q\) is real analytic
on the real line. The posterior growth bound gives constants \(C_0,C_1\)
such that
\[
 Ku^2\le Q(u)\le C_0+C_1u^2.                          \tag{1}
\]

**Claim.** On each half-line, \(Q'''\) takes both positive and negative
values arbitrarily far out. In particular, it has infinitely many
sign-changing zeros tending to each infinity.

Suppose, to the contrary, that \(Q'''\) is nonnegative or nonpositive on
some positive tail. Then \(Q''\) is monotone there, so it has a limit
\(L\) in the extended real line. The limit cannot be \(+\infty\): for any
fixed \(M\), eventually \(Q''\ge M\) would imply
\(\liminf Q(u)/u^2\ge M/2\), violating the upper bound in (1) when \(M\)
is large. Similarly, \(L=-\infty\) violates the lower bound in (1).
Thus \(L\) is finite, and integrating twice gives
\[
 Q(u)/u^2\longrightarrow A:=L/2\ge K>0.              \tag{2}
\]

For completeness, (2) alone forces a limiting encoder slope through the
global contact equation. Let \(u_x=T(x)\) minimize
\(Q(u)-2Kxu\). Comparison with \(u=0\) and (1) bounds \(u_x/x\) for
large positive \(x\). Also \(u_x\to+\infty\): if \(u_x\le M\) along an
unbounded sequence, then
\[
 Q(u_x)-2Kxu_x\ge-2KxM,
\]
while the fixed competitor \(v>M\) gives
\(Q(v)-2Kxv<-2KxM\) for large enough \(x\), a contradiction.
If a subsequence had \(u_x/x\to0\), the upper bound in (1) would give
\((Q(u_x)-2Kxu_x)/x^2\to0\), whereas the competitor \(u=(K/A)x\)
has limiting normalized objective \(-K^2/A<0\), again a contradiction.

Every subsequential limit \(t>0\) must consequently minimize
\(At^2-2Kt\), by dividing the contact comparisons by \(x^2\) and using
(2). That quadratic has the unique minimizer \(K/A\). Therefore
\[
 T(x)/x\longrightarrow K/A=2K/L.
\]
This contradicts the audited no-asymptotic-slope theorem. Thus \(Q'''\)
can have neither fixed weak sign on any positive tail. Applying the same
argument to the reflected optimizer proves the negative-tail result.
Continuity supplies zeros between successive opposite signs; real
analyticity ensures that they are isolated unless \(Q'''\equiv0\), and
that identically-zero case is already excluded by the same argument.

A simpler source-space corollary is that the canonical encoder \(T\)
cannot be convex on any positive tail, or concave on any positive tail;
the same holds at negative infinity. Indeed, an eventually convex or
concave function with the inherited linear growth has a finite limiting
secant slope \(T(x)/x\), contradicting the main theorem.

These claims concern variation of curvature and do not prove infinitely
many occupied action intervals or jumps. In particular, \(Q''\) could
remain positive while its derivative changes sign infinitely often. A
finite-parameter oscillatory tail is not excluded merely by these facts.
