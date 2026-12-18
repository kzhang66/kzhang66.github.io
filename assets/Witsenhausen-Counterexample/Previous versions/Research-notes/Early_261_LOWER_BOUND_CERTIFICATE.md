# Lower-bound certificate for Witsenhausen's problem

**NEW certificate summary, 12 November 2026.** Historical proof and input files are copied unchanged. Recovered originals are identified by their source archive and SHA-256. New audit code is labeled **NEW**, and newly executed outputs are labeled **REGENERATED**. This is a computer-assisted proof package, not a proof-assistant formalization or external peer review.

Verification status: **PASS — all 35 standalone tasks completed in a fresh directory, including 2,183 final binding checks.** Measured runtime: **1,066.17 seconds (17 minutes 46 seconds)**. The accepted runner, input manifest, and check plan remained unchanged throughout the run.

## a. Statement and exact value

Let $X\sim N(0,25)$ and $Z\sim N(0,1)$ be independent. For deterministic Borel-measurable encoders $T:\mathbb R\to\mathbb R$ and decoders $h:\mathbb R\to\mathbb R$, define

\[
J^*=\inf_{T,h}\mathbb E\!\left[\frac{(T(X)-X)^2}{25}
 +(T(X)-h(T(X)+Z))^2\right].
\]

The statement proved is $J^*\ge L$, where the exact terminating decimal requested by the reviewer is

\[
L=\frac{40799041845759053811339754504156148418121137097163097007177}
{250000000000000000000000000000000000000000000000000000000000}
=0.163196167383036215245359018016624593672484548388652388028708.
\]

This is **not identical** to the slightly larger internal rational $L_{\rm cert}$. The separately linked original accepted-results JSON stores $L_{\rm cert}$ in `global_lower_exact` and the retained upper endpoint in `global_upper_exact`. Inside this package, the unchanged `continuation8/global/Credit_Adapted_OU_Original_Lower_Certificate.json` supplies the same exact lower rational and every coefficient defining

\[
L_{\rm cert}=\frac{G-a+v d_{\rm eff}}{1+b}>L.
\]

Its numerator and denominator each have 1,021 digits. They are supplied unchanged in the in-package lower-producer JSON and the separately linked accepted-results JSON, not transcribed from a decimal. The inequality $L_{\rm cert}>L$ and the exact formula above are checked with integer rational arithmetic.

The original problem is **not restricted to odd, staircase, piecewise-polynomial, finite-support, or finitely parametrized policies**. Infinite-cost pairs automatically satisfy the claimed finite lower bound. Independent private or common randomization cannot improve the infimum, since fixing all exogenous random seeds yields deterministic policy pairs whose costs average to the randomized cost.

## b. Numbered chain and competitor scope

All paths below are within the standalone package. `PROOF_MAP.json` maps these readable aliases to the original full paths and exact hashes. Some original proofs contain superseded endpoints outside the sections identified below. Proof 18 supplies the current constants. NEW proof 20 removes two unnecessary historical dependencies.

**1. Reduce the unrestricted infimum to an attained canonical optimizer.** Bayes completion and monotone transport give

\[
J^*=\min_{\nu\in\mathcal P_2(\mathbb R)}
\left\{\frac1{25}W_2^2(N(0,25),\nu)+\operatorname{mmse}(\nu)\right\}.
\]

Choose an attaining monotone encoder with its complete Bayes decoder and write its cost as $J=J^*$. Centering is without loss. **Scope:** all finite-cost measurable pairs before the reduction, not an assumed monotone subclass. **Proof:** `proofs/01_Model_Existence_And_Bellman.txt`, §§1–5. Existence requires only the finite competitor $T=h=0$, of cost 1.

**2. Separate the easy value case before using numerical cost caps.** Let

\[
J_{\rm cap}=\frac{8159809}{50000000}=0.16319618.
\]

If $J>J_{\rm cap}>L_{\rm cert}$, the result follows. Otherwise assume $J\le J_{\rm cap}$. Every subsequent optimizer identity is used only in this case. The historical continuation8 lower-producer rational $U_{\rm selected}$ and the older budget $U_0$ are larger rational thresholds, so their budget inequalities hold without proving either is a feasible upper bound. **Scope:** every attained original optimizer, through an exhaustive two-case split. **Proof:** `proofs/20_NEW_Lower_Only_Dependency_Clarification.txt`, §1, with its 13-check exact arithmetic script. No upper-policy certificate is a premise of this lower-only proof.

