# Witsenhausen research continuation — Round 24

15 September 2026. Canonical original model: K=1/25, X∼N(0,25), independent Z∼N(0,1), and

\[
J(T,h)=E[K(T(X)-X)^2+(T(X)-h(T(X)+Z))^2].
\]

The strongest completed unrestricted original lower bound in this checkpoint is

\[
\boxed{J_*\ge \frac{176379685839470949}{1152921504606846976}=0.15298499085557213262448\ldots.}
\]

The certified feasible upper bound remains below the exact rational
0.16692231011399. Consequently the remaining certified interval has width
less than 0.013937319258418. This is a stronger global exclusion result;
**an exactly optimal original policy has not been identified or certified.**

The policy-class question now has a concrete positive theorem: an explicitly
constrained compact entire-potential class contains an attained original
optimum, and that structure supports a constructive approximation search
with a proved accuracy-dependent complexity bound. The exact class is
infinite dimensional. The older proposed exact finite-parameter chart
construction still has named unverified interfaces. Numerical superiority
over the best practical solvers and historical novelty are not claimed.

## 1. Completed global lower bounds

| Method | Unrestricted original lower bound | Verification |
|---|---:|---|
| Round 23 three-action interval program | 0.1455341434748333995 | Complete independent kernel and integer replay |
| Exact action points with phase-dither allowance | 0.1499120758194828841 | All 10 residue rows independently replayed |
| Four-action corrections and Gaussian source chords | 0.1519445071913555836 | All 6 endpoint rows and final chord ledger independently replayed |
| Selected strongest completed certificate | 0.15298499085557213262448 | All 6 endpoint rows, Gaussian bin moments, and final chord ledger independently reconstructed |

The source-residue comparison gives extra information to the controllers,
so its optimum is a lower comparison. The original source exterior is
discarded only through nonnegative costs. The finite state programs retain
two unbounded exterior action states, covering every action on the infinite
grid. Reflection of the conditional problem is used for integration;
oddness of an original optimum is never imposed.

The three-action certificate checks 924,802 Gaussian kernel inequalities,
110 dyadic source masses, 264,330 effort entries, and every integer minimum.
The four-action construction additionally checks 155,601 coarse-gap kernel
inequalities and uses a separate compressed recurrence. Both implementations
passed independent exhaustive small cases and full-size row comparisons.

The final improvement uses a Gaussian-bin integration lemma. If
\((\log f)''\ge-\Lambda\) on a bin, then for its conditional Gaussian
mean \(m\) and variance \(v\),
\[
\mathbb E[f(Z)\mid Z\text{ in bin}]
\ge f(m)\exp(-\Lambda v/2).
\]
This follows from the quadratic lower tangent of \(\log f\) and Jensen's
inequality. Explicit log-curvature bounds for binary and three-action
variance terms remove the leading interval-minimum integration loss.
The new tables take the maximum of old and new certified entries.
A separate Arb288 calculation independently integrates all 960 positive
Gaussian moment integrals and checks 770,882 directed kernel inequalities.
A distinct integer recurrence reproduces every new full-size row. The
result improves the first completed four-action bound by more than
0.0010404836642. The new kernel arithmetic runs at 320 bits; one inherited
geometry metadata field retains the older value 128, as clarified in the
proof note and dedicated kernel receipt.


### Positive longer interactions

For an ordered list of action likelihoods, let V[a,b](y) be the unnormalized
posterior variance using indices a through b. The interval differences

\[
C_{ab}=V[a,b]-V[a+1,b]-V[a,b-1]+V[a+1,b-1]
\]

are nonnegative, and their sum is the complete posterior variance. For
endpoint likelihoods p,r, middle likelihood q, and nonnegative distances
d,e from the middle posterior mean to the two endpoints,

\[
C_{ab}=\frac{pr}{p+q+r}
\left[\frac r{q+r}e^2+2de+\frac p{p+q}d^2\right]\ge0.
\]

This positive expression permits directed lower evaluation without
subtracting independently bounded variances. The program retains
four-action corrections while discarding longer nonnegative terms.
Old action histories are forgotten only when ordering prevents them from
contributing again. Coarse gap buckets reduce the retained memory while
preserving the exact finite program defined by the tables.

### A smaller action-grid allowance

A uniform random grid phase makes nearest-rounding displacement uniform
on [−h/2,h/2] conditionally on every original action. Its conditional mean
is zero and variance is h²/12. Each fixed phase already defines a
deterministic encoder; selecting a phase removes the analytical randomness.
A common action/decoder translation then aligns it to the prescribed
infinite grid. Choosing the integer shift to match the source mean within
h/2 adds at most Kh²/4, with unchanged MMSE.

