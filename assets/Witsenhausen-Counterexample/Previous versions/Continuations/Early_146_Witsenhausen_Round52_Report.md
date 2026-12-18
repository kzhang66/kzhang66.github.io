# Witsenhausen continuation: Round52

Canonical normalization: \(X\sim N(0,25)\), \(Z\sim N(0,1)\),

\[
J(T)=\frac1{25}\mathbb E(T(X)-X)^2+
      \operatorname{mmse}(T(X)\mid T(X)+Z).
\]

This round preserves the original noncompact problem, asymmetric competitors,
changes of support, and both complete tails. It does not impose symmetry or
optimality conditions on the separate-decoder relaxation.

## Status of the two requested goals

Neither a **practical exact optimizer-containing class** nor an **identified
unrestricted exact global optimizer** is supplied by this round. The new work
does establish a global common-decoder strengthening of the lower-bound method,
rather than another calculation restricted to a selected assignment. It also
improves original-tail entry and finite-reconstruction constants. A theoretical
finite class with an astronomical dimension does not meet the practical goal.

The final numerical and structural ledger follows. All later claims retain
the inherited premises explicitly identified below.

The accepted original-problem bracket is

\[
\boxed{\frac{486405654480063301}{3000000000000000000}
\leq J^*\leq
\frac{166922310095798897}{1000000000000000000}.}
\]

Thus \(0.16213521816002110<J^*\leq0.166922310095798897\).
The remaining gap is exactly
\(1436127580733339/300000000000000000\), approximately
\(0.004787091935777797\). The lower bound improves Round51 by approximately
\(4.939901157995211\times10^{-5}\); the upper bound is inherited unchanged.

| Result | Verified scope |
|---|---|
| Complete comparison cover | All 1,014 inherited domains retained |
| New strengthened domains | 99: 87 pair cost duals and 12 full-bin cost duals |
| Independent raw replay | All 99 passed; 6,518 integer DP calls |
| Independent rational dual replay | All 99 passed |
| Fine and midpoint phase floors | Both exactly \(3267/20000=0.16335\) |
| Exact reconstruction interface | \(A=e^{6000}\), formal dimension below \(e^{12022}\), conditional on inherited construction lemmas |
| Practical exact class | Unresolved |
| Identified exact unrestricted optimizer | Unresolved |

The parent join of independent receipts is
`round52/Independent_Joint_Complete_Cover_Audit.json`. Its scope inherits the
historical directed risk kernels, complete-cover premises, and original
rounding theorem; it is not a fresh formal proof of the entire historical chain.
The new original-to-proxy common-risk argument and its source-hat arithmetic
have their own proofs and independent replay.

The frozen cover SHA256 is
`2f4d55a7bc194eb54ae2df8dae4c87435b72f8687eb873f52ade75910a485de4`.
The selected 99-certificate manifest SHA256 is
`5caa45f19808132b8d1d5f2fb9ca047e7dc5793baf5eb6dc73786643750180b5`.

## 1. Common decoder information now enters the complete cover

The old model let each fibre use its own decoder. If complete fibre laws are
\(\nu_f\), their unnormalized Bayes risks satisfy the exact identity

\[
R\Bigl(\sum_f\nu_f\Bigr)=\sum_fR(\nu_f)+D,
\qquad
D=\int\min_b\sum_f p_f(y)(h_f(y)-b)^2\,dy.
\]

The earlier fixed-assignment correction showed this loss could be appreciable,
but did not bound \(D\) uniformly over every competing assignment. Unconditional
action boxes often made all posterior intervals overlap, giving zero.

The new certificate restricts posterior calculations to assignments whose
existing finite-model cost is low enough to threaten a target. Write its
signed integer surrogate as

\[
E(a)=\sum_fF_f(a_f)-Q(a),\quad Q(a)\leq q,
\quad v_f\leq\inf F_f,
\quad L=\sum_fv_f-q.
\]

On \(E(a)\leq B\), each fibre necessarily has
\(F_f\leq v_f+(B-L)\). A likelihood or centered posterior-moment feature
\(G_f\) can therefore be bounded by the same exact dynamic program:

\[
G_f\leq\lambda[v_f+(B-L)]-
        \min_{a_f}\{\lambda F_f(a_f)-G_f(a_f)\},
\qquad \lambda\geq0.
\]

