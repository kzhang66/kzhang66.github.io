# Witsenhausen continuation — Round73

2 October 2026. Canonical model: X~N(0,25), independent Z~N(0,1), U=T(X), Y=U+Z, K=1/25. No symmetry restriction is imposed.

**Neither original goal is solved.** This round establishes a small conditional moment reduction for the original problem, an explicit quantitative obstruction to finite-action optimality, and a stronger obstruction to convexifying the law problem with nonlinear density energy. It also executes a richer original-policy numerical search. No unrestricted numerical endpoint changes.

The two goals remain a useful independently prescribed constructive class containing at least one exact global optimizer, and actual identification/computation of one optimizer with unrestricted comparison. An implicit minimization problem, conditional class with an unknown exterior, local numerical solution, or impractical enumeration is not substituted for either goal.

## 1. A concrete 27-moment inner reduction

Consider the exact original-law objective

    J(mu)=(1/25) W2(N(0,25),mu)^2+MMSE(mu).

Fix nine disjoint action intervals, each of width at most 1/4 and contained in [-28,28]. Fix their positive masses and the complete exterior law. The exterior has no mass between the bands. The resulting nine source-rank intervals must lie within [-30,30] and each have width at least four. Fix moments of orders one, two and three in each band, separately from its already fixed mass. Assume the resulting class is nonempty, centered, and has second moment at most 50.

Then the original objective is uniformly strongly convex on this class. In particular it has a unique minimizing law. If F0,F1 are the two CDFs, and si is the maximum Gaussian source density on source cell i, define

    E(F1-F0)=sum_i (1/si) integral_{band_i}(F1-F0)^2 du.

For every t in [0,1],

    J((1-t)mu0+t mu1)
    <=(1-t)J(mu0)+t J(mu1)-(1/200)t(1-t) E(F1-F0).

The proof retains one common Bayes decoder for the entire law and the complete observation line. The three fixed moments cancel the quadratic Taylor polynomial of the CDF response kernel in each band. A uniform third-derivative bound gives the exact response coefficient

    rho=506763/14680064=0.0345204898289... < 7/200 < K.

The effort curvature dominates it. Endpoint atoms are allowed as trial laws; they do not invalidate the integration-by-parts or CDF argument. Compactness and continuity give attainment, and strict convexity gives uniqueness.

The R72 candidate has nine central occupied bands of widths about 0.18–0.24 and source cells of width at least 5.83, so the hypotheses have practical numerical relevance. That observation is floating evidence about a candidate, not a proof about an unrestricted optimizer. The moment-fiber method is inherited; the small-band constants and this 27-moment specialization are this round's refinement.

**What the count does and does not mean:** once the geometry, masses, full exterior and 27 moments are fixed, no free band-shape choice remains at the minimum. Those fixed data are additional inputs. This is not a 27-parameter characterization of the unrestricted optimum, and uniqueness of an infinite-dimensional inner minimizer alone is not a practical reconstruction algorithm. The original Gaussian source is retained, so this result does not suffer the finite-source cubature defect from R72. It still lacks the decisive global capture and outer-selection arguments.

The genuine nonlinear density-energy cap can also be retained in a nonempty fixed-moment fiber. Its functional is convex and weakly lower semicontinuous, as follows from Gaussian j's concavity and the quadratic perspective. Thus a finite cap preserves compactness and uniqueness, and its minimizer is absolutely continuous. This does not assert convexity of a positive-MMSE coupled sublevel. It also does not assert nonemptiness for the exported bounded-tail candidate, whose constant tail actions produce atoms.

Proof: `round73/structural_class/Nine_Narrow_Band_Three_Moment_Convexity.md`. Independent derivation and exact scalar verification: `round73/audit_structure/`. The density-energy corollary is proved in `Convex_Nonlinear_Density_Energy_Cap.md` and separately checked in root/report review. The optional tilted 27-parameter note remains an implicit inner-minimization representation; it is not claimed as a practical evaluator or a completed answer to the constructive-class goal.

## 2. An explicit cost gap for every finite-action original policy

For any original measurable encoder T with at most M distinct action values and J(T)<=0.167, this round proves

    J(T)-J* >= 1/(36816 M^2).

More strongly, it gives a decoder-independent deterministic construction of a better encoder. For each original action value a with |a|<=10, take

    A_a={x: |x|<=5 and T(x)=a},
    m_a=E[X | X in A_a],

