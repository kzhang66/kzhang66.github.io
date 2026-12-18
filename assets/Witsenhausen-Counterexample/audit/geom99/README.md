# C99 continuation audit

Run `python3 run.py` with GNU C++17. Each program fails on a violated test.
The checker concerns the Gaussian parameter pair (5, 0.2) with unit noise.
It uses the row, center and gap conclusions of the preceding geometry argument.
The central collar is 2.5. The first exterior branch has an inward length in
[2.7, 4.0] after the packet refinement. Its outward length lies in (2.15, 4.15).
The wider inward interval is used in the entry comparison below.

## Direct interval checks

The numeric endpoints in the log are rounded for display. The code compares
interval endpoints before printing. The arithmetic assumes IEEE 754 binary64,
round to nearest, correctly rounded basic operations and square roots, gradual
underflow and a working nextafter. The exponential enclosure evaluates its
degree 16 Taylor polynomial at |x|/2048, adds the interval [0,2^-80] and
squares eleven times. This encloses the remainder for |x| at most 320 since
2(5/32)^17/17! < 2^-80. Negative arguments use reciprocals. The normal
constant is checked by the Machin identity. The arithmetic helpers adapt the
scalar checker used for the earlier lower bound.

* `packets.cpp` encloses the normal masses by left and right rectangles.
  For each orientation it evaluates the adverse end of each displacement cell.
  On a half-ray the running minimum is decreasing. Its full average bounds
  every shorter average from below, which permits the radius update. At .175
  the lower bounds on R''/2 exceed .92943 and .93867 on adjacent and central
  branches, respectively.
* `travel.cpp` checks both signal movement inequalities directly at each
  of the two risk limits .24 and .27. The affine comparisons test the endpoints
  and the clipped crossing of the two targets. At v=3.4 the preceding closed
  cell also applies. The quadrature uses a 10^-6 analytic tail debit.
* `dual.cpp` uses bisection solely to choose a binary64 trial height. Each
  proposed height passes a new interval test, including the Gaussian tail
  masses and the square root at the possible interior maximum. Enlarged
  survival probabilities are fixed upper endpoints. The allowed signal sets
  increase with the excess source coordinate. If the two travel cutoffs
  exchange order in the .27 test, the first cutoff already allows the full
  ray. The multiplier spline uses free nonnegative binary64 nodes, zero at
  both ends. Only its enclosed interpolant and derivative enter the proof.
  For a positive argument of the quadratic the most adverse linear coefficient
  is its lower endpoint. For negative arguments use its upper endpoint.
  Stopping occurs by .483, .396 and .444 in the three rows. Lower curvature
  bounds exceed .39438, .50850 and .42089, giving slopes below .093, .074 and
  .087. Each curvature integral includes a 10^-5 debit.
* `local.cpp` checks both near-choice square completions and charges 10^-8
  to each omitted integral. `far.cpp` bounds source masses by rectangles,
  bounding the omitted normal tail beyond eight by Mills' inequality.
  It uses the global posterior bound to enclose missing endpoints by ±200.
  Indeed |a|≤41, |e|≤2.55 and |z|≤10 imply
  |h(a+e+z)-a|≤2(41+2.55+10)+8+41<200.
  The curvature and risk margins exceed .2287 and .0747, respectively.
* Exponential endpoint factors for uniformly spaced observations are
  propagated by repeated multiplication with interval ratios, switching
  the exponent slope at zero. No floating-point midpoint value of an
  integral is taken as an enclosure. The omitted observation tails in these
  tests use the deterministic majorants in packets.tex, incoming.tex and
  outer/outer.tex. They are distinct from arithmetic rounding errors.

## The outer comparison

The scalar saved price A(s) is convex and nondecreasing. Its upper integral
uses the smallest admissible r. In contrast, the conditional excess mean
in the relative gain must be evaluated at the *largest* r. The corrected
upper arguments are r + .125 in entry and r + .275 in advancement, even
when the cell crosses a quarter-grid line.

In `replay/guard.hpp`, the ordinary calculation of a rejection threshold
only proposes a candidate. Each threshold accepted in the trace table is
verified by a fresh lower integral with interval arithmetic. The weights p
and lambda can be freely chosen. The latter satisfy lambda > exp(-2.74t),
as checked separately. The two tail costs for W are bounded by .45t on the
left and .01t on the right. The total tail allowance is 10^-6 t. If the
prefix bound is unavailable only the second formula for W may be used.
When both bounds are absent the trial is discarded.

