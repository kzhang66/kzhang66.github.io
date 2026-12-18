# Witsenhausen continuation — Round 67

Both original goals remain unresolved: a practical exact finite-coordinate family containing an unrestricted optimizer, and identification of that optimizer with an all-competitor certificate. This round gives concrete stronger tests of the previous lower-bound obstruction, not a solution of either goal.

The model remains

\[
X\sim N(0,25),\quad Z\sim N(0,1),\quad
J(T)=\tfrac1{25}\mathbb E(T(X)-X)^2+\operatorname{mmse}(T(X)\mid T(X)+Z).
\]

No symmetry restriction is imposed.

## Accepted cost ledger

The unrestricted endpoints are unchanged:

\[
\frac{2091684583547153275749352321}{12884901888000000000000000000}
\le J_*\le
\frac{57354069026673583580852337349}{343597383680000000000000000000}.
\]

Numerically this is approximately

\[
0.16233608930271998015\le J_*\le0.16692231009561098059,
\]

with remaining gap approximately 0.00458622079289100044. The exact receipt, rather than rounded display digits, defines each endpoint.

`round67/root/check_retained_ledger.py` independently rejoins the 1,014 retained lower-cover rows, source transfer and rounding debt, verifies the separate upper dependency, and checks 38 historical document hashes. It does not rerun every historical numerical certificate or formalize every analytic premise.

The earlier apparent lower/upper conflict remains resolved by scope:

\[
L_{\rm all}\le J_*\le U<L_{\rm lattice}\le J_{*,\rm lattice}.
\]

The lattice lower bound is restricted. The retained upper policy has tail-action difference in lattice units $927/65$, which is not an integer. Neither the approximately 0.163368 separate-decoder method ceiling nor the approximately 0.164791 pair-local testing-game ceiling is an upper bound on $J_*$.

## 1. Every path in the old ceiling mixture fails the retained screening condition

The exact mixture used by the finite-panel and continuous-observation cell 5 ceiling certificates has 9,195 positive-weight paths. The paths, weights and label conventions were compared across all three saved certificates and agree.

Let $S_{\rm old}(P)$ be the retained directed whole-factor surrogate. An independent evaluation of every path gives

\[
\min_{P\text{ in the mixture}}S_{\rm old}(P)
=\frac{92387144329}{549755813888}
\approx0.16805123655831267>0.1648.
\]

The exact margin above $103/625$ is $1117116375161/343597383680000$. Its mixture average is approximately 0.17319232346526378. Thus every positive-weight path is excluded when the previously established $S_{\rm old}\le0.1648$ condition is enforced; even an expected-budget relaxation rejects this mixture.

The audit reconstructed the effort correction and all pair, triple, four-action correction, tail-unary and suffix-bank contributions. Every value matched the producer. Eighty additional historical C++ singleton-path dynamic-programming calls also agreed. The weaker additive min-marginal budget rejects 9,123 paths carrying about 56.4392% of the mixture weight and is violated in expectation.

This does not invalidate the old unpriced ceiling. That ceiling explicitly omitted these constraints. It shows that this particular witness cannot certify the same ceiling for the constrained problem. Other admissible mixtures remain to be analyzed.

Files: `round67/audit_structure/Cell5_Resource_Independent_Audit.md`, its receipt, and `round67/resources/Cell5_Mixture_Resource_Diagnostic.json`.

## 2. One shared residual resource gives a certified stronger response to that mixture

For a path's quadratic risk representation

\[
R_P=\sup_z(2b_P^Tz-z^TA_Pz),
\]

a frozen field $z_0$ has residual $r_P=b_P-A_Pz_0$. A scalar $g(P)=w^Tr_P$, with a fixed field $w$, can depend on the whole path while retaining an additive local-factor representation. It is a single scalar independent of observation, not a separate path label at each observation point.

For a fixed mixture, choosing $z_P=z_0+(g-\mathbb Eg)w/\Lambda$, with \(\Lambda\ge\max_Pw^TA_Pw>0\), improves its response by at least \(\operatorname{Var}(g)/\Lambda\). An additive approximation with uniform error at most \(\varepsilon\) retains gain at least \((\operatorname{Var}(g)-\varepsilon^2)/\Lambda\). These are fixed-mixture statements.

The actual cell 5 calculation freezes integer pair and triple tables defining

\[
q(P)=\sum_iq_i(a_i,a_{i+1})+
\sum_i\widetilde q_i(a_i,a_{i+1},a_{i+2}).
\]

On the observation interval $[-5,-1]$, the saved 400-panel balanced field is multiplied by $1+75q(P)/10^{10}$. Outside that interval it is unchanged. This defines an admissible variational field for every path, although this round's directed calculation evaluates its mixture response only.

The directed lower response is

\[
\frac{826449250103947}{5000000000000000}
=0.1652898500207894>0.1648.
\]

Its gain over the retained baseline is at least

\[
\frac{1708801003657}{2500000000000000}
=0.0006835204014628.
\]

The increment has compact observation support, so no new unbounded observation-tail term is discarded. The baseline retains its original certificate. The integer tables, rather than floating residual approximations, define the final resource exactly.

A separately certified coarse version uses integer scale 1,000 and gives response at least 0.164888900543679 to the same mixture. Both versions passed independent 220-bit replays. Across the complete cell, the coarse resource has exactly 35 attainable values, from -22 through 12; the largest layer has 17,220 reachable augmented states, with maximum prefix-resource width 121.

This defeats the old mixture as an upper-bound witness at 0.1648 for the enlarged test class. It does **not** prove that the enlarged game's minimax value exceeds 0.1648. A complete lower certificate must cover every path/resource value, and ultimately every original-policy transfer domain.

