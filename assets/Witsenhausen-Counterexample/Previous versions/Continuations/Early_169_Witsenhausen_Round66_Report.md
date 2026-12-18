# Witsenhausen continuation — Round66

The work continued from the complete Round65 checkpoint. **Neither original goal is solved:** we still lack a practical exact finite-coordinate family containing an unrestricted global optimizer, and we have not identified an unrestricted optimizer with an all-competitor proof. This round strengthens the unrestricted bounds, closes a total-evaluation gap for the existing enormous containing family, and establishes sharper reasons why several proposed shortcuts cannot suffice.

The model is unchanged: independent $X\sim N(0,25)$, $Z\sim N(0,1)$, with

\[
J(T)=\frac1{25}\mathbb E(T(X)-X)^2+\operatorname{mmse}(T(X)\mid T(X)+Z).
\]

No symmetry or stationarity assumption is imposed on the admissible upper policy. All claims below retain their stated historical structural and transfer premises. The accompanying archive preserves every one of the 6,731 Round65 members unchanged, including the earlier proof history and literature qualifications.

**The accepted unrestricted interval is**

\[
\boxed{0.16233608930271998014839306481493016
\le J^*\le
0.16692231009561098058723244277352933.}
\]

These displayed endpoints are rounded outward. Their exact values are

\[
L_{66}=\frac{2091684583547153275749352321}{12884901888000000000000000000},\qquad
U_{66}=\frac{57354069026673583580852337349}{343597383680000000000000000000}.
\]

The remaining interval width is approximately $0.00458622079289100044$. The lower endpoint improves by approximately $0.000047616796596477$ over Round65; the upper improves by exactly $2\times10^{-14}$. The upper improvement is tiny and is not evidence that the explicit encoder is optimal.

The complete-cover improvement independently strengthens 312 of the original 1,014 domains. Across the three refinement stages, 350 witness replays use 2,800 historical factor dynamic programs and 350 exact integer order maximizations. All original domains remain covered. The final fine and midpoint minima are respectively $22478146853/137438953472$ and $44956456597/274877906944$.

Separately, an octic Gaussian-score envelope improves the original-only density-energy allowance from $28.816772$ to $28.80035$. The reduction of the rounding debt is exactly $2737/5000000000$; the earlier sextic improvement is superseded, not added again. The score proof includes all critical branches and both Gaussian tails. It was run at 160 and 240 bits, with an independently reviewed 200-bit replay on a finer observation mesh. Displayed envelope intervals enclose upper-majorant expressions; their lower endpoints are not lower bounds on the exact envelope.

The new upper policy is an explicit rational piecewise-affine encoder with 7,236 pieces. Small constant shifts affect 5,131 central pieces. The proof compares against the complete retained Bayes decoder, using the inherited directed risk-Taylor certificates and an independent Bernstein-polynomial enclosure. Both source tails remain at actions $\pm927/20$, beginning at source cutoffs $\pm83/2$. The upper certificate does not assume monotonicity or that the new policy is stationary.

The exact combination and scope checks are in `round66/root/Final_Global_Ledger_Receipt.json` and `check_final_global_ledger.py`.

**The apparent lower/upper contradiction remains a scope issue, not a contradiction.** The earlier translated-lattice lower applies to policies constrained to that lattice. It is not an unrestricted lower. The valid chain is

\[
L_{66}\le J^*\le U_{66}<L_{\rm lattice}\le J^*_{\rm lattice}.
\]

The incumbent tail-action difference divided by lattice spacing $13/2$ equals $927/65$, which is not an integer. Thus that feasible policy lies outside the restricted translated-lattice class.

**The reduced containing family now has a total inner evaluator.** Under the retained original-capture and tail-response foundations, every computable admissible geometry and every computable tilt in the full normalized cube determines a unique whole law computable in $W_2$, including moment-boundary inputs. The coordinate count remains

\[
6\times10^{22}+250001.
\]

