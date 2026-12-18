# Witsenhausen: integrating slopey quantizers, numerical search, and exact shape reconstruction

14 September 2026 · Round 19

**We obtained a stronger exact conditional restriction, but have not solved either original global problem or demonstrated numerical superiority.** The new restriction reconstructs every occupied band simultaneously from its mass and mean, with a uniform, directed convexity certificate. Its computed policy beats the previous ordinary source-grid control, but a new same-action-grid ordinary control is slightly cheaper still, with fewer cells. The certified bounded family cannot itself contain an original global optimum. The advance is exact shape elimination and a provable inner convergence guarantee.

The canonical objective throughout is

\[
J(T,g)=\mathbb E\left[\frac1{25}(T(X)-X)^2+(T(X)-g(T(X)+Z))^2\right],
\quad X\sim N(0,25),\quad Z\sim N(0,1).
\]

All certified policy costs below include the full Gaussian source and noise tails. A lower endpoint of a policy-cost interval is **not** a lower bound on the globally optimal value.

## 1. What the papers contribute

The transferable combination is to use band geometry for the outer search and solve the branch shapes in an inner problem.

| Source | Insight used here | Scope retained |
|---|---|---|
| Ajorlou–Jadbabaie, 2016 and the later manuscript | Control branch fixed points, endpoints, and posterior concentration between well-separated bands. | Their explicit theorems do not cover our canonical standard deviation 5. |
| Mehmetoglu–Akyol–Rose, deterministic annealing | Permit different branch configurations and coordinated changes during optimization. | Annealing provides a search method, not an optimality certificate. |
| Tseng–Tang, local search | Use nonlocal changes as well as local policy refinement. | A favorable discretized value must be checked under the original Gaussian objective. |
| Our previous convex reconstruction | Use the exact transport/MMSE curvature to eliminate function-valued coordinates. | The earlier implementation reconstructed one central band with the exterior fixed. |

