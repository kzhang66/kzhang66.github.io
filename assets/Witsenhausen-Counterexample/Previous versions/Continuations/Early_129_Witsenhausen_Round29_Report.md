# Witsenhausen research continuation — Round 29

For the canonical problem, k=0.2 and σ=5, the new certified bracket is

\[
\boxed{0.15362176314670<J_*<0.16692231009610.}
\]

The main advance is a stronger **unrestricted original-problem lower
bound**. The upper bound also improves slightly through a tighter
certificate for a previously saved polynomial candidate. Neither
requested research goal is fully solved: we still lack a practically
searchable, optimum-containing class that closes the global search,
and we have not identified a certified globally optimal policy.

## What changed

| Quantity | Previous certificate | Round 29 |
|---|---:|---:|
| Original lower bound | 0.15339887587420 | 0.15362176314670 |
| Feasible original upper bound | 0.16692231011399 | 0.16692231009610 |
| Remaining bracket width | about 0.01352343424 | about 0.01330054695 |

The exact new lower certificate is

\[
J_*\ge
\frac{97369360130517881743452087497}
{633825300114114700748351602688}.
\]

Its improvement over the previous exact lower fraction is approximately
0.0002228872724943. The upper decimal improves by 1.789×10^-11.
These comparisons concern our saved certificates. They are not a claim
of a new best numerical policy or a comprehensive literature ranking.

## The main new argument: round the original optimizer before relaxing

Write U=T(X), Y=U+Z, v(Y)=Var(U|Y), and

\[
\Gamma=1+25E(1-v(Y))^2.
\]

The original-optimum scale stationarity and Gaussian posterior-variance
envelope proved in Round 28 give Γ<36.141327. The previous lower-bound
calculation could not apply that restriction to its genie optimizer:
the genie changes the problem.

The new construction avoids that invalid step. Start with an attained
original optimizer. Round its actions using a uniformly varied lattice
phase, while retaining its original decoder. Translate the encoder
and decoder together to align the lattice with the prescribed phase.
Only then reveal the source residue to the decoder.

A fourth-order Taylor estimate and an exact phase-covariance calculation
show that the fixed-grid genie value Gη satisfies

\[
G_\eta\le J_*+
\frac{K(\Gamma+2)}{12}\eta^2+
\frac{B_4(\eta/2)}{1920}\eta^4,
\quad K=1/25.
\]

Here B4 controls the expectation of a supremum of the fourth
derivative, so the remainder is uniform enough for the phase average.
At η=1/40,

\[
B_4(1/80)<203.591848428380,
\]

and the full rounding allowance is less than 0.00007950251878427.

The saved six grid endpoint lower bounds can now be integrated
**without their old per-genie rounding deductions**. Positive
Gaussian source-residual and tail-pair contributions remain valid.
Subtracting the single, smaller original-optimum allowance yields
the new unrestricted lower fraction.

This supplies an actual computational use of optimum-specific
structure: it improves an executed global certificate. It does not
prove that the optimum lies in a fixed small number of bands, and
does not make the remaining global search tractable.

## An explicit policy with a slightly tighter certified cost

The saved degree-five Chebyshev encoder is used on
|X|≤37.413026737160436, with odd reflection and the identity encoder
outside. The decoder is the exact Bayes decoder of the unnormalized
core action law for |Y|≤45, and the identity elsewhere.
All decimal coefficients are interpreted as exact rational numbers.
These exterior rules define a feasible policy for the full original
problem; neither source nor observation tails are dropped.

The first certificate uses exact Gaussian polynomial-moment
recurrences and validated channel integration. A separate implementation
uses enclosed Gauss–Legendre source quadrature, explicit analytic
remainder bounds, action moments instead of noise moments, and a
different observation partition. Its total upper enclosure is

\[
0.166922310096094187618\pm9.10\,10^{-22}.
\]

The result certifies the displayed upper bound. It does not establish
global optimality, nor does it show the polynomial candidate solves
the exact first-order optimality equations.

## Other route tested: fixed points and second variations

There are three exact simultaneous linear best-response fixed points.
Two have cost 0.96. At the compressed one, every finite polynomial
joint direction has positive second variation, even though the
incumbent is much better. At the expanded one, a degree-five
direction gives a certified descent. These checks show why a
best-response fixed point or a favorable local calculation cannot
provide the missing global comparison.

The associated proof note also examines the uniqueness argument in
[arXiv:2509.11013v1](https://arxiv.org/html/2509.11013v1).
Constant rescaling of a norm does not turn a Lipschitz map into a
contraction, and a local implicit-function argument does not establish
the unrestricted uniqueness required here. The note distinguishes
the Gaussian finite-cost strategy space from unweighted Lebesgue L2.

## Verification scope and reproducibility

Both new bounds have producer and separate arithmetic-audit scripts.
Their checks passed, as did the replay of the inherited residual and
source-tail mass budgets. These are two implementations within this
research session, not external peer review or formal verification.

The six expensive endpoint dynamic-programming minima and their
historical kernel certificates are inherited from the saved research.
They were **not rerun**. The archive retains their input hashes,
receipts, proof dependencies, and the prior portable package.
The new lower bound is a continuation of that certificate chain.

The companion archive contains:

- The original-optimum rounding proof and both lower-bound calculations.
- The explicit policy specification, coefficients, upper proof, and both evaluations.
- The fixed-point/Hermite calculation and exact Gaussian polynomial checks.
- The inherited scaling bound and prior lower-certificate dependencies.
- A read-only portable replay that runs calculations in a temporary directory.

## What remains unresolved in the two requested problems

**Problem 1:** The structural information now has a demonstrated numerical
benefit for the unrestricted lower certificate. But we still do not
have the requested practically useful exhaustive class or a finite
global covering certificate. The earlier exact implicit class and
impractical exhaustive search do not meet that stronger requirement.

**Problem 2:** The global optimum is not identified. The certified
gap is approximately 0.01330054695. Moreover, the saved feasible
source-genie construction caps this particular relaxation below
0.157938834, so eliminating rounding error alone cannot reach the
incumbent near 0.1669223101. Closing the gap requires a substantially
stronger global comparison that retains more of the original decoder's
information constraint.