The domain is an explicit closed admissible geometry set times the tilt cube. This is not a total extension to incompatible arbitrary geometric inputs. Conditional rational weights preserve fixed cumulative masses exactly; a reserved central correction restores the mean. Local moment normalization by $\ell_jQ_j$, with reflected negative-side primitives, avoids the reciprocal-survival penalty at the remote scale. The proof includes nonempty skeletons, dense feasible upper approximants, effective lower approximation, uniqueness, and a whole-law error modulus. Twelve exact scalar gates support the functional proof, which was independently reviewed.

This closes the particular reduced-chart totality obligation left open in Round65. It does not reduce the coordinate count, identify minimizing outer data, or supply practical runtime. See `round66/nonlinear/Adaptive_Total_Tilt_Reconstruction.md`, its effectivity audit, and the root independent audit.

**Finite density energy does not make the ambient affine-fibre route small.** Let $I(q)=\rho_5(\Phi_5^{-1}(q))$ and

\[
\Gamma(\mu)=\int\frac{f(u)^2}{I(F(u))}\,du.
\]

Its convexity, weak lower semicontinuity, transformed-CDF representation, and sharp cell profiles were already developed in Round44 and are credited there. The new result extends the Round64 quadratic negative-index obstruction to absolutely continuous laws with a strict finite energy cap.

An exact monotone repair and smooth tail replacement produce a bounded competitive baseline with $J<0.166923$ and $\Gamma<28.446$. Absolutely continuous rare reservoirs and a small continuous bridge retain $J<0.167$ and $\Gamma<28.502$, while giving at least

\[
\left\lfloor\frac{R^2}{720\pi}\right\rfloor-2
\]

negative mixture directions for each $R\ge120000$. Both small signs of the finite-dimensional perturbations remain within the strict caps. The laws can approach this explicit nonstationary baseline in $W_2$ and strongly in the $L^2$ norm of the transformed-CDF derivatives while the negative index diverges. The transformed CDF itself is not claimed to belong to global $L^2$.

This obstructs a small affine-statistic convex-fibre description of that broad competitive class. It does **not** rule out an original-only class, a nonlinear chart, or a practical description of the actual optimizer. The old best-response bridge exclusion remains compatible with the construction. Also, the finite energy cap has not been inserted into the total evaluator: its atomic skeletons have infinite energy, so that intersection needs a new nonemptiness/effectivity proof. See the nonlinear density-energy proof, local-topology corollary, and independent audits in `round66/audit_density/`.

**The existing separate-decoder lower-bound method has a certified ceiling.** An exact 176-source witness is ordered both within and across the fine and midpoint grids. Its raw surrogate phase average is $361920588457/2199023255552$, approximately $0.164582428832091$. With the accepted source and rounding transfers, the unchanged method cannot certify more than

\[
\frac{8419927456771864696789831159}{51539607552000000000000000000}
<0.163368094106590234.
\]

This is a ceiling on that proof method, not an upper bound on $J^*$, not the cost of an original feasible policy, and not a ceiling on stronger shared-decoder bounds. Even removing its transfer debts entirely would leave its raw surrogate below the current feasible upper. Hence additional order refinement alone cannot finish the unrestricted proof. The full old-surrogate sublevel in fine625 was also independently localized to 2,148 labels.

**The shared-decoder work has a narrower certified scope.** On the entire conditional cell5, the inherited whole-factor risk combined with a frozen common-core flux gives the directed lower $180727082341/1099511627776$, approximately $0.16437032385601924$. An independent audit uses a different Gaussian integration proof, all 993 unary floors, fresh historical factor calls, and a reverse exact order recursion. This remains below the $0.1648$ target.

Posterior-range constraints further localize explicitly specified posterior boxes: 993 labels reduce to 866 or 835 with four anchors, and to 680 with nine anchors. These masks have exact exclusion witnesses, but they cover only the stated posterior boxes. They do not constitute a complete cover of cell5 or of original policies. Floating common-core minima remain diagnostics.

The final calculation certifies a stronger method limitation: the pair-action-local balanced-flux testing game, allowing arbitrary observation dependence on the entire real line, is at most $0.1647913154445406$ on the full cell5 mask. This is strictly below $0.1648$. A mixture of 9,195 ordered paths supplies a grounded graph-Laplacian response matrix. Positive inverse-likelihood tangents and 3,200 directed endpoint supersolution checks bound the continuous observation window; exact Gaussian second-tail moments add less than $5.349431\times10^{-9}$ for both tails. The finite 200- and 400-panel versions were independently replayed in full at 220 bits using a different integrator. The continuous extension has an independent functional, mixture, tail, and sampled-endpoint audit; all 3,200 endpoint inequalities are the producer's directed checks, not a second full independent replay.

