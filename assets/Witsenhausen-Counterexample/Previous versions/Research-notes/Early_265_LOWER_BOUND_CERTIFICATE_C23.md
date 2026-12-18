# Lower-bound certificate, Continuation23

NEW certificate summary, 13 November 2026. This is a new improvement and a
new standalone assembly. It is not a recreation of an earlier original file.
Unchanged historical inputs retain their exact bytes and provenance.

## a. Statement and exact rational

Let X have distribution N(0,25), let Z have distribution N(0,1) independently,
and let

\[
J^*=\inf_{T,h}\mathbb E\left[\frac{(T(X)-X)^2}{25}
 +(T(X)-h(T(X)+Z))^2\right],
\]

where the infimum ranges over all admissible measurable encoder/decoder pairs.
The new bound is

\[
J^*\ge L_{23}=\frac{5099905050461464605944394282268864033612910979058231898771}{31250000000000000000000000000000000000000000000000000000000}
=0.163196961614766867390220617032603649075613151329863420760672.
\]

This rational is the terminating decimal displayed above. The internal
certified rational L_cert is slightly larger. Its full numerator and
denominator are stored without decimal conversion in
`Accepted_Results_Continuation23.json`, field `global_lower_exact`, and in
`continuation23/native_improve/Fixed_Full_Packet_Join_Receipt.json`.
Integer arithmetic verifies L_cert>L_23 and the exact final formula below.

The retained upper bound is unchanged. No equality between the lower and
upper endpoints, exact optimizer, or unrestricted optimality certificate for
a particular policy is asserted. This lower bound does not restrict the
original policies to monotone, odd, staircase, finite-support or parametrized
forms. Infinite-cost policies satisfy the bound automatically. Exogenous
randomization cannot lower the deterministic infimum, by conditioning on all
random seeds and averaging their deterministic costs.

## b. Complete inequality chain and competitor classes

Paths beginning `foundation/` refer to the unchanged C20 lower package inside
`LowerBound_Only_C23.zip`. Its readable proof aliases and original hashes are
listed in `foundation/PROOF_MAP.json`. C23 files are in the update layer.
The old foundation certificate retains its historical endpoint. The following
new chain states exactly which steps are replaced.

1. **Unrestricted canonical optimizer.** Bayes completion, increasing
   quantile transport and attainment give
   \[
   J^*=\min_{\nu\in\mathcal P_2(\mathbb R)}
   \{W_2^2(N(0,25),\nu)/25+\operatorname{MMSE}(\nu)\}.
   \]
   Choose an attaining centered canonical encoder and its complete Bayes
   decoder, with J=J*. This reduction starts with all measurable pairs. It
   does not assume that competitors are monotone. Proof:
   `foundation/proofs/01_Model_Existence_And_Bellman.txt`, Sections 1-5.

2. **Exhaustive value split.** Put J_cap=41/250=0.164. The exact checker
   proves L_cert<J_cap<U_selected<U_0<0.167. If J>J_cap, the new lower
   bound follows immediately. Otherwise all inherited budget conditions
   hold. U_selected and U_0 are larger rational budgets here. Their
   feasibility as policy costs is unnecessary for this lower-only proof.
   Scope: every attained original optimizer, through both value cases.
   Proof: `continuation23/native_improve/Adjacent_Ternary_Original_Lower_Proof.txt`
   and `Full_Ternary_Original_Lower_Proof.txt`, Section 6, together with
   `foundation/proofs/20_NEW_Lower_Only_Dependency_Clarification.txt`, Section 1.
   The old cap 0.16319618 is not reused for the new claim.

3. **Uniform optimizer credit and score inequality.** Write r for the
   channel MMSE, S for the second moment of posterior variance, and
   epsilon=J-S. The complete score inequality and optimizer argument give
   \[
   r\ge\kappa S-c,\qquad
   \epsilon\ge e_0=9354053/10^{11},
   \]
   where kappa=20049813857700013/10^17 and
   c=1501453467025206192287/250000000000000000000000.
   The score inequality holds for every square-integrable channel input.
   The epsilon bound is used only for a canonical original optimizer under
   the stated budget. Proofs: `foundation/proofs/02_Optimizer_Entropy_Covariance.txt`,
   Sections 1-4, `03_Universal_Score_Line.txt`, Sections 1-3,
   `04_Score_ODE_And_Uniform_Slack.txt`, Sections 1-4,
   `05_Exact_Score_ODE_Integration.txt`, Section 1, and
   `22_NEW_Initial_Slack_Recheck.txt`.

