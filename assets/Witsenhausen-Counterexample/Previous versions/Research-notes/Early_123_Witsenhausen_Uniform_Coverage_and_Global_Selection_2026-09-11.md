# Witsenhausen: uniform analytic coverage and the unresolved global selection

Analytical research continuation, 11 September 2026. Canonical parameters: \(K=1/25\), \(X\sim N(0,25)\), and independent \(Z\sim N(0,1)\).

The controlled action is \(T(X)\), the second controller observes \(T(X)+Z\), and the objective is

\[
J(T,h)=E\{K[T(X)-X]^2+[T(X)-h(T(X)+Z)]^2\}.
\]

## Outcome and scope

This continuation supplies a complete abstract repair of the uniform chart-coverage argument and directly expands two of its substantial inputs: actual-tail entry into the reference coordinates, and bounded holomorphy for arbitrary simultaneous fine tail perturbations. It also proves injectivity of the posterior-to-first-controller response map, independently of the tail program.

It does **not** identify a specified canonical globally optimal policy. The original problem is therefore not solved here. The requirement is a policy together with a global proof; neither uniqueness nor a closed-form formula is required. An unsolved reduced system, an existence theorem, or an optimizer used as a chart center does not meet that requirement.

The specific previous objection that finite-support centers may require shrinking chart radii is resolved by the theorem below. This does not turn the whole proposed policy-class theorem into an independently re-proved result: it still uses the retained all-blowdown classification, universal reference construction, full Fredholm calculation, and finite Bellman-feasibility construction. The appendices say exactly where those inputs enter. No literature-priority claim is made.

## 1. The uniform coverage repair

Use the fixed real-coordinate tail space