The recovered [2016 Ajorlou–Jadbabaie paper](https://dspace.mit.edu/server/api/core/bitstreams/3d574db8-697a-4e2e-a829-2888f2e43da3/content) has explicit three-segment and five-segment results at standard deviations at least 16 and 60. The [2019 author manuscript](https://arxiv.org/pdf/1604.03806v5) uses a different class with standard deviation at least 300 and additional separation conditions. The parameter conversion is r_L=K/(1+K)=1/26. Its product condition holds at our parameters, but the other hypotheses do not. The literal manuscript slope constants also exclude the central secant slope of our favorable numerical policy. We therefore use its structural ideas with new canonical estimates.

The numerical mechanisms come from the [deterministic annealing paper](https://scl.ece.ucsb.edu/sites/scl.ece.ucsb.edu/files/publications/d14_4_0.pdf) and [Tseng–Tang paper](https://people.ece.cornell.edu/atang/pub/17/CDC17.pdf). The previous comparison's uncertainty about the original full-Gaussian cost of the reported 0.166897 result remains; this update makes no universal SOTA claim.

The source audit also identifies a precise symmetry issue in one re-entry step of the 2019 preprint: translating an odd equilibrium by epsilon gives a best-response cycle epsilon+T(x-epsilon), which is generally nonodd. This does not refute local minimality, and the final journal text was not recovered. It is an additional reason to retain asymmetric outer coordinates explicitly. The derivation and version limitations are in the accompanying audit.

## 2. The new exact restriction

Eliminate the decoder and optimally rearrange the encoder to obtain

\[
\mathcal F(\mu)=\frac1{25}W_2^2(N(0,25),\mu)
+\operatorname{mmse}(U\mid U+Z),\qquad U\sim\mu.
\]

Choose ordered occupied action bands I_j. Specify each band's mass m_j and conditional mean c_j. Instead of choosing a polynomial or a table independently inside every band, define

\[
\widehat\mu_{m,c}
=\operatorname*{argmin}_{\substack{\operatorname{supp}\mu\subseteq\cup_j I_j\\
\mu(I_j)=m_j,\ \int_{I_j}t\,d\mu=m_jc_j}}
\mathcal F(\mu).
\tag{1}
\]

**We prove that this minimizer exists and is unique throughout the certified parameter domain.** The infinite-dimensional shape of every band is determined by the finite data in (1). No quadratic regularization is needed for this conditional problem.

The concrete domain has 13 fixed action bands: a central interval [-0.117,0.117], six positive intervals around 6.57, 13.31, 20.39, 27.92, 35.96, and 38.79, and their reflections. All conditional distributions may vary, including asymmetric ones. No exterior law is frozen.

The 12 source thresholds vary independently within 0.001 of their baseline values and determine the Gaussian band masses. The 13 conditional means vary throughout their respective action intervals. This gives **25 outer coordinates**, with a unique reconstructed shape for each. The fixed action intervals and threshold box are supplied data, not quantities determined by a global optimality proof.

### The certified inequality

For two laws in the same mass-and-mean fiber, their CDF difference D satisfies integral_I_j D=0. The exact MMSE curvature is negative twice the squared posterior-response norm. Subtracting a constant response kernel in each band uses the zero-mean condition. We bound the remaining responses jointly by a 13-by-13 interaction matrix, keeping every cross-band term.

With

\[
\kappa_j=\frac1{25}\inf_{r\text{ in band }j}Q_{N(0,25)}'(r),
\]

the directed certificate proves, uniformly over the entire threshold box and all conditional laws,

\[
\|\mathsf B_\mu D\|_2^2
\le\rho\sum_j\kappa_j\int_{I_j}D(t)^2dt,
\qquad \rho<0.627015530<0.628.
\]

Therefore

\[
\boxed{\frac{d^2}{ds^2}\mathcal F(\mu+s(\nu-\mu))
\ge0.744\sum_j\kappa_j\int_{I_j}D(t)^2dt.}
\tag{2}
\]

The integrated inequality covers atomic laws and endpoint ranks. Existence follows from compactness and continuity. The certificate uses 128-bit interval arithmetic, likelihood bounds valid for every conditional law in each band, and analytical observation tails. Independent reviews checked the formulas and replayed the certificate using different observation partitions.

This improves the previous argument in two ways: it uses the much larger Gaussian transport curvature in rare source cells, and it respects localization between different observation bands. A crude sum of all individual bounds fails; the interaction matrix succeeds.

## 3. Why the restriction is useful

First, reconstruction never increases the cost of a candidate with those finite data. Moreover,

\[
\mathcal F(\nu)-\mathcal F(\widehat\mu_{m,c})
\ge(1-\rho)\sum_j\kappa_j\int_{I_j}
(F_\nu-F_{\widehat\mu_{m,c}})^2dt.
\]

Thus the reconstructed 25-parameter family contains an attained minimizer of the **entire specified bounded domain**, with no approximation of branch shapes built into the theorem.

Second, there is a global convergence guarantee for the inner problem. Write F=H-C, where H=KW2²+E[U²] and C=integral n²/p. Exact majorization steps minimize H minus the linearization of C, subject to the band constraints. At differentiable feasible iterates their Bregman error contracts by at most rho<0.628. The finite-grid version has a justified treatment of extreme-atom positivity; arbitrary continuum boundary initializations need an interior approximation. Floating implementations still require evaluation and stopping-error bounds.

Third, the division matches the numerical curvature. At the strongest archived smooth policy, we computed the joint response spectrum on its 11 finite smooth bands, with its supplied tail. This is a local diagnostic on a different domain from the 13-band uniform certificate.

| Local smooth-policy diagnostic | All shape and mean directions | Band means fixed |
|---|---:|---:|
| Largest transport-normalized posterior response eigenvalue | 0.96484923 | 0.01613795 |
| Smallest normalized Hessian eigenvalue | 0.03515077 | 0.98386205 |
| Estimated normalized condition number | 28.45 | 1.0164 |

Each of the eleven leading response modes has over 99.9948% of its energy in the span associated with band first moments. Fixing only the central moment leaves a largest response eigenvalue near 0.93144. Three source/action/observation quadrature resolutions agree. These numbers support the choice of outer variables; they are not uniform certificates or runtime speedup measurements.

Finally, the independent integration audit gives an explicit continuity bound for the outer value and moment-preserving action quantization for the inner problem. Together these yield a finite, certified epsilon-global search for the specified bounded domain. The generic net can be very large; we have not executed that global outer search or established practical complexity.

## 4. Numerical experiment and the control that limits its interpretation

We implemented simultaneous reconstruction across all 13 bands. The selected run used 2,049 action-grid nodes per band, retained the original band masses and means during the mathematical optimization, and stabilized after four floating majorization updates. Removing empty cells left 22,489 source cells.

For the following finite policies, the decoder is exactly the same 9,001-knot piecewise-linear function, with constant exterior tails. Their 192-bit policy-cost certificates use the full original Gaussian objective.

| Policy | Encoder cells | Original cost, shown rounded |
|---|---:|---:|
| Original finite baseline | 16,014 | 0.1669223131654901 |
| Previous central-only reconstruction | 22,887 | 0.1669223117534847 |
| Ordinary full-grid refinement control | 22,872 | 0.1669223116712435 |
| **New simultaneous 13-band reconstruction** | **22,489** | **0.1669223114800581** |
| **Ordinary rounding on the same action grid, shared extreme tails** | **22,483** | **0.1669223114800384** |

For the new printed trial the rigorous enclosure is

\[
J\in[0.1669223114800581068071573906089,\;
0.1669223114800581068130658235558].
\]

It is strictly below the ordinary source-grid refinement control by **more than 1.91185e-10**, using **383 fewer encoder cells** and the identical decoder. However, that comparison also changes the grid placement from uniform source spacing to uniform action spacing.

We therefore constructed a stronger control: take the existing smooth seed, round its actions to the same grid without optimization, and invert its piecewise-linear branches at action midpoints to obtain source cuts. Sharing the new candidate's two tiny extreme bands isolates the other eleven bands. This control has 22,483 cells, six fewer than the candidate, and its directed upper cost is below 0.166922311480038361. It is **strictly cheaper than the candidate by more than 1.9745e-14**. A second variant using ordinarily rounded original bounded tails also costs less, with 23,517 cells.

Thus the observed advantage over the old source-grid control is reproducible by ordinary action-grid quantization. We cannot attribute a numerical performance advantage to the new policy class. The control's band means are not constrained to equal the original means; it does not refute the theorem or compare exact minimizers of the same moment fiber. It does refute a superiority claim for the numerical output at comparable table size.

Decimal printing slightly changes the conditional means. We did not identify the printed trial with the exact minimizer in (1). Instead, an explicitly defined affine correction toward a band endpoint restores each original exact Gaussian conditional mean while preserving support, order, and mass. Its cost increase is certified below 8.237e-15. Consequently the exact unique reconstruction at the original masses and means satisfies

\[
\boxed{\mathcal F(\widehat\mu_{m_0,c_0})
<0.166922311480066344.}
\]

This upper bound is still below the ordinary control by more than 1.9117e-10. The exact class therefore inherits the comparison, rather than relying solely on approximate moment constraints.

The strongest archived smooth baseline remains approximately **0.1669223100960423**, which is lower. A finer all-band run also remains above it. This experiment validates an implementation of the conditional reconstruction and connects an exact class member to a certified cost. It establishes no numerical superiority over ordinary quantization, no new best canonical cost, and no SOTA dominance.

## 5. A concrete obstruction in the remaining outer search

We also implemented a Bellman-envelope search that can change occupied branches and tested shifted lattice phases and an origin-jump configuration. No tested policy beat the strongest smooth baseline.

A symmetric origin-jump policy, with 12 occupied bands, saturated ordinary symmetric refinement near 0.166922779944495. A coordinated asymmetric movement of its source thresholds and action bands produced a lower cost. An explicit feasible path through the original policy had negative symmetric second differences at five perturbation sizes. At path scale one, both reflected endpoints cost approximately 0.166922778892183, an improvement of about 1.0523e-9. Three quadrature resolutions agree.

This is numerical evidence of a descent direction through a seemingly converged symmetric basin, not a certified exact saddle theorem. It shows why the outer search must permit coordinated band movement and asymmetry, and why a symmetry-restricted best-response fixed point cannot be taken as global evidence. The all-band convexity theorem does not contradict this observation: that theorem fixes masses and means within each inner comparison; this path changes the outer data.

## 6. Status of the two original problems

| Requested problem | What this round establishes | What remains unestablished |
|---|---|---|
| A useful class containing an attained original global optimum | A concrete exact 25-parameter reconstruction, unique inner shapes, and certified inner conditioning and convergence. Its implementation has an original-cost certificate, but ordinary action quantization is slightly better. | The certified family has bounded action support. It does not contain the original global optimum, whose action range is unbounded. A fully justified attachment to the earlier tail/capture construction is still needed. |
| Find the original globally optimal policy | A stable inner solver and a concrete diagnosis of missing outer search directions; an effective global approximation procedure for the specified bounded domain. | The minimizing unrestricted band geometry and tails, and a certificate against every competing original policy, have not been found. |

The precise bridge to our earlier work is conditional: if a verified finite chart determines a full tail law and its finite occupied-band data, and an appropriate uniform response bound holds, replacing its band shapes by (1) preserves its parameter dimension, lowers cost, and fixes any represented global optimum. The bounded numerical certificate does not instantiate that full chart or prove its capture premise.

At a fully Bellman/posterior matched candidate, the exact global comparison still has the form

\[
\mathcal F(\nu)-\mathcal F(\mu)
=D_{\rm transport}(\nu,\mu)+\int O_\mu\,d\nu
-\int(h_\nu-h_\mu)^2p_\nu\,dy.
\]

The new theorem controls the competition within a certified fiber. Global selection requires control of competitors that change masses, geometry, gap occupancy, and remote tails. No such unrestricted certificate was obtained. We should not call either original problem solved, and no bibliographic novelty claim is made.

## 7. Proofs, data, and replay

The accompanying reproducibility archive includes this report, the new theorem and independent audits, source provenance, all experiment code and numerical outputs, and the earlier numerical inputs needed for replay. Downloaded third-party papers and repository snapshots are excluded; their primary URLs and hashes are retained.

Start with these files after extraction:

- `integration_round19/multiband_theory.md`: whole-domain convexity proof and exact certificate construction.
- `integration_round19/Outer_Selection_and_Exact_Shape_Elimination.md`: exact reduction, tilted Bellman equations, inner convergence, and global-comparison boundary.
- `integration_round19/Independent_Integration_Audit.md` and `multiband_independent_audit.md`: independent proof checks and constructive outer/inner approximation.
- `integration_round19/allband_solver/README.md`: policy reconstruction, cost certificates, exact-moment repair, and controls.
- `integration_round19/spectrum/Occupied_Band_Hessian_Diagnostic_Round19.md`: all-band local spectra and convergence checks.
- `integration_round19/annealing/Annealing_and_Global_Phase_Experiment_Round19.md`: basin experiments and explicit asymmetric path.
- `integration_round19/jadbabaie_audit.md`: paper versions, exact scope, and the preprint symmetry calculation.
- `integration_round19/round19_summary.json`: machine-readable comparison values.
