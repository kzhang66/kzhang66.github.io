# Witsenhausen research — Round49

Date: 26 September 2026 UTC. Continuation of the complete Round48 record.

**The strongest new result is an attained unique conditional minimum over
simultaneous remote-cell mass, shape, and near-anchor mean changes. The
original globally optimal policy has not been identified. The two original
targets have not both been completed.** No improved numerical value bracket
is claimed in this round.

The original benchmark is

\[
X\sim N(0,25),\quad Z\sim N(0,1),\quad K=1/25,
\qquad J(T)=K\mathbb E(T(X)-X)^2+\operatorname{mmse}(T(X)\mid T(X)+Z).
\]

The targets retain their original meaning:

1. An independently prescribed finite-parameter class containing an
   attained original global optimum, without unknown functional inputs.
2. A concrete exact optimal policy with certified coordinates or executable
   exact evaluation and unrestricted dominance. An implicit Argmin,
   unspecified subsequence, halting-oracle limit, or cost approximation
   alone does not meet this target.

Round48's formal finite-containment result for Problem1 is retained with
its complete inherited proof dependencies. Its preferred coordinate count
is `n+13`, where `M=100 exp(10^9)` and
`n=1+ceil(40000(M+64)^2)`, less than `exp(2*10^9+22)`.
This is exact structural containment, not a computationally practical
small family. This round's fresh conceptual audit checked the final
Chebyshev assembly, high-mode contraction, generator/image distinction,
and finite-boundary interfaces. It found no new defect there; it did not
independently reprove every earlier tail-entry lemma from the beginning.

The inherited certified original-value interval remains

\[
0.16189702343879567 < J^* < 0.166922310095798897.
\]

The exact lower endpoint is
`8344109051872474724908856159/51539607552000000000000000000`;
the exact upper endpoint is `166922310095798897/10^18`.

## 1. Joint remote minimization now includes masses and shapes together

Round48 separately proved a fixed-law mass theorem and a fixed-mass,
fixed-mean shape theorem. Separate block positivity did not control their
mixed directions. The new proof works on a convex family of complete cell
submeasures and controls the full combined Bayes adaptation term.

The domain fixes the head, prescribed separated remote support bands,
reference anchors and core fractions, boundary masses, and each tail's
total mass. Its explicit likelihood-ratio and conditional-rank constraints
are preserved under submeasure mixtures. Within this domain, cell masses
and entire conditional laws vary together. The strongest extension drops
the conditional-mean equality: actual means can move within twice the
prescribed thin core radius of their anchors.

For a law-mixture chord with CDF `F_t`, direction `S`, and

\[
H_t=K\int (\Phi_5^{-1})'(F_t(u))S(u)^2\,du,
\]

the audited theorem proves

\[
\boxed{\frac{d^2}{dt^2}J(\mu_t)\ge .94H_t.}
\]

This is a finite-amplitude theorem for countably many cells on both tails,
not merely a diagonal calculation at an unknown optimum. Compactness and
cost continuity give an attained unique minimizer whenever this prescribed
conditional domain is nonempty.

Two new estimates make the combination work. First, the full occupied-band
kernel has a very small weighted Hilbert–Schmidt trace. With fixed means,
the zero-mean shape perturbation cancels the kernel's anchor value.
Second, a sharper complete-prior anchor-kernel estimate permits that
cancellation to be omitted, allowing the small mean changes. The existing
constant-gap mass estimate then combines with the shape contribution using
one common transport metric. The cross term is explicitly included.

To identify a specified stationary policy with this conditional minimum,
its first-variation potential must be constant on **every allowed
competitor location**, or satisfy the corresponding variational inequality.
Stationarity only on the candidate's own support is insufficient. This
point was corrected during independent review and is explicit in the proof.

Files:

- `joint/massshape/Joint_Fixed_Mean_Cell_Submeasure_Convexity.md`
- `joint/Complete_Prior_Anchor_Kernel_Trace.md`
- `joint/massshape/Joint_Anchored_Band_Convexity_Without_Mean_Constraints.md`
- `joint/massshape/Conditional_Attainment_And_Unique_Joint_Minimizer.md`

