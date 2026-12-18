# Witsenhausen continuation, Round60

The apparent lower/upper contradiction is a **scope error in presentation**,
not a contradiction between certified bounds on the same problem. The two
requested exact goals remain unresolved. This report keeps the distinction
between an original optimizer, an arbitrary competitive policy, a restricted
comparison family, and a numerical approximation explicit.

## 1. The two bounds concern different admissible classes

For the canonical problem, X~N(0,25), Z~N(0,1), K=1/25, let J* denote
the unrestricted infimum of

\[
J(T)=K\,\mathbb E(T(X)-X)^2+
\operatorname{mmse}(T(X)\mid T(X)+Z).
\]

Let J*lat denote the infimum restricted to encoders taking values in some
translate of (13/2)Z; the translate is also optimized. The valid ordering is

\[
L_{\rm unrestricted}\le J^*\le U_{\rm incumbent}
<L_{\rm lattice}\le J^*_{\rm lat}.
\]

| Quantity | Certified value / direction | Domain |
|---|---:|---|
| Unrestricted lower | 0.16218656028631007097517619033654530, rounded down | All admissible encoders |
| Feasible upper | 0.16692231009563098128723244277352933, rounded up | One explicit feasible encoder |
| Lattice lower | Greater than 0.1698420076105588 | Every translate of the spacing-6.5 lattice only |

The exact unrestricted lower and upper are, respectively,

\[
\frac{32652467450645350844710339}{201326592000000000000000000},
\qquad
\frac{2294162761067218230761764237}{13743895347200000000000000000}.
\]

The exact lattice lower is

\[
\frac{657044442417884474690974376778542993}
{3868562622766813359059763200000000000}.
\]

There is a direct exact check that the incumbent is outside the lattice
class. Its two positive-probability source tails output -232/5 and 232/5.
Their separation divided by 13/2 is 928/65, which is not an integer. They
cannot both lie in any translate of that lattice. The higher restricted
lower therefore excludes that lattice class as globally optimal; it is
not an improved unrestricted lower.

The retained unrestricted gap is still at most
0.00473574980932091031205625243698402. No result in this round changes
either accepted endpoint. See `round60/foundations/` for the independent
scope, exact-rational and historical-dependency checks.

## 2. Original tail entry: a concrete advance with an enormous scale

The previous argument had not supplied a numerical entrance bound for
the complete conditional shapes of every exact original optimizer.
The Round60 chain uses original optimality equations, complete-cell
moments, complete Gaussian observation risks, and an independently
specified binary reference. It does not infer original stationarity from
small objective value or impose it on a rounded proxy.

The chain now contains the following concrete estimates, with their
written historical structural premises retained:

1. Complete centered original-cell tilted moments, through order12,
   with explicit inverse-action powers and a tilt of order a.
2. Complete original-versus-adjacent-atom risk bounds, including omitted
   head cells, both signed tails, and the entire Gaussian noise line.
3. An original scalar recurrence residual bounded by
   `10^38/(a^3 log a)`, plus an explicit independent-carrier Jacobian.
4. A phase-matched weighted Green comparison for original means and
   source cuts. The two signed phases remain independent.
5. A whole-rank comparison proving physical C1 shape entry without
   assuming the original profile is already in the target ball.

The last step evaluates the reference Euler residual at the already
existing original branch B. A relative-curvature bound traps B near the
reference; the exact source-rank and inverse-derivative identities then
control its derivative. For neighboring mean/cut hazard error e, it gives

