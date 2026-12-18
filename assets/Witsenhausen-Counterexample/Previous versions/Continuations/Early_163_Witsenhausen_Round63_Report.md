# Witsenhausen continuation — Round63

The unrestricted lower bound improves to **0.16228687615541747966851022713429604**.
The exact original-containing reconstruction drops to **ceil(6 exp(300))+5
real coordinates**. The unbounded inner reconstruction now has a
terminating evaluator at the original interior moment data, relative to
its finite real inputs; the bounded reconstruction also covers boundary
moment data. The actual incumbent moment fibre is certified to width
**below 3.2e-7**.
Neither original goal is solved: the containing count is still about
10^131, and no exact unrestricted optimizer has been identified and proved
globally optimal. The bounded small class must not be confused with the
unbounded original-containing class.

The canonical problem remains X~N(0,25), independent Z~N(0,1), K=1/25,
and J(T)=K E(T(X)-X)^2+MMSE(T(X)|T(X)+Z). The equivalent action-law
objective uses the monotone quadratic transport effort. No symmetry of an
optimizer is assumed. All accepted global bounds include both complete
source and observation tails.

## The exact global ledger

    0.16228687615541747966851022713429604 <= J* <= 0.16692231009563098128723244277352933.

- Lower: `8364201907890243460835956159/51539607552000000000000000000`.
- Upper: `2294162761067218230761764237/13743895347200000000000000000`.
- Gap: `955633784447299618082638919/206158430208000000000000000000`, at most `0.00463543394021350161872221563923328`.
- Gain over Round62: `111206450143195539/68719476736000000000000`, at least `0.00000161826683533138623170088976621`.

Ten of the inherited 1,014 domains were strengthened. Eighty fresh exact
factor dynamic programs and ten independent arbitrary-integer order
maxima verified the final witnesses. The remaining 1,004 domains retain
their prior bounds. The full domain join and original Gaussian transfer
were checked independently, and the root replay verified every changed
receipt binding and exact endpoint arithmetic. The unchanged upper is the
292-piece rational Round56 feasible encoder. The old architecture ceiling
near .16380935 remains; further multiplier refinement alone cannot close
the current .00463543 gap.

The earlier apparent lower/upper conflict remains resolved by scope:

    L_all <= J*_all <= U_incumbent < L_lattice <= J*_lattice.

The approximately .169842 lower applies only to a translated spacing-6.5
lattice. The incumbent's tail action difference is 92.8, or 928/65 lattice
spacings, so it lies outside every such translate. No restricted lower is
used as an unrestricted one.

## A smaller exact containing reconstruction

The original full-band propagation and connector interfaces now hold at
the retained primitive cutoff **10^12**. The proof sharpens endpoint risk
to r(b)<b/(300d), confines the early response to [b,b+2], and controls the
complete posterior on an enlarged observation interval. The entire
lower-noise curvature loss is below .05; effort curvature is .08. This
gives Q''>2.027 throughout [b,1.04b], followed by a complete smooth action
band and another qualifying gap. It is an original-optimizer structural
statement under retained primitive premises, not an arbitrary-law theorem.

The second improvement allows **two carrier seeds on each sign**. A
weighted Green fixed point corrects the exact nonlinear scalar recurrence.
Starting at B=10^40, its forcing norm is bounded by

    10^38/(B log B) < 1/100.

The Green norm is below 11, and the nonlinear remainder has Lipschitz
constant below 10^-10. The unit weighted ball is invariant. The corrected
carrier's first two values determine its entire forward sequence; the
original infinite sequence appears only in the containment proof. The
resulting mean and cut errors are at most 2/a^2 and 4/a^2. This removes the
old seed-cubed boundary mismatch without introducing a functional input.

With M=10^6 and E=exp(150), the original support, survival, and tilted
moment bounds fit the independent convex tail class. The j=0 exponential
moment is checked separately rather than using the too-large crude bound.
The occupied-interval response trace is below .002. All gap and remote
observation remainders remain summable, and the full response satisfies

    ||B_tail||^2 < .403.

The head bound remains below 1/2 at N=ceil(6 exp(300)); hence full moment
fibres remain strictly convex. Four carrier numbers and N+1 clipped
whole-law moments uniquely specify the reconstructed law by convex
minimization. Both entry labels are bounded by 1,000 and determined by the
seeds. Independent analysis and directed scalar checks support these
constants. This is a large mathematical reduction, but not a practical
dimension or an identification of the minimizing coordinates.

Proof: `round63/foundations/Four_Seed_Shadowing_At_Exp150.md`.
Independent audit: `round63/root/Exp150_Independent_Audit.md`.