**3. Establish the score and optimizer-information constraints.** Write $U=T(X)$, $H=\mathbb E[1/T'(X)]$, $M=\mathbb E[U^2]$, and let $I(U;U+Z)$ denote mutual information in nats. Put

\[
r=\mathbb E\operatorname{Var}(U\mid U+Z),\quad
S=\mathbb E[\operatorname{Var}(U\mid U+Z)^2],\quad
\epsilon=J-S,
\]

\[
\kappa=\frac{20049813857700013}{10^{17}},\qquad
c=\frac{1501453467025206192287}{250000000000000000000000}.
\]

The complete-channel score certificate gives $r\ge\kappa S-c$. The optimizer argument gives

\[
H=26+25J-25\epsilon-50r,\quad
M=25(1+J-2\epsilon-r),\quad
\epsilon(1-\epsilon)\ge\frac{25e^{-4I(U;U+Z)}}{H^2}.
\]

The score-ODE/I-MMSE bound controls $I(U;U+Z)$ and yields the starting slack $\epsilon\ge9354053/10^{11}$. **Scope:** the score line and channel-information inequalities hold for every square-integrable input law. The moment, reciprocal-slope, entropy, and slack identities apply to every canonical original optimizer, not to arbitrary auxiliary lattice laws. **Proofs:** `proofs/02_Optimizer_Entropy_Covariance.txt`, §§1–4; `proofs/03_Universal_Score_Line.txt`, §§1–3; `proofs/04_Score_ODE_And_Uniform_Slack.txt`, §§1–4; `proofs/05_Exact_Score_ODE_Integration.txt`, §1; and `proofs/22_NEW_Initial_Slack_Recheck.txt`.

**4. Compare the optimizer with complete lattice policies, paying the loss.** Set

\[
\eta=\frac1{10},\quad\delta=\frac{26123}{200000000},\quad
\alpha=1-\delta,\quad W=\alpha X+\Theta,
\quad\Theta\sim N(0,25(1-\alpha^2)).
\]

Then $W\sim N(0,25)$. For fixed $\theta$, round $(T(\alpha x+\theta)-\theta)$ to the full lattice $\eta\mathbb Z$, translate the original decoder, and take the least lattice encoder best response to the translated decoder. Exact source identities, the complete wrapped-Gaussian Fourier sum, the signed fourth-order channel bound, and the complete sixth-order remainder give lattice policies approaching the bound

\[
J_{\rm grid}\le(1+b)J+a-Q_{\rm cr}+o(1),
\quad
Q_{\rm cr}=v\epsilon+h_{\rm cr}(r-\kappa S+c),
\quad v=b-2\alpha\delta>0.
\]

The $o(1)$ denotes approaching-average selection, not an unbudgeted numerical error. It disappears on taking the limit. **Scope:** a comparison constructed from each canonical original optimizer in the low-value case. The lattice is infinite, and neither source nor observation tails are discarded. **Proofs:** `proofs/06_Complete_OU_Construction.txt`, §§2–5; `proofs/07_Complete_Symmetric_Dither.md`; `proofs/08_Signed_Quartic_And_Sixth_Remainder.md`, §§1–5; `proofs/09_Third_Cumulant_Envelope.md`; `proofs/18_Final_Credit_Adapted_Join.txt`, §§2–3 and 5. The final receipt defines $a,b,h_{\rm cr},v$ as exact rationals.

**5. Obtain the finite source lower relaxation with its explicit debt.** For the frozen decoder let $g(x)=\min_{u\in\eta\mathbb Z}[(u-x)^2/25+R_h(u)]$. Concavity of $g(x)-x^2/25$ gives, on every source cell $[l,t]$,

\[
g(x)\ge\frac{t-x}{t-l}g(l)+\frac{x-l}{t-l}g(t)
-\frac{(x-l)(t-x)}{25}.
\]

Integrating all 177 cells with knots $5j/32$, $j=-89,\ldots,88$, and retaining both complete exterior source tails yields

\[
J_{\rm grid}\ge\frac{C_{\rm src}}2(D_{\rm fine}+D_{\rm mid})
-e_{\rm src}+R_{\rm pkt},\qquad
C_{\rm src}=\frac{499959313869}{500000000000}.
\]

There are 178 hats, two ghost endpoints, and 176 retained source points. Nonnegative tail allocations sum to one on each tail. Unused hat mass, not a second copy of a tail, funds the packet reward $R_{\rm pkt}$. **Scope:** complete lattice best responses admitted in step 4. **Proofs:** `proofs/10_Complete_Source_Bridge.txt`, equations (1)–(2) and the full note; `proofs/17_Residual_Source_Packets.txt`, §§1–7. $e_{\rm src}$ and $R_{\rm pkt}$ are exact rationals in the original source and packet receipts.

**6. Admit every relevant finite assignment into the checked domain.** The function $\sqrt g$ is $1/5$-Lipschitz. This gives common-phase cone inequalities from all 176 source points. Their exact checks admit both phase root domains and the finite core label set. **Scope:** every low-cost lattice best response selected in step 4, including asymmetric ones. No encoder-Lipschitz assumption is made. **Proof:** `proofs/11_Common_Phase_Cone.md`, §§1–4, and `proofs/21_NEW_Native_Semantics_Audit.txt`, §1.

**7. Certify the native target on every admitted finite assignment.** Positive within-fibre risk increments, complete signed between-fibre prices, nonoverlapping long windows, exact dynamic programs, and an exhaustive domain cover prove

\[
D_{\rm fine}\ge D,\quad D_{\rm mid}\ge D,\qquad
D=\frac{1027}{6250}=0.16432.
\]

The cover requires all 455 fine and 559 midpoint terminal domains, with every subsequent exception and residual branch checked. **Scope:** all ordered assignments in both cone-admitted root domains, not sampled assignments or a locally optimized policy. **Proofs:** `proofs/12_Positive_Risk_Kernels.md`; `proofs/13_Between_Fibre_Price.md`; `proofs/14_Long_Window_Rectangles.txt`; `proofs/15_Native_DP_And_Tree_Cover.txt`, §§1–3; `proofs/16_Native_Gates_And_Composition.txt`, §§1–5; `proofs/21_NEW_Native_Semantics_Audit.txt`, §§2–7. The old numerical floor in proof 15 is superseded by the current complete composition.

**8. Join the source, native, and packet certificates.** Exact arithmetic gives

\[
J_{\rm grid}\ge G:=C_{\rm src}D-e_{\rm src}+R_{\rm pkt}
=\frac{32830888134822182381299032144135726365280935355867622757952132738377258963869948411871651681426503}
{200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000}.
\]

**Scope:** every admitted lattice comparison in step 4. **Proofs:** `proofs/17_Residual_Source_Packets.txt`, exact reward join; `proofs/18_Final_Credit_Adapted_Join.txt`, §§3 and 5–6.

**9. Strengthen the transfer credit in the low-value case.** Let $d_{\rm eff}=0.00010876035$, exactly. Assuming $Q_{\rm cr}<v d_{\rm eff}$ bounds $\epsilon$ and the entire allowed risk interval. The information/entropy inequality in step 3 then gives successive outward lower bounds on $\epsilon$, ending above $d_{\rm eff}$, a contradiction. All interval-wide derivative signs are checked. Thus $Q_{\rm cr}\ge v d_{\rm eff}$. This does **not** assert the stronger uniform statement $\epsilon\ge d_{\rm eff}$. **Scope:** every canonical original optimizer with $J\le J_{\rm cap}$. **Proof:** `proofs/18_Final_Credit_Adapted_Join.txt`, §4. The affine score inequality is used directly, so the older independent compact lower bound is not a premise, as explained in NEW proof 20, §2.

**10. Finish the unrestricted lower bound.** Combining steps 4, 8, and 9 and letting the approaching-selection error vanish gives

\[
J^*=J\ge\frac{G-a+Q_{\rm cr}}{1+b}
\ge\frac{G-a+v d_{\rm eff}}{1+b}
=L_{\rm cert}>L.
\]

Step 2 covers the complementary value case. Step 1 transfers the result from canonical attained optimizers to the infimum over all admissible pairs. **Proof:** `proofs/18_Final_Credit_Adapted_Join.txt`, §6, and NEW proof 20. Exact rational arithmetic checks the final identity and rounding.

## c. Where the problem becomes finite

There is **no lossless finite-dimensional parametrization of all original policies** in this argument. Step 4 is a one-sided comparison with fully paid rounding, source-shift, Fourier, and channel-remainder terms. Step 5 is a lower relaxation with an explicit interpolation debt and complete tail allocation. Step 6 admits the relevant core values into a finite grid domain.

Each phase has 88 source nodes arranged into eight fibres of 11 nodes. The 801-index label system uses interior labels 1 through 799 for point actions $(a-400)/10$. Labels 0 and 800 represent the whole exterior action half-lines at the finite-admission stage. The cone excludes those two labels for every retained source node. Separate source-tail kernels still cover the complete source-tail measures and their unknown action distributions. Those tails are not replaced by unaccounted point masses or set to zero. Independent fibre decoders and relaxed phase choices can only lower the objective. Consequently the finite target certificate in step 7 is sufficient even though it is not an exact representation of the original optimization.

## d. Global certification of every optimization used

| Computation | Global justification; role of numerical optimization |
|---|---|
| Score-polynomial supremum over real action | All derivative roots isolated by Arb/Acb, with action-tail cutoffs, full noise-panel bounds, and complete Gaussian noise tails. Both a 12,000-panel producer and 16,000-panel independent checker replayed. |
| Signed quartic/channel bound | Fixed rational Gram matrices checked positive, polynomial identities checked exactly, residual coefficients and complete sixth-order remainder paid. An SDP may propose coefficients. Its optimizer status is not a premise. |
| Binary/ternary packet minima | Exhaustive interval covers of every action-gap box plus analytic exterior control-cost floors. The ternary sum-gap dependence is retained. No local solver supplies a global minimum. |
| Packet packing | Floating HiGHS supplies a proposal only. Exact nonnegative capacity feasibility and reward arithmetic suffice. Optimal packing is not asserted or required. |
| Native fibre minima and ordered master maxima | Exact finite forward/backward dynamic programs enumerate every permitted transition, including holes in masks and distant predecessors. Integer ranges and sentinel safety are checked. |
| Native whole-domain target | Conditional min-marginal gates, exact order reachability, and exhaustive original/exception/residual branch coverage certify a target for every assignment. The actual global minimum or minimizing assignment need not be recovered. |
| Correlated price scalar extrema | A quadratic on a closed ratio interval is checked at its endpoints and any stationary point. Signed tails are paid once. Proposed prices need no optimality. |
| Long-window extrema | Fractional mean extrema use all threshold vertices. The remaining concave quadratic has its minimum at an endpoint. Continuous rectangles are bounded uniformly. |
| Initial uniform slack and final entropy/risk bootstrap | For the initial slack, strict concavity of the logarithmic scalar objective and endpoint derivative signs give one global maximum, enclosed by rational bisection. For the final bootstrap, the log derivative is positive on the whole allowed risk interval, so the endpoint is its global maximum. Outward rational iterations then establish the contradiction. |
| OU contraction and information split | Fixed exact rational choices. Floating searches chose proposals, but no global optimality of those choices is claimed or needed. |

**No local solver, multistart result, or “optimization converged” status is used as the certificate of a global minimum.** The claim is a global lower target, not an exact solution of those auxiliary optimization problems.

## e. Arithmetic and executable evidence

| Component | Arithmetic and implementation |
|---|---|
| Source hats, interpolation debt, and tail allocation | Recovered original Python/Arb producer, 1,024-bit precision. Additional NEW independent integer-interval checker at 2,048 bits. Original producer reproduces its historical receipt byte-for-byte. |
| Score envelope | `python-flint` 0.9.0 / FLINT 3.6.0 Arb and Acb balls. Producer at 256 bits, independent checker at 384 bits. Complete polynomial root isolation raises an error if it cannot certify the roots. |
| Packet risk table and action covers | NumPy outward binary64 intervals with `nextafter`, range-reduced Taylor exponential and explicit remainder. Gaussian constants are enclosed, not accepted as unchecked floating approximations. Exact capacities and rewards use `fractions.Fraction`. |
| Endpoint primitive quadrature | Audited IEEE-754 binary64 sums with explicit relative, underflow, and trapezoid-error budgets. The 3,201 Gaussian inputs, 176 source-mass floors, and strip constants are enclosed using 512-bit MPFR. The 12,251,520 endpoint inequalities are not all computed in MPFR. |
| Binary-tail, price, and long-window primitives | The 1,224 binary-tail integrals use directed 256-bit MPFR. Price and long-window Gaussian inputs use 512-bit MPFR 4.2.2, followed by exact Python Fraction/GMP arithmetic. Original stored lower coefficients are compared against fresh outward evaluations. |
| Native recurrences and domain composition | Integer/fixed-point arithmetic, Python exact integers/rationals, and checked C++ integer ranges. Floating proposal arrays do not establish any inequality. |
| Initial uniform slack | Exact rational derivative signs and 80 bisections over the entire risk interval; `python-flint` Arb at 512 bits for the final exponential/logarithm enclosure. |
| Fourier constants and final join | Exact Python fractions, a 768-bit integer Gaussian engine, outward 45-digit Decimal bootstrap in the historical producer, and an independent 300-decimal-digit integer-enclosure final join. |
| Packaging and provenance | SHA-256 checks establish byte identity only. They are not mathematical inequalities or substitutes for replay. |

The tested environment uses Python 3.12.14, NumPy 2.3.5, g++ 14.2, MPFR 4.2.2, and python-flint 0.9.0. The package README gives the exact command, expected final output, measured runtime, and per-stage logs. A final 2,183-check join binds every fresh component to the exact coefficients and complete consumed input sets. Python input-read auditing and review of the C++ input paths found no outside mathematical inputs. Every replay output is segregated and identified as REGENERATED. Unchanged historical scripts may retain their usual output basenames inside the new replay directory. The initial multiworker attempt exposed a concurrent shared-library compilation race. The delivered runner compiles serially before launching workers, and its fresh standalone execution is the acceptance run.

## f. First documented crossing above 0.16 and the August bound

The first documented crossing in the recovered consecutive **September** reports is **Round 39, 20 September 2026**. Round 37 retained 0.15977068397375 and Round 38 reported 0.15977798419242. Round 39 §3 first reported

\[
\frac{5293052405714948332970855683039}{32985348833280000000000000000000}>0.16046677064013,
\]

then the final value

\[
\frac{165922614555849646638547416563}{1030792151040000000000000000000}>0.16096612143238.
\]

Its improvement came from exact order min-marginal threshold potentials coupling eight fibre problems across 88 ordered coordinates. The certificate subtracted the exact ordered-master maximum from the sum of exact fibre minima and retained the complete 455/559 domain cover. Floating searches proposed multipliers, with exact integer verification afterward.

The original **17 August** report instead claimed

\[
\frac{625356669332917}{5000000000000000}=0.1250713338665834.
\]

It coarsened two ternary genie classes into one six-rank class, giving the decoder less auxiliary information and strengthening the conditional-risk lower bound. Its report describes 40 retained ternary classes, one six-rank class, 243 root domains, whole-parent aggregation, and one binary-tail contribution.

These are statements verified from unchanged historical reports, **not new replays of the August or September certificates**. The originals are under `history/`. Repeated October round numbers belong to a different sequence. The current bound is produced by continuation8's OU/source/score-credit join, not by substituting either historical reported value into the present chain.

## g. Assumptions, heuristics, and verification limits

1. The model is exactly independent Gaussian $X\sim N(0,25)$, $Z\sim N(0,1)$, quadratic cost, $k=1/5$, and measurable policies. The proof does not establish a bound for another noise model or parameter pair.
2. The analytic reductions are supplied as written mathematical proofs. They have been checked in this audit but are not encoded in Lean, Coq, Isabelle, or another proof assistant. Automated arithmetic does not independently prove existence, rearrangement, entropy identities, the source interpolation theorem, or the native relaxation identities.
3. The computing trust boundary includes correct Python integers/Fractions, GMP, MPFR, Arb/Acb, the compiler, NumPy, and their implementations. In particular the packet interval backend assumes IEEE-754 binary64 nearest rounding for basic operations and square root, correct `nextafter`/`ldexp`, and gradual underflow. A startup check tests gradual underflow. These infrastructure assumptions must not be described as “none.”
4. Floating LP/SDP searches and proposal heuristics are not proof premises. Fixed proposed coefficients, capacities, Gram matrices, and global targets are independently checked by exact identities, exhaustive covers, or outward enclosures.
5. The historical large archive did not contain all executable score/source dependencies as standalone files. The missing originals were recovered by exact bytes and hashes from older saved sources and are included here. New source, initial-slack, and dependency checks are labeled NEW. A NEW composition-checker adaptation removes exactly four file-hash comparisons to unused historical producer scripts; all mathematical input bindings, inequalities, and domain checks are retained. Those unexecuted producers are omitted, and their consumed outputs are freshly recomputed by the independent primitive checks. The exact patch and its audit are supplied. The reference to a “missing” source producer in NEW proof 19 and its selection index describes the point when that note was written; the original producer was subsequently recovered and freshly rerun. Regenerated receipts are not presented as historical originals.
6. The earlier upper endpoint, the older compact lower bound 0.128345763321, and the August/September historical claims are not independently certified by this lower-only package and are not premises of its lower-bound chain.
7. Unverified mathematical or numerical sub-claims relied on: **none identified in the completed audit**. All required numerical checks were freshly executed and bound to the exact final rational. The explicit model, written-proof, and computing assumptions above remain.

## Honesty classification

**(i)** $L$ is proved for all admissible policies by the supplied analytic argument and a freshly replayed machine-checkable numerical certificate, subject to the stated assumptions; this is a computer-assisted proof, not a proof-assistant formalization.