This uses a valid Lagrange inequality, not a minimax exchange. Directed Gaussian
features and integer arithmetic make each accepted oracle result exact. The
existing order, risk-window and tail factors remain in the minimization.

Posterior separation and positive likelihood floors on an observation interval

\[
h_h\geq H_h>H_l\geq h_l,\qquad p_h\geq\ell_h>0,
\quad p_l\geq\ell_l>0
\]

give a correction at least

\[
|I|\frac{\ell_h\ell_l}{\ell_h+\ell_l}(H_h-H_l)^2.
\]

Disjoint intervals can be added. Assignments outside the cost sublevel are
already above the target. The active and inactive cases together certify the
entire original cover region.

An additional exact exclusion DP strengthens tail anchors on the active set.
For example, if every assignment with the first action above a proposed
negative anchor exceeds the fibre budget, the complete negative source-tail
action measure of the grid-response encoder lies below that anchor by
monotonicity. This neither deletes nor truncates the tail, and it does not
assert the same pointwise anchor for the original unrounded optimizer. Exterior action labels likewise retain their entire half-lines.

For a difficult endpoint, the stronger probe propagates its ordering
consequence to **all 88 nodes in the phase**, recomputes all eight fibre
minima and the restricted order maximum, and excludes the event if that
whole-phase lower bound exceeds the target. This resolved a case where
the single-fibre probe allowed a misleading central tail location.

The mathematical mechanism is in
`round52/global/Cost_Conditioned_Common_Decoder_Oracle.md`; producer and
independent replay are in `round52/common_decoder/` and
`round52/common_decoder_audit/`.

## 2. Why the correction transfers to the original problem

Atomic proxy masses are not submeasures of the original nonatomic law. The
transfer instead works before minimizing over a decoder. For the grid-restricted
first-response value \(g\), \(g(x)-Kx^2\) is concave. Its source-hat inequality
retains a **single fixed decoder** on all sample actions and the two unchanged
source tails. Only after this inequality is integrated do we minimize over the
decoder of the combined proxy law.

The independent rational replay checks all 176 retained hat-mass inequalities,
both source cutoffs, the source debt, and the complete allocation of each tail
among the 16 fibres. The same augmented fibre laws support both the inherited
tail prices and the new between-fibre correction. A core-only correction would
not justify retaining those old tail prices.

The constants remain

\[
C=\frac{499959313869}{500000000000},\quad
D_{\rm source}=\frac{161834883}{10^{12}},\quad
D_{\rm round}=\frac{3118964393943599}{3\cdot10^{18}}.
\]

Independent phase targets \(t_0,t_1\) therefore imply

\[
J^*\geq\frac C2(t_0+t_1)-D_{\rm source}-D_{\rm round}.
\]

No Cartesian product of the two phase covers is required: the full decoder
deficit is at least the sum of their within-phase deficits. See
`round52/global/Original_To_Proxy_Common_Risk_Audit.md` and its exact receipt.

## 3. A stronger shared-budget certificate

In this section, divide all integer cost surrogates from Section 1 by
\(S=2^{40}\). Thus \(E,F_f,v_f,L_{\rm raw},\epsilon_f,\Delta\) are in
phase-cost units, the same units as the decoder deficit \(D\).

The excess fibre costs \(\epsilon_f\geq0\) share one budget
\(\sum_f\epsilon_f\leq\Delta\). If panel \(j\) has affine mean-gap bound
\(g_j-\sum_fa_{jf}\epsilon_f\) and pair weight \(w_j\), then any nonnegative
rational numbers \(t_j\) give

\[
D\geq\sum_jt_jg_j-\sum_j\frac{t_j^2}{4w_j}
       -\Delta\max_f\sum_ja_{jf}t_j.
\]

A numerical quadratic program only proposes the multipliers. Their final
inequality is checked with rational arithmetic. Larger-target reuse also
rechecks every cost-dependent tail-anchor exclusion; density-floor adjustment
alone is insufficient. The dual is in `round52/global/shared_slack_dual.py`
and its proof and parent audit. Its exploratory targets are separate from the
accepted complete-cover ledger.

The stronger version retains the cost paid by the altered fibres:

