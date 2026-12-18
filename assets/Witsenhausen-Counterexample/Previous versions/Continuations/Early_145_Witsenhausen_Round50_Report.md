# Witsenhausen research — Round 50

26 September 2026. Source variance 25, observation-noise variance 1, control coefficient \(K=1/25\).

**There is a new certified lower bound. The two original goals are not both solved.** The inherited formal finite-parameter containment result remains in place, with its stated enormous dimension and proof dependencies. An exact globally minimizing policy has still not been selected or certified.

## 1. The numerical advance

Writing \(J_*\) for the unrestricted original optimum, the current certificate is

\[
\boxed{\frac{8351808011563815198867256159}{51539607552000000000000000000}
\le J_*\le\frac{166922310095798897}{10^{18}}.}
\]

In decimals,

\[
0.16204640291716234<J_*\le0.166922310095798897.
\]

| Quantity | Round 50 |
|---|---:|
| Lower bound, rounded down | 0.16204640291716234 |
| Upper bound | 0.166922310095798897 |
| Absolute gap, rounded up | 0.004875907178636553 |
| Gap divided by upper bound | 2.9210638026% |
| Improvement in the lower bound | 0.0001493794783666667 |

The exact improvement over Round 49 is \(4481384351/30000000000000\). The upper-bound policy and its certificate have not changed.

### Why the lower bound improves

For an original optimum, let \(v(Y)=\operatorname{Var}(U\mid Y)\), \(m=\mathbb E v(Y)\), and \(S=\mathbb E v(Y)^2\). The action-rounding theorem uses

\[
\Gamma=1+25\mathbb E(1-v)^2=26-50m+25S.
\]

Round 49's centered source-phase condition and scaling identity imply \(S<J_*\le u\), where \(u=0.166922310095798897\). Round 44's independently proved Gaussian Stein envelope gives \(S\le\lambda m+c\). Combining these, for the chosen parameters with \(\lambda>2\) and \(c<u\), gives

\[
\Gamma\le26+25u-\frac{50(u-c)}{\lambda}<28.979562773.
\]

The former certified ceiling was 33.460947124. With action mesh 0.1, the relevant transfer coefficient is \(K(0.1)^2/12=1/30000\). Substituting the improved ceiling, while leaving the finite relaxation and all other source/tail transfer terms unchanged, yields the new exact lower bound.

The rational parameters are \(a=0.572698\) and \(t=2.71179\). A producer and a separate reviewer used distinct rational implementations to enclose the Gaussian terms and check the aggregation. The source-rounding proof was traced back through authenticated archives to the original optimum-rounding theorem. **This numerical improvement does not require the finite-containment result or an identity involving reciprocal encoder slopes.** Its coefficient is defined directly through posterior variance.

Main files: bounds/Phase_Stein_Gamma_Lower_Improvement.md, bounds/Phase_Gamma_Exact_Receipt.json, central/Phase_Gamma_Independent_Audit.md, and the two separate arithmetic programs.

## 2. What is and is not solved

| Original objective | Current status |
|---|---|
| An exact finite-dimensional family containing an original optimum, with a prescribed reconstruction | Inherited formal result retained. The coordinate count is astronomically large; a practical small containing family has not been established. |
| Identify a concrete exact global optimizer and establish unrestricted optimality | Open. No certified central minimizing coordinates, isolating region, or exhaustive exact selection certificate has been supplied. |

The preferred inherited coordinate count is \(n+13\), with \(M=100e^{10^9}\) and \(n=1+\lceil40000(M+64)^2\rceil\), bounded above by \(e^{2\cdot10^9+22}\). This is a structural containment statement, not a practical optimizer computation. If “useful finite-dimensional family” requires practical dimension, that stronger interpretation of Problem 1 also remains unmet.

The new audits are analytic reviews by separate agents and exact scalar/interval calculations. They are not external peer review or a machine-checked formalization of the full accumulated proof chain. Each new theorem records its inherited premises.

## 3. A direct proof simplifies the original-optimizer tail entry

A new argument proves the explicit quadratic contact-envelope bound

