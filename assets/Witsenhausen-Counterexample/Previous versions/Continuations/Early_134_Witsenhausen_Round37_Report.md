# Witsenhausen research — Round 37

**Both original goals remain unresolved:** a useful exact class containing a global optimum, and practical certified global optimization over that class. This continuation completes the interrupted Round 36 audit and develops new global restrictions and search bounds. It does not identify the incumbent as globally optimal.

The canonical model is X~N(0,25), Z~N(0,1), independent, U=T(X), with

    J(T,h)=E(U-X)^2/25+E(U-h(U+Z))^2.

After optimal source coupling and decoding, the objective is

    F(mu)=W2(N(0,25),mu)^2/25+MMSE(mu).

The strongest independently audited unrestricted bracket remains

    0.15977068397375 < J* < 0.166922310095849839.

This round has not improved that bracket. Its main completed computational result is a stronger all-continuous-action lower bound for the relaxed finite source used to prune the global search. Its main structural result is a sharp, convex CDF-energy restriction on actual original optimizers.

## 1. The interrupted audit is complete

The degree-nine candidate's original upper bound was already independently verified. This continuation completes the missing enlarged-class audit, including a separate posterior-channel implementation covering 440,000 observation rectangles and the complete tails. The final conditional local intervals are

    0.1669223100957470967 < V_sym,enlarged
        < 0.1669223100958498382,

    0.1669223100923122409 < V_enlarged
        < 0.1669223100958498382.

These are minima over the full specified measure classes, including unrestricted measures within their allowed supports. They remain conditional on class membership; no global-entry assertion follows.

The audit distinguishes independent mathematical implementations from isolated replays sharing producer code. Source moments and candidate cost, geometry, matrix checks, posterior-channel enclosures and final arithmetic received separate checks. The full operator proof also has an isolated replay and independent basis/LDL verification. Details are in the consolidated audit rather than hidden behind a generic “PASS.”

The final V2 unequal-source pairing receipts from Round 36 also passed independent replay. Their full finite-source lower bound is above 0.08537773149868398. Round 36's report, state and complete archive are now finalized and included as dependencies of this checkpoint.

Evidence: Round 36 `global_lower/audit_polished/Enlarged_Polished_Class_Independent_Audit.md` and its channel, value and binary-table receipts.

## 2. A stronger unconditional restriction on original optimizers

Let H be the action CDF and f its density for an actual original optimizer. Put

    I(q)=phi(Phi^(-1)(q))/5,
    E(H)=integral f(u)^2/I(H(u)) du.

