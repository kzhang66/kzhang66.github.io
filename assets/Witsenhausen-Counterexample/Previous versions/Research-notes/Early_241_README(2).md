# Witsenhausen continuation: Round 18

Both original exact goals remain unsolved: an independently specified,
manageable exact optimizer-containing complete class, and an exact complete
globally optimal policy with an all-competitor proof. This checkpoint contains
a checked global lower-bound improvement and several new analytic and
numerical results. Conditional carrier results are not global solutions.

The canonical problem is

\[
 X\sim N(0,25),\quad Z\sim N(0,1),\quad K=1/25,
 \qquad J(T,h)=K E(T(X)-X)^2+E(T(X)-h(T(X)+Z))^2.
\]

## Selected complete interval

\[
 0.163002136936463433\le J^*
 \le0.16692231009554064768263269643150.
\]

The lower improvement over Round 17 is approximately
`0.0000399756473224866388947016305735`. The upper improvement over the Round 16 exact feasible endpoint is at least `1.0831785655919264e-27`.
The remaining gap is approximately `0.00392017315907721444536442698`.

The authoritative selected rational endpoints are in `Round18_Selected_Combined_Bounds.json`. The exact lower source composition is in `D16415_Combined_Bounds_Before_Upper_Replacement.json`; `join_selected_bounds.py` incorporates the separately audited upper policy improvement. The older `Round18_Final_Combined_Bounds.json` is a preserved C=.16412 intermediate checkpoint and is superseded.

## Complete raised phase cover

The selected finite common-decoder floor is `3283/20000 = .16415`. Its admission was regenerated at `.1642` from the original incoming masks and conditional gates, retaining every newly admitted action label and all original whole leaves. All 4,461 regenerated regions now close, with zero pending regions. The proof forest contains 26,039 native/empty terminals, 1,940 complete partitions, and 2,554 selected directed merge terminals.

Independent checks reconstructed all 4,461 initial regions, replayed 9,025 root/retarget conditional arrays, 29,947 subsequent native values and 10,672 conditional arrays across all 28,251 earliest-hit children, checked the binary refinements, and replayed 172,177 directed merge bins across the saved batches. Batch counts include alternatives; the final proof graph selects valid comparisons without adding alternatives. All three difficult whole leaves have fresh native dual proofs, and all 101 core-tail comparisons have independent allocation checks.

Selected producer: `phase_cover/Complete_Phase_D16415_And_Common_Proxy_Floor_Receipt.json`. Independent complete proof: `exact_class/Complete_Phase_D16415_Independent_Receipt.json`. The complete common-decoder proxy divided by C0 is at least `.16415`, and this value enters the unchanged source bridge exactly once.

## Earlier C=.16412 cover and correct decoder accounting

Write `C0=499959313869/500000000000`, `a=C0/2`. Each complete fibre measure is

\[
 \rho_{k,f}=a\nu_{k,f}+\beta_{k,f,-}\mu_-+\beta_{k,f,+}\mu_+.
\]

The original exterior measures are genuinely unbounded source tails. The
allocation coefficients are retained, and sum to one separately on each
source tail. Within each phase the eight complete measures share one decoder.

For positive measures, the exact binary-merge identity is

\[
 R(A+B)-R(A)-R(B)
 =\int\frac{p_Ap_B}{p_A+p_B}(h_A-h_B)^2\,dy.
\]

Seven merges telescope to the within-phase decoder correction. The final
between-phase merge is separately nonnegative. Thus native independent-fibre
floors plus their disjoint merge correction bound the complete phase cost.
Alternative core-only comparisons plus allocated complete-tail costs enter
by maximum; they are never added to a floor already charging those tails.

Both complete one-decoder phase costs, normalized by `a`, are now at least
`4103/25000 = 0.16412` on every admitted assignment. The proof exhausts all
9,285 inherited regions and the original excluded complements:

| Closure mechanism | Regions |
|---|---:|
| Directed root merge | 3,382 |
| Fresh exact initial native conditional bound | 5,030 |
| Further exact native conditional bound | 425 |
| Empty ordered domain | 1 |
| Directed merge on the retained conditional domain | 428 |
| Core-only floor plus complete entropy-tail costs | 19 |

The independent audit freshly replayed all 5,903 initial conditional arrays,
895 continuation arrays, and all selected directed merge bins. It also
verified the original core-only receipts and source-tail allocations. See
`phase_cover/Complete_Phase_C_And_Common_Proxy_Floor_Receipt.json` and
`exact_class/Complete_Phase_C_Independent_Receipt.json`.

