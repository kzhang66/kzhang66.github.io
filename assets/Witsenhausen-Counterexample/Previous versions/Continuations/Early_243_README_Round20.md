# Witsenhausen continuation — Round 20

The two original goals are **not both resolved**. This checkpoint closes the previously unresolved literal centered-equality direction for every competitive complete local optimum, and proves an exact limiting representation of a global optimizer. It does not produce the requested manageable exact class or an exact policy with effective policy-error control.

The canonical problem is

\[
X\sim N(0,25),\quad Z\sim N(0,1),\quad X\perp Z,
\qquad J(T,h)=\frac1{25}E(T(X)-X)^2+E(T(X)-h(T(X)+Z))^2.
\]

The certified numerical interval remains

\[
\boxed{0.163002190874030958\le J_*\le
0.16692231009554064768263269643150.}
\]

Neither endpoint changed in Round 20. The exact endpoint fractions, inherited certificate identities, and restoration order are recorded in `ROUND20_STATE.json`.

## 1. The competitive centered-equality direction is now closed

For a centered complete finite-cost Bayes/Bellman fixed point, put

\[
p(y)=E\varphi(y-U),\quad N(y)=E[X\varphi(y-U)],\quad
H(y)=\int_y^\infty v p(v)\,dv.
\]

The new theorem proves

\[
N'p-Np'=\beta Hp,\quad\beta\ne0
\quad\Longrightarrow\quad\operatorname{supp}P_U=\mathbb R.
\]

It includes infinitely many gaps in both tails. A second theorem now excludes the remaining full-support case at every competitive complete fixed point:

\[
G(u)=u^2/25+E(u-h(u+Z))^2\text{ globally convex}
\quad\Longrightarrow\quad J(T,h)>0.17216368.
\]

Full action support at a complete fixed point forces this convexity. Since a complete feasible policy costs less than 0.17, every global optimizer has an action gap. Combining both theorems proves strictly positive literal centered source-shift curvature at **every** complete local optimum of cost at most 0.17. The full-support escape is now excluded in precisely the competitive regime needed here.

The cost argument averages a convex Bellman chord between two actions, relaxes its interior risk to the MMSE of a uniform input, and proves a complete uniform-input Fisher bound. Every source pair six units apart then has mean cost at least 169/625. A disjoint Gaussian source packing has probability greater than 6367/10000, giving the stated lower bound. Two independent directed integrations include every tail of the one required Fisher constant. This is a **class-specific** lower bound and must not replace the unrestricted global lower endpoint.

The key step uses the least order at which the analytic occupied density jumps at any gap endpoint. Gaussian weighting gives a nonzero finite atomic jump measure \(J\), with all linear exponential moments. The actual-source identity implies

\[
(ubJ)*J-(bJ)*(uJ)=\beta J*J,
\]

where \(b(U)=X\). Entire Laplace transforms then imply
\(bJ=cJ-\beta DJ\). Localizing at an isolated nonzero endpoint atom gives an impossible nonzero Dirac derivative. The proof controls all endpoints and tails before taking convolutions; accumulating pairwise endpoint sums cause no exception.

Read `centered/Any_Action_Gap_Excludes_Centered_Equality.md`, `full_support/Full_Support_Convex_Bellman_Cost_Exclusion.md`, and their independent reviews. The earlier finite-gap theorem, actual-source midpoint/complex-jet identity, and scalar correlation restriction are retained as supporting notes. No full-support Gaussian-characterization theorem is needed for the competitive exclusion. Literal phase strictness is not a profile-relaxed Schur certificate or an all-competitor optimality proof.

Two consequences strengthen this result. Every competitive complete fixed point has a source jump somewhere in \([-6,6]\) of action size greater than \(1/700\); every global optimizer has such a jump of size greater than \(1/500\). The proof allows small gaps by charging the complete convex-envelope deficit and comparing against the certified upper cost. See `stationary_tail/A_Central_Jump_With_Explicit_Minimum_Size.md`.

The literal centered curvature is also uniformly positive over the entire compact set of global optimizers. An explicit continuity modulus and the finite optimizer tree give a terminating algorithm that would return a positive rational lower margin. That algorithm has not been executed, so no numerical curvature margin is reported. See `exact_selection/Uniform_Positive_Literal_Centered_Curvature_At_All_Optimizers.md`. This result still does not control the profile-relaxed Hessian.

## 2. A specified sequence converges to an exact global optimizer

The finite all-optimizer approximation theorem now gives a computable, finitely branching tree of complete rational-action policies. At level \(n\), let \(\delta_n=2^{-n-4}\). Every retained policy has a certified original-objective error at most \(20\delta_n\), and adjacent laws are required to be within \(\delta_n+\delta_{n+1}\) in \(W_2\). All membership and edge comparisons use finite rational data.

