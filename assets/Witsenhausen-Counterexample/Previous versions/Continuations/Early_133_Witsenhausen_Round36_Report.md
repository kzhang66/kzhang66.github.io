# Witsenhausen research — Round 36

This round continues the two original tasks: a useful class containing a global optimum, with constructive finite approximations, and a practical certified global optimization method for that class. **Both original tasks remain unresolved.** The results below materially improve the bounds and the computational route, but they do not prove that the incumbent's band pattern is globally optimal.

The canonical model throughout is X ~ N(0,25), independent Z ~ N(0,1), U=T(X), and

    J(T,h) = E[(U-X)^2]/25 + E[(U-h(U+Z))^2].

For a fixed action law mu, the best source coupling is monotone and the best decoder is its Gaussian posterior mean. Thus the law objective is

    F(mu) = W2(N(0,25),mu)^2/25 + MMSE(mu).

## 1. The unrestricted numerical result

The new independently audited original lower bound is

    J* > 0.15977068397375.

Its exact underlying fraction is

    5270091744205987215238787201653
    / 32985348833280000000000000000000.

The independently audited rational degree-nine policy gives

    J* < 0.166922310095849839.

The independent cost calculation used separately computed source moments and the Fisher-information formula, enclosing the candidate cost near 0.16692231009584983814856. The last-digit upper improvement is much smaller than the remaining unrestricted gap, approximately 0.00715162613.

The lower improvement over Round 35 is greater than 0.00028866799660. It comes from new branch-specific, nonnegative threshold-order dual functions. Every new integer witness was independently replayed with a separate value-only oracle. The final proof covers all 455 endpoint and 559 midpoint branch domains, and all 262 new saved witnesses. The finite endpoint integers are 177356979378 and 177352045341 at scale 2^40. A separate directed scalar refinement of the original-optimum posterior envelope adds 465613/30000000000000 to the transferred lower bound.

An audit found two producer files that had retained an earlier iteration. Those files were regenerated, writes were made atomic, and the final aggregate was rebuilt from the actual saved files before the final independent replay. The stated lower bound uses the repaired, matching witnesses and audit.

Evidence: `global_lower/refined_audited_original_lower.json`, `global_audit/leaf_threshold_dual_audit_both.json`, and the branch-specific integer witnesses.

## 2. A completed value certificate for the local convex class

Round 35 proved curvature properties but did not compute the actual constrained symmetric minimum. This round completes that missing calculation.

For the Round 35 class with CDF/output tolerance 10^-6, moving support radius 0.00005, freely varying band masses, and fixed identity tails, the unique symmetric minimum satisfies

    0.1669223100958199302 < V_sym < 0.1669223100958505541.

The interval width is below 3.063e-14. The full class, including asymmetric measures, satisfies

    0.1669223100952081028 < V_class < 0.1669223100958505541.

These are minima over the full stated measure class, not minima restricted to polynomial encoders. The proof uses the exact first variation, its weighted CDF dual norm, the inherited positive curvature, and one-sided optimality signs on newly admitted support wings. The directed residual norm is below 2.384012e-8. It yields a value error below 3.063e-14 without falsely declaring the reference stationary.

The reference value was independently recomputed as control plus one minus Fisher information, using a different integration formula and partition. All 126 interpolation nodes and 48 endpoint quantities were also independently replayed. The analytic interpolation remainder, wing signs, derivative tails, and final norm calculation passed review.

Evidence: `local_value/Reference_Gradient_Local_Value.md`, `local_value/local_value_certificate.json`, and `global_audit/Reference_and_Local_Value_Independent_Audit.md`.

## 3. A larger local class contains the polished geometry

Uniformly enlarging every support tube is unnecessarily expensive. The rare outer bands mainly need an outward extension. Separating their CDF tolerances from the inner bands and separating the two posterior tolerances gives a larger, explicitly defined convex class.

The audited frozen certificate gives a phase-restricted operator norm below 0.999310798 and a symmetric curvature coefficient above 0.00137792987. A frozen, exactly symmetric rational degree-nine policy satisfies the complete support, CDF, output-density, and posterior-numerator constraints. Its full Gaussian-source, full-observation-line cost is enclosed near 0.16692231009584983815. It is not asserted to be exactly stationary.

The corresponding independently audited value enclosures are

    0.1669223100957470967 < V_sym,enlarged
        < 0.1669223100958498382,

    0.1669223100923122409 < V_enlarged
        < 0.1669223100958498382.