4. **Complete lattice comparison with paid loss.** The inherited
   source-preserving OU construction uses eta=1/10 and
   delta=26123/200000000. Its complete Fourier, source and channel estimates
   supply lattice best responses approaching
   \[
   J_{\rm grid}\le(1+b)J+a-Q+o(1),\qquad
   Q=v\epsilon+h(r-\kappa S+c)\ge ve_0,
   \]
   with v=b-2(1-delta)delta>0 and h>0. All coefficients are exact rationals
   from the unchanged `Credit_Adapted_OU_Original_Lower_Certificate.json`.
   The o(1) is approaching-average selection and vanishes on taking the
   limit. It is not an unpaid numerical error. Scope: a comparison derived
   from every original optimizer in the low-value case, on the entire
   source and observation lines. Proofs: foundation proofs 06-09 and
   `18_Final_Credit_Adapted_Join.txt`, Sections 2-3 and 5. The stronger old
   cap-dependent effective credit is deliberately absent from this chain.

5. **Complete source relaxation and finite admission.** Source-hat
   interpolation, complete exterior allocations and the common-phase cone
   give
   \[
   J_{\rm grid}\ge \tfrac C2(D_{\rm fine}+D_{\rm mid})-e_{\rm src}+R_{\rm pkt},
   \qquad C=499959313869/500000000000.
   \]
   Scope: every low-cost complete lattice best response admitted by step 4.
   No symmetry or encoder-Lipschitz restriction is imposed. The source
   interpolation debt is explicit, and the residual hats fund packets only
   once. Proofs: `foundation/proofs/10_Complete_Source_Bridge.txt`,
   `11_Common_Phase_Cone.md`, `17_Residual_Source_Packets.txt`, Sections 1-7,
   and `21_NEW_Native_Semantics_Audit.txt`, Section 1.

6. **Unchanged global native target.** Complete dynamic programs, signed
   prices and exhaustive domain composition prove
   \[
   D_{\rm fine}\ge D,\qquad D_{\rm mid}\ge D,\qquad D=1027/6250.
   \]
   The scope includes all ordered assignments in both admitted root
   domains, every one of the 455 fine and 559 midpoint leaves and all their
   exceptions and residual branches. This is not a local minimum.
   Proofs: foundation proofs 12-16 and `21_NEW_Native_Semantics_Audit.txt`,
   Sections 2-7. C23 does not increase this native target.

7. **New global packet primitives.** For three unit source masses at
   x,x+s,x+2s, sorting the output actions and minimizing their common
   translation gives the uniform lower problem
   \[
   \inf_{d,e\ge0}\left\{\frac{(d-s)^2+(e-s)^2+(d+e-2s)^2}{75}
                         +R_3(d,e)\right\}.
   \]
   Here R_3 is the complete common-posterior risk for unit masses at
   -d,0,e. The adjacent bound R_3>=B(d)+B(e) is combined with the old
   half-pair bound. Complete interval covers verify all 18 adjacent
   primitives. Sixteen stronger full-posterior targets use 104,857,600
   coarse boxes, exact source quadratic minima and exhaustive refinement
   of every unresolved box. The risk integral over [-12,12] is a lower
   bound because its omitted tails are nonnegative. This claim covers
   all real actions and every measurable decoder for the specified packet.
   Proofs: `Adjacent_Ternary_Original_Lower_Proof.txt` and
   `Full_Ternary_Original_Lower_Proof.txt`, Sections 1-5, in
   `continuation23/native_improve/`. Independent complete implementations
   are documented in `continuation23/lower_audit/INDEPENDENT_C23_FULL_PACKET_AUDIT.md`.

8. **Exact resource feasibility and reward.** The fixed rational packing
   uses 176 positive packet masses. Exact arithmetic checks all 178 source
   capacities and yields
   \[
   R_{\rm new}=
   \frac{376317167967741786942859453700238157}
        {36028797018963968000000000000000000000000}.
   \]
   It replaces the old residual reward, rather than adding a second use of
   the same source mass. Therefore
   \[
   J_{\rm grid}\ge G_{\rm new}:=CD-e_{\rm src}+R_{\rm new}.
   \]
   Scope: all complete lattice comparisons of step 4. Proof:
   `Full_Ternary_Original_Lower_Proof.txt`, Section 6, and the inherited
   packet superadditivity proof. `verify_full_packet_join.py` and
   `check_independent_full_packet_join.py` verify the resource allocation.
   Packing optimality is neither asserted nor required.

9. **Exact final join.** Combining steps 4 and 8, taking the selection
   limit, and using step 3 gives
   \[
   G_{\rm new}\le(1+b)J+a-Q,
   \qquad J^*=J\ge\frac{G_{\rm new}-a+ve_0}{1+b}
   =L_{\rm cert}>L_{23}.
   \]
   Step 2 covers the complementary case. Step 1 transfers the conclusion
   to the original infimum over all admissible policies. All displayed
   joins and rational comparisons are checked exactly. Proof:
   `Full_Ternary_Original_Lower_Proof.txt`, Section 6, and the two exact
   full-packet join receipts.

