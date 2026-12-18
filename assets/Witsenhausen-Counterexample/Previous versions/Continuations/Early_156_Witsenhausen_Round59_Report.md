# Witsenhausen continuation: Round59

**Neither requested unrestricted exact goal is solved.** This round does
close two larger restricted comparisons, gives a compact domain for all
scalar tail phases, and quantifies several previously missing complete-law
tail derivatives. The remaining gaps are stated below rather than absorbed
into the claims.

The problem throughout is

\[
X\sim N(0,25),\quad Z\sim N(0,1),\quad K=1/25,\qquad
J(T)=K\mathbb E(T(X)-X)^2+\operatorname{mmse}(T(X)\mid T(X)+Z).
\]

The retained unrestricted ledger is unchanged:

\[
L=\frac{32652467450645350844710339}{201326592000000000000000000},
\qquad
U=\frac{2294162761067218230761764237}{13743895347200000000000000000},
\qquad L\le J^*\le U.
\]

Its outward decimal display remains
\(0.16218656028631007097517619033654530<J^*
<0.16692231009563098128723244277352933\).
The upper policy is the retained exact 292-piece affine encoder with
complete tails. The lower retains its historical directed-table and
original-source-transfer premises. This round does not claim to have
reproved every historical primitive.

## 1. An actual seven-coordinate asymmetric mass certificate

The exact symmetric reference from Round58 is decomposed into fourteen
conditional action components, seven positive components and their
reflections. Write their unnormalized measures as \(\mu_{j,+}\) and
\(\mu_{j,-}\), and allow

\[
\mu_\alpha=\sum_{j=0}^{6}
 [(1+\alpha_j)\mu_{j,+}+(1-\alpha_j)\mu_{j,-}].
\]

The new certificate covers the entire region

\[
|\alpha_1|,|\alpha_2|\le1/5,
\qquad |\alpha_0|,|\alpha_3|,\ldots,|\alpha_6|\le1.
\]

Thus the half-central component and four outer mirrored pairs can change
jointly through complete one-sided extinction. The two main noncentral
pairs have a 20 percent relative imbalance cap. Every member may also be
translated optimally back to zero mean.

Let \(A_c\) be its exact transport quadratic after subtracting the
centering term. The directed calculation and an independent exact interval
matrix proof establish

\[
J(\operatorname{center}\mu_\alpha)-J(\mu_0)
\ge \frac1{100}\alpha^T A_c\alpha>0
\quad\text{for every nonzero admitted }\alpha.
\]

Every other translation costs at least as much as the centered member.
This is an all-amplitude comparison on a specified seven-dimensional
family, with all interactions retained.

The proof uses the exact paired regret
\(\int (N\cdot\alpha)^2p/[p^2-(D\cdot\alpha)^2]\).
On \(|y|\le20\), positive component mixtures bound its denominator without
subtracting nearly equal densities. Outside that interval, a conditional
variance inequality gives a diagonal quadratic majorant. The calculation
encloses all 28 core matrix entries and seven tail entries; the remaining
infinite observation tails have an explicit Gaussian bound. The source
transport matrix was integrated independently from the rational policy.
Exact interval LDL verifies \(0.99A_c-G\) is positive definite; a floating
eigenvalue does not decide the result.

Files: `round59/coupled_mass/Slab_Proof.md` and
`round59/foundations/Seven_Coordinate_Slab_Independent_PSD_Receipt.json`.

This does not compare changes of component shapes, positions, symmetric
masses, or arbitrary tails. The reference is not asserted to be an exact
stationary or unrestricted optimal policy.

## 2. A complete common-mass lattice exclusion

`round59/posterior_cover/Common_CDF_Rounding_And_Monge_Cover.md` develops
a complete mass cover that keeps one law across all adjacent interactions.
Shared-uniform CDF rounding, its exact transport chord debt, and a finite
window CDF dynamic program already appeared in Round36. Round37 also
proved a stronger adjacent-pair lower bound that makes the small pair-tail
subtraction below unnecessary. This round retains that conservative
subtraction; the new evaluated results are the sharper grid, Monge
acceleration, and complete translated infinite-lattice certificate.

