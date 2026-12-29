# No original optimal tail is definable in an o-minimal real structure

Status: complete analytic derivation; independent audit requested.

For every original canonical global optimizer, neither encoder tail is
definable, even with arbitrary real parameters, in any o-minimal expansion
of the real ordered field. The conclusion also excludes a definable tail
that agrees with an optimal encoder only almost everywhere.

Consequently, no finite-parameter definable family in any such structure
can contain an exact original optimizer. This excludes semialgebraic,
globally subanalytic, and \(\mathbb R_{\mathrm{an},\exp}\)-definable tail
formulas. It does not exclude arbitrary finite-parameter families whose
members have oscillatory tails.

## 1. The only model-theoretic fact needed

An o-minimal expansion of the real field is a structure in which each
definable subset of the real line, allowing real parameters, is a finite
union of points and intervals. This definition immediately implies:

**Lemma.** Every bounded definable real function on a positive half-line
has a finite limit at positive infinity.

Indeed, otherwise its liminf \(a\) and limsup \(b\) satisfy \(a<b\).
Choose a real parameter \(c\in(a,b)\). Both the definable set
\(\{x:f(x)>c\}\) and its complement in that half-line are unbounded.
This is impossible for a finite union of points and intervals: sufficiently
far out, such a set either contains the entire tail or misses it entirely.

This is also a consequence of the standard o-minimal monotonicity theorem,
which makes every definable unary function eventually constant or strictly
monotone. That theorem and its proof were checked in Thomas Scanlon's
[authored Berkeley seminar notes](https://wp.math.berkeley.edu/model-theory/2024/10/14/monotonicity-theorem/).
The elementary argument above avoids importing that stronger theorem.

## 2. Apply the lemma to the optimal encoder

Let \(T\) be the canonical increasing representative of an exact original
optimizer. Suppose \(T\) were definable on \((R,\infty)\) in an o-minimal
real-field expansion. Then \(f(x)=T(x)/x\) would also be definable there.
The inherited growth bound makes \(f\) bounded on a sufficiently remote
tail. The lemma would force a finite limit, contradicting
`No_Asymptotically_Linear_Optimal_Tails.md`.

For the almost-everywhere version, suppose a definable \(S\) agrees with
\(T\) almost everywhere on a tail. Since Gaussian and Lebesgue null sets
coincide, \(|S(x)/x|\le C\) outside a Lebesgue-null set for some finite
\(C\). The definable exceptional set \(\{x:|S(x)/x|>C\}\) is a finite
union of points and intervals and has zero measure, hence is finite.
Thus \(S(x)/x\) is bounded on a remote tail and has a finite limit. This
would supply an essential limiting slope for the optimal encoder, again
a contradiction. Reflection proves the negative-tail assertion.

If \(F(x,\theta)\), \(\theta\in\mathbb R^d\), is a definable family,
every fixed-parameter member is definable with real parameters. Therefore
no member can agree almost everywhere with an original optimal tail.
Finite definable case distinctions or finitely many definable branches do
not evade the argument.

## 3. Which common formula classes this excludes

The primary theorem establishing o-minimality of
\(\mathbb R_{\mathrm{an},\exp}\) was checked directly in van den Dries,
Macintyre and Marker, *The elementary theory of restricted analytic fields
with exponentiation*, Annals of Mathematics 140 (1994), 183--205,
[Corollary 5.13, page 204](https://www.math.ens.psl.eu/~zchatzid/papiers/o-min-21/DMM.pdf).
Its reducts include the real field and the restricted analytic field.

Thus the exclusion covers tail functions definable using real parameters,
field operations, exponentials, logarithms, real powers on positive inputs,
restricted analytic functions, and finite definable case distinctions.
Logarithms are definable as inverses of exponentials, and real powers by
\(x^c=\exp(c\log x)\). No fixed finite number of parameters changes this.
The cited primary result supplies the o-minimality of this class; the
nondefinability conclusion for Witsenhausen optimizers is our deduction
from the independently audited tail theorem.

An arbitrary analytic tail is not automatically in this class. Global
periodic functions and logarithmically periodic expressions may lie
outside all relevant o-minimal structures. Their possible use in an exact
finite-parameter optimizer-containing family remains open.

## 4. The same obstruction applies to decoder-side formulas

The independently audited corollary
`Nonconvergent_Posterior_and_Density_Tails.md` excludes limits of
\(Q(u)/u^2\), \(r_h(u)/u^2\), and \(h(y)/y\), all of which are bounded
on remote tails. The lemma therefore shows that \(Q\), \(r_h\), and
\(h\) are likewise not definable on either tail in any o-minimal
real-field expansion.

The observation density \(p\) itself is not definable there either. If it
were, its derivative would be definable by the first-order epsilon-delta
definition of differentiation. Gaussian convolution gives \(p>0\) and
the exact identity \(h(y)=y+p'(y)/p(y)\), making \(h\) definable, a
contradiction. This argument does not assume that logarithm is definable
in the proposed structure.

This is an exclusion theorem for a broad class of formulas. It is not an
impossibility theorem for every finite-parameter description and does not
solve either original research goal.
