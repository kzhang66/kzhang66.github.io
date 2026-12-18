# What can be recovered about an unrestricted Witsenhausen optimizer?

For independent \(X\sim N(0,25)\) and \(Z\sim N(0,1)\), write \(U=T(X)\), \(Y=U+Z\), and
\[
 J(T,h)=E[(U-X)^2/25+(U-h(Y))^2].
\]
The infimum is over all measurable pairs. An optimal pair has an increasing first-stage action map and the Bayes decoder of its actual action law, up to null sets. A full equilibrium means each controller is an optimal response when the other is held fixed. Every global optimum is an equilibrium. Earlier work exhibits suboptimal equilibria for this model.

The two questions are whether an independently specified **practical exact class** contains an unrestricted optimum, and whether one can **give a complete policy and prove its joint global optimality**. Both remain unresolved in this work. The results below give precise comparisons against arbitrary changes of both controllers, and explicit facts that any proposed solution must satisfy.

## 1. Every optimum has large jumps and an analytic branch at ordinary source scales

The following conclusions hold simultaneously for every full equilibrium of cost at most \(0.167\), including every unrestricted global optimum. They allow asymmetric encoders, arbitrary tails, and arbitrarily many other branches.

| Source interval | Required behavior of the canonical first-stage action \(T\) |
|---|---|
| \((-12,0)\) and \((0,12)\) | Each contains a jump of action height greater than \(0.6\). |
| \((-16,16)\) | At least three distinct jumps have action height greater than \(1/4\). |
| \((-5.75,5.75)\), \((-8,8)\), \((-14,14)\) | These contain a jump greater than \(3.75\), \(4\), and \(4.125\), respectively. Overlapping intervals can use the same jump. |
| \([-10,10]\) | At least one of the 80 quarter-unit grid cells lies wholly in an analytic branch with \(0.0125<T'(x)<0.31\). |

For example, if the two signed intervals each supply a jump and these are the only two jumps larger than \(1/4\) in \((-16,16)\), a full-cost comparison gives
\[
 J\ \ge\frac{459363043063278616607}{2748779069440000000000}>0.167 .
\]
It covers all placements of the two cuts. The computational proof checks explicit lower inequalities for continuous input and action intervals. No local optimizer is used to conclude a global minimum. There is also a consequence for the actual second controller. The jump greater than 4 implies its posterior-mean decoder has slope greater than 4 at a point of \((-22,22)\).

The smooth branch comes from a different comparison. For **every measurable pair** of cost at most \(0.167\), its second-stage loss satisfies \(R\le35862101/375000000\). At equilibrium this places substantial source probability on low-risk actions. Pairwise Gaussian risk bounds separate those actions into groups; strict curvature and the endpoint supporting lines put each nontrivial group on a single active branch. In the specified central region the branches cover more than \(0.29975\) of the entire source probability. Supplying one exact branch function would determine the complete equilibrium by analytic continuation and global pointwise minimization; its values on the guaranteed grid cell are unknown.

Proofs and inputs are in *global/Proof.md*, *phase/certificate/README.md* and *core/Central_chart.md*.

## 2. Joint global comparison on specified moment data

Let \(F_Q\) denote the CDF of an action law \(Q\) and \(j(Q)\) its cost after optimizing both source assignment and decoding. Fix the action measure outside \([-15,15]\) and the first 275 normalized moments inside. On this class with transport effort at most \(0.167\), there is a unique globally minimizing law \(Q_0\). For every member,
\[
 j(Q)-j(Q_0)\ \ge\ 0.30\int_{-15}^{15}(F_Q-F_{Q_0})^2\,du .
\]
An arbitrary measurable competing pair with that law costs at least \(j(Q)\). The estimate allows all central cuts, all central action values and the entire decoder to change together. It identifies the actual optimal central measure if its moments and exterior are supplied. The proof estimates the negative curvature of the reoptimized decoding loss by a Hermite and Chebyshev expansion, and shows it is strictly dominated by the transport curvature on this moment slice.

For an exact whole-line version one may instead prescribe the mass and first moment on each of an explicit countable partition of the action line. The resulting joint cost has a convexity margin greater than \(0.48\) in squared CDF distance. There are infinitely many unknown cell statistics. Proofs are in *core/Compact_head_moments.md* and *core/Whole_line_cells.md*. The universal countable-partition result and the compact-head comparison do not use the historical tail-shape analysis.

## 3. Complete-policy approximation from finite data, with no exterior input

There is also a recovery statement about the **policy itself**, with an error measured on the original unbounded Gaussian source. For any unrestricted optimum, clip its action to \([-A,A]\) and take the first \(d\) normalized moments. Feed those exact numbers to the compactly supported convex reconstruction of §2, then use increasing transport and its own Bayes decoder. The following bounds hold without knowledge of the original exterior or cuts.

| \(A\) | Number of input moments | Excess cost below | RMS encoder error below |
|---:|---:|---:|---:|
| 75 | 6,311 | \(1.163\times10^{-6}\) | 1.902 |
| 100 | 11,198 | \(3.475\times10^{-15}\) | 0.01745 |
| 150 | 25,158 | \(1.959\times10^{-40}\) | \(1.153\times10^{-8}\) |
| 200 | 44,701 | \(1.392\times10^{-76}\) | \(1.313\times10^{-17}\) |

For the last row the RMS **decoder** error under the true observation law is below \(6.6\times10^{-7}\) over the whole line. Each row assumes exact input moments. No tolerance to errors in those inputs is asserted. The reconstruction controls the distance to each optimizer that supplied its data, including the positions of its moving cuts in source norm. The proof uses Gaussian tails, the convexity gap, and the Bayes projection identity. See *core/Compact_head_moments.md*, final section.

A smaller family suffices for **cost alone**. When the decoder is the Gaussian Bayes rule of an adjustable 195-atom prior in \([-75,75]\), and the encoder is reoptimized over the entire source, its best achievable cost \(D\) satisfies \(0<D-J^\star<9.477\times10^{-7}\). The argument constructs positive quadrature for an unknown optimal law and proves an error estimate. It does not obtain the minimizing 195-atom prior. For every fixed \(N\ge1\), allowing the \(N\) atoms to range over the entire real line still leaves the positive all-encoder gap
\[
 D_N^\infty-J^\star\ \ge\ 10^{-170}(10^{10}N^2)^{-4N}.
\]
See *class/Positive_atomic_decoder_reduction.md* and *class/Why_atom_counts_must_diverge.md*. Thus this explicit finite-decoder architecture cannot supply exact inclusion, even in principle.

## 4. The unresolved implications

**Practical exact class.** Using the archived Round 88–91 tail estimates, the new finite-observation argument shows that a sufficiently fine dyadic grid on a preassigned observation interval distinguishes all actual optimizers. Extending the inverse on a larger compact class of mutual best responses with specified tail bounds gives a finite-dimensional family containing all unrestricted optimizers. The argument does not provide a usable grid size or conditioning constant. The finite-moment rows above have concrete dimensions and error bounds, but give exact recovery only with further exterior data or an infinite sequence of measurements. See *coerc/Finite_density_grid.md*, *coerc/Finite_regular_classes.md*, and *coerc/Encoder_metric.md* for the hypotheses behind the existential reduction.

**Identifying a globally optimal pair.** No values for an optimal measurement vector or entire analytic branch have been derived. The convex comparisons establish that a different law on the *same* specified slice is more expensive. They do not order the minima of different slices. The earlier rejection of the literal R73 core still applies irrespective of its tail completion. Neither the finite approximation nor the existence of a scalar that uniquely selects a minimizer *among already optimal policies* certifies any named policy against unrestricted competitors.

The archive includes the proofs, their numerical witnesses, checkers, and a map of the auxiliary results on sign choices, tail phases, and second variations. The replay verifies the finite inequalities and records the commands and outputs. The analytic implications and the inherited lemmas identified in the archive require mathematical review. This report supplies no new global numerical lower bound.