The complete common-decoder proxy divided by `C0` is therefore at least
`0.16412`. This replaces the finite floor in the original source bridge
exactly once. The interpolation debt, rounding transfer, residual source
reward, and upper policy are unchanged. The old augmented native-plus-between
floor and the new full common-decoder floor have different definitions;
they must not be summed.

The much stronger local parent-mask floor `0.16659196956361427...`, checked on
126,331 observation bins, is retained as an alternative local certificate.
It is not the global finite floor.

## Complete source-tail advance

The selected phase proof uses universal isolated-tail bounds

\[
 \ell_+\ge625737/25000000000,
 \qquad\ell_-\ge2260221/100000000000.
\]

The source events are respectively `X>55/4` and `X<-445/32`; the two thresholds
are different. For a conditional tail with variance `v`, entropy power `N`,
effort `e`, and complete Gaussian observation, data processing and conditional
maximum entropy give

\[
 \operatorname{mmse}(X\mid Y)
 \ge\frac{N}{1+(\sqrt v+\sqrt e)^2}.
\]

The orthogonal projection triangle inequality then bounds the action MMSE.
A two-branch rational inequality covers every `e>=0`, without a sampled
scalar minimum. These costs are added only to certified core-only floors.
See `audit/Entropy_Power_Complete_Source_Tail_Bounds.md` and its independent
receipt.

The subsequent two-component projection certificate is a stronger
alternative tail comparison. Its selected stronger isolated-tail floors are `19636223/500000000000` on the positive event and `141873/4000000000` on the negative event. Its proof and directed complete variance
partition are in `audit/Orthogonal_Projection_Complete_Tail_Bounds.md` and
`audit/Two_Component_Complete_Source_Tail_Receipt.json`. It is not added to
the selected global endpoint separately.

## Strict upper-policy improvement

The original exact encoder has small downward joins at source coordinates `+50` and `-50`. Sorting its complete action law gives the explicitly defined feasible encoder `T_sort(x)=F_P^{-1}(Phi(x/5))`, where `P` is the published rational polynomial/affine encoder law. The same feasible decoder is retained. This changes only source effort; the action law and every observation-risk term stay exactly the same.

Exact inverse brackets on 128 action bins and directed Gaussian tails certify a cost decrease of at least `1.0831785655919264e-27`. The resulting outward upper bound is `0.16692231009554064768263269643150`, strictly below the old policy's directed lower cost endpoint. This is a genuine, very small policy improvement. The simpler adjacent-probability swap is an alternative comparison and is not added. See `upper_swap/Complete_Monotone_Rearrangement_Improvement.md` and the separate independent audit.

## Structural results and their limits

- A complete local optimum within `W1<=1/2500` of the retained reference has
  strictly positive literal centered source-shift curvature. A directed
  complex-zero certificate includes complete tails. This does not admit the
  global optimizer into that neighborhood or establish profile-relaxed
  curvature by itself.
- A complete Bayes/Bellman fixed point whose observation density has only
  finitely many complex zeros is Gaussian. More generally, a full-support
  action density that is entire of finite order forces a Gaussian complete
  fixed point. Non-Gaussian fixed points are not excluded; these theorems
  identify restrictions on any proposed exact class.
- A new exact compact class consists of least tilted minimizers of independently specified real entire potentials with explicit growth and coercivity bounds. It has countably many real coefficient coordinates, uniform source-tail control, a continuous encoder map and objective, and contains every optimizer. The existence addendum maps every near-optimal unrestricted policy into this class without increasing optimized cost, so compactness proves original attainment without an inherited optimizer-existence premise. It remains infinite dimensional; optimizing over it is unsolved. The explicit local analytic-branch count and the compact-class theorem have independent reviews.
- A Gaussian-convolved density whose complex zeros are all double and whose reciprocal has zero residue at every zero must be Gaussian. This removes one infinite-zero escape; shared Stein-numerator zeros and higher multiplicities remain unexcluded. An explicit positive Gaussian-convolution construction inserts arbitrarily high complex multiplicities while changing competitive cost arbitrarily little, showing why stationarity information is essential to exclude them.
- Every unrestricted monotone optimizer has one-sided tail-ratio oscillation
  width at least `1/4000000`. This is stronger than excluding an asymptotic
  affine slope, but does not prove packet capture or count jumps.