A complete six-bin floating diagnostic was attempted, using frozen band scales, interval prices and the retained additive budget. Its minimum was only about 0.1624677034, below the 0.1648 target. This is a failed diagnostic, not a certified unrestricted lower bound. It explicitly demonstrates why the fixed-mixture improvement cannot be promoted to an all-path result.

The actual resource-augmented dynamic program was then executed over all 35 attainable values, optimizing the band scale and retained unary-budget price separately for each value. It took about 16 seconds and returned a complete floating minimum of 0.16255827529971076, still below the target. Five ordinary-versus-augmented partition checks agreed within floating error. This establishes computational manageability of this resource, while showing that the tested one-band field adaptation is insufficient. No directed lower claim is made for that failed objective experiment.

Files: `round67/resources/Cell5_Residual_Mixture_Escape_Receipt.json`, `Cell5_Residual_Integer_Resource.npz`, the directed checker, and the independent audit in `round67/audit_resources/`.

## 3. A stronger execution of the existing posterior-box method

For exactly the retained cell 5 nine-anchor posterior box of half-width $1/40$, 20 nonnegative rational combinations of the existing posterior inequalities exclude 32 additional source/action labels. The mask shrinks from 680 to 648 labels. The original unscreened mask had 993 labels.

Each combined Gaussian unary score is bounded downward using Arb and integer units $2^{-100}$. Exact ordered-completion minima establish that every excluded label makes at least one required nonpositive combination strictly positive. Producer runs at 200 and 260 bits agree. An independent 220-bit audit uses a different Taylor-series Gaussian enclosure and a different recurrence: all 13,600 unary floors and completion minima match, with 52 additional forced-label checks.

This strengthens one conditional box. It is not a complete posterior-box cover, does not exclude the entire cell, and does not supply the unrestricted source/tail transfer. The transport/posterior architecture itself was already present in earlier rounds; this is a new certified execution of that retained architecture.

Files: `round67/literature/Joint_Posterior_Exclusion_Receipt_bits200.json`, its 260-bit replay, frozen rational witnesses and masks.

## 4. Additional interfaces and their limits

For $c(y)=\operatorname{Cov}(X,U\mid Y=y)$, $Q=\mathbb E c(Y)^2$, and $C=\mathbb E XU$, retain the original necessary condition $Q+C^2/25\le C$. The positive source-pair representation of $Q$ was already known in Round66.

This round supplies a fixed-field pairwise lower resource and explicit safe transfers, including

\[
|\sqrt{Q_X}-\sqrt{Q_{X_q}}|\le\eta
\quad\text{when }|X-X_q|\le\eta
\]

with action and observation fixed, and

\[
|Q(T)-Q(V)|\le950\|T-V\|_\infty.
\]

A separate rare-source-event modulus permits unbounded action differences on the tails. The universal action constant is too large to assume it is useful at current grid spacings. Selected source pairs admit a small-width dynamic program only when their span/frontier width is controlled.

Full-source incumbent diagnostics give $Q\approx0.114527117523$ and phase upper approximately 0.122032123912. Two quadratures agree closely, but observation-tail and numerical errors are not directed certificates. Gaussian step completions of selected mixture paths can violate the phase condition; those completions do not enclose original optimizers and therefore exclude no original mask.

A separate common-decoder threshold interface gives an explicit quantization debt. In an action-support gap $(a,b)$, the posterior variance is at least $(m-a)(b-m)$. Using decoder output levels

\[
d_j=a+(b-a)\sin^2\!\frac{j\pi}{2N}
\]

bounds squared quantization error by \(\sin^2(\pi/(2N))\) times that variance. The number of levels needed in a gap is independent of its length. This helps approximate bounded-core common decoders, but its joint threshold/action global optimization remains nonconvex. It is not an exact finite-coordinate representation of the original optimizer.

## Historical corrections and literature continuity

The full Round66 archive was restored after initial access was unavailable. Its SHA-256 matches `359c0a88156000b7e160bc4a39d6738102134863d198bae78792f874481294f4`. The recovered report and state agree byte-for-byte with the corresponding archive members.

That recovery prevented several rediscoveries from being counted as progress. The entire-risk Jensen branch argument was already developed in R32/R38/R53, often with stronger constants. The reconstructed bound of 6,414 central analytic branches does not improve the practical-family gate. The action-growth bound is weaker than R34. The exact density-floor transport extremizer is already in R36/R49, and posterior-box transport duality is retained R44/R58 work. The general residual-resource dynamic-programming architecture and basic common-decoder threshold reduction are retained R55 work; this round's scalar choice, cell 5 response calculation and support-gap grid have the narrower scopes stated above.

Primary literature was rechecked, including Wu–Verdú's analytic-inverse structure and Gao–Kleywegt's Wasserstein duality. Those results do not supply the missing practical profile reconstruction or a global Witsenhausen certificate. The literature branch records the parameter restrictions on almost piecewise-linear quantizer results and an exact countercheck of an unrestricted uniqueness claim; no new canonical solution is admitted from those claims. See `round67/literature/Primary_Source_Scope_Audit.md` and `Primary_Sources.json` for sources and scope.

## Exact remaining obligations

The smallest retained exact original-containing coordinate bound remains $6\cdot10^{22}+250001$, with the same impractical tail scale. Finite branch count does not determine the shared unknown analytic profile. No minimizing outer data have been identified.

For the lower-bound route, the immediate unresolved computation is a complete resource-conditioned or globally constrained shared-risk lower bound, followed by a complete original-policy cover with all transfer debts. Rejecting the old mixture and reducing one posterior mask do not discharge that obligation.

All old proof limitations remain in force. New receipts distinguish exact integer arithmetic, directed numerical bounds, analytic proofs with independent review, and floating diagnostics. Neither original problem is marked solved.
