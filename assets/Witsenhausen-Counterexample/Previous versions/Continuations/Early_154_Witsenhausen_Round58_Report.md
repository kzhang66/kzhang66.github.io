# Witsenhausen continuation — Round58

2026-09-28 UTC. This continues the complete Round57 record and preserves
the original canonical formulation and both requested exact objectives.

**Neither exact objective is established by this continuation:**

1. A practical exact finite-coordinate class containing an unrestricted
   global optimizer.
2. An identified exact unrestricted optimizer with a valid comparison
   against every admissible competitor.

The most useful new result is a substantially smaller, fully specified
**approximation** class: 601 freely positioned actions in [-155,155]
approximate the unrestricted optimum within 0.0001. The stronger retained
original-optimizer bounds reduce this to 531 actions in [-151,151]. A new
common-decoder calculation avoids enumerating all mass-simplex vertices
and also covers continuous action positions. Its complete global branch
cover remains uncomputed. The tail work now has explicit binary curvature
constants and a scalar carrier domain; it still lacks the quantitative
full-decoder contraction and an original-optimizer entrance certificate.

The exact retained numerical ledger is unchanged. With

    X~N(0,25), Z~N(0,1), K=1/25,
    J(T)=K E(T(X)-X)^2+mmse(T(X)|T(X)+Z),

its endpoints are

\[
L=\frac{32652467450645350844710339}{201326592000000000000000000},
\qquad
U=\frac{2294162761067218230761764237}{13743895347200000000000000000}.
\]

In outward decimal form,

\[
0.16218656028631007097517619033654530<J^*
<0.16692231009563098128723244277352933.
\]

The upper policy is the same exact 292-piece encoder retained in Round56.
Its full source and observation tails remain included. The lower ledger
retains its historical directed-table and source-transfer premises; this
round does not claim to have reproved every historical primitive.

## 1. A compact approximation with 601 or 531 free actions

The key construction is in
`round58/transfer/Source_Action_Sum_Atomic_Approximation.md` and
`Compact_Atomic_Parameter_Domain.md`.

Let U be an original optimal action and put W=X+U. Partition the source
space by a finite quantizer of W. Within each cell, temporarily resample U
independently of X using its original conditional law. This preserves the
entire action distribution, and therefore preserves its actual common
Bayes decoder and MMSE. Its effort increase is exactly

\[
2K\mathbb E\operatorname{Cov}(X,U\mid C)
\le \frac K2\mathbb E\operatorname{Var}(X+U\mid C).
\]

Freeze that decoder and choose one minimizing deterministic action per
cell. The conditional cost is continuous and coercive, so the minimum
exists and does no worse than the randomized conditional average.
Rematching and monotone Gaussian transport can only improve the result.
Thus an N-cell quantizer q supplies

\[
0\le A_N-J^*\le\frac K2\mathbb E[W-q(W)]^2,
\]

where A_N minimizes over all laws with at most N freely positioned atoms.
The proof's cells can depend on the unknown optimizer: they establish
existence, while the resulting search coordinates are explicitly all
ordered positions and all masses. No unknown partition enters the search
definition, and no cell label is revealed to the decoder.

The hyperbolic quantizer uses exact parameters a=34/5 and
M tau=3021/1000, with range a sinh(M tau), about69.57434. The core error
is bounded by `[exp(tau/2)-1]^2(a^2+E W^2)`. Both complete Gaussian source
tails are charged through an exact normal overshoot formula.

| Version | Actions | Compact action interval | Certified debt upper |
|---|---:|---|---:|
| Basic original moment/envelope bounds | 601 | [-155,155] | 0.0000995655412369 |
| Retained original phase/scaling bounds | 531 | [-151,151] | 0.0000998110523597 |

The basic version uses the elementary pointwise envelope
`|U-X|^2<=X^2+50`; it does not silently rely on the sharper phase-dependent
constant30. The compact action caps follow from complete Gaussian cell
means and the same frozen-decoder comparison. Zero masses, coincident
actions and asymmetric laws are included. The compact parameter dimensions
are at most1201 and1061, with an explicit continuous objective modulus.

Directed MPFR checks at192 and256bits give the same outward endpoints.
Independent review checked resampling, measurable cell selection,
coercivity, source-tail means, compact action caps and the direction of
the lower transfer. A certified lower bound L_N for the full compact
problem would imply `J*>=L_N-D`. The finite problem has not been globally
solved here.

General finite epsilon approximation is already in Saldi–Yuksel–Linder.
The conditional-resampling mechanism also has a retained R45 predecessor.
The present contribution is the source-action-sum quantizer and its
explicit cardinality, compact domain and certified debt, not a claim that
finite approximation itself is new or exact containment.