For any bounded law and any CDF knots \(\lambda_j\), sample one shared
uniform rank offset in all quantile strata. The resulting atomic laws have
fixed masses \(\lambda_j-\lambda_{j-1}\), and their average law is exactly
the starting law. Concavity of Bayes risk therefore charges **no MMSE
continuity debt**. Only the Gaussian transport interpolation costs extra:

\[
\mathbb E J(\mu_\theta)\le J(\mu)+
2K\int [L_H(F(u))-H(F(u))]\,du,
\quad H(t)=-5\phi(\Phi^{-1}(t)).
\]

An exact rational 871-interval grid has directed interpolation debt below
\(10^{-4}\) for action radius 151. This is an approximation result with
871 fixed masses and free ordered positions, not exact containment. If
combined with the Round58 bounded-action bridge, both debts must be added.

For a fixed action spacing 6.5, a full-line adjacent binary-risk lower
model has a rigorously charged omitted-tail error. Its dependence on the
two neighboring masses is supermodular. In common CDF coordinates, this
gives a Monge dynamic program retaining every mass consistency constraint.
The 256-interval CDF grid and 47 action sites are covered completely using
exact integer costs. A separate cubic search returns exactly the same
minimum as the faster Monge search.

The calculation also covers all lattice translations by 27 phase values
and a between-phase allowance: the minimum cost as a function of the
translation, minus \(K\theta^2\), is concave. An explicit first-response
and Gaussian-tail bridge then extends the finite segment to the entire
unbounded translated lattice. For every measurable encoder valued in
any translate of \((13/2)\mathbb Z\), the joined exact bound is

\[
J(T)\ge
\frac{657044442417884474690974376778542993}
{3868562622766813359059763200000000000}
>0.1698420076105588.
\]

This exceeds the unrestricted incumbent upper by more than
0.0029196975149278. The proof subtracts the CDF interpolation debt,
adjacent-pair observation-tail debt, phase allowance \(1/1600\), and
complete-source tail allowance \(10^{-11}\). All 27 Monge minima agree
exactly with all 27 cubic DP minima, which evaluate over 3.47 billion
risk transitions. They share the directed risk table; this is an
independent enumeration check, not a second independent arithmetic
implementation. The exact join is `round59/posterior_cover/Cover_Join_Receipt.json`.

This excludes a whole class of competitors, including asymmetric masses,
arbitrary lattice translation and both infinite tails. It does not imply
that an unrestricted optimizer is lattice-valued. Fine action meshes
require longer common-CDF histories; the two-state Monge argument does
not automatically solve that larger problem.

## 3. Every scalar tail phase has a compact seed representation

The independent scalar carrier can now use one seed
\(A\in[2000,3000]\), with fixed initial ratio \(q\), to represent every
positive tail phase modulo cell reindexing. The two signed tails use
independent seeds in the same compact interval.

The retained product-tail estimate gives a continuous phase map
\(\Theta(A)\). Exact scalar drift and rational estimates give
\(A<\Theta(A)<4A/3\). Hence
\(\Theta(2000)<8000/3\) and \(\Theta(3000)>3000\).
The intermediate value theorem covers a complete multiplicative
\(q\)-period, without assuming a unique inverse or a nonzero phase
derivative. The stable correction head remains separate finite data.

This removes an unbounded phase-parameter search. The seed threshold 2000
is still a scalar-carrier threshold; it is not original-optimizer entry
or a full-decoder contraction threshold.

An additional weighted Green estimate has norm below 11 and gives an
explicit entrance criterion once the complete normalized forcing,
operator and head bounds are supplied. A delayed-defect example proves
that compact phases and uniform inverse-action errors alone do not give
the required uniform physical entrance.