The inherited best-response regularity and reciprocal-branch-slope identity imply the exact identity

    E(H)=E[1/T'(X)] < 36.140861387.

This uses ordinary derivatives on regular branches; jump thresholds have zero Gaussian source probability. No symmetry, fixed tail policy, band pattern or closeness to the incumbent is assumed.

Define

    Psi(q)=C0 Phi(Phi^(-1)(q)/sqrt(2)),
    C0=2 sqrt(5) sqrt(pi)/(2 pi)^(1/4).

Then Psi'=I^(-1/2), C0^2=10 sqrt(2 pi), and every collection of disjoint bounded action cells with widths d_i obeys

    sum_i [Psi(H(right_i))-Psi(H(left_i))]^2/d_i
        < 36.140861387.

Each cell term is a sharp, jointly convex function of its two CDF endpoint values. The proof minimizes the convex integral f²/I(H) with fixed endpoints. It strengthens the previous constant-density L2 cut, especially in the tails.

Directed computations quantify the difference. On the eleven saved candidate bands, the new summed cell energy is about 27.3433 in Gamma units, versus about 18.6805 for the old cut. A separate calculation encloses the candidate's full reciprocal-slope integral near 28.446077900037504618319000084585. The candidate is not asserted stationary; that directly calculated number is not substituted into an original-optimum identity.

For the previous tangent-master mass pattern, any density placing those masses in disjoint equal-width cells needs width at least approximately 0.1752876. The old L2 cut only requires approximately 0.1242275. Thus some concentrated mass patterns are excluded, but widths 0.25 or 0.5 are not excluded by this test. This does not establish global localization.

There is a computationally important qualification. Directly imposing the nonlinear convex energy cuts breaks the old affine-plus-concave mass-vertex argument. A **single frozen affine supporting plane** to the energy, multiplied by a nonnegative dual parameter, preserves that argument. Taking maxima of several planes generally creates new coupled polyhedral cells and needs a new vertex analysis.

Evidence: `global_entry/Gaussian_CDF_Energy_Restriction.md`, `cdf_energy_certificate.json`, and `cdf_energy_audit.json`.

### Stationarity gives additional dual bounds

Let C denote effort, M the MMSE and V=E[U²] for a centered original optimizer. Scale stationarity gives

    E(H)=13.5+0.5 V+12.5 C-25 M.

For any r>=0 this implies the exact equality, at that optimizer,

    J=(1-12.5r) C+(1+25r) M-0.5r V+r E(H)-13.5r.

A verified affine lower bound for E(H), and directionally correct control/MMSE approximations, turn the right side into another original-optimum lower master. For 0<=r<=0.08 the effort and MMSE coefficients stay nonnegative; r<0.04 is sufficient for coercivity on unrestricted actions. True second moments or certified proxy allowances are required. This is a dual construction, not a claim of global convexity or a completed optimization. Affinity in the actual master variables must be verified; moment matching alone does not prove it for parametrizations with moving quadrature nodes.

A tempting stronger claim was tested and **ruled out**. A tiny Gaussian mixture with the polished policy has full support, lies below the current ceiling 0.166922310095849839, and satisfies the new uniform energy ceiling. Nevertheless a four-dimensional gap-perturbation space retains strictly negative Hessian directions for every admissible multiplier in the proposed equality-dual family, and for the incumbent-based variant. Independent directed estimates verify this obstruction. The uniform energy cut therefore does not globally convexify the competitive region. This does not rule out a further restriction to exact stationarity, actual best responses or first-order support exclusion.

Evidence: `global_entry/Stationarity_Dual_Convexification_Obstruction.md` and `Stationarity_Obstruction_Independent_Audit.md`.

## 3. A literature-based unequal-binary risk oracle

The old source-chain bounds discarded excess mass in unequal pairs. For unnormalized masses a,b separated by d, the exact binary risk is

    B(d;a,b)=(d² sqrt(ab)/2) exp(-d²/8)
                  E sech(dZ/2+ell),  ell=0.5 log(a/b).

The quadratic logistic bound of [Jaakkola and Jordan (1997)](https://proceedings.mlr.press/r1/jaakkola97a/jaakkola97a.pdf) supplies a stronger closed lower bound. For any xi>=0 set gamma=tanh(xi)/(2xi), with gamma=1/2 at zero. Concavity of s->log cosh(sqrt(s)) proves

    log cosh(t) <= log cosh(xi)+gamma(t²-xi²).

Integrating the resulting Gaussian exponential gives an explicit bound, also valid on an entire distance interval by directed endpoint substitutions. The variational parameter only selects a witness; no numerical optimizer is trusted as part of the proof.

The implementation uses exact rational masses/endpoints and directed Arb arithmetic. Independent audit checked 527 cases, 450 scaling/weight-swap identities, integer rounding at 768 bits, and three direct positive pair integrals using a different formula. As one illustrative directed comparison, for normalized mass ratio 10,000 and d=6, the new lower is approximately 0.000245188, while the exact risk is approximately 0.000289200. Discarding the excess mass gives only approximately 0.000007471.

The underlying logistic inequality is established literature; the binary-risk and whole-distance-bin application is derived in the accompanying proof.

Evidence: `root_pair/Weighted_Binary_Variational_Bound.md`, `Weighted_Binary_Independent_Audit.md`, and the producer/checker receipts.

## 4. A completed continuous-action source-chain certificate

For ordered action atoms, adding an older atom farther to the left increases the estimation-risk increment of a new rightmost atom. Therefore the complete MMSE is at least the sum of adjacent-pair binary risks. This permits each interior atom to participate in its incoming and outgoing pair; the ordering proof is essential.

Reveal a residue-class label of the discrete source to the decoder and apply this inequality within each ordered group. Cover actions by intervals, use exact distance-to-cell effort lower bounds, and lower-bound each pair throughout its whole possible separation interval. Outside a large finite cover, a single atom's effort exceeds the certified group cap. Thus the dynamic program covers **all real actions**, including arbitrary positions inside cells and actions outside the finite cover.

For the exact 41-atom source underlying the frozen tangent master, the result is

    J_41 >= 19338931804621 / 140737488355328
         > 0.1374113751113341.

This improves its prior independently checked pairing lower bound above 0.08537773149868398. It excludes the separate source-comparison constant, so it is not an unrestricted Gaussian-source lower bound.

A backward computation also produces valid lower bounds for all 42 source suffixes and 20,001 lower limits on future actions. Independent replay checked 820,041 control entries, 65,682 pair entries including 59,163 directed weighted witnesses, and all 840,042 suffix entries. The replay performed over 1.1 billion Bellman candidate updates.

The audit caught a small reporting-direction error: the nearest floating display of the lower fraction lies slightly above it. The strict decimal stated here is rounded conservatively. Exact fractions remain authoritative.

A further, producer-checked extension anchors the future at the last occupied action, retaining past/future confusion in its pruning bound. Its locality allowance must include the anchor mass as well as future mass. That extension and its use in the exploratory event solver are not covered by the standalone independent chain certificate.

Evidence: `global_chain/Ordered_Source_Chain_Lower.md`, `Ordered_Chain_Independent_Audit.md`, and `ordered_chain_audit.json`.

## 5. Ordered windows approximate a much broader support class

The insertion inequality extends to ordered positive submeasures A_i, allowing arbitrary distributions inside each group. Define B_m by summing the risk increments from the most recent m groups. Then

    0 <= B_1 <= B_2 <= ... <= MMSE(sum_i A_i).

Its omitted-interaction error is bounded by binary cross risks between nonneighboring groups. For supports [l_i,r_i], pair gap g and diameter D, a hard component decision gives the bound

    cross_risk(A_i,A_j) <= D² (mass_i+mass_j) Q(g/2).

The resulting row-sum bound is uniform over all group masses and all within-group measures. On the eleven candidate support intervals expanded by **two action units on each side**, three-group windows have error below 1.512e-12. Expanding by one unit gives error below 2.745e-16. No posterior or relative-CDF closeness assumption is used for this approximation theorem.

This substantially broadens the class for which a short interaction window is provably accurate. However, support in those intervals is still a hypothesis, and the class minimum has not been computed. Identity tails lie outside that bounded union and must be handled separately. Furthermore, B_m contains differences of concave risks and need not be concave in free masses; the old mass-grid vertex theorem cannot be applied directly to B_m. One may still first establish an exhaustive vertex reduction for the full-MMSE master, then lower-bound the risk on that already exhaustive set.

The same proof gives a uniform whole-line regular-cell version, with an explicit convergent Gaussian-tail sum. Three-cell windows at action-cell width 9 have error below 2.926e-16 **for every finite-second-moment law**, with no band hypothesis. This does not by itself make unknown within-cell measures finite dimensional.

An independent 512-bit calculation replayed all 14 band-error bounds and six whole-line bounds using exact endpoints and an incomplete-gamma evaluation different from the producer's erfc formula. The simple equal-mass source-flow variant was also tested; it was weaker than existing bounds and is retained only as a diagnostic.

Evidence: `dual_search/Ordered_Window_MMSE_Bounds.md`, `Ordered_Subcoupling_MMSE.md`, and `audit_new_math/`.

### An unconditional separated-cluster theorem

The ordered-pair argument also yields a new structural restriction without assuming any support pattern. If m0 is a positive lower bound for the equal-binary MMSE on [a,b], where b>2a, every finite-second-moment action law has a retained submeasure of mass at least

    1-MMSE(mu)/(2 m0)

supported on finite or countably many closed intervals of width at most a, separated by gaps at least b. Negative right-hand sides are simply vacuous.

The proof uses an ordered flow whose incoming and outgoing marginals are each bounded by the action law. The MMSE bounds the maximum flow through distances in [a,b]. A weighted bipartite vertex cover deletes at most that flow mass, leaving no forbidden distances. The inequality b>2a then forces separated short clusters. A finite-cell construction and a dominated-measure weak limit handle arbitrary laws; no finite number of intervals is asserted on the full real line.

The independently checked binary table gives a=1.66, b=3.34 and m0=0.367615334413601. Consequently **every policy with cost below the audited incumbent retains more than 77.29660674219224% of its action mass in intervals of width at most 1.66, separated by at least 3.34.** Locations, masses, the number of clusters and the remaining action mass are unspecified. This is a partial global localization theorem, not entry into the incumbent's eleven bands.

Evidence: `dual_search/Low_MMSE_Separated_Clusters.md`, `certify_cluster_mass.json`, and its independent audit.

## 6. A lower master that directly covers continuous action cells

A second construction avoids assigning actions to fixed lattice nodes. For an action partition I_i, cell masses p_i, and

    l_i(y)=inf_(u in I_i) phi(y-u),

the full Bayes risk obeys

    MMSE(mu) >= integral min_b
                      sum_i p_i l_i(y) dist(b,I_i)² dy.

This retains one common decoder and is concave in the masses. Positive observation-box integration gives a fully finite, directionally correct lower oracle. Exact cell-control lower bounds are separable convex functions of the cumulative masses. Verified affine minorants and the union of their breakpoints therefore restore an exhaustive finite mass reduction. Exterior half-line cells allow full real-action coverage.

The analytic proof passed independent review. A further exact formulation minimizes MMSE over all within-cell laws at fixed masses. This risk is concave in those masses, and randomization reduces its infimum to one movable action per cell. The exact, uncomputed risk master supplies the mass-vertex reduction; at those vertices one may combine certified risk lower oracles by taking their maximum. The practical maximum itself need not be concave. Effort is still separately relaxed, so this does not replace an original optimizer by atomic actions at unchanged cost. See `audit_new_math/Cell_Pair_Concave_Masters.md`.

No sufficiently refined global solve of this master is claimed. A floating resolution screen at the saved candidate's masses shows why refinement matters: action width 0.05 loses about 0.00782 in the total lower expression, while width 0.005 still loses about 0.000868. Those are candidate diagnostics, not certified global values. Higher cell moments or adaptive refinement are needed to avoid an enormous uniform alphabet.

Evidence: `cell_master/Continuous_Action_Cell_Master.md`, `candidate_cell_screen.json`, and its analytic audit.

## 7. Search status and the remaining barrier

The new suffix bounds were integrated into the spacing-0.5, 81-action common-decoder tangent master. Two 60-second searches remained incomplete. The anchored version reached 507,878 stored states and 15.98 million transitions, finding a feasible lower-master objective near 0.1642302901. This is neither a global minimum certificate nor an original-model upper or lower bound.

A separately saved five-minute extension reached 3,006,464 visits, 2,410,448 stored states and 82,065,939 transitions. It improved the feasible lower-master objective to approximately 0.164067984, but completed **zero of 356 top-level branches**. Only one initial top-level lower bound exceeded the earlier incumbent; the median root bound was about 0.13336. These observations identify weak pruning and large remaining subtrees. They are not a rigorous runtime prediction because later branches may reuse memoized states. The run stopped at its explicit cap; no background search remains.

Evaluating its best policy against the true Gaussian source and full Bayes decoder gives approximately 0.1739968813, or 0.1739940242 after optimal centering. This floating check is well above the incumbent and needs no new upper-bound certification. Its roughly 0.00993 difference from the lower-master objective exposes another obstacle: the source/control relaxation must also be tightened, independently of search speed.

A partial-search incumbent cannot be promoted to a lower bound. Only a completed exhaustive search or a complete frontier-bound certificate can supply that conclusion.

The next useful computation is an exhaustive continuous-action/moment master that combines the stronger suffix bounds with higher cell moments, tighter source/control envelopes and the new affine energy duals. An alternative is a global entry theorem for a broad support class, followed by certified optimization of its short interaction chain. Neither has been completed. The original optimum's possible asymmetry and tails must remain within the proof.

## Reproduction

The archive contains all Round 37 proof notes, producers, independent checkers, exact tables, diagnostics, final state and a hash manifest. It includes the completed Round 36 report and unchanged Round 36 archive, which in turn contains the Round 35 dependency archive. Extract the nested archives into the same parent directory to restore the sibling paths described in the README. Compiled binaries and Python caches are omitted; source code is included.

The package deliberately distinguishes analytic theorems, directed numerical certificates, isolated shared-code replays and floating/incomplete searches. No certificate in this checkpoint proves either original research goal solved.