Thus this particular testing family cannot reach the target merely by refining observation integration. The ceiling is not an upper bound on the actual common-core or canonical control optimum. It also does not apply after restricting to the old-surrogate sublevel, adding resource constraints or global posterior labels, or changing to the whole-factor hybrid objective. These distinctions are recorded in `round66/global_common/README.md` and the independent game audit.

**Two analytic alternatives were checked.** First, a finite Gaussian source-contraction inequality supplies a necessary condition at an original global optimizer. With $G$ an independent copy of $X$, $H=rX+\sqrt{1-r^2}G$, $C=\mathbb E[XU]$, $A_r=\mathbb E[\mathbb E(U\mid H)^2]$, and $D_r$ the reduction of estimation risk from also knowing $H$,

\[
D_r+K A_r\le 2KC(1-\sqrt{1-r^2}).
\]

The proof averages actual admissible deterministic policies; it does not give the real decoder extra information. Its infinitesimal limit recovers the older phase condition. Explicit linear counterexamples show that the full contraction family is still insufficient for global optimality.

Second, for $N=\mathbb E[Z\mid Y]$, the complete Gaussian score identity yields

\[
\operatorname{Var}(Z\mid N)\le1\quad\text{almost surely}.
\]

The proof uses uniqueness of a finite signed measure and handles atoms. The score marginal has a Stein kernel $\tau\in[0,1]$ and satisfies $\operatorname{Var}(f(N))\le\mathbb E[\tau(N)f'(N)^2]\le\mathbb E[f'(N)^2]$. This does not assert $\operatorname{Var}(Z\mid Y)\le1$, which is false in general. The result and an associated moment-matrix constraint are recorded without a priority claim or an additional numerical improvement.

Writing $v=\operatorname{Var}(Z\mid Y)$, $m=\mathbb E v$, and $S=\mathbb E v^2$, a follow-up calculation isolates the missing quantity exactly:
\[
S=m+\mathbb E\operatorname{Var}(v\mid N)
-\mathbb E[\bar v(1-\bar v)],\qquad \bar v=\mathbb E[v\mid N].
\]
The new coarsening bound controls $\bar v$, but not the variance within each score fibre. Nonnegative even polynomial tests through degree six derived from the two Stein-kernel endpoints are dominated by exact identities already present in the degree-eight envelope family. Genuine binary Gaussian channels also satisfy $S/m\sim a^2/2\to\infty$, excluding a universal finite bound $S\le Cm$. These observations do not rule out nonpolynomial tests or original-optimizer-specific improvements. The full argument is in the score-consequence note.

An explicit 78-coordinate inner construction also confirms that one can engineer an exactly known unique inner law while the outer gradient remains nonzero. Exact inner evaluation alone cannot certify outer optimality.

**Literature and verification remain separated from conjecture.** Primary scalar heat-flow log-convexity results were rechecked and imply the recorded $H(t)\le4/(et^2)$ estimate, but its canonical consequence is weaker than the retained original-only density-energy bound. Scalar and multidimensional counterexamples were kept distinct. Previously rejected symmetry, support, Hermite, and cheap-control sufficiency shortcuts remain rejected. The literature manifest preserves sources and precise scope; no exhaustive literature search or new canonical solution is claimed.

The archive contains the new proofs, exact policies, directed certificates, independent audits, and failed-route diagnostics alongside the complete previous checkpoint. Mathematical proofs are not machine formalizations. Expensive cover and integration checks were replayed at their stated scopes; final packaging separately checks preservation, hashes, archive integrity, and selected small deterministic replays.

The remaining mathematical tasks are specific: obtain a practical original-only structural description; identify minimizing outer data; and prove a complete all-competitor lower certificate that retains enough shared-decoder information. The current results make those obligations clearer and improve the certified interval, but do not discharge them.
