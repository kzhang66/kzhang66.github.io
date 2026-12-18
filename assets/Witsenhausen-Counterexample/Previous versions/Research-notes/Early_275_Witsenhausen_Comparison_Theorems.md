# Comparing different candidate policies in Witsenhausen’s benchmark

Let \(X\sim N(0,25)\), \(Z\sim N(0,1)\) be independent, \(U=T(X)\), \(Y=U+Z\), and \(J(T,h)=E[(U-X)^2/25+(U-h(Y))^2]\). The quantifier in \(J^\star=\inf_{T,h}J(T,h)\) includes all finite-cost measurable controllers on the real line. For a fixed action law, increasing source assignment minimizes effort and the actual posterior mean minimizes estimation loss. Wu and Verdú give the transport formulation and the qualitative analytic left inverse of an optimal encoder. [Wu and Verdú, CDC 2011](https://www.stat.yale.edu/~yw562/reprints/wasswitz.cdc11.pdf)

**Status of the two original questions.** An independently prescribed practical exact class containing an unrestricted optimizer and a specified complete controller certified jointly optimal both remain open here. The previous compact-head theorem compared policies sharing prescribed moments and exterior. The following results compare different moment values, leave both tails free, and distinguish approximate synthesis from exact containment.

## The strict cost gap for period-200 policies

For period 200, allow every measurable team satisfying \(T(x+200)=T(x)+200\) and \(h(y+200)=h(y)+200\). The best cost in this family, denoted \(C_{100}\) for the fundamental interval from −100 to 100, is attained. The two-sided comparison is
\[
               10^{-527}<C_{100}-J^\star<6.438\times10^{-17}.
\]
No particular value of either minimum was assumed in taking the difference. For the upper bound one wraps a true optimum onto the circle, bounds the loss from withholding the winding number, and lifts a minimizing circle policy back to a complete team on the line.

The strict lower bound has a direct interpretation. Choose an increasing encoder of the best equivariant team and recompute its Bayes decoder using the actual Gaussian source. For every real observation,
\[
          h_Q(y+200)-h_Q(y)<200 .
\]
Indeed the change of source variable by 200 weights its original posterior by \(e^{-200X/25}\). This strictly decreasing weight has negative conditional covariance with the increasing nonconstant action. A lower bound on posterior masses in two separated source regions quantifies how much the equivariant decoder loses. The exponent 527 proves strict exclusion; it does not estimate the actual loss tightly.

More generally, **every fixed finite period** for \(h(y)-y\) has an explicit positive uniform cost gap even when the encoder is arbitrary. If the period is at most \(5.8\), the cost exceeds \(0.167500798\), above the feasible benchmark. Revealing the actual action still leaves a periodic residual estimator uncertain which Gaussian noise value produced the observed residue. The binary variance of two such noise values gives a uniform second-stage loss floor. See *global/Spectral_comparison.md* §2 and *core/Periodic_gap.md*.

A separate exact exclusion applies on an arbitrarily short observation interval. Fix a positive number of pieces and a polynomial degree. A decoder piecewise polynomial within those bounds on that interval has a **uniformly positive** cost gap, with arbitrary free breakpoints, arbitrary behavior outside, and every measurable encoder allowed. This includes a fixed finite ReLU decoder architecture. Otherwise a near-optimal sequence would yield a true Bayes decoder agreeing with a polynomial on a subinterval. Analytic continuation of its Gaussian density then forces the decoder to be globally affine, which has cost at least \(24/25\). The same proof covers any one fixed finite-dimensional space of entire functions on each piece. This gap is qualitative.

## What every low-cost observation law must look like

For **any** measurable pair of cost at most \(0.167\), the actual observation density has at least three distinct strict local maxima in \((-16,16)\). At least one maximum lies in each of \((-12,0)\) and \((0,12)\). These conclusions apply even to suboptimal pairs. A globally unimodal observation density forces cost above \(0.31584\). Moreover, the action law of a competitive team is at Wasserstein-1 distance greater than \(0.00105\) from every reference law whose unit-Gaussian convolution has at most two modes in \((-26,26)\).

The proof uses the sign of the Bayes decoder relative to the identity, which equals the sign of the observation density derivative. Each prohibited arrangement of signs puts a lower bound on squared estimation loss on one side of the true action. The checker covers all allowed peak and valley positions, including extra valleys at the edges of the observation interval. The exact floor for the at-most-two-mode hypothesis on \((-16,16)\) is \(2188903811556753/13107200000000000>0.167\). Independently, agreement to within \(0.001\) with any Gaussian law at all 115 specified characteristic-function samples forces \(J>0.27\). These tests exclude entire neighborhoods of laws from the unrestricted search. See *policy/Observation_modes.md* and *global/Spectral_comparison.md* §1.

## Comparing costs when the moments are allowed to change

For \(m=E[\cos(U/6)]\), write \(C(m)\) for the minimum of the original cost on that moment slice. Let \(\mu_t\) be the moment of any global minimizer after adding the scalar charge \(tE[\cos(U/6)]\). For every \(0\le s<t\le0.01\), the slices are distinct and
\[
                 C(\mu_t)-C(\mu_s)\ge 5\times10^{-6}(t^2-s^2).
\]
This orders a continuum of constrained global minima. The proof works with all measurable policies and with any selection of priced optimizers. It does not yield the numerical location of an unpriced optimal moment. The argument and directed constants are in *select/Cosine_price.md*.

There is also a finite global comparison whose inputs are known from the benchmark alone. Partition \([-40,40]\) into 8,000 equal source cells and retain both unbounded tail cells. Replace each cell by its conditional Gaussian mean. The resulting problem has 8,002 known masses, one real action per mass, and exact Bayes decoding. Write \(V_c\) for its global minimum and \(q\) for the source quantization mean-square error. Then
\[
 V_c+q/25-1.000001\times10^{-6}<J^\star\le V_c+q/25 .
\]
The lower comparison comes from integrating the error of the source quadrature against the jump and continuous parts of an optimal encoder. The upper comparison lifts a finite policy to a real-line team. The lifted finite family still misses the exact optimum: adding \((X-E[X\mid\text{cell}])/500\) to a constant action on each central cell strictly improves cost, even after allowing arbitrary initial tail policies. Neither checker evaluates the global minimum \(V_c\), so the displayed formula does not give a new absolute numerical endpoint. See *dual/Source_centroid_comparison.md* and *dual/Sharp_order_and_strict_gain.md*.

For a different finite reduction, 442 auxiliary atoms give 883 position and independent weight coordinates. For each trial on a prescribed grid, one minimizes a strongly convex functional over all competitive laws on \([-75,75]\). The smallest such value \(W\) satisfies \(W-1.409\times10^{-6}\le J^\star\le W\), including unrestricted-tail error. The auxiliary atoms specify the penalty in the convex problem. The minimizing action law need not be atomic. The grid is very large and \(W\) has not been evaluated. See *moment/Sparse_price_witnesses.md* and *moment/Positive_latent_comparison.md*.

## What would identify the actual controllers?

One can now reconstruct both controllers from **noisy measurements of an optimum**, with a stated error and without prescribing an exterior law. At 1,413 specified frequencies, suppose the complex values \(E[e^{i\omega Y}]\) are supplied to absolute error \(10^{-88}\). A finite trigonometric sum gives a decoder, followed by one scalar global best response at each source. Under the actual source and observation laws the encoder RMS error is below \(2.224\times10^{-18}\), the decoder RMS error below \(10^{-38}\), and the excess team cost below \(10^{-76}\). These are policy distances to the optimizer furnishing the measurements. There is no numerical claim about the actual measurements. See *class/Noisy_observation_recovery.md*, especially §5.

Alternatively, readings from one genuine analytic encoder branch on a quarter-unit source interval determine the team to arbitrary prescribed norm error with an explicit precision bound. This closes a stability question left by qualitative analytic continuation. The required precision is severe: the bound at action radius 200 uses 128,000 readings, each accurate to \(10^{-760000}\). A consequence with no supplied data is that on every such branch no affine function can fit all 2,300 specified source nodes within \(10^{-12000}\), even if both tails and the full decoder are freely reoptimized. See *core/Local_data.md*.

The unresolved step is to select one unpriced optimal law from the benchmark itself. The period-200 minimizer is provably disqualified. The computed exclusions and the cosine ordering retain many competing measurement vectors. The finite global reductions have not selected a winning vector, and none of the reconstruction bounds supplies its values. The accompanying archive gives proof locations, numerical witnesses, commands, and arithmetic details. Its replay checks finite calculations; mathematical review is still required for the analytical arguments.