omitting null cells. On these cells set

    T_plus(x)=a+(x-m_a)/2301,

and retain T elsewhere. Then

    J(T_plus)<=J(T)-1/(36816 M^2).

The proof uses the old Bayes decoder only for comparison; the policy formula needs no decoder as input. For cells described by interval endpoints, the conditional means are explicit Gaussian-CDF and density expressions.

Here are the main quantitative steps. The cost cap forces EU^2<50 and |EU|<41/20. For the old decoder h, Gaussian posterior tilting gives

    (h(y)-y)^2 <= y^2-2y EU+EU^2.

Writing e(y)=h(y)-y and r(u)=E[(u-h(u+Z))^2], the exact Gaussian derivative identity is

    r''(u)=E[(Z^2-1)e(u+Z)^2+2(Z^3-3Z)e(u+Z)].

It implies r''<184 on [-11,11]. The usable source set has probability greater than 1/2. A source-density bound gives total within-cell centered variance greater than 25/(16 M^2). The prescribed small slope cancels each risk linear term and decreases the frozen-decoder cost by at least this variance divided by 57525. Improving the decoder can only help.

This is an explicit quantitative refinement of the known nonoptimality of finite-action policies. The qualitative analytic-inverse and absolute-continuity facts are already in [Wu and Verdu, CDC-ECC 2011](https://skoge.folk.ntnu.no/prost/proceedings/cdc-ecc-2011/data/papers/1145.pdf); no priority claim is made. A self-contained audit also verifies that R72's strict finite-level gap does not need to assume the inherited density-energy theorem: original optimality itself supplies absolute continuity through the analytic inverse.

The theorem concerns **distinct action values**, not affine pieces. The saved incumbent has 7,236 pieces, of which 7,234 have nonzero slopes. Applying the formula with M=7,236 to that incumbent would be invalid. It does not improve the current upper endpoint and does not quantify the separate Bayes gain of the finite-source cubature witness.

Proof and 35 rational gates: `round73/audit_barrier/`. Root's separate derivation of the improved curvature constant, exact arithmetic, and scope check: `round73/root/Independent_Atomic_Gap_Review.md` and its receipt.

## 3. Full nonlinear density energy still does not give global mixture convexity

Let

    Gamma(mu)=integral f(u)^2/j(F(u)) du,
    j(q)=rho_5(Phi_5^{-1}(q)).

The new theorem is conditional on the explicitly listed inherited original tail-band geometry and isolation properties. Those properties are not freshly proved in this round.

Under them, arbitrarily close to an original optimizer there are centered, absolutely continuous laws mu0,mu1 and their entire affine mixture segment for which the complete nonlinear Gamma is strictly **lower** than at the optimizer. This remains true if the optimizer saturates the retained energy cap. The first two moments are equal along the segment, though not necessarily equal to the optimizer's second moment.

For any fixed finite lambda, J+lambda Gamma nevertheless has a positive midpoint convexity defect on a sufficiently remote such segment. The conclusion also covers any locally Lipschitz correction through Gamma, EU and EU^2. Thus this route does not convexify a whole neighborhood of the original law simply by retaining or penalizing the nonlinear energy.

The construction replaces one rare occupied band of mass m_i by either of two distinct compact triangular-mixture laws with equal first two moments, and uses one common translation to center the whole segment. If c_i is its source rank and V_i the original within-band displacement, the removed energy is at least

    25 m_i/(16 c_i E[V_i]),

whereas every inserted band's energy is below 125 m_i/c_i. Their ratio is at most 80 E[V_i], which tends to zero. Only concentration E[V_i]->0 is needed for the energy decrease. The exact common-decoder midpoint identity gives a positive risk defect of order m_i; source-transport and finite Lipschitz energy corrections have order m_i/c_i. Complete Gaussian observation tails are retained: a compact observation window lower-bounds a nonnegative full risk-defect integral.

This strengthens the earlier finite-linear-feature negative-curvature obstruction in a specific direction. It does not preserve a fixed core, fixed support geometry or fixed complete exterior, and so is compatible with the nine-band convexity theorem above. It does not rule out a nonconvex global certificate or a representation enforcing additional optimizer structure.

An independently audited extension retains the hard coupled resource as well:

    A(mu)=Gamma(mu)+25 MMSE(mu)-EU^2+E[XU]-26 <= 0.

It adds the expressly cited original qualifying-endpoint and complete-noise risk estimates. Monotonicity and a Gaussian tilt/Hölder bound give r_h(b+v)=o(b), uniformly over v in [1,3], for the original frozen decoder. The replacement increases the common MMSE by at most o(m_i b_i), while the true source covariance changes by 2m_i c_i+o(m_i b_i) and the centered action second moment by 4m_i b_i+o(m_i b_i). Since c_i/b_i tends to beta in (0,1), the coupled resource strictly decreases. Both hard inequalities therefore hold on the entire nonconvex segment, even when saturated at the optimizer. The equality A=0, full Euler/Maxwell equations and pointwise optimizer envelope are not claimed to be preserved. No practical remote onset is supplied.

Proofs: `round73/density_energy/Nonlinear_Energy_Convexification_Obstruction.md` and `Coupled_Resource_Extension.md`. Independent audits and exact satellite checks: `round73/audit_density/`. The companion satellite-risk decimal is floating evidence only; analytical Gaussian decoder injectivity supplies the strict positivity used in the theorem.

## 4. Richer numerical search, with no certified improvement

The numerical branch includes decoder adaptation when coupling eight moving source thresholds to 190 affine shape variables. Separate shape and threshold curvature checks miss a nearly neutral joint direction: the smallest normalized joint eigenvalue is about 9.93e-8, compared with about 0.0352 for shapes alone and 0.929 for thresholds alone. Two quadrature resolutions agree. The weak phase phenomenon itself was already observed in earlier rounds; the new calculation measures the joint coupling rather than claiming to discover that phenomenon.

A further search replaces 95 central source cells by cubic polynomials (380 shape coefficients), jointly moves eight thresholds, and retains the incumbent's exterior pieces. Starts from both signs of an asymmetric phase displacement return to the same numerical neighborhood, near

    0.16692231009554.

This is not a resolved improvement over the incumbent's floating evaluation. The numerical routines omit sufficiently remote source and observation tails. For the exported 117-piece exact-rational encoder, a separate exact calculation bounds the combined omitted integration debt below 7e-29 and verifies its action cap. Its core quadrature and all Hessian eigenvalues remain floating; the tail bound is not a directed total-cost certificate. Three quadrature resolutions span about 7e-15. A small gradient and positive finite Hessian are not unrestricted optimality proofs, and unresolved floating differences are not promoted to an improved endpoint.

The retained complete upper certificate remains authoritative. Replacing the R72 aligned reconstruction's inferior numerical tail continuation removes most of its roughly 2.25e-9 excess; that explains the earlier discrepancy without changing the certified optimum bracket.

Code, candidate arrays, resolutions and iteration histories: `round73/global_certificate/`.

## 5. Literature continuity and unchanged ledger

The literature branch reopens primary sources and checks recent claimed transport/linear-optimality results against the exact model. It explicitly recognizes that the Gaussian Hermite and CDF-Hessian counterchecks were already established in earlier rounds; they are not presented as new progress. No retrieved theorem supplies an unrestricted canonical optimizer. The audit is targeted, not an assertion of an exhaustive literature search.

The accepted unrestricted bounds remain exactly

    L=2091684599009035541349352321/12884901888000000000000000000,
    U=57354069026673583580852337349/343597383680000000000000000000.

Rounded outward,

    0.16233609050271998014839306481493016 <= J*
    <=0.16692231009561098058723244277352933.

Their positive exact gap is

    4727439159297907434608826367/1030792151040000000000000000000.

There is no lower/upper contradiction. Restricted lattice bounds and candidate ceilings for lower relaxations retain their different scopes. Root checked fraction ordering and the inherited upper-policy, upper-certificate, lower-cover and score-audit hashes. This is not a fresh proof of the full historical lower-bound chain.

All 9,296 members of the Round72 archive were recovered and compared byte-for-byte against that archive. The new update preserves this round's proofs, code, computations, reviews and continuation state, with the immutable Round72 archive identified by its exact SHA256. Packaging and scalar checks are not substitutes for analytic proof.

## 6. The precise remaining gap

The small-band theorem makes the shape part much smaller once suitable geometry and the full exterior are known. Neither the required original-optimizer capture theorem nor a practical exact exterior reconstruction at these small scales has been obtained. The outer bands, masses and moments still need unrestricted global comparison. The numerical search does not provide that comparison.

Accordingly neither a useful exact optimizer-containing class nor an identified global optimizer is certified. The new results narrow specific routes and strengthen a conditional original-law reduction; they do not finish the two requested problems.