## 2. A common-decoder calculation that avoids exponential mass vertices

`round58/common_decoder/Posterior_Box_Common_Decoder_Oracle.md` keeps one
common action law at every observation node. For its output density p,
first moment n and second moment s, prescribe posterior intervals
`l_k<=n(y_k)/p(y_k)<=u_k`. These are affine constraints on that same law.
The valid secant is

\[
s-\frac{n^2}{p}\ge s-(l+u)n+lu\,p.
\]

Nonnegative multipliers for the posterior constraints reduce a branch
lower bound to

\[
\mathbb E_X\inf_{v\in\mathcal A}
\{K(v-X)^2+q(v)\}-E_Q,
\]

where q is an explicit Gaussian-kernel sum and E_Q is a complete-line
quadrature allowance. For M ordered action values, the scalar separation
is the lower envelope of M affine lines, followed by exact full-Gaussian
source integration. Its envelope step takes O(M), rather than enumerating
2^(M-1) mass vertices.

The same dual holds for the entire continuous action interval. The new
curvature correction makes this useful: if `V(v)=Kv^2+q(v)` has
`V''<=M_i` on an interval of width delta_i, its chord minus
`max(M_i,0)delta_i^2/8` lies below V. Lower the adjacent grid potentials
by the required errors and reuse the Gaussian line envelope. This bound
is uniform in X because the source-dependent term is linear in v.
It covers all intermediate action positions, not just the grid.

The compact approximation above also proves

    J* <= J_[−151,151] <= A_(531,151) <= J*+D531.

Therefore a complete lower certificate for **all bounded action laws**
can subtract D531 directly; it need not enumerate the531-atom positions
or introduce another clipping debt.

A separate universal localization lemma proves that keeping only action
contributions with `|u-y|<=6` in each unnormalized risk integrand loses
less than `3*10^-7`. All overlapping windows must use the same masses.
Independent window optimizations are not justified by this lemma.

Independent audits checked the dual signs, full tails, secant error,
continuous-action curvature correction and localization proof. Twelve
independent lower-envelope cases agree with adaptive Gaussian integration
to below2e-12. These checks validate the calculation, not a complete
canonical lower bound.

The actual screens are explicitly local and floating. A26001-action
incumbent-posterior neighborhood had a separation step of about0.08s;
width0.01 gave a local dual screen about0.16689968249. Other posterior
branches were not excluded. In the retained0.1648 conditional domain,
four transition posterior widths are about3.8–4.9. A naive width0.1 split
of just these four coordinates already has3,843,168 boxes. This is a
diagnostic of the missing cover, not a complexity lower bound. A cheaper
independent-row posterior envelope was evaluated and was too loose.

## 3. Finite-amplitude asymmetric mass comparison

For a symmetric reference law mu0 and an antisymmetric signed direction
nu, consider every feasible `mu_t=mu0+t nu`, including endpoints where a
whole band disappears. Parity cancels the linear frozen-cost term without
assuming that the reference is stationary. The exact comparison is

    J(mu_t)-J(mu0)=E(t)-B(t),

with the complete nonlinear Gaussian transport energy E and the actual
competing-density Bayes regret B.

For `H(s)=-sigma phi(Phi^-1(s))`, H'' is convex because
`H''''=sigma(1+2z^2)/phi(z)^3>0`. Pairing reflected action locations gives
a full-amplitude transport lower bound `E(t)>=A t^2`. Pairing reflected
observations proves `B(t)/t^2` is nondecreasing in |t|, so its full
endpoint controls all intermediate amplitudes. This special symmetry
path does not invalidate the retained counterexamples to freezing
transport weights for arbitrary competitors.

An exact rational certificate is instantiated for the mirrored bands near
actions±6.5 of an explicitly symmetrized near-canonical reference. If w is
their common reference mass and `|t|<=w`, it proves

\[
J(\mu_t)-J(\mu_0)
\ge\frac{91174}{66125}t^2>t^2\quad(t\ne0).
\]

It includes complete band extinction and the full common Bayes decoder.
The strengthened certificate also allows this same one-parameter family
to be translated optimally back to zero mean. After charging the exact
translation gain, the cost difference is still strictly greater than
`t^2/50` for every nonzero admissible t. Its proof uses the retained
clipped-noise total-variation estimate and separately bounded rare switch
mismatches; this is not a comparison against all centered laws.
It is a restricted comparison: other band shapes, action positions,
support changes and tail changes remain outside it. The seven separate
mirrored-pair diagnostics and coupled numerical searches are not a
seven-dimensional certificate. Imposing zero mean in the coupled screen
did not remove its dominant local mode; this attempted shortcut is also
recorded.