\[
Ku^2\le C(u)\le K\frac{5007}{5000}(u^2+10^{12})
\]

using actual finite-noise tail replacements. It removes the earlier need for a qualitative profile theorem merely to ensure that a violating quadratic-envelope supremum is attained.

For a nonattained supremum, penalized maxima in the logarithm of the action produce finite contact locations and slopes approaching the offending ratio. Two supporting lines bound the earlier source actions. Source locations approaching the upper endpoint are treated separately, avoiding a false uniform lower bound on a vanishing denominator. The finite-noise replacement then forces \(K\ge r(1+r)^2\), contradicting the offending ratio by exact rational inequalities.

The resulting original-optimizer cone remains \(0.96<T(x)/x<1.04\) for \(|x|\ge10^8\), with the recorded occupied-action risk bound. Reflection handles the negative tail without assuming symmetry.

The author separately re-examined the finite-noise escape, actual support macrogap, and whole-tail collapse inputs. Root independently reviewed the new direct proof and checked 13 exact scalar inequalities. This shortens an important dependency; it does not independently reprove every later reconstruction estimate.

Files: audit/Direct_Finite_Noise_Cone_Without_Profile_Compactness.md, audit/Direct_Finite_Noise_Cone_Root_Audit.md, and audit/Primitive_Original_Entry_Critical_Audit.md.

## 4. Joint remote minimization with moving masses, shapes, and means

The reduced-value idea left open in Round 49 now has a conditional theorem.

For every mass profile \(p\) in a prescribed convex ratio domain with reference anchor at least \(e^{10^9}\), the inverse recurrence

\[
a_i(d,p)=a_0+\sum_{j\le i}\left[d_j+\sqrt{d_j^2-2\log(p_j/p_{j-1})}\right]
\]

preserves the prescribed masses, source cells and head at every iteration. Composing it with the exact distance/shape response is a contraction. It constructs a zero-multiplier branch \(B(p)\) throughout that mass domain.

Along an affine mass chord, the reduced value \(V(p)=J(B(p))\) satisfies

\[
V''(t)\ge0.88K\int (\Phi_5^{-1})'(F_t(u))\,[\partial_tF_t(u)]^2\,du
\]

almost everywhere, with a locally absolutely continuous first derivative. The proof uses the stationary-potential identities on the moving occupied branches to cancel endpoint/transport terms. It does not assume an unjustified second derivative of the minimizing branch.

Consequently there is an attained unique minimum over the specified union of fixed-mass classes, allowing countably many masses, full conditional shapes and actual means to change together. A supplied branch satisfying all internal Maxwell ties identifies that conditional minimum.

A separate wider-domain extension allows relative mean variations of order \(10^{-4}\). Its essential device is an explicit mass-dependent reference \(b_i(p)=a_i(d=s,p)\). For fixed \(p\), source cells remain fixed throughout the contraction; along a mass chord, only local source-chart comparisons are required.

**Scope:** the head, boundary law, each tail total, indexing and reference orbit remain prescribed. Nonemptiness of the mass domain is an explicit hypothesis. No minimizing coordinates are computed, and no comparison of different central heads, tail totals, or newly occupied cells follows. Separate analytic audits of both the base theorem and wider extension passed conditional on the named Round 48/49 estimates.

Files: the three proofs in reduced/, reduced/Reduced_Route_Status.md, and their independent audits in literature/.

## 5. Finite-amplitude insertion, including complete donor-cell removal

Round 49 showed that feasible insertion directions near remote likelihood crossings can have negative cost curvature even at an optimum. Thus a curvature-only global proof fails. The new comparison retains first-order contact slack and the full nonlinear Bayes adjustment.

Let \((a,b)\) be a prescribed positive macroscopic empty gap with \(b\ge e^{10^9}\), \(\Delta=b-a\), \(D=b-d\) its complete-prior likelihood crossing, and \(\nu_i\) the normalized following cell of mass \(p_i\). Under the explicit inherited full-prior tail rows and all-action first-response assumptions, the preferred new theorem gives, for every probability law \(\gamma\) on

\[
[b-\Delta/5,\ b-1]
\]

and every \(0<m\le p_i\),

