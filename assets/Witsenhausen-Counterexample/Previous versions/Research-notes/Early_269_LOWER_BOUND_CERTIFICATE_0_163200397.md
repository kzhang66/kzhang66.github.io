# Lower-bound certificate for the scalar Gaussian Witsenhausen benchmark

Let X∼N(0,25), Z∼N(0,1) be independent and K=1/25. For every measurable finite-cost encoder T and decoder h,
\[
 E[K(T(X)-X)^2+(T(X)-h(T(X)+Z))^2]\ \ge\ J^\star\ \ge\ L=
 \frac{163200397244416518037848712745133289345819234461611466244648}{10^{60}} .
\]
This L is exact. The checker rounds a slightly larger internal rational down to L. Both are in the current exact-results JSON. File references below use base/ for the extracted predecessor and score/ for the new argument.

1. **All measurable pairs.** At fixed action law Q, conditional expectation minimizes risk R(Q), and increasing Gaussian quantile transport minimizes effort. Thus J(T,h)≥J★=min_Q[W₂²(N(0,25),Q)/25+R(Q)]. Centering a minimizing law preserves optimality. No symmetry, staircase or finite-parameter assumption enters. See the embedded C23 foundation, proof 01, and base/DETAILED_PROOF_MAP.md §1.
2. **An attaining unrestricted optimizer.** If J★>M=0.16320047, the conclusion is immediate. Otherwise, the source-preserving Gaussian perturbation and rounding to the complete 0.1 action lattice compare the original optimum with an auxiliary lattice cost. Before the new decoder correction its averaged feasible cost is at most (1+b)J★+a−(1+b)s−Qₑ, where Qₑ≥vd, d=0.0001087, v=b−q_OU>0. Here a,b,q_OU are the transfer coefficients, and s is the signed-channel credit in the 0.16321 case. See foundation proofs 02–09 and 18, predecessor addition/lower_credit/Entropy_Credit.md §§1–2, base/channel/ and score/Score_descent.md §1. The loss from infinite-dimensional rounding is charged here.
3. **The same optimizer and the same rounded encoder.** In its original channel put g(y)=E[Z|Y=y] and q(y)=E[Z²−1|Y=y]. For the actual rounding error e, Stein's identity and the wrapped Gaussian comparison give E q(Y+e)≥c₀=0.000718711287 and E g(Y+e)²≤n₀=0.974839330712. Adding (c₀/n₀)g to the translated decoder reduces the auxiliary averaged cost by at least D₀=c₀²/n₀=516545914061196369/974839330712000000000000. This is an explicit admissible decoder. The optimizer and encoder used in step 2 are unchanged in this comparison. See score/Score_descent.md §§2–4.
4. **Every admitted lattice response.** Choosing near-average phases and minimizing the corrected decoder's action cost over the entire lattice preserves the admission budget. Interpolating the Gaussian source and charging both tails bounds every admitted cost below by C(1027/6250)+C R_min/2−e_src+H, where C=499959313869/500000000000 and R_min=156184926989/11529215046068469760000. The 178 ordered source knots enter at this step. Exterior endpoint bounds cover the unbounded action choices. See foundation proofs 10–17, 19 and 21, predecessor addition/a/native_margin and addition/debt, and base/packets/.
5. **Every residual assignment.** Fixed integer prices give 178 exhaustive local minima summing to 19,742,326,001. The global ordered dynamic program gives −6,394,323,570 for its remaining term. Hence H≥13,348,002,431/10¹⁵. A separately coded minimization reproduces both sums. See base/dual/Packet_dual.md and base/independent/dual.md. Writing G=C(1027/6250)+C R_min/2−e_src+13,348,002,431/10¹⁵, every admitted lattice cost is at least G.
6. **The unrestricted conclusion.** Combining steps 2–5 gives
\[
 J^\star\ge\frac{G-a+(1+b)s+vd+D_0}{1+b}
 =L_{\rm prev}+\frac{D_0}{1+b}\ge L.
\]
Here L_prev is the predecessor's internal exact lower. The second checker independently reconstructs G from the native, source and packet receipts and checks the equality. The internal bound is below M, completing both cases. See score/Score_descent.md §§1,4 and both score/ checkers.

**Finite minima and numerical arithmetic.** The inherited certificate uses exhaustive covers, exact ordered dynamic programs and analytic exterior bounds. Fixed witnesses may have been discovered by numerical optimization. The lower requires no locally estimated minimum. The final correction is a rational choice in an explicit quadratic inequality, verified with Python integers and fractions.Fraction. The two new checkers use different treatments of the Gaussian integrals and square roots. The predecessor also uses Arb/Acb, MPFR, GMP, range-checked integer tables and explicitly audited binary64 steps. base/DETAILED_PROOF_MAP.md and the embedded foundation specify each stage and its arithmetic.

**History.** Round 39 on September 20 first crossed 0.16. It coupled eight ordered fibre problems with exact minimum-cost messages. The August 17 bound above 0.1250713338665834 used a six-rank genie grouping. See the embedded C23 certificate §f.

**Assumptions and honesty check.** The model, the written proofs and correct execution of the specified arithmetic and software are required. I found no additional heuristic assumption or unverified numerical subclaim on which the lower depends. **(i) This lower is proved for all admissible policies by a written proof with machine-checkable numerical certificates.** External peer review and proof-assistant verification remain outstanding. The exact value of the optimum remains undetermined.
