# Witsenhausen research continuation — Round30

17 September 2026. Canonical parameters: K=k²=1/25, X~N(0,25),
independent Z~N(0,1).

There are two main advances: an explicit finite-parameter class with a
global approximation guarantee and moderate representation size, and a
stronger unrestricted original lower certificate from freshly computed
integer dynamic programs.

The updated bracket is

\[
\boxed{0.15522563175821<J_*<0.16692231009610.}
\]

The constructive finite-approximation part of Problem 1 has a substantially
more useful result. Problem 2 remains unresolved: we have not globally
optimized the new parameter class or identified a specific original
global optimizer. A representation theorem is not that missing
optimization certificate.

## 1. An explicit finite-mixture class covering an epsilon-optimal policy

Choose a positive proxy measure

\[
\nu_\theta=\sum_{j=1}^{M}w_j\delta_{u_j},
\qquad w_j\ge0,\quad\sum_jw_j=1,
\]

with atom locations in prescribed bounded bins. Define its Gaussian
conditional-noise estimate

\[
a_\theta(y)=\operatorname{clip}\left(
y-\frac{\sum_jw_ju_j\phi(y-u_j)}
{\sum_jw_j\phi(y-u_j)},[-L,L]\right),
\qquad h_\theta(y)=y-a_\theta(y).
\]

The encoder is the global scalar best response

\[
T_\theta(x)=\max\arg\min_u
\{K(u-x)^2+E[Z-a_\theta(u+Z)]^2\}.
\]

This defines feasible original policies. It supplies a single decoder,
with no source-cell or branch information. The proxy mixture need not
equal the resulting action law: **the encoder is not an M-level
quantizer**. Its nonlinear profiles are recovered through the scalar
minimization.

The parameter set is an ordinary compact simplex times bounded location
intervals; zero weights are allowed. Its policy-value minimum is attained.
The theorem proves that some parameter in this prescribed set is
epsilon-optimal, without knowing the optimizer, its symmetry, its bands,
or its tail behavior.

| Mixture atoms | Free real parameters | Guaranteed excess over J* below |
|---:|---:|---:|
| 180 | 359 | 8.297532466×10^-5 |
| 247 | 493 | 8.396976348×10^-7 |
| 312 | 623 | 8.848730540×10^-9 |
| 377 | 753 | 8.929238224×10^-11 |

For example, the last row uses L=6.2, location range [-72,72], thirteen
equal bins, and twenty-nine possible atoms per bin.
As epsilon decreases, the construction needs
O(log(1/epsilon)) atoms. This is a representation-size bound, not
a polynomial-time global optimization claim or a parameter-precision
bound.

The proof has four steps. Clip the conditional noise estimate, paying
one explicit Gaussian tail error. Take an encoder best response, which
gives a uniform bound on its displacement from X. Move its very small
exterior action mass to zero. Within each bounded bin, positive Gaussian
quadrature matches moments and gives factorially decreasing errors for
the Gaussian observation density and its derivative. Uniform comparison
of clipped decoder risks then transfers the approximation back to a
feasible original policy.

The full theorem, numerical constants, and independent audit are in
structure/ and audit/Finite_Mixture_Sieve_Audit.md. The audit uses a
separate positive-integral computation of the clipping error. No
historical novelty or external peer-review claim is made.

## 2. A concrete 66-atom policy preserves the incumbent certificate

The representation is also tested numerically. Six positive proxy atoms
per occupied core band compress the saved polynomial encoder's law into
sixty-six atoms. Their locations and conditional weights are explicit
rationals; interval arithmetic checks positivity and moment errors
below 10^-95 through degree eleven.

The resulting decoder is the proxy Bayes decoder on |Y|≤45 and the
identity outside. With the saved polynomial encoder and its explicit
source exterior, two separate computations prove

\[
J<0.16692231009610.
\]

Replacing that encoder by its global scalar best response can only
improve the cost, so the finite decoder parameters also determine a
policy with this certified performance.

One calculation uses Gaussian source-moment recurrences and noise
moments; the other uses enclosed Gauss–Legendre source quadrature,
action moments, and a different observation partition. Both retain
source and observation tails. Their upper enclosures agree near
0.166922310096094187618.

The 66-atom demonstration uses a windowed decoder. Its exterior rule is
different from the clipped-score rule in the universal theorem; they
are not silently identified. The demonstration reproduces the saved
upper value in a useful representation. It is not a new best numerical
policy or evidence of global optimality.

Exact parameters and proofs are under compression/.