The infinite-path limits are exactly all optimal action laws. Choosing the endpoint \(P_N\) of the lexicographically first finite depth-\(N\) chain produces a fully specified computable sequence with

\[
P_N\longrightarrow P^\dagger\text{ in }W_2,
\qquad J(P^\dagger)=J_*.
\]

For its complete quantile encoders and Bayes decoders, an exact optimal pair is specified by

\[
T^\dagger(x)=\liminf_N T_N(x),\qquad
h^\dagger(y)=\lim_N h_N(y).
\]

The decoder limit exists at every real observation and is locally uniform; the encoder agrees almost surely with the optimal quantile map. No head or tail is left unspecified.

The limitation matters: the proof gives no computable modulus for convergence of the policies. The finite chains can change before each prefix stabilizes. Their certified cost errors must not be reported as distances to the limiting policy. The searches are enormous and have not been enumerated. This is an exact limit specification, not a manageable policy formula or an effective exact policy-selection theorem.

If all optimal laws formed a single reflection orbit, a separate proved algorithm would supply a computable policy-convergence modulus, without needing an externally supplied isolation rate. That hypothesis remains unproved. A self-contained computable-analysis counterexample shows why compactness and a computable optimal value alone cannot supply it; it does not assert noncomputability of this optimizer.

Read the three proof notes and independent review in `exact_selection/`.

## 3. Sharper actual-policy tails and finite approximation

Actual complete Bellman responses to competitive Bayes priors have absolutely continuous action laws, explicit bounded densities and Gaussian tail envelopes. Their inverse-source transport has polynomial bounds on every fixed-order real derivative. For any exact global optimizer,

\[
|T(x)-x|\le\frac5{\sqrt{26}}|x|+5\sqrt{67}.
\]

Consequently its asymptotic tail ratio lies between \(1-5/\sqrt{26}\) and \(1+5/\sqrt{26}\), with a strictly positive lower endpoint. This does not prove that the ratio converges or that there are infinitely many jumps.

The improved upper envelope sharpens complete Gaussian clipping. For the checked \(W_2\) budget \(1/18000\), allocating clipping error less than \(1/108000\), the first passing integer cutoff for the exact envelope bound improves from 117 to 108. Independent 512-bit directed arithmetic verifies both cutoffs and failure at the preceding integers. The new finite net still has an enormous number of candidates; no policy enumeration or objective-bound improvement is claimed.

Read `stationary_tail/Actual_Bellman_Density_And_Tail_Envelopes.md`, `stationary_tail/Optimal_Clipping_Envelope_Refinement.md`, and their independent receipts in `audit/`.

## 4. Routes checked and limitations preserved

- Both reflection-mixture symmetrization and odd quantile averaging can increase cost arbitrarily near any symmetric competitive law. The constructions are centered and retain complete tails. They do not prove that optimal symmetry fails.
- An exact Gaussian stationary pair has a positive tangent Hessian but admits improving remote-tail perturbations. This reinforces the previously recorded complete-tail obstruction to inferring a local basin from a tangent spectral gap. The example costs about 0.96 and is not the competitive incumbent.
- The rounding analysis supplies the actual quadratic MMSE response. A complete binary example rules out a proposed universal unit quadratic coefficient; it does not establish an unavoidable global numerical gap.
- Entire convex potentials within the admitted compact class can generate smooth, jump-free encoders with oscillating tail ratios. Bayes self-consistency is essential to any stronger structural conclusion.
- The inherited positive optimal-tail oscillation excludes o-minimal-definable exact tails, including finite exp/log/tanh/ReLU descriptions. It does not exclude every finite-parameter family.
- An analytic positive prior with Gaussian tails can have a noncompact posterior conditional-expectation operator. This blocks a generic smoothing-based isolation argument; the example is not a competitive stationary policy.

These are checked restrictions and obstructions, not substitutes for an all-competitor optimal-policy certificate.

## Remaining mathematical obligations

1. Obtain a manageable independently specified exact complete optimizer-containing class, or another effective method to select an exact optimizer from the complete infinite-dimensional problem.
2. Supply the missing structural or global comparison proof that identifies the desired exact policy, including its endogenous tails. The exact limit representation above is a narrower positive result.
3. Establish the required profile-relaxed and complete-tail control. The literal centered-equality direction has been closed; it must not be substituted for these stronger comparisons.
4. Close the positive certified numerical lower-upper gap. Unevaluated finite minima, necessary moment inequalities and local comparisons are not new numerical global endpoints.

## Verification and recovery

The proofs have independent mathematical reviews; scalar numerical claims use directed arithmetic. This is not proof-assistant verification. The archive contains the Round 20 notes, checkers, audit receipts, state, and a byte manifest. It is incremental: restore the prerequisite archives in the recorded order before replaying inherited dependencies. No unfinished calculation is claimed to be running after this checkpoint.