The resulting universal comparison is

\[
V_h(\rho)\le V(\rho)+h^2\left[\frac K3+\frac{C(h/2)}{24}\right],
\]

where C is the explicitly bounded average shifted fixed-decoder second
derivative. At h=1/40, independent Arb320 and Arb288 calculations give

\[
\frac K3+\frac{C(1/80)}{24}
=0.48725962688071818785\ldots
<487259626881/10^{12}.
\]

Multiply the allowance by total mass for an unnormalized finite source.
The fixed-grid statement includes the final phase-alignment cost. It
compares to the infinite lattice; using it for a hard bounded grid would
need a separate buffer argument. The exterior states supply exactly that
infinite-lattice coverage here.


### A certified ceiling for this source-genie model

Let \(G\) denote the exact value of the retained 11-source, spacing-2.5
residue genie used above. Translation removes the known residue from
source points, actions and decoder outputs. Its finite-source value
\(V(p)\) is concave and homogeneous in the unnormalized prior weights.
Consequently
\[
G=\int_{-1.25}^{1.25}V(p(s))\,ds
\le V\!\left(\int_{-1.25}^{1.25}p(s)\,ds\right).
\]
The averaged weights are exact Gaussian bin probabilities. An explicit
rational 11-action policy and 602-cell decoder for this averaged prior,
including both unbounded decoder cells, have separately certified cost
\[
0.1563903135386157304539183175\ldots
<\frac{19548789192327}{125000000000000}
=0.156390313538616.
\]
Thus \(G<0.156390313538616\). No improvement to an internal solver of
this fixed genie can make its original lower certificate reach the
current feasible cost near 0.16692231. The source comparison itself must
change to close that gap at this candidate. This ceiling concerns the
relaxed genie; it is neither a feasible original-policy upper bound nor
proof that the original optimum exceeds the ceiling.

The positive original-source comparison in Section 4 avoids this
particular information loss, but its larger finite minima remain
uncomputed. The ceiling therefore gives a rigorous reason to redirect
future global optimization, rather than merely refine the existing
observation quadrature.

## 2. A precise exact policy class

For an attained centered original action law, the feasible cost cap gives
EU²<49.602. Its Gaussian posterior obeys

\[
|h(y)-y|\le\sqrt{y^2+49.602}.
\]

The original Bellman potential

\[
A(z)=Kz^2+\int(z-h(y))^2\varphi(y-z)\,dy
\]

is entire and, for z=a+ib, satisfies the explicit envelope

\[
|A(a+ib)|\le K|a+ib|^2+e^{b^2/2}
\big(\sqrt{1+b^2}+\sqrt{a^2+50.602}\big)^2=:E(z).
\]

Define the class without reference to an unknown decoder: take every
real-type entire A satisfying this envelope, A(t)≥Kt² on the real line,
and max over |c|≤4.5 of A''(c) at least 2/1125. Its policy is

\[
T_A(x)=\max\arg\min_{t\in\mathbb R}\{A(t)-2Kxt\},
\]

with the actual original Gaussian Bayes decoder. The class is compact in
uniform convergence on complex compact sets; its encoder laws and costs
converge under that topology. An attained original optimum belongs to it.
Thus minimizing over this explicit class has the same attained value J*.

These are substantial restrictions beyond mere measurability or
monotonicity. They bound every Taylor coefficient and the number of local
support components. In particular the original action law has no atoms,
uses at most 164 support components in[−10,10] and 431 in[−20,20], and every
retained interval has density

\[
\rho_5(G(t))G'(t),\qquad G=A'/(2K),
\]

with one common entire G. These counts are conservative and do not imply
finitely many components over the full real line.

The exact class remains infinite dimensional. Its value equality does not
supply a minimizing coefficient vector. The useful addition is the
quantitative finite approximation and search guarantee below.

## 3. What the class lets us do

On the source core |x|≤37.413026737160436, choose actions by minimizing

\[
P_c(t)-2Kxt,\qquad
P_c(t)=\sum_{j=1}^{600}c_j\mathrm T_j(t/71.74),\quad
c\in[-11200,11200]^{600},\quad |t|\le71.74.
\]

Use action zero outside the source core and rematch the original Bayes
decoder. The unknown minimum V600 over this fixed coefficient box satisfies

\[
J_*\le V_{600}<J_*+1.628078\times10^{-11}.
\]

Independent directed arithmetic and a separate mathematical audit verify
this comparison. It improves the prior 650-coefficient representation at
similar tolerance and reduces its coefficient box radius.

A concrete coefficient vector has also been constructed from the existing
high-quality Fourier candidate. Its largest absolute coefficient is below750.
Two original-channel floating quadratures give