## 3. A stronger original lower bound, with fresh endpoint optimization

The exact new lower certificate is

\[
J_*\ge \frac{24596483158638878808084360943}{158456325028528675187087900672}.
\]

The previous Round29 lower bound was 0.15362176314670. The new displayed
bound improves it by approximately 0.001603868611516, and the remaining
bracket width is approximately 0.01169667833789.

This calculation uses sharper pointwise Gaussian interaction integrals
than the previous interval-based tables. A uniform analytic-strip
argument bounds the error of their trapezoidal integration.
Every Gaussian table value is enclosed using Arb; the C++ kernel
evaluation uses positive arithmetic with an explicit error allowance.
The resulting costs are rounded downward to integer multiples of 2^-40.

The ordered dynamic program then minimizes this lower objective
globally at six source-residue endpoints. Exterior action labels stand
for entire half-lines and carry valid lower costs, so the calculation
does not assume an arbitrary bounded action range for the original
optimizer.

The coarser action mesh 1/10 already yields the independently checked
original lower bound 0.15430927533264. The final mesh 1/20 reduces the
original-optimum rounding allowance further. Gaussian source secants
integrate the endpoint bounds; the established positive residual and
source-tail contributions are then added. Finally the Round29
original-optimum-to-grid transfer is subtracted once.

The six endpoint minima for each mesh are freshly computed in this
round. The source-residual/tail-pair arguments and original-optimum
rounding theorem are retained dependencies from earlier rounds.
The updated certificate must not be described as independent of those
proofs.

The software audit found and repaired floating literals that could
implicitly convert integer recurrence terms to doubles. Replaying all
coarse rows after repair gave the same values. Both the path-producing
and value-only recurrences passed an independent exhaustive oracle on
240 small problems, including twenty-two using integers above 2^53.
The final global values are replayed from the delivered integer tables.
These checks supplement the mathematical recurrence argument; they
are not proof-assistant formal verification.

Files are under solver/, integration/, and
audit/Point_Kernel_Certificate_Audit.md.

## 4. Other routes tested, and why they do not finish the task

Phase-averaged source quantization preserves the common decoder and
gives a rigorous quadratic transfer error. However, coarse grids
allow competing finite-source policies to exploit the discretization,
and dense source grids weaken short source-window interaction bounds.
Aligning nodes with the incumbent's thresholds does not constrain
the thresholds of those competing policies.

Coupling residue fibers by global encoder monotonicity removes a
defect of the old genie witness. The old witness has sixteen downward
wrap jumps and is inadmissible to this stronger relaxation.
Numerical coupled policies are encouraging, but a feasible cost in
that auxiliary model is an upper bound on its minimum, not the
original lower bound we need. The coupled optimization has not
produced a completed original certificate.

One proposed shortcut is now ruled out on its specified finite model.
A mixture of three policies per residue fiber satisfies all scalar
stochastic-order tests, yet has certified full-MMSE cost below
0.159509. It therefore caps the associated separable unary-order dual.
The matching relations between adjacent fibers compose into a
three-cycle with no fixed point: their marginals cannot be realized
by one globally ordered selection. The certificate concerns this
finite relaxation, not the original optimum or every possible
coupled method.

Separately, the new finite-moment obstruction removes earlier tail
assumptions: matching any fixed finite number of an optimizer's own
global polynomial moments does not make a full nearby law-space
optimization convex. Nearby moment-preserving directions can still
have negative curvature. This explains why exact shape elimination
by finitely many global moments cannot supply the missing shortcut.
It does not invalidate the new Gaussian-mixture approximation theorem,
which bounds decoder approximation error and keeps a nonconvex
parameter search.

Exploratory results are labeled as such in lower/. The strengthened
moment obstruction and a directed numerical example are in class/.

## 5. What remains in the two original problems

For Problem 1, we now have prescribed finite classes with explicit
global approximation accuracy, moderate atom counts, and a concrete
near-incumbent implementation. We have not proved that one fixed
finite class contains an exact global optimizer.

For Problem 2, the global comparison across mixture parameters is
still missing. The new lower bound remains separated from the
incumbent by about 0.01169667833789. Neither the approximation theorem,
the successful 66-atom policy, local best-response calculations,
nor a genie-model feasible policy closes that gap.

The companion archive includes the proofs, exact policy, integer
tables, arithmetic receipts, prior proof dependencies, and a
read-only portable verifier. The principal reproducible achievements
are the finite-mixture approximation theorem, the 66-atom cost
certificate, and the new original lower bound.
