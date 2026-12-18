# Audit of the apparent density contradiction in the Witsenhausen literature

Date: 2026-09-11. Scope: the inspected arXiv v1 of Maël Le Treust and Tobias J. Oechtering, *Continuous Random Variable Estimation is not Optimal for the Witsenhausen Counterexample*, arXiv:2102.02673, 4 February 2021. This note supplies an independent mathematical check, not a claim of a published correction.

## Finding

The inspected preprint's density-based lower bound cannot be correct as stated. Its Gaussian replacement in Sec. V-A, equations (25)–(26), is invalid, and explicit deterministic scalar policies with absolutely continuous internal-state laws violate its Theorem 2 bound. The conflict is substantive; calling the paper a vector-valued variant does not resolve it.

The broad structural properties of an optimal first-stage map—strict increase, piecewise real analyticity, and a real-analytic left inverse—were already stated by Wu and Verdú in 2011. The no-density conclusion of the inspected 2021 preprint should not be used to contradict those properties or establish novelty of their rediscovery.

## 1. Exact primary-source locations and scope

Primary full text: [arXiv:2102.02673 PDF](https://arxiv.org/pdf/2102.02673).

- Printed PDF p. 2, Definition 1, uses a noncausal vector encoder and causal decoder; the class is restricted to variables with densities.
- P. 2, Definition 3, equations (10)–(11), also imposes that restriction on the auxiliaries in the information-theoretic characterization.
- P. 2, Theorem 2, equation (13), claims the best continuous-law estimation cost equals a linear-policy/time-sharing curve.
- P. 4, Sec. V-A, equations (24)–(26), passes from an arbitrary optimizer to a Gaussian distribution with the same covariance.
- P. 3, conclusion, extends the claimed restriction to the original scalar problem.

The inspected arXiv abstract lists only v1. No formal erratum was located, but later work makes a materially narrower claim: [Le Treust–Oechtering, arXiv:2211.09200v1](https://arxiv.org/pdf/2211.09200), Definition 8 on p. 7 and Theorem 11 on p. 8, imposes a jointly Gaussian law. Its equation (25) gives the same convex-envelope formula under that restriction. The currently retrieved [*Causal Coordination for Distributed Decision-Making*, arXiv:2401.16926](https://arxiv.org/pdf/2401.16926), Theorem III.3 on p. 5, also explicitly requires joint Gaussianity. These later theorems do not rule out non-Gaussian densities. This is a scope comparison, not a claim that either paper contains an explicit acknowledgment of the earlier proof defect.

## 2. The invalid Gaussian comparison

Write \(Q'\) for a non-Gaussian law of \((X_0,W_2,U_1)\), and \(Q\) for the centered Gaussian law with the same covariance, as in equation (24). Let \(X_1=X_0+U_1\), \(Y_1=X_1+Z\), and let

\[
v_G=\operatorname{Var}_{Q}(X_1\mid Y_1,W_2).
\]

Under \(Q\), the conditional variance is constant and the conditional mean is linear. Under \(Q'\), the same linear predictor has the same mean squared error, because this error depends only on the covariance. Consequently the universally valid comparison is

\[
\operatorname{mmse}_{Q'}(X_1\mid Y_1,W_2)\le v_G.
\tag{A}
\]

The displayed chain (25)–(26) instead asserts the opposite inequality by treating a conditional entropy-power lower bound under \(Q'\) as the Gaussian conditional variance under \(Q\). For logarithms to base 2, the valid entropy-power statement is

\[
\operatorname{mmse}_{Q'}(X_1\mid Y_1,W_2)
\ge \frac{2^{2h_{Q'}(X_1\mid Y_1,W_2)}}{2\pi e}.
\tag{B}
\]

There is no equality between the right side of (B) and \(v_G\) just because the two joint laws share a covariance. Equality in the entropy-power step requires the appropriate Gaussian conditional residual structure. If the unsubscripted entropy in (25) is instead interpreted as entropy under \(Q\), then (25) itself is false in general. Neither reading validates the argument.

Thus the Gaussian lower-bound conclusion fails at this explicit step, independently of any ambiguity about admissible auxiliary variables.

## 3. A deterministic scalar counterexample to the claimed density bound

All estimates below are analytic. Set

\[
X\sim N(0,10),\qquad Z\sim N(0,1),\qquad B=3\operatorname{sign}(X),
\]

and use the bounded smooth decoder

\[
g(y)=3\tanh(3y).
\]

This is the posterior mean for the binary internal state \(B\). Its Lipschitz constant is at most 9. Put

\[
P_0=E(B-X)^2=19-6\sqrt{20/\pi}.
\]

Its estimation error obeys the hard-decision upper bound

\[
S_0=E(B-g(B+Z))^2
\le 36\Phi(-3)
\le 12\varphi(3)
<\frac1{16}.
\tag{C}
\]

The last inequality follows directly from \(\varphi(3)=e^{-9/2}/\sqrt{2\pi}\). For example \(\sqrt{2\pi}>12/5\) and the first nine positive Taylor terms show \(e^{9/2}>80\), giving \(\varphi(3)<1/192\).

Now take the deterministic first-stage internal-state map

\[
T_\epsilon(x)=3\operatorname{sign}(x)+\epsilon x,
\qquad \epsilon=10^{-3}.
\tag{D}
\]

It is strictly increasing and piecewise affine. Its internal-state law has the explicit Lebesgue density

\[
f_\epsilon(t)=
\begin{cases}
\epsilon^{-1}\rho_{\sqrt{10}}((t-3)/\epsilon),&t>3,\\
\epsilon^{-1}\rho_{\sqrt{10}}((t+3)/\epsilon),&t<-3,\\
0,&|t|<3.
\end{cases}
\tag{E}
\]

There is no mass at \(t=\pm3\). The first action \(T_\epsilon(X)-X\) also has a density, since it is affine with nonzero slope on each source half-line. The decoder action \(g(T_\epsilon(X)+Z)\) has a density because \(g\) is a smooth strictly increasing bijection from \(\mathbb R\) to \((-3,3)\), and the observation has a positive smooth density.

Its first-stage power is

\[
P_\epsilon
=10(1-\epsilon)^2+9
-6(1-\epsilon)\sqrt{20/\pi}.
\tag{F}
\]

Elementary bounds \(3<\pi<22/7\) give \(3<P_\epsilon<4\).

Let \(S_\epsilon\) be the estimation cost with the displayed fixed decoder. By the Lipschitz bound,

\[
\begin{aligned}
\left\|T_\epsilon(X)-g(T_\epsilon(X)+Z)
-[B-g(B+Z)]\right\|_2
&\le 10\epsilon\|X\|_2,\\
\sqrt{S_\epsilon}
&\le \sqrt{S_0}+10\epsilon\sqrt{10}
<\frac14+\frac1{25}
=\frac{29}{100}.
\end{aligned}
\]

Therefore

\[
S_\epsilon<\frac{841}{10000}<\frac12.
\tag{G}
\]

For \(Q=10,N=1\), the interval in Theorem 2 is

\[
[P_1,P_2]=[(8-\sqrt{60})/2,(8+\sqrt{60})/2],
\]

which contains \((3,4)\). Its claimed formula consequently gives

\[
S_c(P_\epsilon)=\frac{9-P_\epsilon}{10}>\frac12.
\tag{H}
\]

Equations (G) and (H) contradict that purported lower bound using an ordinary deterministic scalar controller, a smooth decoder, and an internal-state density. Repeating this controller independently at every vector coordinate also gives an admissible causal-decoder vector strategy with exactly the same per-coordinate costs.

This counterexample refutes the claimed density lower bound. Alone, it does not establish that every exact optimizer has a density; that stronger structural conclusion is addressed separately below.

## 4. Joint-density interpretations do not repair the bound

One might read the word continuous as requiring a joint density of \((X_0,U_1,W_2)\), thus excluding deterministic scalar first actions. Even this interpretation cannot rescue the Gaussian replacement.

Take independent standard Gaussians \(E,W_1,W_2\), independent also of \((X,Z)\), and define

\[
\widetilde T_\delta=B+\delta E,
\qquad U_1=\widetilde T_\delta-X,
\qquad \delta=10^{-2}.
\]

The internal state has a smooth two-component Gaussian-mixture density. The triple \((X,U_1,W_2)\) has a joint density, with finite Gaussian-tailed moments and well-defined differential entropies needed for the comparison. The auxiliary variables are independent of the source and channel, so

\[
I(W_1;Y\mid W_2)-I(W_1,W_2;X)=0.
\]

Thus the information constraint of equation (11) holds. The first cost is \(\widetilde P_\delta=P_0+\delta^2\in(3,4)\). With the same decoder,

\[
\sqrt{\widetilde S_\delta}
\le \sqrt{S_0}+10\delta<\frac{7}{20},
\qquad
\widetilde S_\delta<\frac{49}{400}<\frac12.
\]

If a joint decoder-output density is additionally desired, add an independent centered Gaussian of arbitrarily small variance to \(g(Y)\). Its variance simply adds to the estimation cost, preserving the strict gap. Requiring a joint Lebesgue density for the complete tuple including \((X_0,U_1,X_1)\) would be impossible for every controller because the model itself imposes \(X_1=X_0+U_1\).

## 5. Why an analytic left inverse implies absolute continuity

Primary bibliographic record: Yihong Wu and Sergio Verdú, *Witsenhausen's counterexample: a view from optimal transport theory*, IEEE CDC/ECC 2011, pp. 5732–5737, DOI [10.1109/CDC.2011.6160829](https://doi.org/10.1109/CDC.2011.6160829). The [Princeton author-institution abstract](https://collaborate.princeton.edu/en/publications/witsenhausens-counterexample-a-view-from-optimal-transport-theory/) states strict increase, piecewise real analyticity, and a real-analytic left inverse for the optimal map. The exact theorem number was not independently verified from the full original PDF in this audit.

The relevant implication requires only an elementary measure argument. Suppose \(G(T(x))=x\) for almost every source point, and \(G\) is locally Lipschitz on an open set containing the occupied action values. Real analyticity is more than sufficient. For any Lebesgue-null set \(A\),

\[
\{x:T(x)\in A\}\subseteq G(A)+\text{an exceptional source-null set}.
\]

A locally Lipschitz real function maps Lebesgue-null sets to Lebesgue-null sets: cover its domain by countably many compact intervals on which it is Lipschitz. Since the Gaussian source has a density, \(P(T(X)\in A)=0\). Hence the internal-state law is absolutely continuous.

This argument does not require continuity of \(T\), exclude jumps, or assume its derivative is bounded away from zero. In particular, gaps in the support caused by jumps are fully compatible with an absolutely continuous internal-state law.

## 6. Consequence for our research and novelty assessment

The inspected 2021 no-density claim is not reliable evidence against the existing analytic-inverse structure. The direct counterexample and the invalid covariance-to-entropy substitution are sufficient to reject that specific bound as stated; the later literature expressly restricts the analogous result to joint Gaussianity. None of this establishes any of our stronger finite-dimensional, geometric-tail, or finite-jet assertions. Those assertions still require separate proof and separate priority checks.

Monotonicity, piecewise analytic branches, and analytic inversion should be attributed to the earlier literature rather than presented as newly discovered results. No claim is made here that this audit itself is the first observation of the defect.
