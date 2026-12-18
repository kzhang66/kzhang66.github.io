# Witsenhausen research — Round47

2026-09-25. Parameters: X~N(0,25), Z~N(0,1), K=1/25.

**Neither original problem is solved.** This round supplies three analytic
advances, with exact checks of selected constants. The new proofs have
been self-reviewed, not independently audited. All earlier papers,
proofs, failed routes, and audit records are retained in the unchanged
Round46 archive embedded in the cumulative package.

## 1. Actual boundary-head attachment after four recurrence steps

Using the previously established actual mean-ratio residual, four forced
recurrence steps give rho_n>1.076 for n>=6. The rational lower iterates
are 1.0544, 1.0695, 1.0745, and 1.0760. This yields an earlier-head
support bound below .931 times the last-cell mean and a next crossing
above 1.06 times that mean. The cell mass and source-cut rows also hold.

Each side can therefore use its sixth cell as the special boundary cell,
with mean in [exp(10^9),50 exp(10^9)]. This explicitly verifies actual
entry into the three-field construction's head-likelihood assumptions.
It depends on the inherited Round46 optimizer-entry theorems.

Proof: `Witsenhausen_Round47_Work/Finite_Warmup_Head_Attachment.md`.

## 2. A constructive strict improvement for bounded displacement

For any measurable encoder with |T(x)-x|<=B almost everywhere, choose
R>=2,000,000(B+1), retain T on x<R, and replace its entire upper tail
by the action 26R/25. With its new Bayes decoder, the modified policy obeys

\[
J(T_R)\le J(T)-\frac{3}{10000}R^2\Pr(X\ge R).
\]

This excludes every bounded-displacement encoder, including fixed-spacing
periodic quantizers with bounded fundamental-cell displacement. It
requires no optimality or monotonicity assumption on the starting policy.
The proof bounds the old Bayes decoder uniformly, separates the old head
Bayes risk, and controls both errors of an explicit switched decoder.

The improvement is astronomically small at the stated cutoff. It does
not improve the recorded numerical cost bracket. The modified encoder
does not itself satisfy bounded displacement, so this theorem cannot be
blindly iterated. This is a family exclusion, not global identification.

Proof: `Witsenhausen_Round47_Work/Bounded_Displacement_Strict_Improvement.md`.

## 3. Moving source cuts: the centered forcing is small

For a Gaussian source cell at scale a, let s=sqrt(2 log a). Under the
explicit geometric and mass-score assumptions in the proof, the conditional
source quantile satisfies, on its core of conditional mass 1-a^-100,

\[
|\dot x(t)-\dot m|\le10^5 C\frac{s}{a^2}D.
\]

The common movement of the source cell cancels after centering. A Gaussian
first-moment identity also derives the whole-tail score assumption from
uniform individual cell-score bounds. This supplies one input missing
from the earlier parameter-sensitivity argument. Moving means and the
complete eliminated-shape response still require their own estimates.

Proof: `Witsenhausen_Round47_Work/Centered_Source_Quantile_Sensitivity.md`.

## Verification and limitations

`check_constants.py` uses rational interval arithmetic, enclosing
sqrt(26)/5 between rational endpoints whose squares are checked exactly.
It verifies all four recurrence steps, invariant lower bound, support
coefficient, decoder coefficient, Gaussian exponent margin, and final
strict cost margin. The first run correctly rejected a derivative claim
on the entire broad box. The proof was corrected to its actual next-ratio
domain [1.04,1.085], which contains every argument used. The final checks
pass. Numerical assertions check constants; they do not certify all
analytic arguments or re-audit inherited theorems.

## Literature and preserved ideas

The earlier route ledger is retained unchanged. This round rechecked:

* Saldi, Yüksel, and Linder, *Finite Model Approximations and Asymptotic
  Optimality of Quantized Policies in Decentralized Stochastic Control*,
  [arXiv:1511.04657v2](https://arxiv.org/html/1511.04657v2).
  Its finite-model convergence result remains an approximation tool;
  it does not provide an attained exact fixed-dimensional class.
* Ajorlou and Jadbabaie, *Slopey quantizers are locally optimal for
  Witsenhausen's counterexample*, CDC 2016,
  [author manuscript record](https://dspace.mit.edu/entities/publication/966929d4-a3ce-4939-921b-1a53095afa13).
  The repository abstract reports local optimality. Our bounded-displacement
  theorem is not asserted to apply to every policy in that paper: its tail
  assumptions would need comparison with the full construction.

A search also surfaced a 2026 transport/quantization preprint attributed
to Quanyan Zhu at arXiv:2609.18992. Its direct abstract and full-text
fetches failed, and retrieved metadata was inconsistent about dates.
No result from that lead is used as a premise or claimed verified.

## What still prevents solutions

Problem 1 asks for an independently prescribed, useful finite-parameter
class containing an attained exact original global optimizer. Actual
head attachment is now explicit, but a uniform complete tail operator,
all parameter sensitivities, and the full-field Lipschitz constant and
finite coordinate order are not certified. The source lemma is conditional
on stated rows, not a substitute for this domain-wide certification.

Problem 2 asks to identify an original policy and prove dominance over
every admissible policy. No exact reference policy with that certificate
has been identified. The prior whole-line comparison retains a nonlocal
Bayes-regret term, which the new exclusion theorem does not control for
arbitrary competitors. Restricted, local, or asymptotic certificates are
not being counted as solutions.

The inherited bound is unchanged:

\[
0.16189702343879567<J^*<0.166922310095798897.
\]

The next concrete proof obligation is to combine centered source forcing,
mass-kernel cancellation, and shape-response estimates into a single
uniform majorant for the coupled reconstruction operator. Global dominance
remains an additional, separate requirement even if that succeeds.
