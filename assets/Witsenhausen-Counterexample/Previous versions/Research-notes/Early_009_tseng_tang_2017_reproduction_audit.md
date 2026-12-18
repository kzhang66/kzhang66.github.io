# Reproduction audit of the Tseng--Tang (0.166897) value

**Parameters.** This note uses the canonical scalar Gaussian Witsenhausen
problem

\[
X\sim N(0,25),\qquad W\sim N(0,1),\qquad k=0.2,
\]

with controlled state (T(X)=X+u_0(X)), observation (Y=T(X)+W), and

\[
J(T,h)=0.04\,\mathbb E(T(X)-X)^2
       +\mathbb E(T(X)-h(Y))^2. \tag{1}
\]

## 1. Conclusion

The value (0.166897) in Tseng and Tang (CDC 2017) is **not a verified
feasible-policy value for the untruncated Gaussian problem (1)**.  Every
available reconstruction restores the cost to the (0.166924\ldots) scale
when the full Gaussian channel is evaluated.

The strongest reproducible diagnosis is finite-noise truncation.  A later
solver released by the first author samples (W) only on ([-5,5]).  With the
paper's initialization, that program reproduces the reported low-cost scale.
For its exported controller, exact integration of the omitted event

\[
\{|W|>5\}
\]

adds (2.48757\times 10^{-5}), changing the cost from
(0.16689948\ldots) to (0.16692436\ldots).  On the released source atoms,
the exact restricted-noise value is (0.1668967801\ldots), which rounds to
the published (0.166897).

The 2017 simulation source has not been published, so the audit cannot prove
that the unpublished implementation used exactly the same truncation line as
the later release.  It does prove the narrower statement needed for rigorous
work: neither the printed number nor the plotted controller supplies a
validated upper bound (J\le 0.166897) for (1).

## 2. What the 2017 paper actually establishes

