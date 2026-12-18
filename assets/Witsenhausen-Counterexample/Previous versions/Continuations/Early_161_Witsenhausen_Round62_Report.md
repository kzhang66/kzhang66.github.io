# Witsenhausen continuation — Round62

The new work closes the convex-tail response gate and gives a simpler
whole-law finite-data reconstruction. It also reduces a restricted
local reconstruction to **77 independent coordinates**. The two original
goals remain **UNRESOLVED**: a practical exact class containing an
unrestricted optimizer, and an identified optimizer with a global proof.
The restricted small class and the original-containing enormous class
must not be conflated.

The canonical problem is X~N(0,25), independent Z~N(0,1), K=1/25,
with J(T)=K E(T(X)-X)^2+MMSE(T(X)|T(X)+Z). Equivalently, optimize the
action law mu with quadratic monotone-transport effort and its complete
Gaussian Bayes risk. No observation or source tail is dropped below.

## The exact numerical ledger is unchanged

    0.16228525788858214828227852624452983 <= J* <= 0.16692231009563098128723244277352933.

The exact fractions are:

- Lower: `8364118503052636064181706159/51539607552000000000000000000`.
- Upper: `2294162761067218230761764237/13743895347200000000000000000`.
- Remaining gap: `955967403797729204699638919/206158430208000000000000000000`,
  at most `0.00463705220704883300495391652899950`.

The lower retains Round61's complete 1,014-domain certificate and its
independent replay of 470 strengthened witnesses. The upper is still
the exact 292-piece rational Round56 encoder, with both full tails.
No new global canonical bound is claimed in this round.

The previous apparent conflict is still a scope issue:

    L_all <= J*_all <= U_incumbent < L_lattice <= J*_lattice.

The approximately 0.169842 lower applies only to a translated spacing-6.5
lattice. The incumbent's tail action difference is 92.8, equal to 928/65
lattice spacings, so it does not belong to that restricted family.
That restricted lower is never used as an unrestricted one.

## The missing convex-tail estimate is now proved at the retained scale

Round61 showed why convexifying a wide O(1/a) tail-mean tube can fail:
its posterior response can overwhelm transport curvature. Round62 uses
the sharper O(A_seed^3/a^2) original-to-carrier approximation to build a
different convex class. For fixed signed carriers it has fixed support
intervals and empty gaps, affine survival-mass bounds, and affine
anchor-centred tilted-moment bounds. Generic members are not required
to satisfy Euler or Maxwell equations.

With E=exp(3*10^9+1000) and M=exp(3*10^9+320), the domain contains
every original optimizer after its phase-matched entrance, conditional
on the retained original-tail and scalar-carrier theorems. The actual
normalized CDF response satisfies uniformly

    ||B_tail||^2 < 41/100.

The proof accounts for occupied intervals, varying mass across every
fixed gap, both signed tails, and the entire observation line. Near
each adjacent-cell transition, the carrier identities give a localized
gap-column bound below .35. These localized columns have disjoint
observation windows. Their full remainders and all occupied-interval
responses have summable Hilbert--Schmidt bounds. Operator norms are
combined before squaring, so cross terms are not discarded.

The narrow O(a^-2) first-moment restriction is decisive: the slowest
trace series is bounded by a constant times
M(1+log(a))/a, which is summable on the geometric carrier and tiny at E.
The original-capture margin M/A_seed^3 and the perturbation margin M/E
are checked separately. This closes the specific missing convex-domain
gate from Round61. It does not reduce the entrance scale.

Producer: `round62/narrow_tail/Narrow_Convex_CDF_Tail_Response.md`.
Independent reviews cover the full domain, kernels, closure, and operator
assembly. They retain the older structural theorems as hypotheses.

## A whole-law convex reconstruction with only two interface seeds

Fix one scalar-carrier seed on each sign. The first entrance at E is
determined by the seed; redundant chart labels are bounded by 30 billion.
The complete head through five preceding constrained cells lies inside
[-2E,2E]. Its actual left and right edges may differ.

Use N+1 bounded clipped Chebyshev antiderivative moments of the WHOLE
law, where N=ceil(6E^2). The functions are constant outside the actual
head. Their right-tail constants are essential: they include the effect
of changing tail mass. Equality of these moments annihilates the head
kernel polynomial without fixing the exterior or even the head mass.

The head response is below 1/2. Combined in the common posterior space
with the tail theorem, the full response squared is below

    1/4+41/100=33/50.

Thus the original cost is strictly convex on each whole-law moment
fibre. The Gaussian tail barriers make these fibres compact in W2;
the full cost is continuous, so every nonempty fibre has exactly one
minimizer. At an original optimizer, global optimality forces it to be
that unique minimizer at its own finite coordinates. Conversely every
reconstructed law produces a feasible monotone source encoder.

This specifies an original-containing family with

    ceil(6 exp(6*10^9+2000))+3 real coordinates,

comprising two seeds and N+1 moments, plus two bounded redundant labels.
It replaces the old thirty-interface stationary-tail reconstruction
with a different full convex-fibre minimization. The old stationary
boundary equations have not been declared redundant in their own
construction. The degree coefficient drops from 24300 to 6 at the same
E scale, but the number is still astronomical. The reconstruction rule
is a uniquely specified infinite-dimensional convex minimum; a certified
finite-arithmetic implementation and the outer minimizer are not supplied.

Proof: `round62/practical_coordinates/Whole_Law_Convex_Fibre_Finite_Data_Assembly.md`.

## A practical count for a restricted class

For narrow fixed action bins, a local bin-mass denominator avoids the
old Gaussian bound depending exponentially on the absolute action
radius. Transport curvature cancels the rare bin-mass factor. The full
posterior remains common to all bins; every cross-bin term is bounded.