The consolidated independent audit is complete. It combines a separate source-moment/cost calculation, independent geometry and matrix checks, an isolated replay of the full operator certificate, and a separate midpoint-plus-derivative channel enclosure over 440,000 observation rectangles with controlled tails. The note identifies the shared proof dependencies explicitly. This enlargement remains a local result. In particular, membership of the polished policy is not a proof that every global optimizer enters the class.

A numerical correction matters here: older floating values near 0.166922310095845 omitted a tiny part of the identity-tail contribution. The directed full-tail values above replace those diagnostics.

Evidence: `local_value/Enlarged_Polished_Class.md`, `polished_membership_certificate.json`, `polished_cost_directed.json`, `enlarged_value_certificate.json`, `FROZEN_CERTIFICATE_DIGESTS.json`, and `global_lower/audit_polished/Enlarged_Polished_Class_Independent_Audit.md`.

## 4. A new convex restriction on actual global optimizers

Every exact original global optimizer has an absolutely continuous action law. Combining its analytic best-response branches with Gaussian posterior identities gives

    E[1/T'(X)] = 1 + 25 E[(1-h'(Y))^2].

Here T' is the ordinary derivative on regular branches; jump thresholds form a null set. No distributional jump contribution is inserted into this identity. Gaussian conditional-noise moments justify the required integrability.

