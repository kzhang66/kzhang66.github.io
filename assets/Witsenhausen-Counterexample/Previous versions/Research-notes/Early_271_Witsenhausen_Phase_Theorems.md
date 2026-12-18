# Two exact equilibrium types and the cost of imposing symmetry

For independent \(X\sim N(0,25)\) and \(Z\sim N(0,1)\), write \(U=T(X)\), \(Y=U+Z\), and
\[
 J(T,h)=E[(U-X)^2/25+(U-h(Y))^2].
\]
The two original goals are an independently prescribed, practical class guaranteed to contain an unrestricted optimal policy, and one specified complete encoder and decoder proved globally optimal against every measurable pair. Both remain open in this work. The central phase question for low-cost symmetric equilibria now has an exact answer.

## Every low-cost symmetric equilibrium has one of two central behaviors

Take a complete symmetric equilibrium with \(J\le0.167\). Each controller is an optimal response to the other over all measurable unilateral changes. Let \(Q\) be the law of its transmitted action and \(p(x)=\Pr(|X|\le x)\). Exactly one row applies, and each row is attained by at least one full nonlinear equilibrium that is a local minimum among symmetric policies (equivalently here, after increasing reassignment and Bayes decoding).

| Observable condition | Proven behavior of the encoder at zero | Certified cost upper for an equilibrium of this type |
|---|---|---:|
| \(Q((-1.5,1.5))>p(1.8)\) | A unique real analytic branch with positive slope on \(\lvert x\rvert\le0.05\), through \(T(0)=0\) | \(0.166922342889940\) |
| \(Q([-1.8,1.8])<p(1.6)\) | A jump with \(T(0+)-T(0-)>4.8\) | \(0.166922812798631\) |

The two phases can also be identified from the second controller alone. Its gain at zero satisfies \(h'(0)<0.76\) on the analytic central branch and \(h'(0)>5.76\) on the jump branch. The observation density has a strict local maximum at zero in the first case and a strict local minimum there in the second. See *Decoder_at_zero.md*.

The enclosures are separate upper bounds. They do not order the two exact equilibrium costs. The same central dichotomy applies to the exact encoder best response of every symmetric action law with optimized cost at most \(0.167\). Neither the decoder, the tail actions, the switches nor the within-cell shapes were frozen in the equilibrium existence proof.

The proof reveals to the decoder a source radius's conditional rank inside its bin while hiding the bin and the sign. For each revealed rank, it bounds the remaining three signed-radius pairs over **all** their admissible action values. For the jump conclusion it tests any proposed small minimizing action at zero against a redistribution of these masses. For the continuous conclusion it certifies a bound on \(E[h(Z)^2]\) and deduces strict positive curvature of the frozen objective near zero. The finite lower bounds use directed Gaussian enclosures and exhaustive integer box subdivision. Details and the quantified competitors are in *phase.md*, §§2–5.

## Allowing asymmetry changes the phase comparison

Two equilibria of the indicated types can be joined by a continuous path of complete policies on which the optimized cost is below \(0.166944\). **Every symmetric path between those same equilibria attains cost at least \(0.1821704859375\)**. These are bounds on the maximum cost along paths, not on the global minimum. For the unrestricted upper path, a common explicit decoder at each pair of adjacent action laws certifies their entire mixture segment. Increasing transport realizes every point deterministically. For the symmetric lower bound, every path crosses a specified central rank boundary. A minimax attainment argument also gives a **third nonlinear mutual best response** with cost in \([0.1821704859375,0.924)\). This third equilibrium is strictly suboptimal for the original team problem. See *phase.md*, *pathcert/README.md*, and *minimax/Phase_paths_and_third_equilibrium.md*.

The cost of imposing symmetry can be seen in a single optimization with both controllers free. Add the one condition that \(1.65\) be a \(p(1.7)\)-quantile of \(|U|\). This is a convex, reflection-invariant constraint on \(Q\). Its unrestricted minimum is attained below \(0.166944\); every symmetric policy on the same slice costs at least \(0.1821704859375\). Every minimizer of this constrained problem therefore has a distinct reflected minimizing partner. This also holds with \(E[U]=0\) imposed. Averaging a centered minimizer's action law with its reflection costs at least \(0.0152264859375\), even after optimizing source assignment and decoding. The proof extends to a rectangle of central ranks and action thresholds. See *Reflection_and_global_comparisons.md*.

## The proposed fixed core and the infinite tails

**No choice of tails can make the literal R73 core globally optimal.** Every completion agreeing with its archived curved encoder on \(|X|\le55\) has cost at least \(J^\star+1.8\times10^{-42}\). A change near the first positive switch strictly improves the cost even against that completion's own Bayes decoder. The sign of the comparison survives arbitrary tail actions. The bound also allows quantified changes to the core. The small magnitude matters here only for a strict disqualification. A genuinely reoptimized core is still a candidate. See *cut_rejection/Proof.md*.

For a different question, fix any bounded encoder on a compact source interval and optimize both tails and the decoder. Every best completion has successive **principal** cut ratios tending to \(1.07729338968122076775\ldots\), and on each side \(x_n/\gamma^n\) has a positive limit at that ratio \(\gamma\). The geometric law for an unrestricted optimum was already in the Round 89–90 archive. This work checks which comparisons transfer to a pinned core, including one that violates the full equilibrium equations. The explicit error estimate for the moderate-cost R73 case applies at cuts \(x_n\ge10^{52}\). It supplies neither the actual late-tail phase value for the best completion nor its practical cut sequence. See *tail.md* and *tail_source/README.md*.

## The remaining implications

For the **optimizer-containing class**, the unrestricted exterior comparison in *outside.md* forces multiple separated, occupied low-risk action groups in every competitive policy, including asymmetric ones. With the exterior action law supplied, *core_moments.md* gives an exact finite-dimensional central reconstruction. Supplying the unknown exterior is a genuine extra input. The low-cost asymmetric phase path shows why symmetric classifications alone cannot justify discarding asymmetric competitors.

For the **complete global optimizer**, neither of the two attained low equilibrium costs has a matching unrestricted lower certificate. The new path upper \(0.166944\) exceeds the archived feasible upper \(0.1669223100955406\ldots\); the path does not prove an asymmetric global optimum. A proof still needs to select a complete policy, including the reoptimized core and tails, and compare its cost with every jointly changed pair. None of the new phase barriers is a replacement lower bound for \(J^\star\). The previous all-policy lower remains \(0.163200397244416518037848712745133289345819234461611466244648\).

The proof package includes the analytic arguments, the checker inputs, and a full replay command. The numerical inequalities are machine-checked. The analytic arguments have received a separate internal audit of the main phase comparisons. Independent external review remains outstanding.