\[
J_{\rm trial}\approx0.166922310101910,
\]

agreeing within 9.8×10^−16. For the exact saved decimal polynomial,
independent rational/Arb calculations certify all 314 covering intervals,
exactly 20 zeros of P'', and 21 monotonicity intervals of P'. This verifies
completeness of the scalar action-well decomposition. It does not certify
the displayed cost digits or optimize the 600 coefficients globally.

**The 1.628078×10^−11 guarantee concerns the unknown class minimum V600,
not the cost of this particular constructed vector.** Combining the
approximation guarantee with a locally found vector does not produce a
small global optimality gap.

### Constructive approximation with a complexity bound

More generally, the same analytic structure yields O(log(1/ε))
coefficients. A fully rational version is indexed by integer q≥8:

\[
\varepsilon=2^{-q},\quad A=10\lceil\sqrt q\rceil,\quad
H=2A+5,\quad n=50q+300.
\]

Use coefficient radius 2200q and grid spacing ε/(16n). There are exactly

\[
(1+70400nq\,2^q)^n
\]

candidate vectors. Some candidate is within ε/8 of J*. Monotonicity
allows uniform source-step approximation independently of branch
conditioning. Exact univariate algebraic minimization handles multiple
roots and ties. A Gaussian-mixture derivative bound gives a uniform,
certified polynomial-cost evaluation procedure. Exhaustive selection
therefore returns an original-model ε-optimal policy in theoretical time

\[
\boxed{\exp(O(\log^2(1/\varepsilon)))}.
\]

Both controllers can be output as finite rational step functions. The
complexity is in accuracy for the fixed canonical parameters, not in
arbitrary Witsenhausen problem data. The constants are very conservative,
and the exhaustive search has not been implemented or run. This is a
constructive usefulness result, not a claim of practical numerical speed
or exact solution at ε=0.