\[
J_{\rm law}(\mu+m(\gamma-\nu_i))-J_{\rm law}(\mu)
\ge\frac m2 b e^{d/2}>0.
\]

This includes removal of the **entire** following cell. The initial proof covered only a crossing window and half the cell mass; the preserved intermediate notes show how the restrictions were removed.

Three ingredients make the stronger statement work: a contact charge at least \(mb e^{d/2}\); likelihood screening that bounds the insertion adjustment by order \(mb\log b\); and a complete-prior between-group variance estimate for the donor against all remaining cells. Retaining both exact posterior factors bounds the donor adjustment even when no donor mass remains. No lower bound proportional to the remaining donor mass is then needed.

**Scope:** this covers the upper fifth of each such gap except its final unit interval, for this following-cell donor. The earlier four fifths, other donors, changed central policies, and cross terms from simultaneous unrelated changes remain uncontrolled. The theorem is conditional and does not assert global optimality of a central candidate.

Files: contact/Upper_Fifth_Of_Every_Gap_Full_Insertion_Theorem.md, contact/Complete_Donor_Cell_Removal_Insertion_Dominance.md, their supporting notes, and the separate audit/ reviews.

## 6. General source-warp necessary conditions

The centered phase variation extends to arbitrary smooth compactly supported source warps. For a canonical optimizer, put \(d\nu=f_5\,dT\), including its Stieltjes jump mass, and \(s_v=xv/25-v'\). Then

\[
J''(0)=2K\left[\int v^2d\nu-\left(\int v\,d\nu\right)^2\right]
-2\mathbb E\operatorname{Cov}(U,s_v(X)\mid Y)^2.
\]

Global optimality makes this a positive semidefinite quadratic form. Finite collections of test functions give matrix necessary conditions; shrinking tests at a jump give an explicit jump inequality. At a jump the kernel is a secant, not an endpoint derivative.

Root derived the identity and a separate reviewer checked the pushforward derivatives, integration by parts, centering term and whole-line domination. No additional numerical lower improvement or central-candidate exclusion has yet been obtained from these matrix conditions.

Files: central/Centered_Source_Warp_PSD_Necessary_Condition.md and its independent audit/receipt.

## 7. A valid correction for the remaining decoder relaxation

The finite lower model gives separate decoder information to sixteen source fibers. Its corrected-original model ceiling is now approximately **0.16316179452663**, below the upper bound. This ceiling is a feasible value of the relaxation, **not** a feasible original-policy cost. Improving only the existing finite solver cannot overcome it. Even removing the entire current action-rounding charge would leave the corresponding diagnostic ceiling below the incumbent.

For a decomposition of the complete action measure into augmented fibers \(\rho=\sum_f\rho_f\), the exact identity is

\[
\operatorname{MMSE}(\rho)=\sum_f\operatorname{MMSE}(\rho_f)
+\int\min_z\sum_f p_f(y)(h_f(y)-z)^2\,dy.
\]

Here MMSE of a subprobability measure means its unnormalized, homogeneous Bayes risk. The identity supplies a nonnegative common-decoder correction. On observation bins, lower likelihood bounds and posterior-mean intervals give a finite rational correction by minimizing a scalar piecewise quadratic function.

**The allocated tails must be included in the same fibers.** Adding a core-only deficit to the old whole-fiber/tail price is generally invalid: adding mass can make different fiber posterior means coincide and reduce their between-fiber variance. The new theorem uses full augmented fibers, explicit half-line Gaussian extrema, and the exact merging relation to the inherited continuous tail labels. It retains the old tail prices without counting the same risk twice.

The correction is measured in physical source-mass units and is added after the old \(C/2\) aggregation, not scaled twice. The old 1,014 cover records treat the fine and midpoint phases separately: a sixteen-fiber calculation needs joint domains. Alternatively, valid within-phase corrections on eight fibers preserve the separate cover structure by variance decomposition.

The theorem and its interface to the old allocation have been independently checked. A full global action-domain cover has not been computed. A positive calculation for one witness or a narrow neighborhood must not be promoted to a new unrestricted lower bound. The only new unrestricted bound reported in Section 1 is the phase/Stein transfer improvement.

An exact calculation on the inherited fixed source-action witness, using 16,000 observation bins and retaining arbitrary globally ordered tails, now certifies the correction

\[
D\ge\frac{2417997885819606069583}{1180591620717411303424000}
\approx0.002048123875680448.
\]

After the inherited source/action transfer, the resulting **fixed-assignment conditional** lower bound is approximately 0.16520991840231042, still 0.00171239169349 below the incumbent upper bound. It does not exclude the witness. A separate implementation replayed every bin with a different Gaussian-enclosure method and a different scalar minimizer, producing exactly the same rational correction and bin hash. The old fixed-assignment base was also reconstructed from its 176 source nodes and certified window/tail kernels. This is an executable bridge to a stronger relaxation, not a completed global cover.

Files: central/Full_Fiber_Common_Decoder_Regret_Correction.md, central/Executable_Full_Fiber_Witness_Correction.md, and their independent audits under bounds/.

## 8. Complete finite-game approximation and the literature correction

The lower-envelope finite game now has a complete continuum comparison:

\[
G\le J_*\le G+E,
\]

where \(G\) is a rational finite-game optimum and \(E\) explicitly includes source/action/decoder mesh errors, Gaussian coefficient rounding, source-weight error, and both tails. A minimizing labeling lifts to a feasible original policy with the stated upper bound. The key integrated Gaussian oscillation is \(2\Phi(\delta)-1\le\sqrt{2/\pi}\delta\), avoiding an unnecessary observation-window factor.

The proof is self-contained and independently reviewed. It gives certified epsilon synthesis and a completeness criterion for a finite solver. Its generic uniform mesh remains impractical: an illustrative error around 0.001072 uses at least 80 billion source cells. It does not select an exact optimum or improve the benchmark numerically.

The primary paper by Saldi, Yüksel and Linder, [Finite Model Approximations and Asymptotic Optimality of Quantized Policies in Decentralized Stochastic Control](https://arxiv.org/abs/1511.04657), establishes epsilon-optimal quantized approximation, including Witsenhausen. That is relevant precedent; exact optimizer selection is a separate requirement.

An important correction is preserved: [Non-signaling Approximations of Stochastic Team Problems, arXiv:1905.07162](https://arxiv.org/abs/1905.07162), was withdrawn in June 2020, and its arXiv record says proof errors invalidate the main result. It is not an accepted theorem in this research. The inherited direct finite terminal argument and the present continuum proof do not depend on that result. Earlier historical mentions remain in the unmodified archives, with this correction taking precedence for current use.

## 9. Remaining tasks that would actually finish Problem 2

1. Identify a concrete central policy or a certified isolating region for an original global minimizer.
2. Compare differing heads, central supports, boundary data, tail totals and remote reference orbits. The new joint remote theorem fixes these quantities.
3. Extend insertion comparisons beyond the stated region and donor, with cross terms for simultaneous changes.
4. Supply unrestricted dominance or an exhaustive exact selection certificate. Neither an Argmin definition, a value approximation algorithm, nor a conditional unique minimum satisfies this requirement.

The current numerical bottleneck is the common-decoder relaxation and original-source/action transfer. The full-fiber correction targets it directly, but a complete cover is still needed. Scalar improvement of the same Gamma ceiling alone cannot close the full gap.

## 10. Preservation and verification

The archive includes all Round 50 proofs, code, receipts, provenance and this report/state, plus the **unchanged authoritative complete Round 49 archive**. All earlier papers, failed routes and successful arguments remain available through that nested archive.

The preserved predecessor has 346,195,705 bytes and SHA-256 e31a5b3031c7d2522ec7b80900cfefc55964f392163e2a9e024f49d7ee960f19. It was freshly recovered and checked against its authoritative saved identity. A truncated loose local file with the same name was rejected as an archival source. The manifest and package verification receipt record final hashes, source bindings and ZIP integrity.

See Witsenhausen_Round50_Work/Audit_Index.md for the final accepted proof/audit pairs. Historical scopes and failed routes are preserved rather than silently overwritten.