\[
E+D\geq L_{\rm raw}+\sum_jt_jg_j-\sum_j\frac{t_j^2}{4w_j}
 -\Delta\max\left\{0,\max_f\sum_ja_{jf}t_j-1\right\}.
\]

That change matters computationally: several regions pass only after this
cost payment is retained. It is a joint cost increment, not a standalone
MMSE correction that may be added again elsewhere. A further full-bin version
allows all eight fibre multipliers to balance within a common observation
interval. Same-bin disjoint-pair records are also valid, while overlapping
records that spend the same fibre risk twice are rejected.

## 4. Stronger original-optimizer structure and reconstruction gates

The original contact-envelope theorem now uses \(M_{\rm contact}=200\):

\[
Ku^2\leq C_{\rm contact}(u)
 \leq K\frac{5007}{5000}(u^2+200^2).
\]

It follows that both one-sided encoder values satisfy

\[
|T(x)-x|\leq
\sqrt{\frac7{5007}x^2+\frac{5007}{5000}200^2},
\]

and hence \(0.96<T(x)/x<1.04\) for \(|x|\geq20000\). The same occupied-risk
constant previously available only at scale \(10^8\) holds there. This is an
original-global-optimizer statement; it is not imposed on genie minimizers.

The improvement retains a positive \(AM^2\) term in the shifted quadratic
envelope argument and uses a smaller, explicitly justified finite-noise
separator. The nonattained-supremum case retains the direct penalized-maximum
proof. Exact scalar checks and an independent audit accompany the theorem.

The contact scale \(20000\) is **not** the onset of full exact tail
reconstruction. The latter also requires original branch entry, full-band
control, core moments, connectors, boundary charts and operator contraction.
The separately audited original connected-band propagation now starts at
\(b\geq e^{420}\). The preferred exact reconstruction interface is

\[
A=e^{6000},\quad E=e^{1000},\quad R=10000,\quad M=100A,
\]

giving the inherited exact finite-coordinate family the bound

\[
n+13<e^{12022},\qquad n=1+\lceil40000(M+64)^2\rceil.
\]

The quantitative interface passed 19 main checks and 17 independent checks,
with 43 hashed dependencies. In the common reference chart the map stays
below radius 9061 and the original object below 6001, both inside the chosen
radius 10000. All finite-family claims retain the inherited full-construction
and kernel lemmas; this round is not a fresh formal verification of every
historical lemma. The class size remains entirely impractical. The former
\(e^{10^9}\) onset, the reviewed fallback \(e^{20000}\), and the preferred
\(e^{6000}\) onset are distinguished in the saved scope note.

## 5. Original necessary conditions: valid transfers and an explicit limit

For a bounded source score \(s\) and complete encoders on the same source,
define

\[
C_s(T)=\mathbb E\operatorname{Cov}(T(X),s(X)\mid T(X)+Z)^2.
\]

The new, independently checked rounding-transfer theorem is

\[
\|T-Q\|_\infty\leq\delta
\ \Longrightarrow\
|\sqrt{C_s(T)}-\sqrt{C_s(Q)}|
\leq\frac{\sqrt{99}}4\operatorname{osc}(s)\delta.
\]

Together with explicit source-warp geometric errors, it transfers the original
second-variation inequality to genuinely nearby complete rounded encoders.
All scored-core calculations still retain the full decoder and likelihood,
including the unknown tails.

For an original global optimizer, a true source partition also obeys

\[
D\geq\frac{K\|d\|_1^2}{\bar\Gamma-1},\qquad
d_f=\mathbb E[(X-U)1_{\{F=f\}}].
\]

The saved proxy witness would formally produce about \(7.44\cdot10^{-5}\)
from this expression. That number is **not certified for the original
problem**: the source-hat transfer controls scalar cost, not the required
partition-moment coupling. It is not added to the bound.

The translation-null audit also corrects an earlier scope overstatement. The
bounded whole-line operator is established for original global optimizers via
the warp inequality, not automatically for every person-by-person candidate.
Rounded atomic encoders do not possess the same Radon–Nikodym null direction.
These results and limitations are in `round52/warp/`.

## 6. Literature connection with an exact, limited conclusion