Take thirteen bins of halfwidth 1/4, centred at zero and plus/minus
6.6, 13.3, 20.4, 27.9, 36, 46.4. Allow arbitrary profiles and atoms inside
them, second moment at most 50, and each bin mass between one half and
twice its exact incumbent mass. Five within-bin moments per bin and
the thirteen masses give 78 coordinates, or 77 independent coordinates.
The rigorous response bound is q<0.447739<1/2, so each nonempty
coordinate fibre has a unique minimizer.

All 292 incumbent pieces, including their infinite source tails, lie
inside this class. Directed checks and a separate exact-rational proof
verify the support and density-to-mass constants. This is an exact
restricted reconstruction, not just a polynomial fit to the incumbent.

Its bounded support means it cannot contain the retained unbounded
unrestricted optimizer. Attaching the enormous-scale tail theorem does
not fix this: the entire intervening head still needs control. A small
global head/tail enclosure is the concrete missing bridge.

The same 77 normalized CDF coordinates also give a whole-class convexifier:

    J(mu)+2500000 ||z(mu)||^2 is strongly convex.

All twelve inter-bin gap response columns are included when masses
vary. For a coordinate box with halfwidth vector r, the associated
convex lower problem has exact worst-case gap at most 2500000||r||^2.
This supplies a rigorous restricted branch-and-bound specification.
Neither its inner convex oracle nor the complete box search has been
computed, and the constant is still conservative.

Proofs: `round62/practical_coordinates/Local_Mass_Piecewise_Moment_Convexity.md`
and `round62/alternative_global/Finite_Rank_Convexification_And_Complete_Moment_Box_Oracle.md`.

## New global-search work and what its experiments actually show

A hybrid decoder-box inequality preserves the existing source-fibre
lower bound while adding source-separable clamping prices. For a fixed
common decoder interval field I and fixed source factors mu_g,

    R_I(mu) >= sum_g [theta_g R(mu_g)+(1-theta_g) C_I(mu_g)],
    0<=theta_g<=1.

Here C_I permits source-dependent clamping and is only a lower
relaxation. A complete cover of every competing Bayes decoder is
required before taking the minimum of box lower bounds. Risk kernels
can be scaled and clamping unaries added while retaining the established
factor optimization. Effort and original transfer debts must stay
separate. Broad boxes can retain the old lower; fine boxes converge
toward a common fixed-decoder comparison. No strict canonical gain has
been proved.

An exact finite-channel experiment checks all 81 maps and 4096 decoder
boxes, or 331776 inequalities. Its old lower is 1481/39600, its new
hybrid lower is 1399/25600, and its true optimum is 299/5050. This is an
exhaustive algebra/coverage demonstration for a DIFFERENT finite game.
It is not a Witsenhausen certificate.

A separate floating proposal matches posterior values to split the
fine899 witness into 78 fractional factors, each with at most 11 source
atoms. At that one witness it recovers about 97.53 percent of the former
genie loss. The fractional marginal decomposition is exact, but the
risk numbers are diagnostics and the competing-policy minimum is
uncomputed. R41/R44 already developed fractional genies and recorded
weak copy-dual bounds near .10 despite good fixed-profile expressiveness.
That historical failure is retained explicitly.

The full fixed-grid mass simplex provides another valid unevaluated
oracle: exact convex Gaussian transport plus concave MMSE lower chords.
It preserves the common posterior and has a complete original transfer
debt 0.00008951047840625 on 4881 sites. Its 4880-dimensional global search
has not been evaluated. These architectures do not close the ledger gap.

## Literature transfer: regularization needs an explicit allowance

The targeted primary-method review retained previous results rather
than counting their rediscovery as new. It also derived a complete
comparison for the mutual-information-regularized transport proxy

    V_e=inf_pi [K E(X-U)^2+MMSE(pi_U)+e I(X;U)].

For 0<e<=.32,

    .895e < V_e-J* <= (e/2)[1+log(1+404/e)].

Every positive e has strictly positive bias, and the entire outer
objective is nonconvex for every e. A globally certified lower L_e
would transfer as L_e minus the upper allowance. A numerical feasible
regularized value cannot be used in its place.

The proof uses the positive-SNR MMSE derivative in
[Guo, Wu, Shamai and Verdu](https://arxiv.org/pdf/1004.3332), Proposition 9,
plus a direct Gaussian-smoothing argument that requires no fourth input
moment. The fixed compact-marginal assumptions in
[Carlier, Pegon and Tamanini](https://arxiv.org/abs/2206.03347)
do not automatically apply to the variable output law here.
[Cuturi's Sinkhorn method](https://arxiv.org/abs/1306.0895)
solves the entropic transport subproblem at prescribed marginals; it
does not solve the nonconvex outer Bayes-risk problem. No global value
of V_e was computed. This was a targeted check, not an exhaustive claim
about the literature.

## Verification, continuity, and remaining work

Independent analytic audits cover the retained finite-data theorem,
new convex tail, clipped-head assembly, local kernel estimate,
convexifier, hybrid inequality, and entropic transfer. Exact-rational
and directed interval checkers verify their numerical allocations.
These are mathematical audits, not formal proofs in a proof assistant.
The old band/connector geometry and original-to-carrier results remain
explicit dependencies. No unreviewed stationarity premise is assigned
to arbitrary laws.

The cumulative archive preserves all 5811 Round61 members unchanged and
adds this round's proofs, proposal code, exact checks, audits and state.
Its validation records fresh small replays and historical dependency
bindings. The old expensive canonical DP replay is inherited, not
misrepresented as rerun this round.

The next decisive obligations remain a practical original-containing
head/tail enclosure, an effective evaluator, and an all-competitor
certificate identifying the minimizing coordinates. Both original
requested outcomes remain UNRESOLVED.