## Effectiveness of the bounded moment reconstruction

For positive-mass compact interval bins, moments through degree five may
be arbitrary computable real numbers; feasibility is promised. Cellwise
quadrature with variable nodes preserves every moment exactly. On compact
support the full transport-plus-MMSE objective has an explicit W2 modulus.
Rational Bernstein polynomials uniformly approximate it, retaining complete
Gaussian observation tails.

The boundary case is essential. A boundary moment vector exposes a
nonnegative polynomial of degree at most five with at most three distinct
zeros. Its representing law is unique. Interior moment vectors admit
small-mixture corrections. Together these facts prove value continuity at
every feasible positive-mass input. Rational quantifier elimination over
shrinking boxes around the actual computable moments then gives a
terminating value evaluator; it never needs to decide whether a
transcendental moment-matrix eigenvalue is exactly zero. Strict fibre
convexity yields a computable name of the unique minimizing law.

This is an effectiveness theorem, not a claim of practical quantifier
elimination. Its general statement covers the retained bounded
77-independent-coordinate class, which does not contain an unrestricted
optimizer. A separately executed continuum example with uniform
[-1/4,1/4] moments gives **[.9647655,.9647727]**, using a 129-atom
feasible candidate and an all-law tangent certificate. That example is
not the canonical optimum.

Proof: `round63/evaluator/Effective_Compact_Moment_Fibre_Evaluator.md`.

## A stronger common-decoder lower oracle

The new additive contrast inequality retains all inherited complete
factor risks and adds linear source-action terms. It charges arbitrary
allocated tails over their full half-lines. A coupled version uses the
absolute value of the sum of signed factor densities, which can be
bounded with ordered unary dynamic programs. A universal posterior range
bound based on the second moment supports finite central decoder covers
without bounding the action support.

An independent rational certificate proves a deficit correction
**D>.00055101552061105**, hence D>1/2000, throughout a radius-.001
neighborhood of the fine899 core vector with its permitted unbounded
tails. The corrected common tail threshold is 12.999, and the inherited
phase-tail rescaling is checked explicitly. This is an uncountable local
class. On the old .1 action lattice the core tube contains only the
reference vector. It does not cover the other competitors or change the
global endpoint.

A directed obstruction explains why the older clamping mixture is too
weak at the reference posterior tube of radius 1/20: every component's
clamping risk lies below its exact M4 core risk. The additive method avoids
that particular loss. Its complete canonical decoder/action cover still
has not been evaluated. The finite-channel exhaustive pilot checks
331,776 inequalities, but its full-cover lower remains unchanged despite
improving sixty boxes. Optimizing contrasts at one law cannot replace
minimization over all laws.

Proof: `round63/common_risk/Additive_Decoder_Consensus_Oracle.md`.

## Two shifts recover the entire MMSE in the limit

Let q_T(x,y)=sqrt(rho(x) phi(y-T(x))). For a bounded compactly supported
weight a and a source shift h, define

    W_(h,a)(x,y)=a(x-h/2,y)q_T(x-h,y)-a(x+h/2,y)q_T(x+h,y).

Every such W satisfies integral q_T W dx=0 at each observation, so

    MMSE(T) >= 2<T q_T,W> - ||W||^2.

Allowing arbitrary local weights at just h=1 and h=sqrt(2) makes the
supremum equal the full MMSE. The orthogonal complement consists of
q_T times functions of y: invariance under two incommensurable source
translations forces independence of x. In contrast, commensurable shifts
retain X mod d and yield exactly the phase-genie MMSE. This identifies a
structural ceiling and gives a complete alternative family.

Gaussian integration turns each fixed certificate into pairwise encoder
interactions. At the incumbent, floating diagnostics with 80, 160 and 320
local tests recover approximately .02698, .03012 and .03128 of its .03209
MMSE. They are not directed certificates or global minima. Completeness
does not authorize exchanging infimum over encoders with supremum over
tests. A useful finite global hierarchy still needs certified nonconvex
minimization and quantitative resolution.

The underlying conditional-orthogonality inequality is classical
Weiss–Weinstein theory, credited to the inspected primary manuscripts.
The new two-shift span and phase-genie arguments are proved directly.
The primary record arXiv:2509.11013 still lists v1 and applies PbP
conditions to Witsenhausen's coupled integral equations; this was not
promoted into an exact unrestricted global certificate. The search was
targeted, not exhaustive. Earlier literature results and failed routes
remain preserved in the cumulative archive.

Proof: `round63/literature/Two_Shift_Common_Decoder_Certificate.md`.
Literature: `round63/literature/Primary_Literature_Continuity.md`.