## 4. Explicit scalar tail construction, with the remaining gate stated

The new binary estimates include complete logistic moments and, throughout
the stated whole-band domain, with Xi=Delta^2 s phi(s),

    26/25+Xi/6 <= D_bin <=26/25+Xi,
    |D_bin'|/D_bin<=15d,   |D_bin''|/D_bin<=30d^2.

They control the rare connector as well as the main conditional core.
Negative logistic-width parameter eta remains excluded.

The scalar carrier now has an explicit invariant domain: starting scale
at least2000 and consecutive ratios in `[100/93,25/23]`. The complete
binary Euler/Maxwell step is unique on its specified branch; the exact
Gaussian-survival recurrence has ratio derivative below1/2. Explicit
ratio convergence bounds replace some previously unspecified remainder
terms. These are statements about the independent scalar reference.

Further checked inputs give complete tilted binary-profile moments through
order12, explicit arbitrary-head suppression and geometric component-row
sums. For centered, unit-Lipschitz fixed-source transport directions of a
single component, actual likelihood and posterior-mean derivatives through
parameter order2 are now bounded explicitly at the reference law, within
`|y-EU|<=a/40`. Their conservative small-
response threshold is one million. These component bounds do not include
hazard/cut variations, neighboring mean translations, or the full mixed
decoder; they are not a whole-tail contraction certificate.

They do not prove that an original optimizer enters this domain at2000,
nor that the actual complete-decoder correction contracts there. Still
required are uniformly quantified first and mixed second parameter
derivatives of the full risk, complete component sums, cut elimination,
Green normalization, a self-mapping defect bound and a tail-CDF response
constant over every admitted core. An arbitrary huge cutoff cannot
replace those inequalities.

The foundations review substantively rederived the earlier contact,
escape, cell-collapse and full-band arguments. No fatal error was found
in the audited chain, but later conditional phase/operator premises are
not thereby removed. Unbounded actions and absence of flat source
intervals have a separate short original first-response proof and a
primary-literature basis. A bounded or finite-atomic class cannot contain
an exact unrestricted optimizer.

## 5. Better compact coordinates and a limit of the fixed-projection route

A moment-preserving repair and a sharper Jensen output-density bound reduce
the sufficient bounded-action low-coordinate counts:

| Action radius B | Round57 count | Round58 count |
|---:|---:|---:|
| 50 | 22969 | 6557 |
| 61 | 34057 | 9430 |
| 100 | 90919 | 23832 |

These remain exact **bounded-action** containment results. The variable-tail
extension explicitly retains its extra Gaussian-CDF response constant and
large exponential factor; the table is not a dimension certificate for the
unrestricted problem.

A separate obstruction proves that one fixed linear projection cannot
achieve a uniformly small CDF-to-risk-derivative remainder with only O(B)
coordinates, even throughout a strict cost sublevel. The root supplied an
exact radius21 baseline with certified full cost below0.167; using it,
for a remainder Lipschitz target L=1, the required ranks are at least
20, 556, 3,348 and25,219 at radii50,100,200 and500. The asymptotic lower
scale is quadratic. This does not rule out
nonlinear or adaptive coordinates, other norms, or a better analysis of
the actual potential-to-law response.

## 6. Literature, preservation and the remaining exact obligations

The complete Round52 strategy map and Round57 literature checks remain
selected. The targeted primary-source refresh in
`round58/root/Primary_Literature_Continuity.md` distinguishes the2011
regularity theorem, known finite approximation, the checked Zhu version
and ancillary parameters, and the Tseng–Tang reproduction and noise-tail
scope. No unchecked published number is promoted to the canonical ledger.
The clipped-noise total-variation MMSE argument encountered again in this
round is already present in the retained Round25–27 work and is not new.

Every one of the3928 predecessor archive members is retained byte for
byte. New source, proofs, independent audits, directed receipts and
unsuccessful numerical diagnostics are separately bound. Hashes verify
the retained evidence; they are not formal proofs of its mathematics.

To resolve the first exact goal, the independent full-tail evaluator still
needs effective uniform constants, original entry and a practical complete
finite parameter domain. To resolve the second, an exact candidate and a
comparison covering every asymmetric, support-changing and tail-changing
competitor are still required. The finite approximation, scalar carrier,
posterior-neighborhood calculations and restricted mass certificate do not
fill those remaining steps.