\[
\max\{a|A|,\ a\|v\|_\infty,\ \|v'\|_\infty\}
\le10^4e+10^{30}/a,
\]

where the original profile is represented as
`U_original=U_reference+A+v(U_reference)` with exact mean-zero centering
of v. The actual reference mean is distinguished from its scalar carrier
parameter.

A conservative common action threshold is

\[
R_{\rm entry}=\exp(3\cdot10^9+1000).
\]

For cells whose own and preceding carrier scales exceed this threshold,
all needed neighboring errors can be bounded by
`2e-250`, and the centered physical profile bound is below `1e-240`.
Starting the solved tail after four qualifying buffer cells also puts
every buffer below `1e-200`. The old head has the separate required
support guard. These are uniform original-optimizer entry statements
under the retained original geometry theorem, not merely qualitative
asymptotics with an unspecified optimizer-dependent onset.

The scale is plainly impractical. More fundamentally, retaining an
encoder on a finite source interval does not make that head encoder a
finite-coordinate object: its branch profiles remain functions. This
entry theorem therefore does not solve the requested exact finite-class
problem. Producer proofs are in `round60/structural_entry/` and
`round60/tail_closure/branch_jacobian/`; independent analytical reviews
are in `round60/foundations/`.

Under the stated carrier, guarded-head, and comparable entrance-scale
hypotheses, the matching tail-completion construction uses the **complete
common decoder** on independent trial profiles and source cuts. The two
entrance scales are within a factor two. It first solves
an implicit cut equation using exact averaged-Euler and branch-Maxwell
error rows, then combines centered branch responses with a fixed scalar
Green inverse. With all reference/buffer scales at least `1e180`, fixed
thin buffers of radius `1e-200`, and a weighted solution ball of radius
`1e-60`, its derivative blocks are bounded by

\[
\begin{pmatrix}\epsilon&10^6\\\epsilon&\epsilon\end{pmatrix},
\qquad \epsilon=10^{-75}.
\]

Weighting the profile norm by `1/(4e6)` gives a contraction constant
below1/3 and a strict self-map margin. The nonlocal effect of implicit
cut changes is included: an initially overstrong cellwise derivative
decay was replaced by the weaker valid uniform estimate during audit.

This is a fixed-head local completion and uniqueness theorem. On each
signed side the finite boundary rows E1, M1, H2 remain, and matching the
prescribed buffer endpoint to the local response is a separate boundary
requirement. The arbitrary fixed head and buffers are not thereby made
stationary. For an actual original optimizer these identities already
hold, and the separate physical-entry result places its tail inside the
uniqueness ball. The head is still an arbitrary fixed measurable encoder
or its exact law with boundary data; it is not a finite list of samples.
For arbitrary fixed inputs, stationarity on these selected local branches
does not prove the all-branch global first-response inequalities.

The concrete operator is recorded in
`round60/tail_closure/Actual_Complete_Law_Weighted_Contraction.md` and
`Exact_Error_Rows_And_Forced_Binary_Cut_Solve.md`, with its independent
audit in `round60/foundations/`. This closes the tail construction at the
stated impractical scale, while leaving exact finite-coordinate head
containment and unrestricted dominance open.

## 3. An improved unrestricted approximation bridge

Every policy with J<=b=0.167 has a frozen-decoder constant action u0
whose combined price satisfies

\[
K u_0^2+r_h(u_0)\le(1+\sqrt b)^2=D.
\]

A global frozen first response then obeys
`|U_br(x)|<=2|x|+5sqrt(D)`. Keep it on a central source interval and
reset both remaining source tails to u0. This proves an ordinary-cost
transfer to all laws supported on [-61,61], with certified debt below
`3.326746e-6`. The complete noise integral is retained.

Combining this with the historical common-CDF rounding theorem gives
563 fixed positive masses with 563 free ordered action positions. Their
global infimum lies above J* by at most

\[
9.98057059\times10^{-5}<10^{-4}.
\]

This is an approximation theorem. The full 563-position global
minimization has not been evaluated, and no exact optimizer is claimed
to be atomic. Original Euler/Ward constraints cannot be imposed on
that proxy merely because they hold at an original optimizer.

The numerical constants were reproduced from fresh C++ builds at192
and256 bits using directed MPFR arithmetic. Root separately checked the
analytical transfer and its inequality directions. See
`round60/global_cover/` and
`round60/root/Independent_Global_Cover_Proof_Review.md`.

## 4. Why the successful lattice algorithm does not solve the full oracle

A directed full-line calculation gives three mixed CDF Hessian signs
(-,-,+) at a feasible law with cost strictly below0.167. The three CDF
directions have disjoint supports, so their Gaussian-transport mixed
derivatives vanish; the sign obstruction comes from the full common
posterior risk. Their sign product also excludes repair by independently
reversing coordinate orientations.

Thus the adjacent-binary lattice Monge calculation cannot be extended
to the whole common-decoder objective by simply asserting the same
submodularity. This does not rule out other global algorithms, other
coordinates, or a complete certified cover. The full posterior
denominator remains essential to the comparison.

## 5. A repaired stationarity dual, and exact checks on its limits

The original direct-stationarity decoder dual was unbounded below.
Adding the original Ward/Sobolev identity gives the mixed quadratic

\[
q(g)=\int\{p g^2-2p_\lambda gg'+\alpha p(g')^2\}\,dy.
\]