## The actual incumbent moment fibre is now tightly certified

The new canonical computation compares **every law with the incumbent's
exact thirteen bin masses and moments through degree five**. Atoms,
asymmetry, and changes in support topology are allowed. The certified
interval for this one fibre is

    0.1669220 <= min_fixed_fibre J <= 0.1669223100956310.

Its width is below 3.2e-7. The sharper directed lower is approximately
.1669220050340374. This restricted lower does not replace the unrestricted
.1622868761554174 lower and creates no contradiction with it. Competitors
having different moment data are outside the fibre comparison.

The proof uses strict convexity of the full objective on this fibre and a
transport-plus-Bayes-risk tangent. Polynomial minorants of degree five
integrate exactly against the given moments. The incumbent's unknown exact
MMSE cancels from the lower formula. The common posterior includes all 292
source pieces and all Gaussian observation tails. Risk Taylor enclosures
on seven central bins and nonnegative risk on the remaining bins provide
the pointwise inequalities; 840 interval subcells are checked at 120 and
180 bits. The separate 100-bit Taylor producers bind their policy, code,
and exact-ball cache implementation at production time.

An important rounding issue is charged explicitly. The saved rational
encoder has 133 tiny negative boundary jumps, so its piecewise inverse
cannot be used literally as a monotone transport inverse. A monotone
repair moves actions by at most about 1.85e-11. The transport-effort and
potential correction debts total less than 2.10e-10. The original feasible
upper policy and its exact moment data are unchanged.

Proof: `round63/evaluator/Canonical_Incumbent_Fibre_Certificate_Proof.md`.
Independent audit: `round63/root/Canonical_Fibre_Independent_Audit.md`.

## A terminating whole-law evaluator at original interior data

A separate constructive proof extends effectiveness to the **unbounded**
whole-law reconstruction at interior clipped-moment data, including the
new four-carrier E=exp(150) class. This is an algorithm relative to names
of its finite real inputs and valid entry labels. It does not compute the
unknown globally minimizing inputs or assert termination for arbitrary
boundary data.

The key is feasible approximation. First mix with a strict mean-zero
carrier-atomic law, preserving a small central atom. At a remote cell,
replace the tail by an anchor atom of mass Q_n-P_(n+1), followed by the
canonical future masses P_j-P_(j+1). This keeps every earlier survival
mass and every later constraint valid. Move the reserved central atom
slightly to repair the mean. Finite rational prefix approximations then
give a dense enumerable family of genuinely feasible full laws.

An explicit compact product of bounded cell masses and conditional laws
supplies the effective ambient space; uniform second-moment tail bounds
make its map into W2 computable. Closed constraint exclusion supplies
lower value bounds. For upper bounds, search for a finite moment simplex
that strictly contains the prescribed interior vector. Small mixtures
with its vertices repair nearby moment vectors **exactly**, even when
their coordinates are transcendental. These feasible upper approximants
and the lower stream converge to the same minimum. Strict fibre
convexity then permits computation of the unique full law in W2.

The original captured moment data are interior under the retained
structural premises. A head-buffer interval supplies polynomial moment
directions. One response-tail perturbation and a compensating head mean
perturbation provide the missing zeroth clipped-moment direction. This
rank correction matters because mean-zero head perturbations alone
cannot move that coordinate. Local positive density follows from the new
full-band Euler branch at 10^12, without borrowing the old later physical
entry theorem below its written cutoff.

This closes a total-effectiveness gate for the original-containing inner
reconstruction. It supplies no useful runtime bound and leaves both the
astronomical coordinate count and outer global minimization unresolved.

Proof: `round63/common_risk/Interior_Whole_Law_Fibre_Evaluator.md`.
Independent audit: `round63/root/Interior_Whole_Law_Evaluator_Independent_Audit.md`.

## Remaining obligations and provenance

The practical containment gap is a usable global head/tail enclosure and
an efficient reconstruction, not merely another finite existence count.
The optimality gap is a comparison against every original competitor.
Local stationarity, a restricted fibre minimum, a fixed-policy test
evaluation, or a regularized proxy cannot supply that comparison.

All 5,883 members of the Round62 archive are preserved byte-for-byte.
New proof and code files live under round63. The final content manifest,
outer archive manifest, fresh replay report and exact state checkpoint
record hashes and scopes. Analytic arguments have independent reviews and
scalar checks, not machine formalization. Retained original-tail
primitives, Gaussian tables and original transfer theorems remain named
dependencies. This checkpoint records genuine progress without declaring
either requested problem solved.