## c. Finite reductions and their losses

There is no lossless finite parametrization of the original optimizer here.
The OU/lattice comparison pays its full rounding and channel costs. The
source relaxation pays interpolation debt and retains exterior source mass.
The cone then admits all relevant finite source assignments. Each native
phase has 88 nodes in eight fibres. Its 801-label system includes exterior
labels at the admission stage, which the proved cone excludes for retained
nodes. Complete source-tail measures remain covered separately.

The new packet calculation is itself a lower relaxation. It ranges over
all continuous action gaps. For gaps outside [0,10]^2 its exact quadratic
source cost suffices. Every point inside that square belongs to a checked
closed box or one of its two checked refinement children. Nonnegative
observation-tail risk can be discarded for a lower bound. No finite-noise
or finite-action restriction is silently imposed on original competitors.

## d. Global certification and solver use

The foundation retains exact order dynamic programs, complete finite-tree
coverage, interval-wide score extrema, complete packet action covers and
fixed rational channel/price certificates. Its certificate section d gives
the full optimization ledger and precise proof locations.

The new adjacent packet check covers 117,964,800 continuous boxes. The new
full-posterior check covers 104,857,600 coarse boxes and all required
refinement descendants, with zero unresolved boxes. Each source-box
quadratic is minimized exactly at its stationary point or clipped edge
stationary points. Each accepted channel value is a lower endpoint for
the entire two-parameter box, not its midpoint. Failure to establish a
target forces subdivision or failure of the checker.

A floating linear program proposed a packing. Its fixed rational output
is verified without calling that optimizer. No local solver, multistart
minimum or convergence flag certifies any global minimum in this chain.
The separate upper-policy exploration and coarse seven-action search are
not premises of this lower bound.

## e. Arithmetic and replay

| Component | Accepted arithmetic |
|---|---|
| Source capacities, packet resources and final affine join | Python exact integers and Fraction |
| Adjacent packet cheap gates | Audited NumPy outward binary64 intervals with nextafter, using the unchanged enclosed binary table |
| Independent adjacent cover | Exact dyadic arithmetic and checked C++ 128-bit integer operations |
| Full posterior box integrals | python-flint 0.9.0 Arb/Acb, 128-bit producer and separate 160-bit implementation, with exact endpoint comparisons |
| Source-box global quadratic minimum | Exact rational enumeration of all interior and edge candidates |
| Unchanged foundation | Arb/Acb, MPFR, exact integer/rational arithmetic and audited binary64 primitives, as specified in its certificate section e |
| Hashes and packaging | SHA-256 establishes byte identity, not mathematical correctness |

The reviewer command is

```sh
python3 verify_update.py --workdir NEWDIR --trace-inputs
```

It runs the complete 35-task foundation before the fresh update checks and
exact interface bindings. NEWDIR must not exist. The package README states
dependencies, expected final output and runtime. Supplied acceptance evidence
records the fresh foundation phase and fresh update phase separately, because
the foundation replay was started while the update was being finalized.
It does not claim that this staged acceptance was originally launched by the
one-command wrapper. Every required numerical checker is freshly executed.

## f. Earlier crossing above 0.16

The first documented crossing in the recovered consecutive September reports
was Round 39 on 20 September 2026. It introduced exact order min-marginal
threshold potentials coupling eight fibre problems over 88 ordered
coordinates, with an exact ordered-master subtraction and complete domain
cover. The recovered 17 August report's bound 0.1250713338665834 used a
different six-rank genie grouping to strengthen conditional risk.

Those are provenance statements from unchanged reports, not fresh replays
of the historical August and September claims. C23's improvement retains
the present native target and strengthens unused-source packet rewards by
retaining their common posterior. It also uses the uniform optimizer credit
so the new value cap is justified without the old capped bootstrap.

## g. Assumptions and limits

The exact model is independent Gaussian source/noise with the parameters
above. The analytic reductions remain written mathematical proofs. They
are not encoded in a proof assistant. The computational trust boundary
includes Python integers/Fraction, NumPy, GMP, MPFR, Arb/Acb, the compiler
and execution environment. The outward binary64 backend assumes IEEE-754
nearest rounding, correct nextafter/ldexp/square root and gradual underflow,
with the supplied startup check. These assumptions are not described as none.

Floating proposal optimization is not a proof premise. No unverified
mathematical or numerical subclaim was identified in the scoped internal
reviews. The separate fresh foundation and update replay records must pass.
An internal separate implementation is not external human peer review.
Neither original exact optimizer goal is solved.

**Honesty classification: (i)** L_23 is proved for all admissible policies by
the supplied analytic argument and machine-checkable numerical certificate,
subject to the stated assumptions. It is a computer-assisted proof, not a
proof-assistant formalization, restricted-policy bound or numerical estimate.