- Every bounded-action problem on `[-B,B]` has an exact finite-moment outer
  reduction whose fibres are uniformly convex, using
  `d=13*B*B+3*B+8` moments. Its feasible outer moment set has an explicit
  semidefinite description. The outer optimization is unsolved and this is
  not an exact bounded-action restriction of the original optimizer.
- No fixed finite list of linear features provides an exact standalone
  universal MMSE lower representation at a nonatomic optimum. Separately,
  remote tails destroy uniform fixed-degree ordinary-moment fibre convexity,
  even near competitive bounded carriers and with continuous densities.
- A Gaussian fixed point can have a coercive complete Hessian yet fail to be
  a `W2` local minimum because of remote-tail splices. The new relative-tail
  norm supplies an explicit nonlinear remainder under its stated stronger
  topology; it does not turn a point Hessian into an unrestricted basin.

Proofs, scope statements, and independent reviews are grouped in
`centered_exact/`, `global_dual/`, `exact_class/`, and `audit/`.

## Response-matrix continuation

The exact reference is the unchanged Round 16 rational polynomial/affine
upper encoder. Its complete posterior satisfies `Var(U|Y=y)<20` on
`|y|<=60.3`. Consequently its observation density has a certified zero-free
complex rectangle. This permits directed integration of the finite Taylor
response Gram, including its source and observation tails.

The directed 104-dimensional calculation certifies a full infinite-profile
response gap of at least `5.97e-7` on the declared seven-interval, six-gap,
fixed-exterior carrier. See `global_dual/Directed_Finite_Response_Gram.md`,
the producer receipt, and the separate independent review. This is a
pointwise carrier result, not optimizer admission or all-competitor coverage.

In the relative-tail norm, the declared fixed carrier with norm radius
`1e-7` has a nonlinear tangent lower coefficient at least `3.97e-7`. The complete first-variation norm is at most `4.333341805794e-15`. Exact symmetry makes that first variation act only in the odd CDF sector, whose complete response gap is at least `.03999999`. Completing the square pays a basin debt below `1.174e-28`, without assuming competitor symmetry.

The encoder's tiny far downward joins are explicitly accounted for when converting its feasible cost to a law-objective baseline. The resulting independently checked local floor is `0.166922310095540647682588` for the stated fixed-exterior, seven-interval family. This is a local family bound and does not enter the unrestricted global lower endpoint. An independently checked collar extension admits endpoint movements of width `1e-9`. A further complete-gap comparison removes all six empty-gap assumptions: every law arbitrary inside the exact central action head (radius about `20.50848850274195`), with exterior equal to the reference and complete relative-tail norm at most `3.3e-12`, has the same lower floor. It permits atoms, new components and moved packet boundaries. The complete Bellman barriers, response-kernel bounds and projection comparison are separately certified in `global_dual/Complete_Gap_Projection_And_General_Head_Basin.md` and its receipts. Complete exterior changes and optimizer admission remain unproved.

The global infinite-zero centered-equality problem remains open. The precise
unexcluded zero multiplicities and unmatched Stein-numerator zeros are in
`centered_exact/Infinite_Zero_Centered_Equality_Gate.md`.

## Trust boundary and continuation

The independently admitted `.1642` cover has been completely closed at `.16415`, as recorded above. No global finite floor of `.1642` is claimed. Historical target-pruned masks were not reused as a higher-target admission. Optional exploratory zero-tail comparisons are outside the selected endpoint.

The new complete phase cover, new tail inequalities, directed merge
arithmetic, and final rational join were independently checked. Historical
Gaussian kernel integrations, scalar factor partitions, source-transfer
proofs, and the complete upper cost certificate remain inherited inputs.
This checkpoint does not claim to regenerate every historical integration.

Restore Round 16, Round 17, and the four ancestral Round 109 archives at
their recorded relative paths before merging this incremental checkpoint.
The archive identities and restoration hashes are recorded in
`Ancestral_Restore_Receipt.json` and the state file. From the workspace root,
replay the selected final composition with

```bash
python3 newwork/global_round18/join_checked_bounds.py --finite-audit exact_class/Complete_Phase_D16415_Independent_Receipt.json --finite-receipt phase_cover/Complete_Phase_D16415_And_Common_Proxy_Floor_Receipt.json --output D16415_Combined_Bounds_Before_Upper_Replacement.json
python3 newwork/global_round18/join_selected_bounds.py --lower-join D16415_Combined_Bounds_Before_Upper_Replacement.json
```

Neither a local matrix certificate, a bounded-action reduction, a necessary
tail theorem, nor a closer pair of numerical endpoints solves either
original exact problem.