Files: `round59/structural_entry/Compact_Phase_Seed_Cover.md` and
`Uniform_Entrance_And_Weighted_Green_Gate.md`.

## 4. Complete-mixture tail derivatives over the physical ball

The tail calculation now uses exact Gaussian log-survival coordinates.
Changing source ranks preserves each conditional action law; the mass,
rank, centered-shape and mean responses are then kept distinct in the
actual common decoder.

The three notes in `round59/tail_closure/` provide:

- Simultaneous omitted-component likelihood derivatives through parameter
  order two, including both signed tails, on the stated physical ball.
  One explicit local remainder is
  \(170000a^5e^{-a^2/500}\).
- A posterior moment inequality derived from only a prior second-moment
  bound, used to control the complete observation-risk tails through
  action order three and parameter order two. Under the stated moment
  condition their remainder is
  \(a^{12}e^{-a^2/2000000}<10^{-200}\) for \(a\ge35000\).
- Wider complete-profile exponential moments and translated-component
  derivatives. These repair the previous narrow observation domain,
  which did not cover the preceding component at the next crossing.

The core and buffers are held fixed for these derivatives; support guards,
scale thresholds and second-moment hypotheses remain explicit. Independent mathematical
audits and exact scalar checks accompany these bounds.

The designated-pair responses still need to be assembled through the
whole-band risk integrals, branch reconstruction, mean projection,
implicit cut solve and bordered Green inverse. The actual contraction
blocks, self-mapping defect, and effective original entrance have not
been certified. Different scalar thresholds are not combined into an
unsupported contraction onset.

## 5. Two misleading shortcuts are ruled out

First, imposing zero mean on a mass direction is different from optimally
recentering every direction. The latter subtracts a rank-one transport
term on the entire parameter space. The earlier mean-zero-subspace
diagnostic does not control that larger family. The new slab certificate
uses the correct whole-space centering term.

Second, arbitrarily small excess cost cannot force an entire near-optimal
class into the required physical tail neighborhood. Around any original
optimizer, shift one sufficiently remote complete band by \(1/a\) and
compensate its mean on an earlier band. The physical displacement is
exactly one, both phases are unchanged, and the full rematched excess
cost is eventually at most \(501e^{-81a^2/5000}\). The threshold for the
earlier-band compensation depends on that band and is not claimed
uniform. This rules out a positive-cost-margin route to physical tail
entry. It does not rule out entry of exact optimizers via their equations.

A stronger radial comparison remains available beyond the certified
slab. Positive even transport Taylor terms and an endpoint-controlled
Bayes-series remainder reduce each ray to polynomial inequalities. The
quartic case needs a local matrix condition and an endpoint inequality.
Convex boundary-simplex covers can check all directions with tangent-plane
certificates. The full canonical boundary cover has not been evaluated.

The failed diagonal majorants, failed global-convexity test, unsuccessful
posterior-box screen, floating face searches and their scope limits are
retained alongside the successful certificates.

## 6. What still prevents the two requested conclusions

For **exact finite-coordinate containment**, the compact phase cover and
explicit tail derivatives still need a uniformly verified complete tail
map, original-optimizer entry, and a practical finite core/parameter
domain. Bounded or atomic approximation classes do not meet that goal.

For **an exact unrestricted optimizer**, an exact candidate and a
comparison covering every competing law remain missing. The new lattice
exclusion and seven-coordinate slab certificate cover genuine large
families, but they do not cover changes of all shapes, positions,
symmetric masses and tail structures.

The primary-literature refresh is in
`round59/root/Primary_Literature_Continuity.md`. It retains all earlier
applicability checks and the Tseng–Tang noise-tail analysis. A newly
checked 2026 delayed-sharing dynamic-programming paper verifies
person-by-person optimality; that is not the missing unrestricted
comparison.

The cumulative archive preserves every Round58 member byte for byte,
including the earlier literature, proofs, numerical results and failed
attempts. Its hashes verify evidence preservation, not mathematical truth.