Gaussian oscillation and real exponential-polynomial zero counting give a
finite first-response theorem for a frozen proxy decoder. For

\[
h(y)=\alpha y+\frac{A'(y)}{A(y)},\qquad
A(y)=\sum_{i=1}^n c_i e^{\lambda_i y},\quad c_i>0,
\]

the scalar frozen-decoder encoder objective has at most \(m_3\) local minima,
where \(m_3\) is the number of distinct triple sums of its exponential rates.
Thus \(m_3\leq\binom{n+2}{3}\). For \(N\) consecutive arithmetic-progression
sites, the sharper count is \(3N-2\). Every global minimizing action is in

\[
|u-x|\leq\sqrt{x^2+
 (|\alpha|+\max_i|\lambda_i|)^2/K}.
\]

This includes finite atomic Bayes decoders and equal-variance Gaussian-mixture
Bayes decoders, the latter with nonatomic priors. It supplies neither a complete
root-isolation certificate by itself nor a theorem placing every original
decoder in this proxy family.

The primary analytic sources are Dytso–Yagli–Poor–Shamai,
[1901.03264v4](https://arxiv.org/pdf/1901.03264v4), and Barletta–Dytso,
[2609.10039v1](https://arxiv.org/html/2609.10039v1). Capacity-specific finite
support, symmetry and KKT sufficiency are not imported into Witsenhausen.
The direct proof and independent review are included.

`round52/literature/Preserved_Strategy_Map.md` consolidates 29 main routes and
the applicable literature restrictions. It records prior unsuccessful routes
instead of presenting them as new, including the stronger Round43 likelihood
ceiling, old symmetry limitations and the withdrawn incorrect theorem.

## 7. What remains necessary for the requested solutions

An exact practical class still needs a small, universally justified core and
tail entry region, followed by a complete reconstruction on that region. The
new theoretical cutoff reductions do not establish entry at 30, 100 or 300.

An exact global solution still needs an unrestricted comparison selecting an
actual policy, with all rival heads, masses, asymmetries and support changes
covered. A sharper lower bound, a local fixed point, a frozen-proxy response
theorem, or a small conditional tail problem does not supply that selection.

The current continuation narrows concrete obstacles and preserves reproducible
proofs and certificates. It does not label either requested goal as solved.

## 8. Reproduction and preservation

Extract the accompanying Round52 archive into one directory. It includes the
compact Round51 predecessor material at `round51/` and all new proof text,
certificate inputs, source snapshots, independent receipts and scripts at
`round52/`. The archive's internal content manifest binds each included file.
The authoritative 347 MB Round50 archive is referenced by hash, not duplicated.

Use Python 3.11 or later, NumPy, SciPy and a C++17 compiler. From the extracted
root, restore the historical numerical inputs:

```sh
python round52/common_decoder/extract_round52_inputs.py /path/to/Witsenhausen_Round50_Proofs_and_Code.zip
```

The extractor verifies SHA256
`9267d00f747fd6b0643abc5e4337efe566a3422927a66926dccce7c5e027bf42`
and restores all 104 specified inputs, including the 76 older base witnesses.
No network retrieval is performed.

The saved certificates can be replayed without rerunning numerical searches:

```sh
python round52/common_decoder/replay_selected_cost_duals.py
python round52/common_decoder_audit/audit_parallel_stage.py round52/common_decoder/stage_16335 --manifest round52/common_decoder/stage_16335/Final_99_Selected_Manifest.json --checker v4 --workers 4
python round52/global/check_source_hat_bridge_exact.py
python round52/check_joint_cover_independent.py
```

The independent auditors use separately reconstructed Gaussian enclosures and
exact rational dual arithmetic. The final command joins the input hashes,
retains every old domain, verifies the original transfer and writes the exact
bound ledger. The archived receipts already record successful replays.
`round52/common_decoder/README.md` supplies further detail and the optional
aggregation command. The containment folder separately records the 19 main
and 17 independent onset/interface checks and all 43 hashed dependencies.

Historical checks, exploratory targets, failed probes and isolated higher
pilots are retained with their original scope. In particular, a successful
single-leaf target of 0.1634 does not upgrade the complete-cover floor of
0.16335. The untransferred source-partition diagnostic is never included in
the accepted numerical ledger.