The saved-price calculation uses a lower bound on C rounded down to
multiples of 10^-9. For e-cell j and s-knot i the numerator of the
corresponding affine value in these units is
40000 (j+1)i - B[j]. The leftmost maximizing index is nondecreasing with i,
since slopes increase with j. This proves the divide-and-conquer scan
computes the exact discrete maximum. Zero is included after maximization.
The analytic comparison and the upper bound for e≥8 are both retained.

The Gaussian source table uses Simpson panels of width 1/2000. On [0,75]
the fourth derivative has magnitude at most 90f, and f is decreasing.
The panel error is bounded by 90(1/2000)^5 f(left)/2880, less than the
10^-14 f(left) debit. The tail beyond 75 is bounded by phi(15)/15.
Source hat integrals are enclosed using these intervals for every occurrence
of the primitives. No independence assumption is made about shared errors.

The positive harmonic sums and hat dot products have 5000 and 321 terms.
Their relative error budgets are 10^-10. The analogous budgets for the
800-term cone sums and the shorter trial sums are 10^-9. These exceed
the standard product and sum bounds with unit roundoff 2^-53. The binary
sum uses a positive harmonic mean with condition number at most one per
argument. Exponential factors in that sum are evaluated on [-14,14]
or at positive free weights. Each positive product lies in normal range.
The extra absolute 10^-12 on the hat integrals also covers zero entries.

## Scope and indexing of the final sweep

The retained source cells have q-width .025 and D-width .025. If their lower
sum is d then the physical d ranges from d through d+.05. In each relative
gain call the index of the lower source quarter-cell is used solely for the
saved-price integral. In the independent constant and range checks all
relevant quarter-cell and fortieth-cell coordinates are rational multiples
of .0005. For the entry gap d-min(.175,.042(q+.025)) the finest unit is
.00005. Thus the 10^-9 tie bias in the integer conversions is smaller than
any nonzero grid separation and exceeds the floating error on these
short expressions.

The entry trial uses observation cells of width .005 and the wider incoming
source estimate 4.0. Its direct price calculation here keeps the C98/C99
rounding budget. The separate entry checker in the companion geometry
folder checks difficult cells with the same relative-gain code.
The independent advance calculation uses the tail table in guard.hpp for
the truncated effort primitives, enlarged source masses, and prior-posterior
bounds. Trial heights are admissible binary64 choices. A switch to the
sharper estimate requires the strict threshold test against both 2/y and
.61 after interval evaluation.

For cuts after the entry, the cone function (sqrt(c)-.2s)_+^2 is increasing
and 1-Lipschitz in c. A debit 10^-8 more than pays for a possible upward
shift of 10^-9 when converting its lower argument to an index. The final
price tests keep the original 10^-4 allowance. In the retained-mass bound,
M is a free binary64 weight strictly below the enclosed mass ratio, with
the lower endpoint checked to be at least one. The trace and fee integrals
start on a contained observation cell. Their positive likelihoods are
propagated in intervals. The remaining scalar cell decisions involve the
original explicit safety margins and binary64 comparisons. This is a
separate check of the continuation estimates, conditional on the input
geometry and the analytic inequalities. No conclusion about uniqueness,
global phase selection or the final cost follows from these tests alone.

## Replay findings

All seven executables passed under the stated compiler flags. The direct
entry trial gave margins .0005864434 and .00235824 on the two risk tests.
With the original .0001 allowance use .00048 and .0022 as lower margins
for this version. In particular a .0009 claim for the first comparison
would exceed this wider-collar calculation. The companion C98 entry audit
independently checks the direct comparison and records the 11,963 unresolved
cells it passes to the relative test. The latter margin exceeds .0012439.
The artificial-cut exclusion has margin .0862191. The improved continuation
test has margin .004779541 before the final allowance and gives the same
ranges as the earlier corrected code. The hull of the fourth center ends
at 38.481. The exit into the eighth begins at 43.675 if reached. The
weighted center sign check exceeds .0015306.