The algebraic complexity step uses the corrected root-isolation bound,
which is polynomial in degree and coefficient bit size; the withdrawn
stronger version is not used. [Tsigaridas, corrected version](https://arxiv.org/abs/1010.2006v2)

## 4. One finite-source problem with quadratic error

An independent route avoids source-residue information entirely. Unbiased
hat rounding of the Gaussian source core[−40,40] gives a finite source
measure νhat_h and exact rounding variance e_h. Put

\[
W_h=V(\widehat\nu_h)-Ke_h.
\]

The corrected exact finite minima increase under nested refinement, and

\[
W_h\le J_*\le W_h+\Gamma_h+\delta_h.
\]

| Source spacing | Source atoms | Γh upper bound |
|---:|---:|---:|
| 1 | 81 | 0.015309315353580 |
| 0.5 | 161 | 0.003668014309226 |
| 0.25 | 321 | 0.000898290077607 |
| 0.1 | 801 | 0.000141989625661 |

Every listed δh is below 1.652×10^−13. The proof uses concavity of
Q_h(x)−Kx², a positive interpolation-kernel bound, the finite optimum's
control budget, and a centered-decoder tail bound. All 1,364 source masses
were independently checked by positive Gaussian quadrature.

These are widths around unknown finite minima. None of those minima has
been globally evaluated. Fixed short posterior windows are inadequate on
increasingly dense source grids: their relaxed values tend to zero along
the identity policy. Within this posterior-window hierarchy, convergence requires retaining
more interactions as the source grid becomes finer.

## 5. What failed, and why that matters

A finite list of linear action features cannot make the original objective
convex on every fiber within any strict feasible cost sublevel. The
counterexample uses sufficiently many separated remote binary pairs:
negative MMSE curvature dominates positive Gaussian transport curvature
in every direction of their span, leaving a negative direction after any
finite feature constraints. A strengthened construction also obeys the
optimizer-containing linear action envelope. This does not rule out
nonlinear coordinates or classes imposing stronger optimality structure.

Several grouping bounds were tested and rejected. Fine fixed-cell grouping
collapses to the weak singleton chain. Two shifted partitions admit a
small-mass boundary counterexample. Uniform offsets plus a diameter-based
within-variance repair have an unavoidable ceiling 1/(3e)<0.122627.
Random representative grouping avoids those specific defects, but a
slopey-quantizer diagnostic still lowers its functional to about 0.150502.
None of these fixed-law evaluations is a global lower certificate.

These failures explain why merely naming a narrower-looking class or
reporting its cost at a good policy is insufficient. The restriction needs
a proved relationship to the original optimum and a quantitatively useful
global minimization procedure.

## 6. Status of the older exact tail/chart route

This continuation reconstructs the chain from original joint-policy
insertion to monotone blowdown output rates, unexposed contact rates,
Bellman epi closure, discrete limiting levels, and actual cofinal
macrogaps. The classification join explicitly consumes the separately
audited Round 23 owner-idempotence implication. The complete buffered
posterior estimate handles the infinite exterior and small competing
weights. Several of these modules received fresh independent audits.

One prescribed scalar logistic reference equation now has an evaluated
cutoff: a unique simple holomorphic root exists for |Δ|≥512 in
|argΔ|<π/32, with a directed Rouché margin exceeding 0.0018197885.

At a fixed real reference phase, the complete posterior now has a
zero-free complex neighborhood in the weighted fine norm
\(\sup_i[B_i\|u_i\|_\infty+\|u_i'\|_\infty]+\sup_i|f_i|\).
If no other coordinate controls the same endpoint shift at scale B,
sublinear endpoint weights admit arbitrarily small perturbations creating
genuine posterior poles, even while preserving total mass. This identifies
the necessary endpoint scaling for this particular argument.

Signed Gaussian kernel identities also prove that the normalized
posterior-generator response \(V_i=(G_{\rm fine}-G_0)/D_i\), with
\(D_i=1+B_i^2\xi_i\varphi(\xi_i)\), satisfies
\[
 B_i\|V_i\|_\infty+\|V_i'\|_\infty\le C\delta,
 \qquad \|V_i'\|_\infty\le C\delta L_i/B_i.
\]
It is holomorphic into the strong \(c_0\) target at fixed real phase.
These statements consume the specified real reference geometry and
moment estimates; they do not construct the full matching map.

A separate abstract fiberwise contraction lemma shows that the phase can
remain a real parameter for set containment. Its projection menus, borders,
and rational chart enumeration must be prescribed independently of the
unknown root. Source-rank and Maxwell rows, moving-action evaluation,
curvature normalization, center/Fredholm controls, and effective finite
chart verification remain open interfaces. These bounded implications
received targeted independent mathematical checks.


Actual tail entry remains qualitative where no explicit onset is proved.
The complete reference recurrence and final complex/Fredholm capture are
not certified by the preceding partial results. The older exact
finite-parameter containment claim therefore remains unclosed.

## 7. Literature and novelty

Ajorlou and Jadbabaie's work proves local minima in an almost piecewise
linear class in its stated regime; it does not supply the missing original
global optimizer for this checkpoint. Their use of quantitative invariant
classes remains relevant to the tail and local structure analysis.
[Ajorlou–Jadbabaie](https://arxiv.org/abs/1604.03806v5)

Finite-model approximation and arbitrarily accurate quantized policies
were already established for Witsenhausen's counterexample. Therefore
existence of an ε-approximation route itself is not a novelty claim.
The explicit logarithmic coefficient count and complexity bound derived
here require a dedicated priority review before being called new.
[Saldi–Yüksel–Linder](https://arxiv.org/abs/1511.04657v2)

The 2025 change-of-measure paper states coupled person-by-person equations
and a fixed-point result. Those statements do not substitute for an
unrestricted global comparison in this work; the earlier scope audit is
preserved in the historical archive. [Telsang–Djouadi–Charalambous](https://arxiv.org/abs/2509.11013v1)

No numerical record, priority, external peer review, or proof-assistant
verification is claimed. Independent checks here mean separate derivations
or implementations within this research session.

## 8. Errata and reproducibility

Two Round 23 display errors were found and corrected in separate copies:
a missing plus sign in a source-distance bound, and a malformed fraction
command. The missing sign made the displayed formula false. Neither enters
the completed 0.14553414347 lower certificate. Original historical files
remain unchanged, and the errata receipt pins both versions.

The accompanying archive preserves the hash-pinned Round 23 dependency
archive and adds the Round 24 proofs, source code, coefficient vectors,
directed receipts, and decisive arrays. Its manifest is checked entry by
entry. Compiled libraries and downloaded literature copies are excluded.

The selected certificate and audit are:

- integration_round24/full_interactions/window4_semiconvex_final.json
- integration_round24/grouped_genie/independent_semiconvex_complete_audit.json

The main mathematical notes are in core_exact/, original_cells/,
point_grid/, full_interactions/, and tail_exact/ under integration_round24/.
The actual Chebyshev member and its independent well replay are in
chebyshev_member/ and root_audit/. Floating diagnostics are explicitly
marked and must not be treated as interval certificates.

**Remaining objective:** identify a feasible original policy whose cost
matches an unrestricted global lower certificate. The positive gap above
is still present. Neither an approximate finite-class theorem nor a
person-by-person fixed point closes that gap by itself.