The posterior-envelope argument inherited from the audited earlier work can be tightened with a new rational threshold to give

    E[1/T'(X)] < 36.140861387.

Changing variables along the branches therefore proves the new density restriction

    integral f_U(u)^2 du < 2.883623532.

For disjoint action cells of widths d_i, masses p_i, first raw moments t_i, and second raw moments s_i, this implies the convex cuts

    sum_i p_i^2/d_i < 2.883623532,

    [3/(5 sqrt(5))] sum_i p_i^3/sqrt(p_i s_i-t_i^2)
        < 2.883623532.

The second inequality uses the exact minimum squared L2 density norm with fixed mass, mean, and variance; the extremizer is a parabolic density. Empty-cell terms use the lower-semicontinuous convention. Positive mass with zero variance is excluded for an actual optimal law.

These cuts apply to the original optimizer's moments. They must not be imposed on the deliberately atomic finite decoder proxy. The strongest constant uses the incumbent upper bound and exact stationarity; it does not depend on the large global lower-bound tree.

The Gaussian-MMSE derivative and concavity tools are consistent with [Guo, Wu, Shamai and Verdu, *Estimation in Gaussian Noise*](https://arxiv.org/abs/1004.3332). The density and moment deductions above are supplied and audited in this round.

Evidence: `literature_entry/Global_Optimizer_Density_Spread.md` and `density_spread_certificate.json`.

## 5. A common-decoder global algorithm, with explicit error bounds

The old lower-bound construction gave auxiliary source groups different decoders. The new algorithm retains a common decoder through local Gaussian estimation factors.

For any action law, retain only actions with |u-y| <= L at observation y. If M_loc is the resulting unnormalized local Bayes risk, then

    0 <= MMSE(mu)-M_loc(mu)
      <= 6 L phi(L)+2(1+L^2)Q(L).

This is uniform over all finite-second-moment laws. No lower bound on the observation density is required. At L=8 the error is below 3.234e-13. An aligned-cell version has a similarly explicit bound and produces a finite-range chain of factors.

A separate universal observation theorem permits degree-(r-1) polynomial decoders on short bins. For degree 19 and bin width 0.1 its risk error is below 1.048e-14. Positivity combines this reduction with action locality without multiplying that approximation error by the number of windows. The resulting local costs are concave matrix perspectives of linear functionals of the action law.

For the actual search, a faster positive Gaussian quadrature oracle is preferable. A complex-strip argument controls the local Bayes integrand and gives an explicit Gauss error. The degree-free Bayes update when adding a new atom is nonnegative, so the search can charge partial-law estimation risk immediately. Frozen coefficients were compared with Arb, and a separate runtime arithmetic argument supplies a path-risk allowance.

The first completed model used 21 action nodes on [-20,20], spacing 2, 43 Gaussian-threshold probability nodes, and seven-action local windows. Its exhaustive search finished in about 29 seconds. A completely separate forward-layer dynamic program, using no producer search code and no source-pair lookahead, processed 36,447,085 transitions and reproduced the value 0.18262713067850275. The independently audited full-MMSE finite-class interval is approximately

    0.1826271294 < V_finite < 0.1826271325.

This covers the entire stated finite class, not just an incumbent support pattern. It is still too coarse to improve the original unrestricted bound. In particular, the original uniform probability-net transfer cost was about 0.031677, before any action approximation.

### Removing the separate probability-net penalty

A stronger transport master was developed during this round. Write

    f(q) = -phi(Phi^-1(q)).

The exact control cost is affine in cumulative masses plus positive multiples of f. Replace f by the maximum L of finitely many supporting lines. This is a global control minorant. On each cell between the breakpoints of L, that control minorant is affine, while the common-decoder MMSE remains concave. The ordered cell polytope has vertices whose cumulative masses all lie at the breakpoint grid.

Consequently the same finite dynamic program computes a lower bound over **all continuous masses on the fixed action nodes**, with no separate mass-grid penalty. A rational intercept construction makes the frozen binary breakpoints exact and preserves the global minorant. The finite endpoint values of L are retained, rather than incorrectly replacing them with zero. This is closely related to the inherited barycentric source comparison, now integrated into the common-decoder search.

The first tangent-master solve completed in about 46 seconds. A separate forward solver reproduced its minimum 0.18083105285032383 across 30,569,212 transitions. Independent rational-envelope, breakpoint, and control-table checks give the certified statement

    inf F(mu), over all masses on {-20,-18,...,20},
        > 0.1808310516.

There is no probability-net penalty in this statement. Adaptive tangent enrichment adds supporting lines at the global lower-master minimizers. The first enrichment reached 2.12 million states and timed out at 60 seconds; its incumbent is not a global lower bound. Action discretization remains a separate obstacle. An event-based implementation retains only occupied actions in a physical interaction window. Its spacing-0.5 prototype reached 678,869 states and 10.99 million transitions before its 60-second timeout. No completed optimizer or improved original bound is claimed.

Evidence: `moment_global/`, `posterior_global/`, and their independent finite-model audit receipts.

## 6. Stronger certified future-cost pruning

For two equally probable source values separated by Delta, the optimized pair cost is

    inf_(d>=0) [(d-Delta)^2/100 + M_2(d)].

The equal-binary Gaussian MMSE has alternating lower bounds involving

    d^2 exp(j(j+1)d^2/2) Q((2j+1)d/2).

Each scaled tail term is decreasing. This gives directed whole-distance-bin lower bounds, rather than a sampled curve. An independent 512-bit calculation reproduced all 1,600 integer table entries exactly.

To obtain stronger future-source bounds, pair equal-probability Gaussian quantile cells through a selected permutation. Choosing an edge uniformly and then either endpoint with probability one half preserves the exact Gaussian marginal. Any permutation gives a valid genie lower bound; the numerical assignment optimizer only selects a witness. The chosen witness is then replayed with directed source integration.

The 128-cell, four-panel construction gives a full-source pair-genie lower bound above 0.0973234114368953, and directed future-cost bounds for all 43 source states. A 256-cell refinement raises the full-source number above 0.0995535008517535. These are useful pruning bounds, not replacements for the stronger unrestricted lower bound in section 1.

A separate elementary Gaussian envelope improves 116 of the 1,600 binary table bins. Exact rational feasible pairings for the relaxed finite source then give a full-source lower bound above 0.08537773149868398 and certified lower bounds for all 42 suffixes. A separate 1024-bit/table and exact-capacity audit passed. These finite-source numbers cannot be substituted for Gaussian-source bounds without the stated source comparison.

Evidence: `root_audit/Binary_Pair_Lookahead.md`, `literature_entry/Binary_Source_Genie_Independent_Audit.md`, and the frozen permutation/integration receipts.

## 7. Why two tempting routes do not finish the proof

First, the old fixed window-four/source-group architecture has a certified ceiling. An explicit globally ordered feasible profile, evaluated in exact integers, shows that no further branching or threshold-order dual tuning of those same kernels, with the same source transfer and rounding constants, can make its transferred original lower bound exceed approximately

    0.16166605066597728.

This is a limitation of that certificate architecture, not an upper bound on J*. It explains why computation has moved to common-decoder factors.

Second, a one-phase convexification cannot be extended to all competitive laws. Add an arbitrarily small Gaussian component to the reference law. The resulting law has full support and remains below the historical ceiling 0.166922310095850555. Four disjoint gap perturbations span a strictly negative Hessian subspace; two directions preserve symmetry. An independent calculation verifies the negative quadratic form dominates the transport form by a factor greater than 1.495. Thus even three linear phase coordinates cannot remove every negative direction on that whole competitive sublevel.

The last statement uses the stated historical ceiling. It is not silently reinterpreted as a counterexample below every later improved incumbent. It does not refute a first-order support-exclusion argument for exact best responses.

Evidence: `global_lower/Fixed_Window4_Method_Ceiling.md`, `global_audit/Competitive_Full_Support_Hessian_Obstruction.md`, and `literature_entry/Full_Support_Hessian_Independent_Audit.md`.

## 8. Structural exclusion and the remaining entry question

The exact first- and second-order conditions of an encoder best response give a useful support localizer. If its decoder and action CDF are sufficiently close to the reference, explicit perturbation envelopes bound the change in R' and R''. An action is excluded if the reference Euler residual exceeds the first-derivative envelope, or if its reference fixed-decoder curvature remains negative after the second-derivative envelope.

This argument allows arbitrary controlled tails and applies to actual best responses. It does not assume that a mass-removal perturbation remains feasible inside an artificial constrained class. The directed whole-gap cover completed all 73 positive-side charts, with no unresolved intervals; reflection covers the negative side without assuming the unknown law is symmetric.

Precisely, on the action core [-36.1,36.1], relative CDF closeness 10^-6 and the stated normalized posterior closeness 10^-6/(1-10^-6) imply that an actual best-response law puts no mass outside the eleven reference bands expanded by 0.00005. Posterior closeness is required only on [-52,52]. Outside this observation interval, the explicit hypotheses E[U]=0 and E[U^2]<=50 give a separate negligible derivative-tail allowance. **The closeness hypotheses have not been deduced from global optimality or low cost.** This removes a support assumption from a conditional entry theorem; it does not prove unconditional global entry.

The two endpoint CDF inequalities also imply that the Gaussian source core |X| < 37.413025737160436 maps into this action core. A direct Mills-ratio bound proves this with an exact source-cutoff loss of 10^-6. This deduction retains all the same conditional CDF/posterior hypotheses.

Identity tails require particular care: an original optimizer is not assumed to have them. A separate, quantitative tail-completion comparison can relate a localized original policy to a fixed-tail class, provided its new core decoder anchors and the rest of the class conditions are verified. Core support alone is insufficient.

Two additional global screens were completed. Any policy mapping the source core [-20,20] into at most three action intervals of width at most 2.21 has cost greater than 0.16693603075941247, even with arbitrary tails. Every log-concave action law has cost greater than 0.4157199. The latter uses the sharp one-dimensional entropy theorem of [Melbourne, Nayar and Roberto](https://arxiv.org/html/2309.01840v2#Thmtheorem1.1), combined with Gaussian channel bounds. Competitive densities must also have a Gaussian entropy deficit exceeding 0.87537 nats.

These screens exclude broad alternatives but do not identify eleven optimal bands. The crucial unresolved implication remains: low original cost, or exact global optimality, must force enough global localization to apply the strong local certificate, or the complete global numerical master must be solved accurately enough to bypass that implication.

## 9. Scope of the checkpoint and reproduction

The inherited finite decoder class still approximates the original global value within 2.126e-13. Its full global minimum has not been computed. The new density restrictions, common-decoder factors, tangent transport master, and explicit pruning bounds are intended to make that missing computation tractable. They are not a proof that it already is tractable at the required accuracy.

The archive contains Round 36 proofs, producers, independent checkers, exact inputs, receipts, and a file hash manifest. It also contains the unchanged Round 35 dependency archive. Extract both archives into the same parent directory to preserve the sibling directory layout. Individual README files give commands and distinguish directed certificates from floating diagnostics. The original model uses no source truncation unless the relevant proof explicitly charges its error.

The main remaining tasks are:

1. Complete a practically solvable global action/moment master with a useful original-model error allowance.
2. Alternatively, prove global entry into a sufficiently broad local class, including posterior/CDF information and a valid tail comparison.
3. Keep the scalar phase and possible symmetry breaking within the certificate, rather than assuming the original optimum is odd.

Neither the narrow local value interval nor a complete coarse finite search closes these remaining gaps.