For bounded lambda with `||lambda||_infinity^2<alpha`, this is coercive.
The decoder minimum is a well-defined weighted variational problem;
its residual has a law-affine numerator and one common posterior
denominator. This produces a valid comparison framework, not an
evaluated global lower bound.

The sharp all-coupling coercivity obstruction and several more specific
checks prevent false claims of exact attainment:

- Replacing the common posterior quotient by completely separated
  singleton bounds has a zero ceiling for this lower model.
- For the **uncalibrated** model, a fixed positive alpha cannot be
  exactly tight at a non-Gaussian original output law. Decoder tightness
  forces a complex-analytic identity containing p log p; its monodromy
  forces the Gaussian convolution p to be zero-free, hence Gaussian.
  The canonical optimizer is non-Gaussian because every Gaussian output
  costs at least1/4, above the incumbent.
- A linear Bayes-calibration equality changes that tightness equation,
  so the preceding obstruction does not cover the calibrated family.
  But the natural fully tangent choice `lambda=-alpha T/2` has a
  negative decoder quadratic direction on the retained original tails.
  With f=sqrt(p)g its quadratic is exactly
  `integral alpha(f')^2+[1-alpha/2+alpha(y^2-h^2)/4]f^2`.
  A compact sine bump just below arbitrarily remote decoder plateaus
  makes this negative. A linear calibration cannot cure that failure.
- The calibrated family with **any bounded source multiplier** also
  cannot attain exact equality at fixed positive alpha, under the
  retained original-tail inputs and the stated finite-variation
  hypotheses. Simultaneous encoder/decoder tangency requires a reduced
  action-Hessian null vector `w(u)=alpha*u/2+O(1)`. Direct complete-cell
  response bounds and exact fixed-mass binary differentiation exclude
  precisely that growth. This does not assume the entire Hessian kernel
  is trivial and does not differentiate a value-only asymptotic error.

These are separately scoped statements. They do not rule out limiting
hierarchies, different regularizers, additional justified constraints,
or other global certificates. Independent reviews and exact elementary
algebra checks accompany the proofs in `round60/root_review/`.

The fixed-incumbent finite-element pilot remains explicitly diagnostic:
it is not a minimization over competing laws, has nonzero mesh error,
and some multiplier optimizations hit their iteration cap. Its values
must not enter the unrestricted ledger.

## 6. Literature continuity and the two outstanding goals

The retained literature and earlier failed approaches are preserved.
The refreshed primary-source records are listed in
`round60/root/Primary_Literature_Continuity.md`; this is a continuity
check, not a claim to have exhausted the literature. In particular,
finite-coordinate approximations, person-by-person conditions, and
piecewise-affine policies are not promoted into exact unrestricted
solutions.

| Requested goal | Status after this work | Still missing |
|---|---|---|
| Practical exact finite-coordinate class containing an unrestricted optimizer | UNRESOLVED | A practical exact finite-coordinate head representation and compatible boundary conditions, with proved containment of an unrestricted optimizer |
| Exact unrestricted global optimizer and all-competitor proof | UNRESOLVED | Identification and certification of a global candidate plus a complete unrestricted comparison |

Internal proof review and exact arithmetic receipts are not machine
formalization. Any new theorem depending on historical original-tail
primitives retains those prerequisites explicitly. The unchanged global
bracket is the numerical conclusion justified here.
