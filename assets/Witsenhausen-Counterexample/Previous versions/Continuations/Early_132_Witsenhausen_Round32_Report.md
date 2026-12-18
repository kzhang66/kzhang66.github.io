# Witsenhausen research — Round32

**The two requested goals are not both solved.** This round develops a different exact comparison method and a more concrete description of encoder best responses. It does not identify or certify an unrestricted global optimizer. The previously certified original-problem bracket remains

\[
0.15948078207220<J_*<0.16692231009610.
\]

## What this round establishes

### 1. A constructive description of the actual encoder law

For any decoder in our exact optimizer-containing class, define

\[
f_h(u)=.04u^2+\mathbb E[(u-h(u+Z))^2],\qquad g_h=f_h^{**}.
\]

The double conjugate is the lower convex envelope on the whole real line. The law of its global encoder best response has the exact CDF

\[
\boxed{H_h(u)=\Phi\!\left(\frac{g_h'(u)}{.4}\right).}
\]

This law has a density. The encoder consists of analytic inverse branches, with jumps determined by globally supporting common tangents of f_h. There are only finitely many branches and exceptional points on each bounded source interval. The accompanying proof gives an explicit, uniform, though large, bound for the number of pieces on a bounded action interval.

This makes the first goal more concrete: the unknown optimum can be sought through analytic branches and their supporting chords. It does not give a practical finite list of all possible branch patterns or identify the optimal decoder. Related analytic regularity is already in the literature; no discovery or priority claim is made.

### 2. An exact global comparison, with its missing inequality exposed

For a reference law nu and a competitor mu, the cost difference splits exactly into a first-variation term, a nonnegative transport remainder, and the improvement obtained by changing the decoder:

\[
F(\mu)-F(\nu)=\int(K\psi_\nu+R_\nu)\,d(\mu-\nu)
 +K D_G(\mu,\nu)-\mathcal R(\mu;h_\nu).
\]

The report supplies the CDF formula for D_G, the exact regret formula, and the assumptions needed for the identity. An alternative Bellman-slack identity works directly with encoders and does not require a differentiable transport potential.

This retains the decoder's information restriction exactly. A global certificate would follow from controlling the decoder improvement by the remaining positive terms uniformly over competitors. **That uniform inequality has not been proved.**

### 3. A proved spectral benchmark and an explicit nonlinear witness

At a Gaussian action law N(0,s²), the full CDF Hessian diagonalizes in Hermite modes. With a=s²/(1+s²), the ratios of the negative MMSE curvature to the positive transport curvature are exactly

\[
\lambda_j=\frac{(j+1)^2a^{j+2}}{K\sigma s^3}.
\]

This distinguishes two mutual best responses that both cost .96. The small-variance one has strictly positive second variation in every nonzero direction in the specified CDF Hilbert space. The large-variance one has a nonlinear descent direction even when mean and variance are preserved.

For the latter, the notes give an explicit positive density

\[
f_\epsilon(u)=f_s(u)[1+10^{-7}\operatorname{He}_6(u/s)],
\quad s=(5+\sqrt{21})/2,
\]

its quantile encoder, and its Bayes decoder. Analytic remainder bounds and exact integer checks prove cost strictly below .96−8×10⁻¹⁴. This is a diagnostic counterexample to treating mutual best response as sufficient. It does not improve the .16692231 incumbent.

## What the new computations indicate

Using the saved candidate's eleven finite action bands and its 66-node decoder proxy, the largest within-band spectral ratio is approximately .964849111185. Three quadrature resolutions agree to roughly 12 decimal places. The absolute-kernel comparison is approximately .97400706.

These are encouraging numbers for a certificate restricted to fixed bands and masses. They are **not certified bounds**: the calculation has not enclosed integration error, decoder-proxy error, the true tails, or variation across a whole neighborhood. A preliminary unrestricted CDF screen also included signed gap perturbations that are not feasible at the candidate; those cannot be called descent directions.

The remaining global problem includes moving probability between bands, moving or creating bands, and controlling the tails. No claim that the candidate's basin contains every optimizer is justified yet.

## Literature and validation

The transport and analytic-regularity connection is [Wu–Verdu, CDC 2011](https://www.stat.yale.edu/~yw562/reprints/wasswitz.cdc11.pdf). The full PDF was inaccessible during this turn, so the notes distinguish recovered indexed excerpts from independently supplied proofs. [Kulkarni's author slides](https://svan2016.sciencesconf.org/conference/svan2016/pages/05_AnkurKulkarni.pdf), slides 31–35, describe a different policy-product LP relaxation; no tightness result from it is assumed here.

The code independently checks the Gaussian kernel calculation against the closed-form spectrum, reproduces the candidate band diagnostics, and verifies the explicit descent witness with integer/rational arithmetic. All proofs, scripts, input policies, and numerical outputs are in the accompanying Round32 archive.