\[
E_{\rm tail}=c_0\oplus\left(\bigoplus_i C^1(I_i),
\quad \|u_i\|_i=b_i\|u_i\|_\infty+\|u_i'\|_\infty\right)_{c_0}.
\]

Put the analytic core in the Wiener coefficient space

\[
\mathcal A_R^1=\left\{\sum_{n\ge0}a_n(t-t_0)^n:
\sum_{n\ge0}|a_n|R^n<\infty\right\}.
\]

Actual entire core densities belong to this space. Gaussian smoothing gives bounds on a larger output disk, so this norm change preserves the required compact core response. Taylor projections have norm one. Tail truncations and cubic Hermite projections with mesh widths at most \(1/b_i\) give genuine finite-rank projections with one uniform norm bound.

**Coverage theorem.** Suppose a true matching root \(x_*\) lies inside one bounded holomorphic neighborhood of the matching map. At admissible computable centers \(c\to x_*\), assume the frozen bordered preconditioners are locally bounded and

\[
DH_c(c)=I+C_c,
\]

where each \(C_c\) is compact with an effective finite-rank approximation. The approximation rate may depend arbitrarily on the center. Assume the computable centers are dense in the relevant real domain and the common nonlinear neighborhood has a certified bound. Then the enumeration of strict contraction charts contains a chart representing \(x_*\).

Here is the decisive estimate. At each center choose a possibly different finite projection \(P_c\) with

\[
\sup_c\|P_c\|\le B,
\qquad \|(I-P_c)C_c\|<\tfrac18.
\]

If \(\|H_c\|\le M\) on \(B(c,R)\), a common Cauchy bound gives

\[
\sup_{\|z-c\|\le r}
\|(I-P_c)(DH_c(z)-I)\|
\le\tfrac18+(1+B)\frac{4Mr}{(R-r)^2}.
\]

One fixed positive \(r\) makes this less than \(1/2\). The rank of \(P_c\) does not occur in this choice. Growing compact-remainder constants can require more finite coordinates without reducing this radius.

The artificial border is included exactly. For its finite-dimensional injection \(j_c\), choose finite-coordinate rows \(\ell\) for which \(\ell j_c\) is invertible locally and \(\ell P_n=\ell\). Replace \(P_n\) by

\[
\widetilde P_{n,c}
=P_n+(I-P_n)j_c(\ell j_c)^{-1}\ell.
\]

This is a genuine projection, fixes the range of \(j_c\), and has a locally uniform norm. At a true root, therefore, \((I-\widetilde P_{n,c})H_c(x_*)=0\). The center residual tends to zero, yielding a strict invariant ball and capture of the root. Appendix A proves each step, including how to certify compact approximation without computing an arbitrary infinite-dimensional operator norm.

The effective procedure must certify a fixed phase/core/fine neighborhood before it varies the finite-support centers within it. Treating all modified distant bands as an expanding physical core can produce arbitrarily bad bounds for the *whole nonlinear map*. The theorem does not permit that substitution.

## 2. Direct checks supplying the strong neighborhood

Write \(\eta=5/\sqrt{26}\), let \(q>1\) be the unique root of
\((q+\eta)^2(q+1)=25q^2(1+\eta)^2(q-1)\), and use \(L_i^2=2\log b_i+O(1)\).
Conditional on the retained macroscopic classification and explicit universal reference, the actual-tail calculation gives

\[
b_i=\Lambda q^i+O(\sqrt{\log b_i}),\qquad
|\delta a_i|+|\delta b_i|+|\delta c_i|
=O((b_i^2L_i)^{-1}),
\]

and an exact profile representation satisfying

\[
|\zeta_i|\le\frac C{b_iL_i},\qquad
b_i\|u_i\|_\infty\le\frac C{L_i},\qquad
\|u_i'\|_\infty\le\frac C{b_i}.
\]

Thus the actual fine coordinates belong to the required strong \(c_0\) space. The proof uses the exact finite-noise logistic residual and a stable/unstable recurrence estimate. It retains the reference posterior mismatch explicitly; the reference is not assumed to be a matching law.

For arbitrary small complex \(C^1\) fine profiles, the likelihood-exponent change on a band is exactly

\[
D(s)=(Y-b)\tau-u_0V-u_0\tau-V\tau-\tfrac12\tau^2,
\quad |u_0|\le\delta/b,\quad |\tau(s)|\le\delta s.
\]

Sectorial source concentration controls this expression using only values and first derivatives. A three-scale comparison controls the complete infinite nonowner sum. Exact logistic ratio identities and signed Gaussian kernel integrations then give a common bound in the weighted \(C^1\) target. The fine support length never enters it.

A necessary phase-transport detail is made explicit in the proof: throughout the first third of each occupied band,

\[
\alpha_\theta(b_i+s)=b_i(\theta)+s.
\]

The weaker estimate \(\alpha_\theta(b_i+s)-b_i(\theta)=s+O(\epsilon s)\) alone would not prove the required uniform curvature comparison. Near the Gaussian transition, such a relative stretch can amplify the normalized Gaussian by a positive power of \(b_i\). The actual prescribed transport avoids that error; the proof checks both the transition and the later interpolation region.

The fixed compact core is controlled on the aligned observation contour by a quantitative Gaussian denominator lower bound. Mere zero-freeness on the real observation line would not supply the needed estimate.

## 3. A direct theorem relevant to exact policy selection

Let \(h_\mu(y)=E[U\mid U+Z=y]\) for \(U\sim\mu\), and let \(T_{h_\mu}\) be its monotone first-controller best response. The map

\[
\mathcal A(\mu)=(T_{h_\mu})_\#\gamma_\sigma
\]

is injective on finite-second-moment priors. This statement does not depend on the proposed tail classification.

The main identity in its proof is

\[
R_h(t)=t^2+\varphi*W_h(t),\qquad
W_h=h^2-2yh+2h'.
\]

Agreement of response encoders on a positive-measure source set forces equality of their entire generators and a constant difference of risks. Gaussian convolution injectivity then gives a constant difference of the \(W_h\). For \(p=\varphi*\mu\), \(f=\sqrt p\),

\[
W_{h_\mu}=4f''/f-y^2+2.
\]

The Gaussian Fisher bound puts \(f,f'\) in \(L^2\). For two priors, their Wronskian and its derivative are integrable; its two endpoint limits vanish. This forces the constant difference to be zero and the two output densities, then the two priors, to coincide. Appendix F gives the full proof.

Consequently exact alternating best responses cannot reach a fixed-point law from a different initial law after finitely many iterations. A second rigidity theorem shows that a nonzero compactly supported smooth decoder perturbation cannot generate an exactly matched encoder, even after posterior rematching. These are precise limitations of two proposed selection routes. They do not exclude convergent infinite iterations, globally coupled analytic perturbations, or direct solutions of the matching equations.

A separate convex-duality attempt also fails in a precise way: the closed convex minorant of Gaussian MMSE over input laws is identically zero. Replacing only MMSE by that minorant loses every positive lower bound for the coupled problem. A sourcewise Fisher bound that allows a different worst test at each source point has the same defect. Appendix G proves these statements and checks the exact coupled transport/posterior identity; it does not claim that all convex duality is ineffective.

## 4. What is still needed for the original problem

The coverage theorem gives a valid implication from the stated analytic, compactness, and density hypotheses to inclusion in a prescribed family. The new direct tail and holomorphic proofs strengthen the inputs to that implication. They are not a selection of a feasible parameter vector.

For the second target, the missing result remains a specified \((T_*,h_*)\) and a proof that

\[
J(T,h)\ge J(T_*,h_*)
\]

for every admissible decentralized policy pair. No candidate in this continuation is shown to satisfy that inequality. The complete decoder-envelope criterion from the preceding report still requires infinitely many global comparisons; the compact perturbation result explains why its supremum cannot be attained by a single finite compact test at a strictly suboptimal matched reference.

The supplied proofs are research work with explicitly retained premises. They should not be presented as a solved original problem or as a certified novelty claim.

## Proof appendices

The following appendices reproduce the new proof notes, including their assumptions and limitations. They should be read together with the retained foundational manuscripts referenced inside them.


---

## Appendix A: Uniform coverage with individual compact approximations

Original proof note: `Coverage_Without_Uniform_Compact_Remainders_2026-09-11.md`.

### Coverage without a uniform compact-remainder estimate

11 September 2026. Independent continuation of the prescribed-chart argument. This note checks the claimed coverage step directly. It does not take earlier audit verdicts as proofs of the posterior or geometric-tail estimates.

#### 1. Finding

The fixed-pair compact-head lemma is insufficient to make the constants in Appendix 2, equation (21), uniform over centers with increasingly long finite support. However, **uniformity of those compact-remainder constants is not necessary for chart coverage**. They determine how large a finite projection must be. The radius of the high-coordinate contraction can instead be controlled by one fixed complex neighborhood and one uniform bound on the projection norms.

This separates two quantitative requirements that were conflated in the last coverage discussion:

1. At each individual computable real center, a compact remainder with a computable approximation modulus.
2. On one fixed reference/core neighborhood, a bounded holomorphic matching map and locally bounded frozen preconditioners.

The second requirement must be certified using the strong fine-variable estimates. Finite modifications on distant tail bands must remain fine variables for this purpose. Reclassifying them as an expanding compact core loses the necessary uniformity.

There is a useful change of core Banach space which removes another avoidable difficulty: analytic Wiener coefficient spaces have norm-one Taylor projections, whereas ordinary Taylor partial sums on the disk algebra are not uniformly bounded in its boundary sup norm.

Under these two requirements, the abstract enumeration and coverage theorem below is complete. Its remaining Witsenhausen inputs are identified by exact source equations in Section 6. In particular, the argument does not establish those source equations just by naming a holomorphic neighborhood.

#### 2. Why the compact-head bound cannot be used uniformly

For measures differing on an action interval of radius R, the basic posterior difference estimate has the form

\[
|\delta h(y)|\le C_R(1+|y|)^p
\exp\{-d y^2+R|y|\},\qquad d>0.
\tag{1}
\]

Even when d is independent of R, absorbing the linear term loses a factor at least of the scale exp(C R squared). The observation threshold beyond which the perturbation is small also grows with R. Thus the claim that increasingly long finite truncations inherit a common complex ball does not follow from (1).

This is a real gap in that particular implication, rather than a counterexample to coverage. A common fine-parameter estimate supplies a different route.

#### 3. Uniformly bounded genuine projections

Keep the tail space

\[
E_{\rm tail}=c_0\oplus
\left(\bigoplus_{i\ge N}C^1(I_i),
\|u_i\|_i=b_i\|u_i\|_\infty+\|u_i'\|_\infty\right)_{c_0}.
\tag{2}
\]

Tail truncation has norm one. On retained bands, cubic Hermite interpolation from function and derivative values is a genuine projection onto the finite piecewise-cubic C1 space. If every mesh width is at most 1/b_i, its norm in (2) is bounded by a numerical constant independent of the band, mesh, and number of retained bands. To see this, subtract the left nodal value on each cell before estimating the Hermite formula: differences of nodal values are at most h times the derivative bound. The interpolated derivative is consequently bounded by a fixed multiple of that derivative bound, and the interpolated function is bounded by the original sup norm plus C h times that derivative bound. These projections converge strongly on each C1 band, by uniform continuity of the derivative. Together with tail truncation they converge strongly on the c0 sum.

For the core, take a fixed real disk center t0 and radius R and use

\[
\mathcal A_R^1=
\left\{w(t)=\sum_{n\ge0}a_n(t-t_0)^n:
\|w\|_{\mathcal A_R^1}=\sum_{n\ge0}|a_n|R^n<\infty\right\}.
\tag{3}
\]

This is a separable Banach algebra. Its Taylor truncations are genuine norm-one projections. If w is bounded by M on a larger disk of radius R'>R, Cauchy's bound gives

\[
\|w\|_{\mathcal A_R^1}\le\frac{M}{1-R/R'},\qquad
\|w-P_dw\|_{\mathcal A_R^1}
\le\frac{M(R/R')^{d+1}}{1-R/R'}.
\tag{4}
\]

Entire actual core densities belong to this space. Core integration paths and moving endpoints stay on a strictly smaller disk. All their evaluations, derivatives of fixed order on those paths, and integrals are bounded operations. The regenerated core density is bounded on a larger disk by the retained posterior theorem, so its response is compact into (3), with the explicit geometric approximation (4). Replacing the disk algebra by (3) therefore preserves the identity-minus-compact core structure; it requires no new regularity of an actual optimizer.

Adding the finite phase, anchor, endpoint and principal-border coordinates yields computable finite-rank projections Pi satisfying

\[
\sup_{\Pi}\|\Pi\|\le B<\infty,
\qquad \Pi_n x\longrightarrow x.
\tag{5}
\]

The finite border range must lie in every selected projection range. Appendix 2 uses coordinates in which that range is a fixed finite coordinate subspace. The following correction avoids reliance on that special convention.

**Finite-border correction.** Suppose j_c maps a fixed d-dimensional border space injectively into E, varies continuously with c, and is computable at computable centers. Choose d finite-coordinate functionals, combined into ell:E to C^d, such that ell j_c is invertible near the root. Such a choice exists because coordinate evaluations separate points on the finite-dimensional range at the root; the selected finite rows can be included in the enumeration. Require ell Pi_n=ell. For tail profiles this can be achieved by retaining all selected evaluation nodes in the Hermite mesh, and for the other factors by retaining their selected coordinates. Put

\[
\widetilde\Pi_{n,c}
=\Pi_n+(I-\Pi_n)j_c(\ell j_c)^{-1}\ell.
\tag{5a}
\]

Then this is a genuine finite-rank projection and tilde Pi j_c=j_c. To verify idempotence, write its correction as A. One has Pi_n A=0, A Pi_n=A, and A squared=0, the last identity following from ell(I-Pi_n)=0. Thus (Pi_n+A) squared=Pi_n+A.

Its norm is bounded by

\[
\|\widetilde\Pi_{n,c}\|
\le B+(1+B)\|j_c\|\| (\ell j_c)^{-1}\|\|\ell\|.
\tag{5b}
\]

Continuity and invertibility near the root make this bound locally uniform in c and independent of n. At each fixed center, (I-Pi_n)j_c tends to zero in operator norm because j_c has finite-dimensional domain. Therefore the corrected projections converge strongly to the identity, and converge uniformly on the compact image of C_c. Their compact-remainder certificates can be obtained by the same finite-rank vector approximation used below. Exact finite border inclusion is achieved without forcing the border range to be a fixed coordinate subspace.

#### 4. The precise coverage lemma

Consider a fixed chart domain in a separable complex Banach space E with the projections (5), and a holomorphic matching map F. Suppose a root x* lies inside a fixed complex ball U, with the following properties.

**H1. Common bounded neighborhood.** F is bounded on U by a finite constant M. There is a smaller ball containing x* on which all admissible real centers are used. Computable finite data can certify a bound on this fixed neighborhood independently of the support length of a center's fine variables.

**H2. Frozen preconditioners.** At each sufficiently close computable real center c there is a computable bordered map H_c, formed from F by bounded linear maps frozen at c and finitely many affine border operations. The relevant operator norms are bounded locally uniformly in c. The common F bound therefore gives common bounds M0,R0 such that H_c is bounded by M0 on B(c,R0). At a true root with zero auxiliary border variables,

\[
H_c(x^*)=j_c(b_c(x^*)),\quad
\operatorname{ran}j_c\subset\operatorname{ran}\Pi.
\tag{6}
\]

**H3. Individual effective compactness.** At c,

\[
DH_c(c)=I+C_c,
\tag{7}
\]

where C_c is compact and has a computable finite-rank approximation modulus. No uniform approximation modulus in c is assumed.

**H4. Dense admissible centers.** Computable centers c_m satisfying these conditions converge strongly to x*. Their finite core data may be approximated in (3), and their tail data by finite splines and finite hazard sequences.

Then the enumeration of strict high-coordinate contraction certificates contains a chart representing x*.

**Proof.** Set Q=I-Pi. For each center independently, choose a finite projection so that

\[
\|Q C_c\|<1/8.
\tag{8}
\]

This search terminates using H3 and (5). Explicitly, approximate C_c by a finite sum sum_j v_j ell_j with operator error epsilon. Then

\[
\|Q C_c\|\le(1+B)\epsilon+
\sum_j\|Qv_j\|\,\|\ell_j\|.
\tag{9}
\]

The vectors and bounds for the finite functionals are computable. Strong convergence of the projections makes the second term vanish. This avoids assuming computability of a general infinite-dimensional operator norm. The selected projection can have arbitrarily large rank without violating (5).

From H1-H2 and the Banach-valued Cauchy estimate, for r<R0,

\[
\sup_{\|z-c\|\le r}
\|DH_c(z)-DH_c(c)\|
\le\frac{4M_0 r}{(R_0-r)^2}.
\tag{10}
\]

Choose one positive r small enough that

\[
\kappa:=1/8+(1+B)\frac{4M_0 r}{(R_0-r)^2}<1/2.
\tag{11}
\]

This r is independent of center support, projection rank, mesh, and the individual compact-remainder modulus.

For finite v in ran(Pi), solve in ran(Q) the equation

\[
w=w-QH_c(c+v+w).
\tag{12}
\]

The derivative in w has norm at most kappa. Since Qv=0, the same bound controls the parameter contribution to QH_c(c+v)-QH_c(c). Thus the invariant-ball condition is

\[
\|QH_c(c)\|+\kappa a<(1-\kappa)s,
\qquad a+s<r.
\tag{13}
\]

By (6), QH_c(x*)=0. The common derivative bound on the smaller ball therefore yields

\[
\|QH_c(c)\|\le (1+B)L\|c-x^*\|
\tag{14}
\]

with L locally uniform. Choose fixed positive rational a,s with a+s<r and kappa a<(1-kappa)s. For c sufficiently close to x*, (13) holds strictly. Also

\[
\|\Pi(x^*-c)\|\le B\|x^*-c\|<a,
\quad
\|Q(x^*-c)\|\le(1+B)\|x^*-c\|<s.
\tag{15}
\]

The root belongs to the reconstructed analytic graph. The remaining equations are the finite low-coordinate equations with the principal border corrected exactly as in Appendix 2, equation (34). The strict tests are semidecidable from their certified upper bounds. Dovetailing the searches eventually emits this chart. No knowledge of x* is needed as input to that enumeration. QED.

Notice that no estimate of the form R*/L_i appears in this proof. Such an envelope can be useful for the tail classification or to produce more efficient derivative certificates. It is not needed to prevent contraction radii from collapsing once H1-H3 and uniformly bounded projections are supplied.

#### 5. A necessary distinction about effective majorants

An abstract holomorphic neighborhood by itself does not imply that a particular certificate algorithm will discover it. An algorithm that treats all finite tail modifications as a compact head can output bounds M_c tending to infinity and R_c tending to zero even when a good common neighborhood exists.

A clean enumeration therefore separates the **neighborhood certificate** from the **derivative center**:

1. Enumerate a fixed reference phase box, fixed physical core interval, fixed core analytic radius, finite core polynomial baseline and a complex fine-variable ball; certify F on that whole product neighborhood.
2. Inside a smaller subball, enumerate real finite-support centers. Their support lengths do not change the neighborhood from step 1.
3. At each center compute its individual derivative compact approximation and select a sufficiently large finite projection by (9).
4. Use the common nonlinear bound, the uniform projection norm, and locally bounded frozen transformations to certify (10)-(13).

Coverage needs some such neighborhood whose interior contains the actual root. The root is used only to prove existence of a successful finite certificate, not to define or evaluate it.

The local bounds for frozen row transformations and principal inverses are still part of H2. Continuity is enough to prove their local boundedness, but the enumeration must compute upper bounds from the fixed neighborhood's posterior/source derivative bounds. It may not simply assert that arbitrary bounds are true.

#### 6. Exact Witsenhausen source interfaces

The source that can supply H1 is not the compact-head transfer lemma. It is the fixed-domain strong matching construction in `Witsenhausen_Phase_Completion_and_Global_Analytic_Atlas_2026-09-06.md`, the section entitled “Phase-augmented nonlinear matching: exact equations and Fredholm reduction.” Its occupied residual is equation (8), and its claimed common-product estimate is equation (9):

\[
\|r_{\theta,\zeta,u}\|_{\mathcal U}
\le C\left(\sup_{i\ge N}L_i^{-1}
+\|\zeta\|+\|u\|+\|(\zeta,u)\|^2\right).
\tag{16}
\]

The bound depends on a fixed fine norm, not on the last nonzero coordinate. Its four terms are explicitly split into posterior rematching, reference posterior error, local reference action shift, and one-sided Gaussian source-rank inversion. The posterior part is Appendix 12 equations (21)-(24); the source part is the assembly equations (4)-(6). The Maxwell component is defined by assembly equation (10) and bounded by its signed Gaussian cancellation argument. These are precisely the support-independent estimates required by H1.

The core can stay on one fixed physical action interval. Polynomial approximation of its entire actual continued density is performed on a larger disk, so (4) supplies a common coefficient norm bound. Signed core and moving endpoint perturbations must be handled on the **aligned observation contour**, using the corrected Gaussian lower bound. The old Appendix 24 assertion of zero-freeness on the fixed real observation line is not an acceptable substitute; its correction is recorded in `Adversarial_Finite_Atlas_2026-09-11.md`, addendum.

H3 can use the fixed-center version of Appendix 2 equations (7)-(10) and its output/observation/input/mesh approximations in (21). Constants are now allowed to depend arbitrarily on that center's finite support. That dependence increases only the selected projection rank in the coverage proof.

H2 uses Appendix 2's exact regenerated-curvature row normalization, source lift and frozen principal preconditioner. Its boundedness cannot be justified with moving composition on C1. The source already uses fixed real reference coordinates. The needed lower bound on regenerated G' and the source-lift estimates are the actual nontrivial conditions.

I have checked that (16), if valid with its stated complex product neighborhood, has the correct support-independent form to imply H1. This note does not independently reproduce the complete owner/nonowner, sectorial inverse, strong posterior comparison and actual-optimizer tail-classification proofs that produce it. Accordingly, the repair removes the specific logical need for uniform expanding-head compact estimates; it does not retroactively validate every upstream quantitative theorem or prove global optimality of a parameter zero.

#### 7. Scope for the original problem

This is a concrete improvement to the prescribed-class argument: the supposed uniform expanding-core compactness obstacle can be removed by a different coverage proof. The resulting class is still conditional on actual optimizer entry into the asserted reference-tail coordinates, the common strong holomorphic matching theorem, real-center effective compactness and finite Bellman feasibility.

If those retained modules are proved, their combination with Sections 3-4 gives the prescribed countable finite-dimensional candidate class without an additional R*/L_i coverage hypothesis. Neither a countable candidate class nor this coverage repair selects a global optimum among its feasible roots. The global selection problem is unchanged.


---

## Appendix B: Direct finite-noise landing calculation

Original proof note: `Witsenhausen_Actual_Tail_Landing_Direct_Check_2026-09-11.md`.

### Direct check of the actual finite-noise landing estimate

11 September 2026. This note isolates and proves the microscopic step that a leading geometric blowdown does not by itself supply. It is a direct derivation from an actual globally optimal pair, conditional on the previously stated macroscopic gap classification and common growth envelopes. It is not a new proof of that leading classification, a novelty claim, or a global optimality certificate for a prescribed candidate.

#### 1. Precise inputs and conclusion

Let $X\sim N(0,25)$, $Z\sim N(0,1)$ independently, and $K=1/25$. Let $T$ be the monotone Bellman representative of an actual global optimizer, $h(y)=\mathbb E[T(X)\mid T(X)+Z=y]$, and
\[
R(t)=\int (t-h(y))^2\phi(y-t)\,dy,\qquad G(t)=t+R'(t)/(2K).
\]
Consider an actual action gap $(a,b)$ with source threshold $c$. The exact contact identities are $G(b)=c$ and equality of the source-$c$ costs at the two endpoints. Its prior gives no mass to $(a,b)$. The macroscopic inputs used below are, uniformly over any indicated family of global optimizers,
\[
b\to\infty,\quad c\asymp b,\quad b-c\asymp b,
\quad d:=b-a\asymp b,\quad R(b)=o(b^2),
\tag{1}
\]
and a common linear bound on both $T$ and $h$. Define the literal midpoint depth by
\[
h(b-L)=(a+b)/2.
\tag{2}
\]
The classified observation transition supplies $L=o(b)$. The risk bound in (1) implies $L\to\infty$; thus the depth is eventually positive, rather than assumed positive.

Under these inputs,
\[
L^2=2\log b+O(1),\qquad
R(b)=\frac{2K(b-c)}{L}(1+o(1)),
\tag{3}
\]
and for every fixed finite $\Theta>0$,
\[
G'(b+s)=(b-c)L e^{-Ls}(1+o(1)),
\quad 0\le s\le\Theta/L.
\tag{4}
\]
All the little-o bounds in (3)–(4) are uniform if the input limits and envelopes are uniform. Consequently, for every fixed $0<\lambda<1$, there is $C_\lambda<\infty$, uniform over that family after a common cutoff, such that
\[
0\le T(c+s)-b\le
\frac{C_\lambda s}{(b-c)L},
\qquad 0\le s\le\lambda(b-c).
\tag{5}
\]
In particular this part of the occupied band is a single regular analytic inverse branch. Equation (5), rather than weak convergence to a staircase, is the usable input for likelihood-weighted concentration.

#### 2. The exact coupled deviation controls posterior overshoot

Put $m=\mathbb P(X\ge c)$, and pin the entire upper source tail:
\[
S(x)=T(x)\mathbf1_{\{x<c\}}+b\mathbf1_{\{x\ge c\}}.
\]
Since $T$ is increasing and the gap endpoints occur at $c$, $S\le b$. Its exact posterior $h_S\le b$, and its observation density $p_S\ge m\phi(\,\cdot-b)$. Conditional-expectation orthogonality and global optimality give
\[
\int (h-h_S)^2p_S
=J(S,h)-J(S,h_S)
\le J(S,h)-J(T,h).
\tag{6}
\]
This is where joint team optimality, not merely person-by-person matching, is used.

For $x\ge c$, denote the source-$x$ cost by $f_x(t)=K(x-t)^2+R(t)$. Because $b$ minimizes $f_c$ and $T(x)$ minimizes $f_x$,
\[
0\le f_x(b)-f_x(T(x))
\le 2K(x-c)(T(x)-b).
\tag{7}
\]
The common linear encoder bound, $c\asymp b$, and Gaussian overshoot moments give
\[
\mathbb E[(X-c)(T(X)-b)\mid X\ge c]\le C.
\]
For example, with $r=X-c\ge0$, the right side is bounded by a constant times $(1+b)\mathbb E[r\mid X\ge c]+\mathbb E[r^2\mid X\ge c]$, which is bounded because the two conditional moments are $O(1/c)$ and $O(1/c^2)$.

Let $e(z)=b-h(b+z)$, $u=e_+$, $v=e_-$. Equations (6)–(7), $p_S\ge m\phi$, and $(h-b)_+\le |h-h_S|$ imply
\[
\mathbb E[v(Z)^2]\le C.
\tag{8}
\]
The linear posterior bound and a Gaussian cutoff at $M\sqrt{\log b}$ then imply, for each fixed integer $r\ge0$,
\[
\mathbb E[|Z|^r v(Z)^2]\le C_r(\log b)^{r/2}.
\tag{9}
\]
The cutoff constant (M) can be chosen once for any finite list of needed moments. The Gaussian tails multiplied by the envelope (C(b^2+z^2+1)) are negligible. There is no assumption about a narrow conditional well in this argument.

#### 3. A genuine support gap gives a logistic comparison

Whenever $0<e(z)<d$, the posterior mean lies in $(a,b)$, while the posterior distribution is supported outside this interval. Therefore
\[
\operatorname{Var}(T(X)\mid Y=b+z)
\ge (b-h(b+z))(h(b+z)-a)=e(z)(d-e(z)).
\]
The exact unit-Gaussian derivative identity $h'=\operatorname{Var}(T(X)\mid Y)$ yields
\[
-e'(z)\ge e(z)(d-e(z)).
\]
At $z=-L$, $e=d/2$, so logistic comparison gives
\[
u(z)\ge \frac d{1+e^{d(z+L)}}\quad (z\le-L),
\qquad
u(z)\le \frac d{1+e^{d(z+L)}}\quad (z\ge-L).
\tag{10}
\]
If $e$ exceeds $d$ on the left or crosses zero on the right, the indicated one-sided bound remains true. Thus (10) does not assume a two-point prior.

Since $R(b)\ge(d^2/4)\Phi(-L)$, (1) gives $L\to\infty$. Write $D=2K(b-c)\asymp b$. Exact stationarity through the Gaussian kernel is
\[
-D=R'(b)=2\mathbb E[e(Z)]+\mathbb E[Ze(Z)^2].
\tag{11}
\]
The first term is (o(b)) by $R(b)=o(b^2)$; the negative-residual contribution is $O(\sqrt{\log b})=o(b)$ by (9). Hence
\[
M:=\mathbb E[-Zu(Z)^2]=D+o(b).
\tag{12}
\]

The logistic bounds imply
\[
c_1b^2\phi(L)\le M\le c_2b^2\phi(L).
\tag{13}
\]
Here are the relevant comparisons. On $z\le-L$, $u\ge d/2$, so the positive contribution is at least $(d^2/4)\phi(L)$. Its upper bound follows by integrating $(-z)C(b^2+z^2+1)\phi(z)$, using $L=o(b)$. On ([-L,0]), put $w=z+L\ge0$, bound $u^2\le d^2e^{-2dw}$, and use
\[
\phi(-L+w)=\phi(L)e^{Lw-w^2/2}.
\]
This region is at most $Cd^2 L\phi(L)/(2d-L)=O(bL\phi(L))$. The subtracted region $z>0$ is exponentially smaller, by the same logistic upper bound and $dL\gg L^2$. Equations (12)–(13) prove the first assertion in (3).

Under the probability measure proportional to $u(z)^2\phi(z)\,dz$, $-z/L\to1$, with every fixed polynomial moment. For a fixed positive $\varepsilon$, the far left tail follows from the Gaussian ratio at $(1+\varepsilon)L$; the right side follows from the factor $e^{-2d\varepsilon L}$ in (10). The same bounds provide polynomial uniform integrability. Thus
\[
M=L\mathbb E[u(Z)^2](1+o(1)).
\]
Since (8) is negligible relative to (b/L), this proves the risk formula in (3).

#### 4. Uniform curvature follows from the full Gaussian kernel

Let $\mathbb E_s$ denote expectation with density $\phi(z-s)$. Direct differentiation gives
\[
R''(b+s)=2+4\mathbb E_s[(Z-s)(e(Z)+s)]
+\mathbb E_s[((Z-s)^2-1)(e(Z)+s)^2].
\tag{14}
\]
For $0\le s\le\Theta/L$, the dominant term is
\[
\mathbb E_s[((Z-s)^2-1)u(Z)^2]
=e^{-Ls}L^2\mathbb E[u(Z)^2](1+o(1))
=DL e^{-Ls}(1+o(1)).
\tag{15}
\]
This uses the preceding concentration with the bounded scaled tilt $sL\in[0,\Theta]$. Uniform integrability under that tilt follows from exactly the Gaussian/logistic tail bounds already displayed; it is not obtained by differentiating an asymptotic remainder.

For completeness, the negative-residual terms remain controlled under the shifted law. Inside $|z|\le ML$, the likelihood ratio $e^{sz-s^2/2}$ is at most $e^{M\Theta}$, so (8)–(9) give (O(L^r)). Outside this interval the envelope, $L^2=2\log b+O(1)$, and sufficiently large fixed (M) give negligible tails. Thus the negative-residual quadratic contribution in (14) is $O(L^2)=o(bL)$. The terms linear in (e), as well as the powers and cross terms of (s), are (o(bL)) by Cauchy–Schwarz and the same moment estimates. Equation (15) therefore proves (4).

Integrating the uniform derivative estimate from $G(b)=c$ gives
\[
G(b+s)-c=(b-c)(1-e^{-Ls})(1+o(1))
\tag{16}
\]
uniformly, including $s\downarrow0$. This is a relative estimate obtained by integration, so there is no small-(s) division by an uncontrolled additive remainder.

#### 5. Bellman localization places the actual branch in that interval

For $c\le x\le c+\lambda(b-c)$, monotonicity gives $T(x)\ge b$. Comparison with the available action $b$ and $R(T(x))\ge0$ yields
\[
2K(b-x)(T(x)-b)\le R(b).
\]
Consequently
\[
T(x)-b\le \frac{1+o(1)}{(1-\lambda)L}.
\tag{17}
\]
Choose any fixed $\Theta>2/(1-\lambda)$. Every selected action lies in the interval where (4) holds, and its stationarity identity $G(T(x))=x$ identifies it with the unique inverse of the strictly increasing (G) there. Integrating the uniform lower bound in (4) proves (5). Inverting (16) also gives
\[
T(x)-b=-L^{-1}\log\left(1-\frac{x-c}{b-c}\right)(1+o(1)).
\tag{18}
\]
The derivative of the actual branch at its upper jump endpoint is $T'(c+)=[(b-c)L]^{-1}(1+o(1))$. At the threshold $c$, this establishes regularity of the upper action endpoint; it does not exclude other tied actions inside the preceding gap.

#### 6. What this supplies for the likelihood-weighted bootstrap

For the actual band $[c_i,c_{i+1})$, put $V_i=T(X)-b_i\ge0$. On the fixed near-source fraction in (5),
\[
V_i\le C(X-c_i)/(b_iL_i),\qquad
\exp((y-b_i)V_i-V_i^2/2)\le\exp(C(X-c_i)/L_i)
\]
whenever $|y-b_i|\le C_0b_i$. The conditional Gaussian source density is bounded by
\[
Cb_i\exp[-c_i(X-c_i)/25-(X-c_i)^2/50].
\]
Thus the near-source likelihood-weighted $r$-th moment is bounded by $C_r(b_i^2L_i)^{-r}$. To include the entire band one still needs a strictly positive source-rate margin on its complementary fixed source fraction. That is a separate macroscopic consequence of the explicit classified bridge, not a consequence of (5) alone.

For the canonical classified bridge, normalize $b_i=1$, put $\beta=c_i/b_i$, and parameterize its action by $t=1+z$, source $x=1+26z$. At the largest relevant limiting observation $y=q$, twice the source variance times its exponent loss relative to the landing owner is
\[
1-\beta^2+2\{26-25(q-1)\}z+(25+26^2)z^2.
\tag{19}
\]
All coefficients are positive because the classified ratio satisfies $q-1<1/5$. The initial complementary plateau has source coordinate strictly above $\beta$. A fixed small enlargement of the observation window preserves the positive minimum. Actual monotone band containment \(T([c_i,c_{i+1}))\subseteq[b_i,a_{i+1}]\) retains the lower action endpoint cap at the next source threshold. Hence the strict exponent margin survives the moving source endpoint. This justifies the complete-band weighted bounds in the retained atomization proof, conditional on its classified bridge limit.

The subsequent full-band curvature argument was also inspected directly. Its decisive estimate subtracts the exact full and logistic-reference Gaussian kernel identities. The posterior error is a constant $O((b^2L)^{-1})$ plus $O(L^{-1}\pi(1-\pi))$, localized at the observation transition. Integrating the latter contributes at most
\[
\frac{C}{L}\sup_{z\ge\widehat L}(1+z^2)\phi(z)=O(L/b),
\]
where $\widehat L=L+O(b^{-1})$. This is an absolute curvature error on the entire occupied band. The exact logistic reference has $R_0''\ge2$, yielding actual $R''\ge1$ eventually and excluding internal small gaps. No replacement of the whole actual law by atoms is made in this subtraction.

#### 7. Verdict and the remaining boundary of this check

The actual finite-noise landing estimate is not merely asserted in the retained record: it has the direct proof above. Its use in likelihood-weighted concentration is legitimate once the explicit complementary source-rate margin is supplied. I found no missing narrow-well assumption or unproved passage from weak concentration to a weighted moment in these steps.

This check does not independently establish the preceding all-blowdown geometric classification or the common growth envelopes. It also does not prove the endpoint recurrence bootstrap, the full strong $c_0(C^1)$ comparison to an explicit reference, holomorphic matching, or the countable certified-class coverage theorem. It is therefore neither a blanket validation of the finite-atlas manuscript nor a reason to label the original problem solved.

In particular, all constants here concern actual optimizers satisfying the uniform macroscopic inputs. They are not estimates over arbitrary approximate centers obtained by modifying an expanding compact core. A fixed-core perturbation estimate $\|B_R-B_0\|_{\text{remote},N}\le C_R\varepsilon_{N,R}\to0$ as $N\to\infty$ for each fixed $R$ does not supply a relation between approximation errors and certified contraction radii as $R\to\infty$. That latter quantifier issue is logically distinct from the actual landing theorem. It should be proved where certified dictionary coverage is asserted, rather than described as a failure of the microscopic landing estimate.

#### Source passages read directly

- `research_sources/Witsenhausen_Scaling_Rigidity_and_Global_Selection_2026-09-08.md`, actual cofinal gap/landing module, lines 36727–36978; weighted atomization module, lines 36994–37242; full-band curvature and microgap exclusion, lines 37515–37770.
- `analytical_sources/Actual_Optimizer_Coverage_Audit_2026-09-10.md`, read in full to identify its exact inherited assumptions; its verdict was not used as a premise of the derivation above.
- `Witsenhausen_Global_Comparison_and_Prescribed_Class_2026-09-11.md`, the current distinction between fixed-core operator transfer and certified enumeration coverage.


---

## Appendix C: Strong comparison with the explicit reference

Original proof note: `Witsenhausen_Strong_Actual_Reference_Comparison_Direct_Check_2026-09-11.md`.

### From actual landing estimates to strong reference coordinates

11 September 2026. Direct continuation of the finite-noise landing check. This note rederives the phase, endpoint, source-hazard, and full-profile steps from the original proof modules, not their audit labels. It inherits the all-blowdown geometric classification and common growth envelopes. It does not prove the separate complex/Fredholm or global-selection theorems.

#### 1. Actual finite-noise inputs

Use \(K=1/25,\sigma=5,\eta=(1+K)^{-1/2}\), \(\theta=(1+\eta)^{-1}\), and \(\alpha=1-\theta\). Consecutive actual gaps are \((a_i,b_i;c_i)\), with
\[
\Delta_i=b_i-b_{i-1}\asymp b_i,\quad
c_i/b_i\to\beta=\theta+\alpha/q,\quad b_i/b_{i-1}\to q.
\tag{1}
\]
The preceding direct landing derivation and complete weighted-law calculation supply
\[
|h-h_i^0|\le C(b_i^2L_i)^{-1}
+CL_i^{-1}\pi_i(1-\pi_i)+Ce^{-\kappa b_i^2},
\tag{2}
\]
on a buffered window containing the switch and occupied band. Here \(h_i^0\) is the exact two-Gaussian decoder with centers \(b_{i-1},b_i\) and actual band masses \(m_{i-1},m_i\). In this note the depth is always its **Gaussian component equality depth**:
\[
\log(m_i/m_{i-1})=-\Delta_i^2/2+\Delta_iL_i.
\tag{3}
\]
It differs from the literal posterior-midpoint depth by \(O(1/b_i)\). Thus \(L_i\asymp\sqrt{\log b_i}\), but the two depths must not be interchanged at the sharper endpoint-error scale.

Old-owner separation gives
\[
R(a_i)=(a_i-b_{i-1})^2+O((b_iL_i)^{-1}),\qquad
a_i=\frac{Kc_i+b_{i-1}}{1+K}+O((b_i^2L_i)^{-1}).
\tag{4}
\]
The absolute full-band curvature comparison gives a regular actual inverse branch on \([b_i,a_{i+1}]\). These inputs are family uniform when the foundational macroscopic convergence and envelopes are family uniform.

#### 2. Quantitative defects imply phase convergence

Define actual defects
\[
d_i=c_i-(\theta b_i+\alpha b_{i-1}),\qquad
e_i=c_i^2-c_{i-1}^2-\sigma^2\Delta_i^2.
\]
Maxwell equality, (4), and \(R(b_i)\sim2K(b_i-c_i)/L_i\) give
\[
d_i=\theta/L_i+o(L_i^{-1}).
\tag{5}
\]
Indeed the derivative at \(c=\theta b_i+\alpha b_{i-1}\) of
\[
\frac K{1+K}(c-b_{i-1})^2-K(b_i-c)^2
\]
is \(2K\eta\Delta_i\); dividing the landing risk by this derivative gives \(\theta/L_i\), since \(\alpha/\eta=\theta\).

Equation (3) and Gaussian Mills expansion give
\[
\Delta_i^2-\frac{c_i^2-c_{i-1}^2}{\sigma^2}
=2\Delta_iL_i+O(1),
\tag{6}
\]
so \(e_i=O(b_iL_i)\). Put \(u_i=b_i/b_{i-1}-1\), \(v_i=u_{i-1}/(1+u_{i-1})\), and \(A=\sigma^2-\theta^2\). Exact expansion gives
\[
\begin{aligned}
Au_i^2-2\theta u_i-(2\alpha v_i-\alpha^2v_i^2)
={}&2(1+\theta u_i)d_i/b_{i-1}
-2(1-\alpha v_i)d_{i-1}/b_{i-1}\\
&+(d_i^2-d_{i-1}^2-e_i)/b_{i-1}^2.
\end{aligned}
\tag{7}
\]
The positive-root map \(F\) with zero right side has fixed point \(q-1\) and
\[
F'(q-1)=\frac{\alpha}{q(q+\alpha)}<1.
\]
The derivative with respect to \(u_i\) stays positive near this root. Therefore
\[
|u_i-(q-1)|\le r|u_{i-1}-(q-1)|+CL_i/b_i,\qquad r<1.
\]
The forcing is summable because \(b_i\) grows geometrically. Hence the adjacent-ratio errors are summable, and the product of their ratios to \(q\) converges:
\[
\Lambda=\lim_iq^{-i}b_i\in(0,\infty).
\tag{8}
\]

For \(\zeta_i=b_i-qb_{i-1}\), the same mean-value calculation gives
\[
|\zeta_i|\le r_*|\zeta_{i-1}|+CL_i,\qquad r_*<1,
\]
since the limiting coefficient is \(\rho_*:=qF'(q-1)=\alpha/(q+\alpha)<1\). Thus \(\zeta_i=O(L_i)\), and the exact future telescoping sum
\[
\Lambda q^i-b_i=\sum_{k\ge1}q^{-k}\zeta_{i+k}
\]
gives
\[
b_i=B_i+O(\ell_i),\quad B_i=\Lambda q^i,\quad
\ell_i\asymp\sqrt{\log B_i}.
\tag{9}
\]
This establishes both phase existence and its needed coarse error. Neither conclusion is inferred from qualitative ratio convergence alone.

#### 3. A universal finite-noise residual gives microscopic endpoints

For \(\Delta,L>0\), set
\[
f(z)=(1+e^{\Delta(z+L)})^{-1},\quad
Q_j=\mathbb E f(Z)^j,\quad I=\mathbb E[(1-f(Z))f(Z)^2].
\]
The exact two-Gaussian upper risk and fixed-decoder derivative are
\[
R^0(b)=\Delta^2Q_2,\qquad
(R^0)'(b)=2\Delta Q_1-2\Delta^3I.
\tag{10}
\]
The derivative follows by Gaussian integration by parts. The full posterior error (2) gives
\[
R(b)-R^0(b)=O((bL)^{-1}),\qquad
R'(b)-(R^0)'(b)=O(b^{-1}).
\tag{11}
\]
To check the orders directly, let \(\epsilon=h-h^0\) and \(e_0=\Delta f\). The exact differences are
\[
\mathbb E[-2e_0\epsilon+\epsilon^2],\qquad
\mathbb E[-2\epsilon+Z(-2e_0\epsilon+\epsilon^2)].
\]
For positive \(p,r\), switch localization gives
\(\mathbb E[|Z|^j(1-f)^pf^r]\le CL^j\phi(L)/\Delta\), \(j=0,1\).
The constant error, squared errors, and buffered observation tails are smaller.

For \(r=(b-c)/\Delta\), Maxwell matching implies
\[
\frac K{1+K}(1-r)^2-Kr^2=Q_2+O((b^3L)^{-1}).
\]
The physical root is
\[
\mathfrak r(Q)=\frac{\sqrt{1+K}\sqrt{1-Q}-1}{K},
\qquad \mathfrak r(0)=\alpha.
\]
Upper stationarity then becomes
\[
H(\Delta,L):=2K\mathfrak r(Q_2)+2Q_1-2\Delta^2I
=O(b^{-2}).
\tag{12}
\]
The substitution \(w=\Delta(z+L)\), using finite logistic moments, gives in the fixed window \(L^2=2\log\Delta+C_H+O(1)\):
\[
\begin{aligned}
Q_j&=\overline\Phi(L)+O(\phi(L)/\Delta),&
(Q_j)_L&=-\phi(L)[1+O(L/\Delta)],\\
(Q_j)_\Delta&=O(\phi(L)/\Delta^2),&
I&=\frac{\phi(L)}{2\Delta}[1+O(L/\Delta)],\\
I_L&=-LI+O(\phi(L)/\Delta^2),&
I_\Delta&=-I/\Delta+O(L\phi(L)/\Delta^3).
\end{aligned}
\tag{13}
\]
Here \(C_H=-\log(2\pi)-2\log(2K\alpha)\). Consequently \(H_L\asymp L>0\), \(H_\Delta=O(\Delta^{-1})\), and the fixed-window endpoints have opposite signs for large \(\Delta\). Thus there is a unique root \(\mathcal L(\Delta)\) with \(\mathcal L'=O((\Delta L)^{-1})\).

Set \(\mathcal C(\Delta)=\Delta\mathfrak r(Q_2(\Delta,\mathcal L(\Delta)))\). Then
\[
\mathcal C=\alpha\Delta+O(L^{-1}),\qquad
\mathcal C'=\alpha+O((\Delta L)^{-1}).
\]
Applying the mean-value theorem to (12) gives
\[
L_i-\mathcal L(\Delta_i)=O((b_i^2L_i)^{-1}),\qquad
c_i-\{b_i-\mathcal C(\Delta_i)\}=O((b_i^2L_i)^{-1}).
\tag{14}
\]

Define \(\psi(c)=\log\overline\Phi_\sigma(c)\) and
\[
\begin{aligned}
\Psi(x,y,z)={}&\psi(x-\mathcal C(x-y))
-\psi(y-\mathcal C(y-z))\\
&+(x-y)^2/2-(x-y)\mathcal L(x-y).
\end{aligned}
\]
Substitution in (3), using \(\psi'(c)=O(c)\), gives
\[
\Psi(b_i,b_{i-1},b_{i-2})=O((B_i\ell_i)^{-1}).
\tag{15}
\]
The band-shape information remains in this controlled residual; it has not been declared zero.

#### 4. Exact secants compare an actual tail with the same-phase reference

The explicit seed-free reference has \(b_i^0=B_i+O(\ell_i)\) and \(\Psi(b_i^0,b_{i-1}^0,b_{i-2}^0)=0\). Its \(c_i^0,a_i^0\) are defined by the universal functions. Set \(d_i=b_i-b_i^0\). Exact integral mean-value differentiation along interpolated triples gives
\[
(A_0+\epsilon_i^0)d_i+(B_0+\epsilon_i^1)d_{i-1}
+(C_0+\epsilon_i^2)d_{i-2}=O((B_i^2\ell_i)^{-1}),
\quad |\epsilon_i^j|\le C\ell_i/B_i.
\tag{16}
\]
With \(\delta=(q-1)/q\) and \(D=\sigma^2/\beta\),
\[
A_0=\delta-\theta/D,\quad
B_0=-\delta-\alpha/D+\theta/(qD),\quad C_0=\alpha/(qD).
\]
The exact critical identity gives
\[
A_0z^2+B_0z+C_0=A_0(z-q)(z-\rho_*),\qquad
\rho_*=\alpha/(q+\alpha).
\tag{17}
\]
Here \(A_0>0\) and \(\rho_*q^2<1\).

For the constant recurrence put \(y_i=d_i-\rho_*d_{i-1}\), so \(y_i-qy_{i-1}=f_i\). The known coarse bound excludes the \(q^i\) homogeneous mode. Hence
\[
y_i=-\sum_{k\ge1}q^{-k}f_{i+k},\qquad
d_i=\rho_*^{i-N}d_N+\sum_{j=N+1}^i\rho_*^{i-j}y_j.
\tag{18}
\]
These sums preserve forcing order \(B_i^{-p}\ell_i^m\), \(p=1,2\), since \(q^{-(p+1)}<1\) and \(\rho_*q^p<1\). For negative \(m\), splitting the past sum halfway controls the slow-factor ratio.

Starting with \(d_i=O(\ell_i)\), move the coefficient errors in (16) to the forcing and apply (18) three times:
\[
d_i=O(\ell_i^2/B_i),\qquad
d_i=O(\ell_i^3/B_i^2),\qquad
d_i=O((B_i^2\ell_i)^{-1}).
\tag{19}
\]
At the third step \(\ell_i^4/B_i^3=o((B_i^2\ell_i)^{-1})\). Equations (4), (14), and bounded universal derivatives then give
\[
|\delta a_i|+|\delta b_i|+|\delta c_i|
\le C/(B_i^2\ell_i).
\tag{20}
\]
Reference optimality or exact reference posterior matching is not needed for this scalar comparison.

#### 5. Full source-CDF distortion, with its endpoint cancellation explicit

Use superscripts \(0\) for the reference and \(1\) for the actual law. Set
\[
m_i^j=\Phi(c_{i+1}^j)-\Phi(c_i^j),\qquad f_i=m_i^1/m_i^0-1.
\]
Mills estimates and (20) give \(|f_i|\le C/(b_iL_i)\). Define
\[
F_f(s)=\Phi(c_i^1)+(1+f_i)[\Phi(s)-\Phi(c_i^0)],
\qquad c_f=\Phi^{-1}\circ F_f.
\tag{21}
\]
The definitions match exactly at every band boundary.

To verify the uniform estimate at the upper endpoint, write \(c=c_i^0,d=c_{i+1}^0,m=\Phi(d)-\Phi(c)\), and let \(\delta_c,\delta_d\) be the two endpoint CDF changes. The exact interpolation identity is
\[
F_f(s)-\Phi(s)
=\delta_c\frac{\Phi(d)-\Phi(s)}m
+\delta_d\frac{\Phi(s)-\Phi(c)}m.
\tag{22}
\]
Since \(|\delta_c|\le C\rho(c)/(b_i^2L_i)\) and analogously at \(d\), the first term divided by \(\rho(s)\) is bounded by \(C/(b_i^2L_i)\) using \((\Phi(d)-\Phi(s))/\rho(s)\le C/s\) and \(m\asymp\rho(c)/c\). For the second term use \(\rho(d)/\rho(s)\le1\). Thus
\[
z(s):=\frac{\Phi(s)-F_f(s)}{\rho(s)}
=O((b_i^2L_i)^{-1})
\]
uniformly on the entire band. Its exact derivative is
\(z'=-f_i+(s/\sigma^2)z=O((b_iL_i)^{-1})\).
Inverting the Gaussian CDF and using \(c_f'=(1+f_i)\rho(s)/\rho(c_f(s))\) gives
\[
\|c_f-\mathrm{id}\|_\infty\le C/(b_i^2L_i),\qquad
\|c_f'-1\|_\infty\le C/(b_iL_i).
\tag{23}
\]
The endpoint hazard is
\[
\zeta_i=c_i^0z(c_i^0)=O((b_iL_i)^{-1}).
\tag{24}
\]

#### 6. Full posterior secants retain the reference mismatch

The positive reference uses the exact endpoint rank
\[
\Gamma_i(t)=c_i^0+\lambda_i(G_i^0(t)-c_i^0),
\qquad
\lambda_i=\frac{c_{i+1}^0-c_i^0}{G_i^0(a_{i+1}^0)-c_i^0}.
\]
Here \(G_i^0\) comes from the local logistic decoder, \(\lambda_i-1\) is exponentially small, and the reference density is \(\rho(\Gamma_i)\Gamma_i'\). Its own initial landing bound follows from exact logistic curvature. Its explicit macroscopic bridge and endpoint cap give the same positive rate margins as for actual laws. Therefore its full weighted band transform also satisfies (2); no optimality is assumed.

By (20) and the mass estimates, the two Gaussian comparison log odds differ by \(O((b_iL_i)^{-1})\) on a common buffered window. Combining each law's own posterior approximation gives
\[
|h_1-h_{\rm ref}|
\le C/(b_i^2L_i)+(C/L_i)\pi_i(1-\pi_i)
\tag{25}
\]
up to exponentially small errors, without assuming profile closeness.

For arbitrary decoders the exact risk secant is
\[
R_1-R_0=\int[-2(t-h_0)(h_1-h_0)+(h_1-h_0)^2]\phi(y-t)\,dy.
\tag{26}
\]
Gaussian kernel differentiation gives, for \(s=t-b_i^0,\xi=L_i+s\),
\[
\begin{aligned}
|G_1-G_{\rm post,ref}|&\le C\left[
\frac{1+s}{b_i^2L_i}+\frac{\xi\phi(\xi)}{L_i}\right],\\
|G_1'-G_{\rm post,ref}'|&\le C\left[
\frac{1+s}{b_i^2L_i}+\frac{(1+\xi^2)\phi(\xi)}{L_i}\right].
\end{aligned}
\tag{27}
\]
The squared localized error has an extra factor \(O((b_iL_i)^{-1})\). The Gaussian buffers control the complementary observations.

The reference's full posterior generator need not equal \(\Gamma_i\). Applying (26) to the reference's own two-Gaussian comparison proves the identical bounds for \(G_{\rm post,ref}-\Gamma_i\), including the exponentially small endpoint-rank adjustment. Thus (27) holds with \(G_1-\Gamma_i\) on the left. This explicitly supplies the extra term needed when replacing an actual comparison optimizer by an unmatched explicit reference.

The exact logistic curvature yields
\[
\Gamma_i'\asymp D_i:=1+b_i^2\xi\phi(\xi),\qquad
|\Gamma_i''|/\Gamma_i'\le CL_i.
\]
The actual generator has the corresponding estimates, including an endpoint enlargement of size \(C/b_i\). For its logarithmic derivative, differentiate the same full Gaussian secant once more; the localized error numerator is bounded by \(C(1+\xi^3)\phi(\xi)/L_i\). Splitting at \(\xi=2L_i\) proves the ratio bound, with Gaussian decay handling the long part of the band.

Dividing (27) by \(D_i\) and using the same split gives
\[
\frac{|G_1-\Gamma_i|}{\Gamma_i'}
+\frac{|G_1'-\Gamma_i'|}{\Gamma_i'}
\le C/(b_iL_i),\qquad
\sup|G_1-\Gamma_i|\le C/b_i.
\tag{28}
\]

#### 7. Noncircular inverse matching gives the full strong profile

Let \(B_i^1=(G_1|_{[b_i^1,a_{i+1}^1]})^{-1}\), with the lower one-sided action at its upper source endpoint. Define
\[
u_i(t)=B_i^1(c_f(\Gamma_i(t)))-t.
\tag{29}
\]
It matches both action endpoints exactly. Both \(t\) and \(t+u_i(t)\) lie in the convex hull of the old and new occupied bands. By (20) this hull lies in the actual band plus extensions of size \(O((b_i^2L_i)^{-1})\). The actual curvature is positive there before any displacement estimate is invoked.

The exact relation
\[
G_1(t+u_i(t))-G_1(t)=c_f(\Gamma_i(t))-G_1(t)
\]
first gives \(\|u_i\|_\infty\le C/b_i\), using (23), (28), and the lower slope bound. The logarithmic slope bound then compares the derivative along this segment to its value at \(t\), and the normalized estimate (28) sharpens the displacement to
\[
\|u_i\|_\infty\le C/(b_iL_i).
\tag{30}
\]
Finally,
\[
1+u_i'(t)=
\frac{c_f'(\Gamma_i(t))\Gamma_i'(t)}{G_1'(t+u_i(t))}.
\tag{31}
\]
The same-action slope ratio differs from one by \(O((b_iL_i)^{-1})\). Moving through \(u_i\) changes its logarithm by \(O(L_i|u_i|)=O(1/b_i)\), and (23) controls the source factor. Hence
\[
\|u_i'\|_\infty\le C/b_i.
\tag{32}
\]
These profiles are \(C^1\) on their closed occupied bands, with one-sided endpoint derivatives. Linear interpolation across gaps produces a global weighted \(W^{1,\infty}\) warp. Matching derivatives through unoccupied gaps is unnecessary for \(c_0(C^1(I_i))\).

Combining (24), (30), and (32),
\[
\boxed{
|\zeta_i|+b_i\|u_i\|_\infty+\|u_i'\|_\infty
\le C/L_i\longrightarrow0.}
\tag{33}
\]
The resulting source/action representation is exact, not an asymptotic replacement of the actual profile.

#### 8. Family uniformity and scope

A fixed first retained gap above a common physical radius \(R\) lies in \([R,q_+R]\). Therefore the initial values in the phase recurrence are bounded uniformly. Phase extraction has a compact range before index normalization; normalizing \(\Lambda\in[1,q)\) shifts the index through only a common finite set. The coarse error (9) is thus uniform.

The Green formulas retain the initial boundary contribution. After one common index \(N\) is fixed, its strong bound may contain the large finite factor \(B_N^2\ell_N|d_N|\). The compact phase range and coarse bound make this one common finite constant. Increasing the final cutoff then makes (33) uniformly small. No bound independent of an arbitrary initial endpoint displacement is asserted.

The source, posterior, and inverse estimates depend only on these constants and fixed strict rate margins. Thus they give the required uniform \(c_0(C^1)\) envelope for actual optimizers under the uniform foundational inputs.

I found no missing implication in this inspected landing-to-phase-to-endpoint-to-profile chain. The decisive additions beyond qualitative blowdowns are the exact residual (12), the Green bootstrap (19), the two-endpoint CDF identity (22), and the inverse construction (29)–(31). This does not validate the preceding all-blowdown classification or the separate reference holomorphy, full Fredholm derivative, finite central preparation, and global-selection arguments.

#### Original proof passages read

- Scaling Rigidity record: original actual phase/quantitative-defect module, lines 37251–37508, in addition to the actual landing and complete weighted-law modules inspected in the preceding note.
- Strong Matching and Equal Phase Rigidity record, retained version 1, read directly through the document reader: original scalar endpoint bootstrap, lines 4325–4638; original complete profile proof, lines 4964–5190.
- Phase Completion record: original positive reference construction and weighted-law proof, Appendices 5–6; original uniform-entry proof, Appendix 17.


---

## Appendix D: Scalar complex reference geometry

Original proof note: `Witsenhausen_Complex_Reference_Geometry_Direct_Check_2026-09-11.md`.

### Direct scalar check of complex reference-band geometry

11 September 2026. Bounded check of Phase Completion, Appendix 10, equations (11), (14), (17)–(19), and its nonowner Section 7. This verifies the geometric inequalities from the displayed primitive skeleton/rank estimates. It does not independently construct the holomorphic skeleton, prove the phase pullback's strong derivative comparison, or prove cancellation avoidance for the complex sum of owner components.

#### 1. Primitive inputs and notation

Write \(B=b_i^0\), \(\ell=L_i^0\), \(0\le s\le D_i^0=a_{i+1}^0-b_i^0\), and use parameter \(\vartheta\) to avoid confusion with the fixed scalar \(\theta=(1+\eta)^{-1}\). The inherited skeleton and local-risk estimates are
\[
|b^\vartheta-b^0|+|c^\vartheta-c^0|\le C\varepsilon B,\quad
|L^\vartheta-\ell|\le C\varepsilon/\ell,\quad
\ell^2=2\log B+O(1),
\tag{1}
\]
\[
|\Gamma^\vartheta|\le CB,\quad
|(\Gamma^\vartheta)'|\le CB\ell,\quad
|\Gamma^\vartheta-\Gamma^0|\le C\varepsilon B.
\tag{2}
\]
The pullback agrees with \(b^\vartheta+s\) on the initial third of the band. Its relative action \(V^\vartheta(s)=s+O(\varepsilon s)\). With a strong Lipschitz perturbation \(u\), anchored at \(s=0\), the final offset obeys the same estimate
\[
V(s)=V^\vartheta(s)+u(b^0+s)-u(b^0)=s+O(\varepsilon s).
\tag{3}
\]
In particular the microscopic action perturbation vanishes exactly at the band anchor.

The local logistic-coordinate integrals give, for fixed sufficiently small \(\delta>0\),
\[
(\Gamma^\vartheta)'(s)
=(b^\vartheta-c^\vartheta)L^\vartheta
e^{-L^\vartheta s}(1+o(1)),
\qquad 0\le s\le\delta/\ell.
\tag{4}
\]
The error is uniform on the fixed parameter ball. To check its scalar origin: in the fixed logistic-coordinate integral, symmetry gives
\(q_\Delta(z)/\phi(z)=1+O((1+|z|^2)/|\Delta|^2)\) when \(z=L+s=O(\ell)\). The exact curvature's leading term is \(\Delta^2L\phi(L)e^{-Ls}\). The exact local stationarity/root equation gives \(\Delta^2\phi(L)/(2K)=(b-c)(1+o(1))\), and endpoint rank interpolation adds only an exponentially small error. These are the displayed primitive local-risk computations, rather than a consequence of the band moment inequality being checked.

#### 2. The near-landing source exponent includes arbitrarily small offsets

For a sufficiently narrow parameter sector, \(c^\vartheta\) and \(b^\vartheta-c^\vartheta\) lie in sectors around positive multiples of \(B\). For \(s\le\delta/\ell\), \(L^\vartheta/\ell=1+O(\varepsilon/\ell^2)\) and \(|\operatorname{Im}(L^\vartheta s)|=O(\varepsilon\delta/\ell^2)\). Equation (4) therefore lies in a fixed narrow positive sector, with modulus between positive multiples of \(B\ell\).

Let \(w(s)=\Gamma^\vartheta(s)-c^\vartheta\). Integration gives \(w(s)\) in the same sector and
\[
|w(s)|\ge cB\ell s,\qquad |w(s)|\le CB\ell s.
\]
Also \(2c^\vartheta+w(s)\) lies in a narrow positive sector and has modulus at least \(cB\). Choosing both sector angles below \(\pi/12\), for example, gives
\[
\operatorname{Re}\big[(\Gamma^\vartheta(s))^2-(c^\vartheta)^2\big]
=\operatorname{Re}[w(s)(2c^\vartheta+w(s))]
\ge cB^2\ell s.
\tag{5}
\]
This proves Appendix 10 (11). There is no additive \(O(\varepsilon B^2)\) error at \(s=0\); such an error would indeed destroy the small-\(s\) estimate. The anchored integral is the necessary argument.

Uniform sectorial Mills expansion gives
\[
m_i^\vartheta=
\overline\Phi_\sigma(c_i^\vartheta)
-\overline\Phi_\sigma(c_{i+1}^\vartheta),\qquad
|\rho(c_i^\vartheta)/m_i^\vartheta|\asymp B.
\tag{6}
\]
The next survival is exponentially smaller because
\(\operatorname{Re}[(c_{i+1}^\vartheta)^2-(c_i^\vartheta)^2]\ge cB^2\).
The sectorial tail expansion itself follows from
\[
\overline\Phi_\sigma(c)=\rho(c)
\int_0^\infty e^{-ct/\sigma^2-t^2/(2\sigma^2)}\,dt
=\frac{\sigma^2\rho(c)}{c}(1+O(|c|^{-2})).
\]
Combining (2), (5), and (6) proves the total-variation density estimate
\[
|dQ_i^\vartheta(s)|
=\left|\frac{\rho(\Gamma^\vartheta(s))(\Gamma^\vartheta)'(s)}
{m_i^\vartheta}\right|ds
\le CB^2\ell e^{-cB^2\ell s}\,ds.
\tag{7}
\]
This is Appendix 10 (14).

For an observation contour with \(|Y-y|\le C\varepsilon B\), its offset from the band anchor is \(H=O(B)\). Thus
\[
W(s)=HV(s)-V(s)^2/2,\qquad
\operatorname{Re}W(s)\le CBs+Cs^2.
\]
The last bound is absorbed by \(cB^2\ell s\) on \(0\le s\le\delta/\ell\) for sufficiently large \(B\). Therefore (7) remains valid after multiplication by \(e^{\operatorname{Re}W}\), with a smaller positive exponent constant.

#### 3. A direct real far-band margin

This step can be checked without quoting the reference weighted-law theorem. Let
\[
\beta=\theta+\alpha/q<1,\qquad \varrho=(1+K)/K=26.
\]
Equation (4) at \(\vartheta=0\) shows that
\[
\Gamma^0(\delta/\ell)-c^0\ge g_\delta B
\]
for a fixed \(g_\delta>0\). Real positivity of the rank derivative gives the same lower source-rank gain for every larger \(s\). Let the real observation range satisfy
\[
B-0.01B\le y\le b_{i+1}^0+0.01B.
\]
The exponent to bound is
\[
E_i(s,y)=\frac{\Gamma^0(s)^2-(c^0)^2}{2\sigma^2}
-(y-B)s+s^2/2.
\tag{8}
\]

Choose a small fixed \(r>0\). On \(\delta/\ell\le s\le rB\), the source-rank gain gives the first term in (8) at least \(h_\delta B^2\), for some \(h_\delta>0\). The only negative displayed term is at most \(M rB^2\) in magnitude, with \(M\) independent of \(i\). Choose \(r<h_\delta/(2M)\). Then \(E_i\ge h_\delta B^2/2\) throughout this region.

On \(rB\le s\le D_i^0\), the exact local logistic risk is in its old-owner region and gives
\[
\Gamma^0(s)=B+\varrho s+O(\operatorname{poly}(B)e^{-\kappa_rB^2})
\]
uniformly. Put \(z=s/B\). At the largest normalized observation \(y/B\le q+0.01+o(1)\), the limiting value of \(2\sigma^2E_i/B^2\) is bounded below by
\[
1-\beta^2+
2\{\varrho-\sigma^2(q-1+0.01)\}z
+(\sigma^2+\varrho^2)z^2.
\tag{9}
\]
Every coefficient is positive: \(q<6/5\) gives
\[
\sigma^2(q-1+0.01)<25(0.21)=5.25<26=\varrho.
\]
The constant term \(1-\beta^2\) is positive. Uniform exponential error control and compactness of the normalized band therefore give a fixed positive lower bound in this second region as well. Together,
\[
E_i(s,y)\ge\kappa_\delta B^2,\qquad s\ge\delta/\ell.
\tag{10}
\]
This supplies the exact real margin used by Appendix 10 (16), including the short interval immediately after \(\delta/\ell\).

#### 4. Transfer to the complex band and its moments

By (1)–(3), replacing \(\Gamma^0,c^0,s,y-B\) in (8) by \(\Gamma^\vartheta,c^\vartheta,V,H\) changes the real part by at most \(C\varepsilon B^2\). Each factor is \(O(B)\), and each perturbation is \(O(\varepsilon B)\), uniformly over the full band. Thus, after choosing \(\varepsilon<\kappa_\delta/(2C)\),
\[
\operatorname{Re}\left[
\frac{(\Gamma^\vartheta)^2-(c^\vartheta)^2}{2\sigma^2}
-W\right]\ge\kappa_\delta B^2/2
\quad(s\ge\delta/\ell).
\tag{11}
\]
This is Appendix 10 (17). The same source-only bound follows from the rank gain and (2).

The density prefactor is at most \(CB^2\ell\), the band length is \(O(B)\), and \(|V|\le CB\). Consequently, for every fixed integer \(r\ge0\),
\[
\int_{\delta/\ell}^{D_i^0}|V|^r
(1+e^{\operatorname{Re}W})\,|dQ_i^\vartheta|
\le C_rB^{r+3}\ell e^{-\kappa_\delta B^2/2}
\le e^{-\kappa'B^2}.
\tag{12}
\]
This proves (18). On the initial interval, integrate (7):
\[
CB^2\ell\int_0^\infty s^re^{-cB^2\ell s}\,ds
=C_r(B^2\ell)^{-r}.
\]
Adding (12) gives Appendix 10 (19):
\[
\int|V|^r(1+e^{\operatorname{Re}W})\,|dQ_i^\vartheta|
\le C_r(B^2\ell)^{-r}.
\tag{13}
\]
An additional observation perturbation of size \(\delta_*B\) changes the far exponent by at most \(C\delta_*B^2\); the near source exponent still dominates. Hence the bounds hold on a fixed open observation neighborhood, not only pointwise on the contour.

The antiderivative and exact endpoint ranks give \(\int dQ_i^\vartheta=1\). Since \(|e^w-1|\le |w|(1+e^{\operatorname{Re}w})\), (13) also directly gives \(Z_i=1+O((B\ell)^{-1})\), and each fixed observation derivative is controlled by the corresponding moment. These consequences need no positivity of the complex conditional measure.

#### 5. The nonowner scalar chord inequality

At the classified real leading scale, write a critical level as \(b_j\) and its threshold as \(\beta b_j\). Its affine likelihood contribution is
\[
\ell_j(y)=b_jy-\frac{b_j^2}{2}
-\frac{\beta^2b_j^2}{2\sigma^2}.
\]
The critical identity is
\(\beta^2/\sigma^2=(q-1)/(q+1)\), so the chord slope between the lifted costs at levels \(b_j\) and \(qb_j\) is exactly \(qb_j\).

Normalize \(b_j=1\). On its bridge, \(t=1+z\), \(x=1+\varrho z\). The difference between the actual lifted source/action cost \(t^2/2+x^2/(2\sigma^2)\) and the chord between the two critical lifted costs is
\[
\frac{1-\beta^2}{2\sigma^2}
+\frac{\varrho-\sigma^2(q-1)}{\sigma^2}z
+\frac{\sigma^2+\varrho^2}{2\sigma^2}z^2>0.
\tag{14}
\]
Thus its affine likelihood contribution is bounded above by
\[
(1-\lambda)\ell_j(y)+\lambda\ell_{j+1}(y),
\qquad
\lambda=\frac{t-b_j}{b_{j+1}-b_j}.
\tag{15}
\]
The exact upper band cap at the next lower action endpoint yields
\[
0\le\lambda\le1-\eta<1.
\tag{16}
\]
If band \(j\) is excluded but its next critical level is an owner, (16) retains at least the coefficient \(\eta\) on the excluded line. Its positive line gap therefore cannot disappear at the moving upper source endpoint. If both critical lines are excluded, both have a positive gap. On the preceding source plateau, its action is \(b_j\) and its prior source cost is no smaller than that at \(\beta b_j\), so the likelihood contribution is at most \(\ell_j\).

On any fixed closed one-owner subcell, or a fixed two-owner switch neighborhood avoiding the next nonretained transition, these line gaps have a positive minimum for every comparable excluded index. Uniform real reference convergence transfers that strict margin to its finite bands. The complex perturbation changes all comparable exponents by \(O(\varepsilon B_i^2)\), preserving a fixed fraction of the margin.

#### 6. Complete nonowner sum: all three scale ranges

Fix an observation window of the type just specified, with \(y\asymp B_i\), and retain its correct owner set.

For comparable input scales \(\delta B_i\le B_j\le DB_i\), there are only finitely many normalized band indices, uniformly in \(i\). The preceding chord proof gives a common positive rate gap. Polynomial density factors, fixed action moments, and fixed Gaussian kernel derivatives are absorbed into that exponential gap.

For larger input scales, the source rank and action contours remain in narrow sectors around real quantities of size \(B_j\). Therefore
\[
\operatorname{Re}\left[
\frac{\Gamma_j^2}{2\sigma^2}
+\frac{(Y-P_j)^2}{2}\right]
\ge c_0B_j^2-C_0B_iB_j-C_0B_i^2.
\tag{17}
\]
Here \(P_j\) is the full action contour. Choosing \(D\) large makes the right side at least a positive multiple of \(B_j^2\). The owner magnitude has an exponent bounded by \(CB_i^2\) and a polynomial prefactor, so a further fixed increase of \(D\) gives the required relative gap. Geometric summability of \(\operatorname{poly}(B_j)e^{-cB_j^2}\) controls all these bands together.

For smaller input scales, \(|P_j|\le C\delta B_i\). Their total complex prior variation is uniformly bounded, since (13) bounds conditional variation and the sectorial source masses are summable. Thus their combined observation density is at most
\[
C|\phi(Y)|e^{C\delta B_i^2}.
\]
The retained real owner envelope has a strictly positive affine exponent \(hB_i^2\) relative to \(\phi(y)\). For example, on the cell \(b_j\le y\le qb_j\),
\[
\ell_j(y)\ge b_j^2/(q+1)>0.
\]
The compact normalized observation window gives a common \(h>0\); sufficiently small complex perturbations preserve it. Choose \(\delta\) and then \(\varepsilon\) small. This gives a strict exponential gap for the complete small-scale sum. A compact core is included here after the observation scale is sufficiently remote.

Opposite-tail comparable actions have negative affine likelihood contribution at a positive observation, while the owner exponent is positive. Their small and large scales satisfy the same estimates. Hence no opposite-tail band is omitted.

These arguments prove, with a possibly smaller \(\kappa>0\),
\[
\sum_{j\notin I_i}|p_j^{\vartheta,u,f}(Y)|
+|p_{\rm core}^{\vartheta}(Y)|
\le e^{-\kappa B_i^2}\sum_{j\in I_i}|A_j^{\vartheta,u,f}(Y)|.
\tag{18}
\]
They also prove the versions with any fixed posterior moment or Gaussian derivative. Small constant likelihood tilts \(1+f_j\) have moduli bounded above and below and do not change the exponent argument.

There is a necessary window distinction: the broad moment window \([b_i-0.01B_i,b_{i+1}+0.01B_i]\) crosses two transitions. A single adjacent pair cannot serve as the complete owner set on that entire window. Section 7's nonowner result applies to its separately specified one-owner subcells and two-owner switch windows. It is valid with that convention.

#### Verdict and remaining dependency

The inspected primitive estimates imply Appendix 10 (11), (14), (17)–(19), and its complete absolute nonowner estimate. The sensitive points are the anchored sectorial product in (5), the short far-band interval handled before applying the bridge polynomial, and the retained coefficient \(\eta\) at an excluded band's upper source endpoint. All three have direct scalar proofs above.

This result compares nonowners with the **sum of absolute owner-component densities**. It does not prove a lower bound on the modulus of the complex owner sum. That is the separate observation-contour noncancellation theorem. The inherited uniform local-risk/pullback estimates (1)–(4) also remain explicit premises of this bounded check.

Source: Phase Completion and Global Analytic Atlas, Appendix 10 in full, with direct comparison to the positive reference construction and real weighted-law proof in Appendices 5–6. No audit verdict was used as an inequality premise.


---

## Appendix E: Bounded holomorphy on the complete fine ball

Original proof note: `Strong_Holomorphic_Fine_Ball_Proof_2026-09-11.md`.

### A support-independent strong holomorphic fine-parameter bound

11 September 2026. This continuation expands the short posterior estimate in Phase Completion Appendix 12, equations (21)-(24), into an explicit argument. Its purpose is the common bounded complex neighborhood needed by the prescribed-chart coverage theorem. It does not assume that finite-support modifications have a uniformly bounded action support.

The concrete conclusion is that arbitrary small C1 profiles do not create an additional regularity or support-length obstruction. The proof below uses their values and first derivative only. It also explains how the complete infinite nonowner sum is controlled under these perturbations. The remaining geometric input is a strict rate margin for the explicit reference family on the common complex phase neighborhood, identified precisely below; it is not replaced by an audit verdict.

#### 1. Geometry and scalar inputs

Fix a sufficiently remote tail cut and a small complex phase box. On a reference band indexed by i write B=b_i, L=L_i, Delta=b_i-b_{i-1}; all comparisons below have constants independent of i. The fixed real band coordinate is s=t-b_i. The supplied phase skeleton and source-rank construction have these properties:

1. B tends geometrically to infinity, Delta is comparable to B, L squared equals 2 log B plus a bounded term. The complex phase shifts satisfy |b_i(theta)-b_i|<=C epsilon B and |L_i(theta)-L_i|<=C epsilon/L.
2. The occupied phase pullback is the specific map

\[
\alpha_\theta(b_i+s)=b_i(\theta)+s+
[d_i(\theta)-d_i]\chi(s/d_i),\qquad
\chi=0\ \hbox{on }[0,1/3],
\tag{0}
\]

where d_i is comparable to B_i and |d_i(theta)-d_i|<=C epsilon B_i. In particular its offset is **exactly s on the entire initial third**, a stronger fact than merely s+O(epsilon s). The aligned observation contour Y=Psi_theta(y) satisfies Psi_theta=alpha_theta on occupied action intervals and |Psi_theta'(y)-1|<=C epsilon. At the adjacent switch s_i(theta), the log odds are Delta(theta)(Y-s_i(theta)); they are exactly real on the short aligned window and have a uniformly signed real part outside it.
3. On the fixed band, the complex reference offset V(s)=alpha_theta(b_i+s)-b_i(theta) satisfies |V(s)|<=C s and V(s)=s+O(epsilon s). Its normalized source measure Q has total mass one. On 0<=s<=a/L,

\[
|dQ(s)|\le C B^2L e^{-c B^2Ls}\,ds.
\tag{1}
\]

For the rest of that band, including likelihood tilting by observations in its fixed buffered macroscopic owner window, the source exponent exceeds the likelihood exponent by at least c B squared. Thus all fixed tilted offset moments obey

\[
\int s^r\{1+|e^{(Y-b_i(\theta))V-V^2/2}|\}\,|dQ|
\le C_r(B^2L)^{-r}.
\tag{2}
\]

4. For the unperturbed fine variables, all nonadjacent source bands have strict rate gaps relative to the retained atomic owner pair. On comparable scales the gap is kappa B squared; on much larger scales source decay gives a positive multiple of the input scale squared; on much smaller scales the owner has a positive affine exponent of order B squared above exp(-Re(Y squared)/2). The sums of absolute reference source masses and every fixed action moment are Gaussian summable.

Inputs (1)-(2) can be obtained directly from the sectorial source-rank product bound and far-source inequality in Phase Completion Appendix 10, equations (11), (14), (17)-(19). Input 4 is the quantitative content of that appendix's Section 7. It requires the actual rate inequalities, including the distant ends of both infinite tails. A statement that the reference posterior is nonzero would not imply it.

The proof below uses these displayed scalar and rate inequalities as inputs and derives the complete fine-variable result, including arbitrary simultaneous changes on infinitely many bands. It does not use an optimizer, matching at the center, or a finite-support cutoff.

#### 2. Fine action changes preserve conditional moments

Let the complex fine variables satisfy

\[
\sup_i|f_i|+\sup_i\left(B_i\|u_i\|_\infty+
\|u_i'\|_\infty\right)\le\delta.
\tag{3}
\]

On band i put u0=u_i(b_i) and tau(s)=u_i(b_i+s)-u0. The only profile facts used are

\[
|u_0|\le\delta/B,\qquad |\tau(s)|\le\delta s.
\tag{4}
\]

The new anchor is b_i(theta)+u0 and the new offset is V+tau. The difference between its likelihood exponent and the old exponent is exactly

\[
D(s)=(Y-b_i(\theta))\tau-u_0V-u_0\tau-V\tau-\tau^2/2.
\tag{5}
\]

On a buffered owner window, |Y-b_i(theta)|<=CB, so

\[
|D(s)|\le C\delta(Bs+s^2+s/B).
\tag{6}
\]

On the near-landing interval, the additional real exponent is dominated by half of c B squared L s in (1), after a fixed small choice of delta and a sufficiently remote fixed cut. On the rest of the band it is at most C delta B squared, so a fixed delta<kappa/(2C) preserves half the far-source margin. This proves (2) with V+tau and the moved anchor, uniformly over the full fine ball.

For the conditional transform Z and its first-moment numerator N, write

\[
Z_u=\int e^{(Y-b_i-u_0)(V+\tau)-(V+\tau)^2/2}\,dQ,
\quad
N_u=\int(V+\tau)e^{(Y-b_i-u_0)(V+\tau)-(V+\tau)^2/2}\,dQ.
\tag{7}
\]

The elementary inequality |exp(D)-1|<=|D|(1+exp(Re D)), (2), and (6) give

\[
|Z_0-1|\le C/(BL),\quad |Z_u-Z_0|\le C\delta/(BL),
\tag{8}
\]
\[
|N_0|\le C/(B^2L),\quad |N_u-N_0|\le C\delta/(B^2L).
\tag{9}
\]

For example, the leading term in the second difference is bounded by delta times the first offset moment; the exponent-difference contribution is bounded by C delta B times the second moment. This is at most the asserted order. Consequently Z_u is nonzero for the fixed remote cut and

\[
\left|\frac{N_u}{Z_u}\right|\le C/(B^2L),\qquad
\left|\frac{N_u}{Z_u}-\frac{N_0}{Z_0}\right|
\le C\delta/(B^2L).
\tag{10}
\]

No derivative of u beyond its first derivative has appeared. Constant fine likelihood factors multiply the component mass and cancel from its conditional distribution.

#### 3. The complete nonowner sum survives arbitrary fine changes

For an input band of scale B_j, its fine likelihood factor changes the logarithmic modulus by at most C delta. An action displacement bounded by delta/B_j changes the Gaussian likelihood exponent by at most

\[
C\delta(1+|Y|/B_j),
\tag{11}
\]

because all actions of that band have magnitude at most C B_j. This estimate applies pointwise before source integration and therefore also to the absolute band contribution and all fixed moments, up to a polynomial prefactor.

On scales B_j comparable to the output scale B, (11) is bounded by C delta, and cannot remove the strict kappa B squared margin for large B. On larger scales it is again bounded, while the source decay is a fixed Gaussian in B_j. The resulting infinite sum is uniformly bounded by a Gaussian geometric sum. On smaller scales, B_j is bounded below by the fixed remote cut B_N, so (11) is at most C delta(1+B/B_N). The positive owner advantage is kappa B squared; the linear error is absorbed uniformly for all sufficiently large B. The total absolute source mass on these smaller scales is bounded independently of the number of input bands. The negative tail satisfies the same bounds; the fixed compact core is a separate small-scale contribution.

Thus the full nonowner numerator and density remain bounded by

\[
C(1+B)^p e^{-\kappa'B^2}
\sum_{j\in\mathcal O_i}|A_j(Y)|,
\tag{12}
\]

uniformly on one fine ball. Here A_j are the unshifted phase-dependent atomic owner densities, and the actual adjacent pair is retained on the entire macroscopic switch neighborhood. A losing adjacent component with only exp(-c B L) suppression is never put into (12).

The same bound holds with an additional factor delta for the difference between the fine-perturbed and fine-zero nonowner expressions. One proof applies a Cauchy estimate along the fine-parameter line on a larger fixed fine ball: (12) is already uniform there, and the normalized difference vanishes at zero. The reference owner denominators used for normalization depend on phase and observation only. The argument is therefore legitimate for the full normally convergent nonowner sum. Alternatively, differentiating (11) and summing its linear-scale factor gives the same conclusion.

The preservation argument above is a direct proof for the entire fine ball. It does not replace the strict reference-phase rate margins in input 4; it shows why their constants do not acquire a dependence on fine support length.

#### 4. Exact logistic algebra replaces the terse posterior decomposition

Fix the owner pair i-1,i. Let

\[
A_j=m_j(\theta)\varphi(Y-b_j(\theta)),\qquad
\pi=\frac{A_i}{A_{i-1}+A_i}.
\tag{13}
\]

The aligned contour implies a uniform bound on pi and 1-pi. On the aligned short window pi is real between zero and one; outside it, one owner dominates by a fixed exponential factor. The exact perturbed component densities are

\[
p_j^{\rm fine}=A_j\exp(d_j),\qquad
d_j=\log(1+f_j)+(Y-b_j)u_j-u_j^2/2+\log Z_{j,u}.
\tag{14}
\]

For the fine-zero component d_j^0=log Z_{j,0}. Equations (3), (8), and the owner-window bound give

\[
|d_j-d_j^0|\le C\delta,\qquad |d_j^0|\le C/(BL).
\tag{15}
\]

All logarithms use the branch near one and are holomorphic on a common ball. For the two-component upper weight P(d), d=d_i-d_{i-1}, one has the exact identity

\[
P(d)-\pi
=\pi(1-\pi)\frac{e^d-1}{1+\pi(e^d-1)}.
\tag{16}
\]

For sufficiently small fixed fine and phase radii, the denominator has modulus at least 1/2. Applying (16) at d and d0 yields

\[
P(d)-P(d_0)=\pi(1-\pi)W,
\qquad |W|\le C\delta.
\tag{17}
\]

The component means are b_j+u_j+N_{j,u}/Z_{j,u}. Combine (10), (15)-(17), and the complete nonowner difference bound. With e=h_fine-h_zero, the result is

\[
e=u_i+(1-\pi)(u_{i-1}-u_i)
+\Delta\pi(1-\pi)W+E,
\tag{18}
\]
\[
|E|\le\frac{C\delta}{B^2L}
+\frac{C\delta}{L}|\pi(1-\pi)|
+C\delta(1+B)^p e^{-\kappa B^2}.
\tag{19}
\]

For instance, the cross term (P(d)-P(d0))(u_i-u_{i-1}) is bounded by C delta squared/B times |pi(1-pi)| and is absorbed by the second term in (19). The discrepancy between P(d0) and pi when multiplying an endpoint displacement is O(delta/(B squared L)) times the localized factor. The centered component-mean terms use (10). Formula (18) is the exact algebra needed for Appendix 12 equation (21); W does not need an observation derivative.

#### 5. Strong generator estimates from the decomposition

Let z=alpha_theta(t), t in the occupied band, and xi=L_i(theta)+z-b_i(theta). The geometry gives |xi/Delta|<r0<1 and, after decreasing the phase radius,

\[
|\varphi(Psi_\theta(y)-z)|\le C e^{-c(y-t)^2}.
\tag{20}
\]

The localized logistic moments satisfy, for every fixed nonnegative integer m and every fixed integer r>=1,

\[
\int |\pi(1-\pi)|^r |Y-z|^m
|\varphi(Y-z)|\,|dY|
\le \frac{C_m}{B}(1+|\xi|^m)|\varphi(\xi)|.
\tag{21}
\]

On the aligned window, substitute v=Delta(theta)(Y-s_i(theta)), which is real, and use

\[
\varphi(Y-z)=\varphi(\xi)
\exp\{\xi v/\Delta-v^2/(2\Delta^2)\}.
\]

The integrand is bounded by a polynomial in v times exp(-(1-r0)|v|), with the factor 1/|Delta| from the Jacobian. Outside that window, the signed real log odds give the same exponential localization; contour slopes remain in a fixed narrow sector. The Gaussian ratio retains exp(-c|Y-s_i| squared), and |xi|/|Delta|<r0 prevents its linear tilt from defeating the logistic decay. This proves (21). Extending the two-owner comparison outside its buffered region creates only a polynomial times exp(-kappa B squared) error for occupied test actions, by (20) and the global polynomial posterior envelope.

Put h_at=b_i-Delta(1-pi) and

\[
q_{z,\rm at}(Y)=\partial_z[(z-h_{\rm at}(Y))\varphi(Y-z)].
\]

Two terms in (18) require signed integration. Taking their absolute kernel integrals first would lose the right strong bound. With

\[
F_r(z)=\int(1-\pi)^r\varphi(Y-z)\,dY,
\]

the exact identities are

\[
\int q_{z,\rm at}\,dY=1+\Delta F_1'(z),
\quad
\int q_{z,\rm at}(1-\pi)\,dY
=F_1+(z-b_i)F_1'+\Delta F_2'.
\tag{22}
\]

Integration by parts expresses F_r' as a localized logistic integral. The bound for F1 itself follows from a separate exact step-subtraction identity. In the fixed real logit variable v,

\[
F_1=\overline\Phi(\xi)+\frac{\varphi(\xi)}{\Delta}
\int_{\mathbb R}\left[(1-\pi(v))-\mathbf1_{v<0}\right]
e^{\xi v/\Delta-v^2/(2\Delta^2)}\,dv.
\tag{22a}
\]

The bracket has modulus at most exp(-|v|). Hence the integral is bounded by the fixed exponential moments with exponent 1-r0, while sectorial Gaussian Mills gives |bar Phi(xi)|<=C|phi(xi)|/|xi|. The fixed-logit identity initially follows on real parameters and continues holomorphically to the common phase ball; its defining integrals have just been uniformly dominated. This gives

\[
|F_r'|\le C|\varphi(\xi)|,
\quad |F_r''|\le C(1+|\xi|)|\varphi(\xi)|,
\quad |F_1|\le C|\varphi(\xi)|/|\xi|.
\tag{23}
\]

Since B times |phi(xi)| is uniformly bounded on occupied test actions, both signed integrals in (22) are uniformly bounded. Their test-action derivatives are bounded by the corresponding right-hand side of (23) times C(1+B+|z-b_i|). Hence the endpoint displacements, which are O(delta/B), have the required size. No derivative of an arbitrary fine profile or of W with respect to Y is used.

For the remaining terms, (21), |z-h_at|<=CB on the buffered window, and (19) suffice. The fine-zero complete posterior differs from h_at by a background O((B squared L) inverse), a localized O(1/L) term, and the Gaussian-small nonowner sum; this is also obtained from (10), (16) at d0, and (12). Replacing q_at by the complete fine-zero kernel therefore adds only smaller products of those terms with (18).

The exact nonlinear generator difference is

\[
V(z)=-K^{-1}\int q_{z,0}e\,dY
+(2K)^{-1}\int(Y-z)e^2\varphi(Y-z)\,dY.
\tag{24}
\]

The localized part of e is O(delta B)|pi(1-pi)|. Its square has integral bounded by C delta squared B(1+|xi|)|phi(xi)| using (21); the next test-action derivative replaces 1+|xi| by C(1+|xi| squared). Combining the signed and absolute estimates gives

\[
|V(z)|\le C\delta\{B^{-1}+B(1+|\xi|)|\varphi(\xi)|\},
\tag{25}
\]
\[
|V'(z)|\le C\delta\{B^{-1}+B(1+|\xi|^2)|\varphi(\xi)|\}.
\tag{26}
\]

Here delta squared is absorbed into delta on the fixed small ball. The same bounds hold at z+u_i(t): the additional complex displacement is O(delta/B), so the relevant Gaussian ratios and sectors stay uniformly controlled.

Let D0 be the fixed real reference derivative. The explicit local generator estimate is

\[
D_0(t)\asymp1+B^2(L+s)\varphi(L+s),
\qquad |D_0'/D_0|\le CL.
\tag{27}
\]

The actual phase pullback (0), not an arbitrary relative stretch, yields

\[
B^2|\xi||\varphi(\xi)|\le CD_0,
\quad B^2(1+|\xi|^2)|\varphi(\xi)|\le CLD_0.
\tag{28}
\]

**Proof of (28), including the mesoscopic transition.** Let x=L+s and first include the possible fine test-action displacement in

\[
\xi=L_i(\theta)+s+[d_i(\theta)-d_i]\chi(s/d_i)+u_i(t).
\]

The same proof applies with u_i(t)=0. Increase the fixed tail cut so that L<d_i/3. Split the entire band into three regions.

For 0<=s<=L, the cutoff is identically zero. Hence xi=x+e with

\[
|e|\le C\epsilon/L+\delta/B,
\qquad L\le x\le2L.
\]

It follows that |Re(xi squared)-x squared|<=C epsilon+C delta L/B+C(delta/B) squared, a bound independent of the band. Thus |phi(xi)|<=C phi(x) and |xi|<=C x. The first inequality in (28) follows from B squared x phi(x)<=C D0; the second follows because 1+|xi| squared<=C L x on this region. This region includes s approximately (sqrt(2)-1)L, where the switch forcing stops dominating the constant part of D0. The phase error there is O(epsilon/L), not O(epsilon L).

For L<=s<=d_i/3, the cutoff is still zero, so the same error e applies but x>=2L. For m=1,2,

\[
B^2(1+|\xi|^m)|\varphi(\xi)|
\le C B^2(1+x^m)
\exp\{-x^2/2+a x/L\},
\tag{28a}
\]

with a bounded constant on the fixed phase/fine ball; delta/B is absorbed because B>=L. For sufficiently large L the right side is decreasing for x>=2L. Its maximum is at most

\[
C B^2 L^m e^{-2L^2}\le C L^m/B^2,
\tag{28b}
\]

using L squared=2 log B+O(1). For m=1 this is uniformly bounded; for m=2 it is bounded by C L. The positive constant lower bound for D0 proves both inequalities in (28). Relative comparability of phi(xi) to phi(x) is unnecessary on this region.

Finally, for s>=d_i/3, one has x>=c_d B with a fixed positive c_d. The interpolation error is at most C epsilon B+delta/B+C epsilon/L. Choose the common phase radius so small, and the fixed cut so large, that this error is at most x/4. Then Re(xi squared)>=x squared/2 and |xi|<=5x/4. Consequently the expressions in (28) are bounded by a fixed polynomial in B times exp(-c B squared), which again proves both inequalities using D0>=c0. This proves (28) uniformly on the full product neighborhood.

**Why the stronger transport property is indispensable.** From only V(s)=s+O(epsilon s), (28) is false. For example, set L squared=2 log B, use the permitted hypothetical stretch V(s)=(1-epsilon)s, and take s=(sqrt(2)-1)L. Then x=sqrt(2)L, while xi=[sqrt(2)-epsilon(sqrt(2)-1)]L. The ratio of B squared xi phi(xi) to 1+B squared x phi(x) grows, up to bounded factors, as

\[
B^{\,2-[\sqrt2-\epsilon(\sqrt2-1)]^2},
\tag{28c}
\]

whose exponent is positive for sufficiently small fixed epsilon>0. This is a counterexample to the weaker geometric hypothesis, not to the actual pullback (0). The original source explicitly imposed exact translation on the initial third. The first version of the present note omitted that necessary hypothesis from its summarized input list; equation (0) and the proof above correct the omission.

Apply (25)-(28), |alpha_theta'+u_i'|<=C, and the quotient rule. The weighted value term is bounded by C delta. The derivative term is bounded by C delta(1+L/B), hence uniformly by C delta. Thus

\[
\boxed{
\sup_i\left[
B_i\left\|\frac{V(alpha_\theta+u)}{D_0}\right\|_\infty
+\left\|\partial_t\frac{V(alpha_\theta+u)}{D_0}\right\|_\infty
\right]\le C\delta.}
\tag{29}
\]

This establishes the fine-posterior component of the required common strong bound. In particular, high-frequency C1 profiles cause no extra derivative loss: only u' enters the final chain rule, and arbitrary profiles are always evaluated at their fixed real coordinates.

#### 6. Source-rank and Maxwell components need only boundedness

For canonical hazards zeta, let A_j=rho(c_j) zeta_j/c_j and m_i=S(c_i)-S(c_{i+1}). The band likelihood is f_i=(A_i-A_{i+1})/m_i. Sectorial Mills and the fixed source-sector monotonicity imply |f_i|<=C||zeta||. On the current source band the perturbed survival is exactly

\[
S_{\rm new}(s)=(1+f_i)S(s)+A_{i+1}-f_i S(c_{i+1}).
\tag{30}
\]

Its relative perturbation is bounded by C||zeta|| because |S(c_{i+1})/S(s)| is uniformly bounded along the source curve and |A_{i+1}/S(c_{i+1})|<=C||zeta||. Invert it with v=s(c_new-s). The logarithmic Mills expansion has the form

\[
\log S(c_{\rm new})-\log S(s)
=-v/\sigma^2+O((|v|+|v|^2)/|s|^2).
\tag{31}
\]

A fixed small v-ball gives a uniformly holomorphic inverse and |c_new-s|<=C||zeta||/B. The exact derivative identity c_new'=(1+f_i)rho(s)/rho(c_new) gives |c_new'-1|<=C||zeta||. Dividing the composed difference by D0 and using the source-rank derivative comparability and (27) gives the same weighted C1 bound as (29). This involves no summation over the support of zeta.

For Maxwell boundedness, the corresponding risk difference is

\[
\delta R(z)=\int[-2(z-h_0)e+e^2]\varphi(Y-z)\,dY.
\]

On any occupied action, including the traces at gap endpoints, the background term in (18) contributes O(delta), while the localized term contributes at most C delta B|phi(xi)|, also O(delta). The square term is O(delta squared). Action endpoint displacements are O(delta/B), and the reference risk derivative is O(B), so they change endpoint risk values by O(delta). Source-rank changes are O(delta/B), and gap lengths are O(B), giving O(delta) for their Maxwell contribution. The scalar row scaling c_i/(2K d_i) is bounded. Hence the Maxwell sequence is bounded holomorphically in the full fine ball by a constant times the reference residual bound plus delta plus delta squared. Applying its bounded source lift preserves the strong target bound.

#### 7. Adding the fixed compact core and obtaining Banach holomorphy

A fixed compact core is handled without enlarging its action support as the fine support changes. Here is the quantitative denominator step. The explicit skeleton eventually has b_(i+1)/b_i<3/2 and c_i<=(1+o(1))b_i. For b_i<=y<b_(i+1), reducing the common phase/fine radius gives |Psi_theta(y)-b_i(theta)-u_i(b_i)|<=5|y|/12 and |c_i(theta)|<=5|y|/4. Sectorial Mills and the bounded fine likelihood give

\[
|m_{i,\theta,f}|\ge c B_i^{-1}e^{-|c_i(\theta)|^2/50}.
\]

Equations (8) and (14)-(17), together with the nonowner bound, give complete denominator noncancellation by a fixed fraction of the sum of atomic owner moduli. The selected b_i component is either in the retained adjacent pair or dominated by the selected owner. Its Gaussian factor therefore gives

\[
|p_{\rm tail}(\Psi_\theta(y))|
\ge c B_i^{-1}\exp\{-(1/32+25/288)y^2\}
=c B_i^{-1}e^{-17y^2/144}
\ge c'e^{-y^2/4}.
\tag{31a}
\]

The last inequality uses the fixed exponent slack to absorb B_i inverse. Reflection treats the negative tail. This is the quantitative lower bound needed here; zero-freeness alone would be insufficient. A complex density or endpoint perturbation in the fixed core has likelihood transform bounded by

\[
C\delta_{\rm core}(1+|y|)^m
\exp\{-(1/2-C\epsilon)y^2+C_R|y|+C_R\}.
\tag{32}
\]

Its ratio to the tail denominator is uniformly bounded by C_R delta_core and tends to zero at infinity. On the remaining bounded observation interval, positivity at the real reference law and compact continuity supply a fixed lower margin. A sufficiently small fixed core ball consequently preserves the complete denominator. Numerator estimates of the same form and the aligned Gaussian testing bound give Gaussian-decaying core contributions to the strong tail rows, and analytic bounds on a larger compact action disk for the core row.

All integrands are holomorphic in the phase and fine Banach parameters at fixed real source coordinates. The source-measure envelope and the estimates above give domination on a larger fixed complex product ball. Weighted function values and first real-coordinate differences detect the target C1 norm; applying the Cauchy formula to them yields norm-convergent parameter power series. Therefore the matching map is holomorphic into the full bounded weighted C1 target. Its restriction to the separable c0 realization follows by finite-support approximation and the uniform local Lipschitz bound furnished by Cauchy estimates, provided the fine-zero reference residual tends to zero.

The resulting bound has precisely the form needed for coverage:

\[
\|\mathfrak F(\theta,\zeta,u,w,\text{slots})\|
\le M
\tag{33}
\]

on one fixed complex product neighborhood. M depends on the fixed phase box, fixed remote cut, fixed physical core, analytic disk margins and fine radius. It does not depend on how many fine coordinates are nonzero.

#### 8. What this proof resolves and retains

The opaque step “the exact decomposition yields (21)” in the previous posterior note can be replaced by Sections 2-5. Those sections show that arbitrary C1 fine profiles and simultaneous changes on all tail bands are compatible with the required strong norm. Section 3 directly proves support-independent preservation of the complete nonowner sum. Sections 6-7 identify the rest of the common product-bound argument.

The retained geometric obligations are specific: sectorial source density domination (1), its likelihood-weighted far-source margin, strict reference nonowner rate margins for all three scale ranges, the explicit phase pullback (0) and aligned-contour geometry, and the fixed real generator comparison (27). The complex normalization estimate (28) is proved above from these inputs, including the mesoscopic transition. These are the scalar/geometric ingredients of the explicit reference theory. The present proof does not establish actual optimal-policy entry into that reference class, nor global optimality of a matching root. It is a proof of the fine-variable common-neighborhood bottleneck, rather than a claim that all previous tail-theory arguments have now been checked.


---

## Appendix F: Decoder-response injectivity and finite exact selection

Original proof note: `Compact_Decoder_Perturbation_Rigidity_2026-09-11.md`.

### Decoder-response injectivity and the obstruction to finite exact selection

Analytical continuation, 11 September 2026.

**Status.** The statements below are proved directly for the original scalar Gaussian problem. They do not select a canonical global optimizer. They show that exact alternating best responses cannot reach a new fixed point in finitely many iterations, and that a nonzero compact decoder perturbation cannot produce an exactly matched encoder after first-controller minimization and decoder rematching. No literature-priority claim is made.

#### 1. Setting and elementary identities

Let \(X\sim N(0,\sigma^2)\), \(Z\sim N(0,1)\), independently, and \(K>0\). For a decoder \(g\) of at most linear growth, set
\[
R_g(t)=\int(t-g(y))^2\varphi(y-t)\,dy,\qquad
A_g(t)=Kt^2+R_g(t),\qquad G_g=A_g'/(2K),
\]
\[
T_g(x)\in\operatorname*{argmin}_{t\in\mathbb R}
\{K(t-x)^2+R_g(t)\}.
\tag{1}
\]
Minima exist and have a linear-growth envelope, by comparison with \(t=0\). All functions \(R_g,A_g,G_g\) extend to entire functions of the action:
\[
R_g(t)=t^2-2t(\mathsf Cg)(t)+(\mathsf Cg^2)(t),
\tag{2}
\]
where \(\mathsf C\) denotes convolution with the unit Gaussian. Every minimizing selector satisfies
\[
G_g(T_g(x))=x\quad\text{for almost every }x.
\tag{3}
\]

For \(\mu\in\mathcal P_2(\mathbb R)\), write
\[
p_\mu=\mu*\varphi,\qquad
h_\mu(y)=\mathbb E[U\mid U+Z=y]
=y+\frac{p_\mu'(y)}{p_\mu(y)}.
\tag{4}
\]
The density and its first-moment numerator are entire, and \(p_\mu>0\) on the real line; thus \(h_\mu\) is real analytic. It has at most linear growth. For example, if \(\mu([-a,a])\ge\alpha>0\), Gaussian damping and conditional Jensen give
\[
|h_\mu(y)|\le(1+\sqrt2)|y|+\sqrt2a
+2\sqrt{\log(1/\alpha)}.
\tag{5}
\]
No proposed tail or finite-atlas theorem is needed.

#### 2. A common Bellman selector determines the entire generator

**Lemma 1.** Suppose \(g_0,g_1\) have at most linear growth. If their minimizing selectors agree on a positive-Gaussian-measure source set, then
\[
G_{g_0}=G_{g_1}\quad\text{on }\mathbb C,\qquad
R_{g_1}-R_{g_0}=c
\tag{6}
\]
for some real constant \(c\).

**Proof.** On the source set where the selectors agree, (3) says that the entire difference of generators vanishes at their common action. The common selector is injective there because \(G_{g_0}(T(x))=x\). Its image is therefore uncountable. Some bounded part of that image is uncountable, hence has a finite accumulation point. The entire identity theorem proves equality of generators; integrating gives the constant difference of risks. No occupied interval, contact count, or nondegenerate curvature assumption is used. \(\square\)

For a smooth decoder of at most linear growth, define the tempered distribution
\[
W_g(y)=g(y)^2-2yg(y)+2g'(y).
\tag{7}
\]
The Gaussian integration-by-parts identity
\[
\mathsf C(yg-g')(t)=t\,\mathsf Cg(t)
\]
gives
\[
R_g(t)=t^2+(\mathsf CW_g)(t).
\tag{8}
\]
Derivatives in (7)--(8) can initially be distributional; no polynomial derivative bound is required.

Gaussian convolution is injective on tempered distributions. Its Fourier multiplier \(e^{-\xi^2/2}\) never vanishes, and division is legitimate on each compactly supported smooth Fourier test function. Hence \(\mathsf Cf=c\) implies \(f=c\). This uses local division on tests and does not claim that multiplication by \(e^{\xi^2/2}\) preserves the whole tempered-distribution space.

#### 3. The posterior-to-Bellman response map is injective

**Theorem 1.** For \(\mu,\nu\in\mathcal P_2(\mathbb R)\),
\[
G_{h_\mu}=G_{h_\nu}\quad\Longrightarrow\quad\mu=\nu.
\tag{9}
\]
It suffices that their first-controller minimizing selectors agree on any positive-measure source set.

**Proof.** Put \(p=p_\mu,q=p_\nu\), \(f=\sqrt p,r=\sqrt q\), and \(s=p'/p\). Equations (4), (7), and (8) give
\[
W_{h_\mu}=2s'+s^2-y^2+2
=4\frac{f''}{f}-y^2+2.
\tag{10}
\]
Equality of generators, integration, and Gaussian injectivity give
\[
4\frac{f''}{f}-4\frac{r''}{r}=c.
\tag{11}
\]
All quantities are smooth. The Gaussian-output score is the conditional expectation of \(-Z\), so
\[
\int\frac{(p')^2}{p}\le1,\qquad
\int\frac{(q')^2}{q}\le1.
\tag{12}
\]
Thus \(f,r,f',r'\in L^2(\mathbb R)\). The Wronskian
\[
B=f'r-fr'
\]
belongs to \(L^1\) by Cauchy--Schwarz, while (11) implies
\[
B'=\frac c4fr\in L^1.
\tag{13}
\]
Integrability of \(B'\) gives finite limits for \(B\) at both infinities. They are zero since \(B\in L^1\). Integrating (13) yields
\[
0=\frac c4\int fr.
\]
The integral is strictly positive, so \(c=0\). The Wronskian is then constant and integrable, hence zero. It follows that \((f/r)'=0\); normalization gives \(p=q\). Gaussian characteristic-function deconvolution gives \(\mu=\nu\). The positive-measure assertion follows from Lemma 1. \(\square\)

This identifies arbitrary Bayesian priors; it does not first assume either prior equals the law of its Bellman selector. The retained matched-policy argument instead identifies the law by reconstructing the canonical selector from the generator.

To formulate the iterative consequence, choose the canonical monotone Bellman selector and set
\[
\mathcal A(\mu)=(T_{h_\mu})_\#\gamma_\sigma.
\tag{14}
\]
The crossing inequality makes each selector nondecreasing: if \(x_1<x_2\) and \(t_j\) minimize their costs, summing the two minimizing inequalities gives
\((x_2-x_1)(t_2-t_1)\ge0\).
Moreover the minimized envelope is concave after removing \(Kx^2\); distinct minimizers give a nondifferentiable point of this one-dimensional concave function. Such points form at most a countable set. Hence selector conventions do not change the law. If two output laws in (14) agree, their monotone transports agree almost everywhere. Theorem 1 then shows that \(\mathcal A\) is injective.

**Corollary 1.** If \(\mu_*\) is a fixed point of \(\mathcal A\) and
\[
\mathcal A^n(\mu_0)=\mu_*
\]
for some finite integer \(n\ge1\), then \(\mu_0=\mu_*\).

**Proof.** Compare
\(\mathcal A(\mathcal A^{n-1}(\mu_0))=\mathcal A(\mu_*)\)
and apply injectivity; repeat. \(\square\)

Every globally optimal law is a fixed point. Thus exact alternating best responses starting from any different law cannot identify a global optimizer after finitely many steps. This does not preclude convergence, or direct selection by solving an equation that is not finite best-response iteration.

#### 4. Compact perturbations cannot generate a new matched encoder

**Lemma 2.** Let \(g\) be smooth of at most linear growth and \(k\) real analytic of at most linear growth. If \(R_g-R_k=c\), then \(g\) is real analytic everywhere.

**Proof.** Gaussian injectivity and (7)--(8) give \(W_g-W_k=c\), so
\[
2g'(y)=c-g(y)^2+2yg(y)+W_k(y).
\tag{15}
\]
This first-order ODE is analytic in its independent variable and polynomial in \(g\). Every classical solution is locally real analytic. The given smooth solution exists at every real point, proving the assertion globally. \(\square\)

A finite-second-moment encoder \(T\) is posterior/Bellman matched when it is a first-controller best response to the actual posterior \(h_{T_\#\gamma_\sigma}\).

**Theorem 2.** Fix \(\mu\in\mathcal P_2(\mathbb R)\), let \(h=h_\mu\), and let \(v\in C_c^\infty(\mathbb R)\). Put \(g=h+v\). If \(T_g\) is posterior/Bellman matched, then
\[
\boxed{v=0,\qquad (T_g)_\#\gamma_\sigma=\mu.}
\tag{16}
\]

**Proof.** Set \(\lambda=(T_g)_\#\gamma_\sigma\) and \(k=h_\lambda\). The law has a finite second moment by the selector envelope. The map \(T_g\) minimizes the first-controller cost for both \(g\) and \(k\), so Lemma 1 gives \(R_g-R_k=c\). Lemma 2 makes \(g\) analytic. Since \(h\) is also analytic, \(v=g-h\) is analytic; its compact support forces \(v=0\). Theorem 1, applied to the now equal generators of \(h_\mu\) and \(h_\lambda\), gives \(\lambda=\mu\). \(\square\)

In particular, a nonzero compact decoder perturbation cannot produce a globally optimal encoder after first-controller minimization, even if that encoder is subsequently paired with its posterior decoder. The statement concerns the encoder produced by the perturbed decoder, not merely the evident failure of a nonanalytic perturbed decoder to be Bayesian.

#### 5. Strict nonattainment in the compact decoder-envelope certificate

For a decoder \(h\), write \(F(h)=J(T_h,h)\). For a posterior/Bellman-matched reference the retained exact global certificate is
\[
\mathcal D_h(v)=F(h)-F(h+v),\qquad
\sup_{v\in C_c^\infty}\mathcal D_h(v)=F(h)-J_*.
\tag{17}
\]
If the reference is strictly suboptimal, Theorem 2 implies, for every \(v\in C_c^\infty\),
\[
J\!\left(T_{h+v},h_{(T_{h+v})_\#\gamma_\sigma}\right)>J_*.
\tag{18}
\]
For \(v=0\), this is the assumption. For \(v\ne0\), equality would make the generated encoder globally optimal and thus matched, contradicting Theorem 2. Since posterior rematching only decreases the cost,
\[
F(h+v)>J_*\quad\text{for every }v\in C_c^\infty.
\tag{19}
\]
Thus the supremum in (17) is not attained.

Every nonzero compact test additionally leaves a strictly positive decoder rematching improvement:
\[
F(h+v)-
J\!\left(T_{h+v},h_{(T_{h+v})_\#\gamma_\sigma}\right)>0.
\tag{20}
\]
Equality would make \(h+v\) equal the actual posterior almost everywhere under an everywhere-positive Gaussian output density. Continuity makes them equal everywhere, while analyticity of both posterior decoders would force \(v=0\).

No uniform positive lower bound over tests is asserted. These strict statements are consistent with sequences of compact tests whose costs approach \(J_*\).

#### 6. Scope for canonical global selection

All results hold for arbitrary positive \(K,\sigma\), in particular \(K=1/25,\sigma=5\), and are independent of proposed geometric tails, uniform chart coverage, and the finite analytic atlas. They rigorously exclude two finite-step routes to selecting a new exact global policy: exact alternating best responses and a single compact decoder perturbation followed by exact best responses.

They do not identify a canonical optimal policy, certify a nonlinear candidate, establish uniqueness, or obstruct a finite-dimensional analytic candidate family with globally coupled tails. Analytic noncompact perturbations and convergent infinite iterations are not excluded.

The contemplated reflection-averaging shortcut adds no new result here: Scaling Rigidity Appendix 143 already proves failure of that operation arbitrarily near every symmetric finite-second-moment reference, including analytic regularization. That existing obstruction does not disprove existence of a symmetric global optimizer.


---

## Appendix G: The separated convex-duality obstruction

Original proof note: `Separated_Convex_Dual_Obstruction_2026-09-11.md`.

### Why a separated convex relaxation cannot certify the canonical optimum

Analytical continuation, 11 September 2026.

**Scope.** This note checks one proposed finite-certificate shortcut. Convexifying Gaussian MMSE separately from transport discards the part of the problem that can yield a positive optimal value. A related pointwise Fisher bound loses the requirement that all source points share one decoder. Neither argument rules out coupled convex relaxations, semidefinite certificates, or other finite sufficient inequalities. No canonical optimal policy is selected here, and no novelty claim is made.

#### 1. Original objective

For \(\mu\in\mathcal P_2(\mathbb R)\), let
\[
M(\mu)=\operatorname{mmse}(U\mid U+Z),\qquad
p_\mu=\mu*\varphi,\qquad Z\sim N(0,1).
\]
After monotone transport of the Gaussian source and posterior decoder matching, the original objective is
\[
\mathcal J(\mu)
=K W_2^2(\gamma_\sigma,\mu)+M(\mu)
=K W_2^2(\gamma_\sigma,\mu)+1-I(p_\mu).
\tag{1}
\]
The last identity follows because the output score is \(-\mathbb E[Z\mid U+Z]\), while estimating \(U\) from \(U+Z\) has the same conditional error as estimating \(Z\). In particular \(0\le M\le1\).

#### 2. The closed convex minorant of Gaussian MMSE is zero

**Proposition 1.** The greatest \(W_2\)-lower-semicontinuous convex function dominated by \(M\) on \(\mathcal P_2(\mathbb R)\) is identically zero.

**Proof.** Let \(H\) be any such function. Every point mass has zero MMSE:
\[
H(\delta_t)\le M(\delta_t)=0.
\]
Convexity therefore gives \(H(\eta)\le0\) for every finitely supported probability law \(\eta\). For arbitrary \(\mu\in\mathcal P_2\), choose finitely supported \(\eta_n\to\mu\) in \(W_2\). Lower semicontinuity gives
\[
H(\mu)\le\liminf_nH(\eta_n)\le0.
\]
Since the zero function is convex, lower semicontinuous, and dominated by \(M\), it is the greatest such minorant. \(\square\)

For an affine integral minorant, there is an even more direct argument. If
\[
c+\int f\,d\nu\le M(\nu)
\quad\text{for all }\nu\in\mathcal P_2
\tag{2}
\]
with the integrals well defined, the point-mass tests imply \(c+f(t)\le0\) for every \(t\). Integrating this inequality against any probability law gives
\[
c+\int f\,d\nu\le0.
\tag{3}
\]
Consequently, no such global affine MMSE lower bound can be tight at any nondegenerate prior, since a nondegenerate prior has strictly positive MMSE under Gaussian noise.

The dual statement is that the least \(W_2\)-upper-semicontinuous concave majorant of \(\mu\mapsto I(\mu*\varphi)\) is the constant one. This also follows immediately from \(I=1-M\).

Thus the relaxation that replaces only \(M\) by its closed convex minorant has value
\[
\inf_\mu K W_2^2(\gamma_\sigma,\mu)=0,
\tag{4}
\]
attained at \(\mu=\gamma_\sigma\). It cannot certify a strictly positive original optimum. The original infimum is positive: otherwise a sequence with \(\mathcal J(\mu_n)\to0\) would have \(\mu_n\to\gamma_\sigma\) in \(W_2\); continuity of Gaussian MMSE would then imply
\[
M(\mu_n)\to M(\gamma_\sigma)
=\frac{\sigma^2}{1+\sigma^2}>0,
\]
contradicting \(\mathcal J(\mu_n)\to0\). The required MMSE continuity was proved in the retained global-certificate record.

This does not say that convexification of the *whole coupled objective* has value zero. It identifies the failure of separating the two terms before producing lower certificates.

#### 3. A sourcewise universal Fisher test has the same obstruction

For a smooth positive density \(p\), the variational identity is
\[
I(p)=\sup_f\int[2f'(y)-f(y)^2]p(y)\,dy,
\tag{5}
\]
where compact smooth tests suffice by weighted approximation. In the Gaussian case \(p(y)=\varphi(y-t)\),
\[
\sup_{f\in C_c^\infty}
\mathbb E[2f'(t+Z)-f(t+Z)^2]=1.
\tag{6}
\]
For example, integration by parts writes the expectation as
\[
2\mathbb E[Zf(t+Z)]-\mathbb E[f(t+Z)^2]
=1-\mathbb E[f(t+Z)-Z]^2;
\]
compact smooth approximations to \(y\mapsto y-t\) attain the supremum in the limit.

Suppose a proposed certificate uses a source function \(a(x)\) satisfying
\[
\mathbb E[2f'(t+Z)-f(t+Z)^2]
-K(t-x)^2\le a(x)
\tag{7}
\]
for every source point \(x\), action \(t\), and compact smooth test \(f\). Fixing \(t=x\) and using (6) forces
\[
a(x)\ge1.
\tag{8}
\]
Integrating (7) against the source and then taking the Fisher supremum supplies only
\[
\mathcal J(\mu)\ge1-\mathbb E[a(X)]\le0.
\tag{9}
\]
The sharp version of this sourcewise construction uses \(a\equiv1\), and yields the zero bound.

The defect is specific. In the true problem, the same test \(f\), or equivalently the same decoder, must serve every source point simultaneously. Condition (7) permits a separate worst test for each \(x,t\). Taking this stronger pointwise supremum before integrating loses exactly that shared-decoder restriction. Retaining one shared test in an infinite-dimensional optimization would recover an equivalent form of the original problem, rather than solve it.

#### 4. What a coupled sufficient bound must control

The retained transport/posterior identity makes the lost coupling explicit. Let \(\mu\) be posterior/Bellman matched, \(h=h_\mu\), and define
\[
A(t)=Kt^2+R_h(t),\qquad C=A^{**},\qquad O=A-C\ge0,
\]
\[
\psi(t)=Kt^2-C(t).
\]
Here \(A^{**}\) is the lower convex envelope. The monotone quadratic-transport dual gives the nonnegative remainder
\[
D_{\rm tr}(\nu)
=K W_2^2(\gamma_\sigma,\nu)
-K W_2^2(\gamma_\sigma,\mu)
-\int\psi\,d(\nu-\mu)\ge0.
\tag{10}
\]
Its transport dual is integrable for finite-second-moment competitors. Indeed \(Kt^2\le C(t)\le A(t)=O(1+t^2)\), so \(\psi\le0\) and \(|\psi(t)|\le C_0(1+t^2)\).

Posterior Pythagoras gives
\[
M(\nu)-M(\mu)
=\int R_h\,d(\nu-\mu)
-\int(h_\nu-h)^2p_\nu.
\tag{11}
\]
Since \(\psi+R_h=O\) and \(O=0\) on the \(\mu\)-occupied contact set, combining (10)--(11) yields
\[
\boxed{
\mathcal J(\nu)-\mathcal J(\mu)
=D_{\rm tr}(\nu)+\int O\,d\nu
-\int(h_\nu-h)^2p_\nu.
}
\tag{12}
\]
The signs agree with the retained formula
\[
\mathcal J(\nu)-\mathcal J(\mu)
=2K C_\mu(\nu)+\int O\,d\nu-I(p_\nu\Vert p_\mu),
\]
where \(D_{\rm tr}=2K C_\mu\) and
\(I(p_\nu\Vert p_\mu)=\int(h_\nu-h)^2p_\nu\).

A sufficient global certificate would therefore upper-bound the rematching gain by the two nonnegative terms in (12), uniformly over all competing laws, using verifiable information about a specified candidate. Merely restating that inequality for every \(\nu\) is equivalent to global optimality and is not a new finite criterion.

The retained fixed-reference spectral certificate does supply a quantitative inequality for competitors obeying finite likelihood and CDF-ratio bounds. Those restrictions cannot be silently removed. An all-competitor finite certificate would need an additional bound covering the remaining competitors or a rigorously established complete finite candidate family.

#### 5. Outcome of this attack

The separated convex-envelope relaxation and the sourcewise universal Fisher-test relaxation both provably give only the zero global lower bound. The exact coupled identity has the correct signs, but is already retained and does not itself supply a finite verifiable certificate at a canonical nonlinear law.

Accordingly, this bounded attack does not identify or certify a specified canonical global optimum. It rules out two precise shortcuts without ruling out convex duality that retains the transport/posterior coupling.