These results do not compare different heads, arbitrary anchor relocations,
different support bands, changed tail totals, or positive gap mass. They do
not supply a concrete globally minimizing central policy.

## 2. Full fixed-mass action curvature

The new action-space proof retains the exact full-prior Hessian

\[
J''(U)[v,v]=\mathbb E[(2K+r_h''(U))v^2]-2\|L_Uv\|_2^2.
\]

It extends the Round48 two-atom translation calculation to arbitrary
within-cell directions, including rare source points. An absolute
weighted kernel-row bound and the symmetric Schur test give

\[
2\|L_Uv\|_2^2\le .98\,\mathbb E[(2K+r_h''(U))v^2].
\]

The proof retains the isolated-core integration-by-parts cancellation and
the Gaussian transition factor; differentiating a small unsigned remainder
would not establish this signed variation bound. It uses the Hessian at
the current policy, avoiding the earlier error of substituting a response
derivative evaluated at a different policy.

The basic domain fixes source cells, masses and anchors but allows their
action means to move inside core boxes. A further convex-domain formulation
uses actual conditional means in affine pointwise constraints, explicit
mean boxes and gap intervals. This permits larger coupled mean and shape
movements at fixed masses, subject to the specified adjacent-gap windows.
It remains a conditional remote theorem; changing the head or combining
arbitrary mean relocations with mass changes is outside its scope.

File: `joint/Full_Prior_Fixed_Mass_Action_Convexity.md`.

## 3. Feasible low-cost chords can have negative curvature

The Round48 raw empty-gap CDF bump was infeasible. This round constructs an
actual feasible one-sided chord at any optimizer satisfying the inherited
tail-entry estimates. Choose a large empty action gap `(a,b)`, its full
likelihood crossing `D=b-d`, and the normalized next occupied-cell law
`nu_i` of mass `p_i`. Set

\[
\mu_t=\mu+t(\delta_D-\nu_i),\qquad 0\le t\le p_i.
\]

This moves existing mass into the gap and always remains a probability
law, hence has a feasible monotone Gaussian-source encoder. With
`w=K/f_5(c)` at the gap's source cut, the exact Hessian components obey

\[
W\le 2dw,\qquad I\ge b^3w/10^{10},\qquad J''(0+)=2(W-I)<0.
\]

The derivatives are finite and continuous for the selected cell. Thus the
objective is nonconvex along feasible law-mixture segments lying entirely
inside every cost cutoff strictly above `J*`. Restricting attention to a
very low cost level alone does not repair the raw curvature approach.

There is no contradiction with global optimality. The first derivative is
the positive contact slack at the inserted action. Its strict positivity
also follows directly from optimality and the negative second derivative:
if the first derivative vanished, the chord would give immediate descent.
An empty occupied-support gap by itself was not assumed to exclude every
possible isolated zero-mass contact.

A global proof must retain the finite, first-order contact charge along
with decoder adaptation. The obstruction does not refute the new joint
remote theorem, whose domain excludes inserting mass in the empty gaps.

File: `joint/Feasible_Gap_Insertion_Negative_Curvature.md`.

## 4. Exact source-phase and scaling tests for central candidates

Let an exact all-action/Bayes response pair be centered, and put
`mu(c)=E T(X+c)`. The centered source-shifted encoder is
`Ttilde_c(x)=T(x+c)-mu(c)`. With `B(c)` the exact Bayes regret for the
Gaussian source tilt, the new finite-change identity is