The [author version of the CDC paper](https://shih-hao-tseng.github.io/website/data/publications/papers/Tseng%202017%20-%20A%20Local%20Search%20Algorithm%20for%20the%20Witsenhausens%20Counterexample%20-%20author%20version.pdf)
(DOI [10.1109/CDC.2017.8264401](https://doi.org/10.1109/CDC.2017.8264401))
states the following numerical setup:

- (p=10^{-9}), local interval radius (r=0.25), and (N=15);
- initialization (x_1(x_0)=x_0), equivalently (u_0=0);
- supports ([-25,25]) for (x_1) and ([-30,30]) for (u_1);
- 16,000 uniform support points; and
- reported cost (J=0.166897).

The paper explicitly targets *local Nash minimizers*, says that such a point
need not be a minimizer, and says that Algorithm 2 has no convergence proof.
It also flags sensitivity to sampling granularity.  No controller table,
full-precision cost, truncation-error bound, or interval certificate is
provided.  Thus (0.166897) was numerical evidence, not a rigorous global
result even before the bias below is considered.

## 3. Later released-code replay

The first author later released
[UCP-Solver](https://github.com/shih-hao-tseng/UCP-Solver), accompanying the
[generic solver paper](https://arxiv.org/abs/1908.04489).  This is not claimed
to be the exact unpublished 2017 program; it is valuable because its
Witsenhausen objective and quadrature mechanism are inspectable.

Only its generic initializer was changed for this replay: stage 0 was set to
(u_0=0), which is exactly the paper's (x_1(x_0)=x_0), while stage 1 was
initialized to the identity.  The objective, update, quadrature, support, and
all problem constants were left unchanged.  At 2,000 nodes the deterministic
replay returned

\[
J_{\rm C++}=0.1668981169582055,
\]

with printed masses

\[
\sum_i p_i^X=\sum_j p_j^W=0.999999434057217\ldots.
\]

The relevant code mechanism is exact and uncomplicated:

1. `SAMPLE_RANGE` is 25.
2. The common grid coordinate is multiplied by
   `sigma_w/sigma_x = 1/5` before it is used as (w).
3. Consequently the channel loop uses only (w\in[-5,5]).
4. `get_J_value` sums those nodes and adds no term for (|W|>5).

This is an unnormalized truncated expectation, not the expectation in (1).
Although

\[
\mathbb P(|W|>5)=5.7330314\times10^{-7}
\]

is small, the conditional squared loss in that event is about (43.39) for
this policy.  The event therefore matters at the fifth decimal place of the
objective.

## 4. Independent continuous cross-evaluation

The exported first controller was converted into a genuine measurable
encoder as follows.  Its large adjacent jumps determine branch thresholds;
within each smooth branch (T) is linearly interpolated, without drawing an
artificial ramp across a signaling jump.  The six recovered thresholds are

\[
(-16.93346673,-10.03001501,-3.35167584,
  3.22661331,9.87993997,16.78339170).
\]

The source integral was split at these thresholds and evaluated by
Gauss--Legendre rules.  The exported decoder was interpreted exactly as the
C++ routine does: linear interpolation on its grid and constant continuation
outside.  For a fixed controlled state, the noise integral against each
affine decoder segment reduces analytically to truncated standard-normal
moments.  Hence there is no observation-grid quadrature in the following
exported-decoder comparison.

| Evaluation of the released output | First stage | Second stage | Total |
| --- | ---: | ---: | ---: |
| Native 2,000-node C++ objective | 0.1347065521 | 0.0321915648 | 0.1668981170 |
| Continuous branchwise encoder, exported decoder, only \(|W|\le5\) | 0.1347091386 | 0.0321903436 | 0.1668994822 |
| Same encoder and decoder, full Gaussian (W) | 0.1347091386 | 0.0322152193 | **0.1669243579** |
| Same encoder, exact full-Gaussian posterior-mean decoder | 0.1347091386 | 0.0322152129 | **0.1669243515** |

The exported decoder is already within (6.4\times10^{-9}) of the exact
posterior-mean cost, so decoder mismatch does not explain the restoration to
(0.166924\ldots).

The cleanest apples-to-apples decomposition keeps the released source atoms
but integrates the piecewise-linear decoder exactly:

| Released source atoms | Value |
| --- | ---: |
| First stage | 0.1347065521281488 |
| Second stage, only \(|W|\le5\) | 0.0321902279270547 |
| Total, only \(|W|\le5\) | **0.1668967800552035** |
| Second stage, full Gaussian (W) | 0.0322151036212041 |
| Total, full Gaussian (W) | **0.1669216557493529** |
| Omitted \(|W|>5\) contribution | **0.0000248756941494** |

The last full-Gaussian number is not itself the cost of a continuous-source
policy, because this row deliberately retains the solver's source atoms.  Its
purpose is forensic: the same discrete policy that rounds to (0.166897)
under (|W|\le5) loses that apparent improvement when the missing noise tails
are restored.

The continuous-policy values are stable under doubling the per-branch source
order:

| Order per encoder branch | Full cost with optimal decoder |
| ---: | ---: |
| 160 | 0.1669243515353579 |
| 320 | 0.1669243515352119 |

## 5. Independent recovery from the paper's vector figure

Page 4 of the author PDF contains the (k=0.2) curve as vector graphics.  The
blue path was extracted, the axis ticks were used to map vector coordinates
back to ((x_0,x_1)), and the eight vertical plotting strokes were treated as
discontinuities rather than encoder ramps.  One reconstruction has 1,664
vertices and 1,673 affine source segments, with thresholds

\[
\begin{split}
(&-24.23814588,-16.88701274,-9.98770537,-3.31174945,\\
 &\phantom{-(}3.28838985,9.93975653,16.86570219,24.21581074).
\end{split}
\]

Analytic integration of every affine source segment, followed by
high-order one-dimensional observation quadrature for the exact posterior
mean, gives

\[
J_1=0.1348324629321,qquad
J_2=0.0320917334813,qquad
J=0.1669241964134. \tag{2}
\]

An independent path parser and endpoint-completion convention gives

\[
J=0.1669244087487. \tag{3}
\]

The (2.1\times10^{-7}) spread between (2) and (3) is a reasonable measure of
plot-reconstruction ambiguity.  Both are more than (2.7\times10^{-5}) above
the printed (0.166897).  For the first reconstruction, evaluating the full
posterior decoder on the omitted event gives

\[
\mathbb E[(T-h(T+W))^2\mathbf 1_{\{|W|>5\}}]
 =2.49061\times10^{-5},
\]

independently matching the released-code diagnosis.

The vector extraction is a forensic reconstruction, not an interval enclosure
of an unpublished 16,000-point controller.  Its role is corroborative: the
policy actually displayed by the paper is on the ordinary
(0.166924\ldots) scale under the true Gaussian law.

## 6. Reproduction files

- `audit_ucp_truncation.py` performs exact-in-noise evaluation of the released
  encoder and decoder under both the full and restricted channel laws.
- `cross_evaluate_ucp_candidate.py` reconstructs the continuous encoder and
  recomputes its full-Gaussian posterior-mean decoder.
- `audit_tseng_tang_2017.py` extracts and evaluates the vector policy in the
  paper.
- `reproduce_tseng_tang_grid.py` checks finite-support quadrature on a known
  affine candidate; at 16,000 points, support truncation alone leaves its cost
  at (0.16692218\ldots), so the (0.166897) phenomenon is not explained by
  the ([-25,25]\)/\([-30,30]) plot windows alone.

Representative commands are

```bash
python3 audit_ucp_truncation.py \
  tmp/UCP-Solver/single_threaded/results/witsenhausen/u0.dat \
  tmp/UCP-Solver/single_threaded/results/witsenhausen/u1.dat

python3 cross_evaluate_ucp_candidate.py \
  tmp/UCP-Solver/single_threaded/results/witsenhausen/u0.dat \
  --source-order 320

python3 audit_tseng_tang_2017.py tmp/pdfs/tseng_page
```

## 7. Rigorous scope and consequence for the global project

The following claims are source-level facts rather than floating-point
inferences: the released grid has noise range ([-5,5]); its objective omits
all other noise nodes; its printed noise mass is below one; and the 2017 paper
provides no convergence or truncation certificate.

The displayed costs are high-accuracy numerical evaluations.  Source moments
for the vector policy and noise moments for the exported decoder use analytic
Gaussian formulas.  The posterior-risk observation integral is converged to
the shown digits, but no outward-rounded interval enclosure is asserted here.
A fully directed audit is possible by interval-enclosing

\[
J_1+\mathbb E[T^2]-\int_{\mathbb R}\frac{m(y)^2}{p(y)}\,dy,
\]

where (p) and (m) are finite sums of analytic affine-segment Gaussian
integrals, and bounding the observation tails analytically.  That would
certify the cost of each explicit reconstructed encoder; it still could not
recover the unpublished 2017 samples.

This audit does **not** establish a global optimum and does not turn a local
controller into a global one.  Its concrete consequence is negative but
important: (0.166897) must not be used as the incumbent upper bound or as
evidence that the global optimum lies below the independently feasible
(0.166922\ldots) policies.  The audit found no new policy improving the
current rigorous project incumbent.