\[
J(\widetilde T_c)-J(T)
=K\left[2\int_0^c s\mu'(s)\,ds-\mu(c)^2\right]-B(c).
\]

Define

\[
M=\mathbb E[XT(X)],\quad
C=\mathbb E\left[\operatorname{Cov}(X,T(X)\mid T(X)+Z)^2\right].
\]

Every nonconstant original global optimizer must satisfy

\[
\boxed{C\le M(1-M/25),\qquad 0<M<25.}
\]

The whole-line Bayes differentiation is justified with an explicit
exponential-tilt domination argument, including the denominator. The
formula vanishes at affine exact response pairs, as required because a
centered source shift leaves an affine encoder unchanged. These tests can
exclude phase-unstable exact response pairs; no numerical candidate has
been eliminated by an uncertified floating-point sign.

Combining the phase condition with action-scaling stationarity gives, for
`m=E Var(U|Y)` and `m2=E Var(U|Y)^2`,

\[
K(\mathbb EU^2-M)+m-m_2=0,
\qquad J=1-M/25+m_2.
\]

Consequently, at an original optimum below the incumbent cutoff,

\[
25(1-J)<M<25,\qquad
25(1-2J+2J^2)\le \mathbb EU^2<25(1+J).
\]

These sharpen necessary moment constraints. They do not establish
sufficiency, oddness, uniqueness, or central topology selection.

Files: `central/Centered_Source_Phase_Necessary_Certificate.md` and
`central/Low_Cost_Phase_Scaling_Moment_Bounds.md`.

## 5. A completely prescribed global approximation algorithm

The new approximation theorem bypasses all unproved continuity questions
about the enormous Round48 geometric parameterization. Direct arguments
give a monotone optimal encoder with

\[
|T^*(x)|\le 2|x|+175.
\]

Truncating the source outside `[-R,R]` has the explicit cost error bound

\[
\mathbb E[(40X^2+7000|X|+320000)1_{\{|X|>R\}}].
\]

An explicit bounded-action cost modulus, rational monotone source/action
grids, and certified finite Gaussian-mixture integration then specify a
terminating exhaustive search for every positive rational `epsilon`.
It returns a rational step-encoder table and rational bounds

\[
L\le J^*\le J(T_{\mathrm{out}})\le U,
\qquad U-L<\epsilon.
\]

This proves computability of the original optimal value and effective
cost approximation. The exhaustive search was **not executed**. Its
prescribed size is impractical: at `epsilon=.001`, even the source mesh
has more than four trillion intervals, before enumerating its monotone
action sequences. The theorem does not improve the current cost bracket.

Finite approximate optimization is established literature, not a claimed
new principle: Saldi, Yüksel and Linder's
[finite-model paper](https://arxiv.org/pdf/1511.04657) proves asymptotic
optimality of quantized policies, including Witsenhausen's problem. This
round adds a direct fixed-benchmark truncation, mesh and evaluation budget
to the research record, with no unknown optimizer coordinates.

A companion result proves effective compactness in Gaussian `L2` of the
monotone envelope class and supplies computable feasible nets, a uniform
cost modulus, and outer covers of its minimizer set. This discharges the
algorithmic prerequisites of a conditional exact-selection route:

- A proved unique optimizer would yield a computable policy Cauchy name.
- A supplied rational ball isolating one optimizer gives the same result.
- Finitely many minimizers imply individual computability nonuniformly;
  that promise alone does not provide a uniform selector or identify one.

No uniqueness, finite minimizer count, or isolating ball for this benchmark
has been proved. Thus this is not a substitute for original Problem2.

A further analytic-selection assessment separates a nonuniform existence
result from actual selection. Under additional effective compactness and
subanalytic/analytic parameter hypotheses, a computable minimizer exists;
identifying the required rational slice and isolating box remains a separate
obligation. Uniform selection can fail even for low-degree polynomial
objectives with computable real coefficients. The inherited entire extension
in the action variable does not establish these stronger joint parameter
hypotheses for the complete policy generator. This route does not close the
exact-policy gap either; its full scope is recorded in
`selection/Analytic_Parameter_Selection_Route_Assessment.md`.

Files: `selection/Explicit_Global_Epsilon_Search.md` and
`selection/Effective_Compact_Policy_Space_And_Isolated_Selection.md`.

## 6. Literature-derived global lower-certificate routes

The control budget gives `W2^2(N(0,25),Q)<=r2`, where
`r2=25*0.166922310095798897`. The exact observation-density relaxation is

\[
\beta(y)=\max_{0\le\lambda\le\phi(0)/r^2}
\left\{\mathbb E\inf_u[\phi(y-u)+\lambda(u-X)^2]-\lambda r^2\right\}.
\]

The note proves attainment, positivity, duality and a bounded scalar
inner search directly, motivated by Gao and Kleywegt's
[Wasserstein robust-optimization duality](https://arxiv.org/pdf/1604.02199).
Outward-rounded interval arithmetic proves

\[
1.7\cdot10^{-5}<\beta(0)<2.5\cdot10^{-5}.
\]

The upper witness obeys the transport budget only; it is not claimed to
have low total cost. This quantifies how weak a central density floor can
be if estimation cost and response geometry are ignored. The phase moment
constraint excludes that particular expanding witness, suggesting a
stronger coupled relaxation, but no sharp such certificate is supplied.

A second note gives explicit finite non-signaling LP dual inequalities
whose every feasible rational solution lower-bounds the unrestricted
continuous problem. It retains unbounded action bins and separates the
first-stage cost before taking Gaussian-kernel box bounds, preventing an
escaped-action likelihood from erasing the control penalty. An extension
hierarchy is proved exact at its finite terminal level for the resulting
finite lower-envelope game. No continuum convergence or matching optimum
is inferred from that finite exactness. A concrete refined LP with 334,152
variables was solved and its rational dual independently checked. It gives
only `J* >= 19165721/125000000000 = 0.000153325768`, far weaker than the
inherited lower bound. The full arrays and both coarse/refined experiments
are preserved; this numerical route did not improve the benchmark.

The relevant primary literature includes
[Saldi–Karıksız–Raginsky–Chitambar](https://arxiv.org/abs/1905.07162),
Jose–Kulkarni's 2015 LP relaxation, and
[Kulkarni–Coleman's optimization formulation](https://arxiv.org/pdf/1309.3745).
Where a full primary paper could not be retrieved, that limitation is
explicit in the note; no uninspected theorem or rate is used as a premise.

Files: `literature/Sharp_Wasserstein_Density_Envelope.md` and
`literature/Continuum_Valid_Nonsignaling_Lower_Certificates.md`.

## 7. What remains required for the original exact-policy target

The new results remove the separate-mass/separate-shape gap in a prescribed
remote domain and remove the missing effective-net/modulus assumptions in
policy space. They leave the following substantive obligations:

1. Identify a concrete globally minimizing central policy or a certified
   region isolating one original minimizer.
2. Compare central alternatives and changes in support geometry, head,
   boundary data, tail totals and substantial anchor positions.
3. Retain and quantitatively control contact slack for positive mass in
   reference gaps. Transport-versus-Bayes curvature alone is insufficient
   even on feasible arbitrarily low-cost chords.
4. Supply either unrestricted dominance or a valid exhaustive selection
   argument, not merely person-by-person stationarity or an Argmin label.

The earlier periodic odd/even diagnostics remain diagnostics. Their costs
were both above the incumbent; they are not established exact fixed points
inside its sublevel and cannot be used to refute contraction there.

## 8. Verification and continuity of the record

The new proofs received separate analytic reviews, and the stated exact
constant and interval certificates were executed. These are internal
mathematical reviews and arithmetic checks, not machine-checked proofs or
external peer review. Each receipt binds the reviewed inputs by SHA256;
the audit index records scope and dependencies.

The entire Round48 archive is embedded unchanged in the cumulative Round49
archive. Its 346,044,562 bytes have SHA256
`15547d7946d6555908eddb58e273a5d24f004667a998015225a55eef586ee61d`.
It includes the previous archives and all retained papers, successful
arguments, counterexamples, failed routes and their qualifications. The
Round49 report and state record new findings without replacing those
historical files. The archive manifest records every new file hash.
