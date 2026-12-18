# Cost along the moving-cut families

For the classical Gaussian model, let \(f(x)=\varphi(x/5)/5\) and \(K=.04\). Here \(J(I)\) is the full-line cost of the decimal reference in `p100/ext/I94.json` with its fitted conditional mean. Each \(j(s)\) uses its own fitted conditional mean and the original, unnormalized density on the indicated source interval. Put \(d=3.29462462351828166\), \(v=s-d\), and \(\omega=\pi/d\).

| Family and source interval | Phase range | Lower bound for \(j(s)-J(I)\) |
|---|---|---|
| 12 cells on \([-44,44]\) | \(0\le s\le d+.070\) | \(1.17127\cdot10^{-16}+2\cdot10^{-7}(1+\cos(\omega s))\) |
| Wide 13 cells on \([-49.4,49.4]\) | \(\lvert v\rvert\le.12\) | \(-4.321120117139718\cdot10^{-23}+10^{-7}v^2\) |
| Local 13 cells on \([-49.4,49.4]\) | \(\lvert v\rvert\le.002\) | \(-4.321120117139718\cdot10^{-23}+10^{-7}v^2\) |

The 12-cell comparison also gives a phase penalty of at least \(9\cdot10^{-8}v^2\) for \(\lvert v\rvert\le.12\) within its stated range. The first family stops before one of the outer jumps. Its minimum cost exceeds the full-line reference cost. Both 13-cell families have the same signal at \(d\), and their common cost there is slightly below the full-line reference cost. The different source intervals matter. Applying the table to an arbitrary global optimizer requires the separate localization and cost comparisons, including the omitted tails.

## How the center is fixed

The exact integer inputs are Chebyshev coefficients divided by \(8\cdot10^{20}\). The phase arguments in the three rows are \(2s/d-1,v/.16,v/.004\). Each cell is parametrized by \(x=(a+b+(b-a)z)/2\), with signal \(u\) a degree-ten polynomial in \(z\). In any cost calculation, the posterior is fitted on that family's source alone.

The center estimates, with outward allowances, are
\[
\begin{split}
1.17127375805860928153626 &< 10^{16}(j_{12}(d)-J(I)) < 1.17127375805860928153631,\\
4.3211201171397170 &< 10^{23}(J(I)-j_{13}(d)) < 4.3211201171397175,\\
2.60144631 &<10^{16}j_{12}'(d)<2.60144632,\\
-9.66216234726803 &<10^{25}j'_{13,\mathrm{wide}}(d)<-9.66216234706802,\\
-9.65224414442170 &<10^{25}j'_{13,\mathrm{local}}(d)<-9.65224414422169.
\end{split}
\]
At \(s=0\), \(j_{12}(0)>.16692277994430\). The reflected cell and velocity identities give \(j_{12}'(0)=0\).

Equality of the 13-cell coefficients at the center gives equality of their prices. Their velocities differ. The direct check for the wide family uses \(T_k'(0)/.16=(25/4)k\sin(k\pi/2)\). At fixed \(z\), set \(L=b-a\), \(q=\dot L/L-x\dot x/25\), \(e=u-h(y)\), with \(h\) the conditional mean. Differentiate the fitted cost at the center. The term involving \(\dot h\) integrates to zero by conditional orthogonality. The resulting integrand against source mass is
\[
 K\{q(u-x)^2+2(u-x)(\dot u-\dot x)\}
 +\int\varphi(y-u)\{[q+(y-u)\dot u]e^2+2\dot u e\}\,dy .
\]
The calculation in `centers.py` uses this formula directly for the wide family. It verifies that the two center profiles coincide and checks the same velocity bounds as the local derivative calculation. Thus the integer-mesh error analysis in `arc/forces.tex` applies to both. This also avoids relying on the earlier local estimate that added a nonzero force reading to an allowance already equal to the stated bound. The price and derivative allowances are \(10^{-39}\) and \(10^{-35}\), respectively. All center outputs are in `centers.json`.

## From all phase panels to a lower bound

Write \(A=2.24\cdot10^{-7}\). The panel checks yield the following absolute errors for the second derivative.

| Range | Approximation to \(j''\) | Error |
|---|---|---|
| Original 12 | \(-A\omega\cos(\omega s)\) | \(1.7\cdot10^{-8}\) |
| Extra 12 | \(-A\omega\cos(\omega s)\) | \(2.8\cdot10^{-8}\) |
| Wide 13 | \(2.1275\cdot10^{-7}\) | \(9\cdot10^{-9}\) |
| Local 13 | \(2.1275\cdot10^{-7}\) | \(2\cdot10^{-10}\) |

For the original 12 cells integrate the curvature discrepancy from the nearer endpoint. Since \(\sin(\omega s)\ge 2\min(s,d-s)/d\), one gets
\[
 -j'_{12}(s)\ge (A-1.7\cdot10^{-8}d/2)\sin(\omega s)-\delta,
 \qquad \delta=2.602\cdot10^{-16}.
\]
Integrate from \(s\) to \(d\). After reserving \(2\cdot10^{-7}(1+\cos(\omega s))\), the coefficient left over is
\(b=(A-1.7\cdot10^{-8}d/2)/\omega-2\cdot10^{-7}>5\cdot10^{-9}\).
Use \(1+\cos(\omega s)\ge2(d-s)^2/d^2\). Completing the square costs at most \((\delta d)^2/(8b)\). On the extension the curvature of the difference from the reserved term is at least
\[
 (A\omega-2\cdot10^{-7}\omega^2)\cos(.070\omega)-2.8\cdot10^{-8}>0.
\]
Its initial derivative is positive. This proves the first row on both ranges.

For either 13-cell family, integrate from \(d\) using \(j''\ge2.0375\cdot10^{-7}\) and \(|j'(d)|<10^{-24}\). After reserving \(10^{-7}v^2\) the remaining quadratic has coefficient \(1.875\cdot10^{-9}\). The linear term reduces the bound by at most \(10^{-48}/(7.5\cdot10^{-9})\). This proves the other two rows.

## Error checks and replay

The original phase calculations differentiate at fixed source, including the jumps in row price at moving boundaries. They interpolate the force after subtracting the indicated model force, and interpolate squared residuals. The observation cutoff only truncates row integrals. The nominal posterior remains fitted on its original cells. Detailed quadrature bounds and coefficients are included in `inputs.zip`. The following checks clarify the numerical margins.

* On an ellipse of parameter \(r\) with bound \(M\), the interpolation remainder is bounded by \(4M\sum_{k>n}r^{-k}\), with weights \(k^2/h\) for a derivative on a panel of halfwidth \(h\). For the wide force, compare the degree-10 fit to the degree-128 Chebyshev series at 241 extrema. Bernstein's trigonometric inequality bounds the supremum by the sampled maximum times \([1-(128\pi/480)^2/2]^{-1}<1.55\). The derivative costs at most another \(128/.08\) on the target. These estimates include the discrepancy at the nodes.
* A test point beyond a nominal cut can lie farther than .45 in source units. Use the coefficient bound \(\sum_{k\ge1} k^2 2^{k-1}|u_k|<.25\) on the tested cells. It controls the derivative for **real** \(|z|\le1.25\). The nearest quadrature node is within \(.152\) in \(z\), so the signal changes by less than .04. The additional refitting error is below \(4\cdot10^{-14}\).
* In the row derivative the noise also enters the factor \((y-u)e^2/2\) directly. The check charges this separately at \(4\cdot10^{-18}(1.01)(46.1)^2/2\), in addition to the change through \(e\). This leaves the original row error budgets intact.
* \(\eta\) and \(\zeta\) denote the weighted norms of the half row derivative and the free boundary price differences. The original 12 cells give \(\eta<10^{-12},\zeta<10^{-11}\). The extra 12 and wide 13 give both below \(3\cdot10^{-12}\). The local 13 give both below \(10^{-14}\), and \(\eta<1.34\cdot10^{-15},\zeta<.18\cdot10^{-15}\) for \(\lvert v\rvert\le2.5\cdot10^{-8}\). The pointwise half row derivative on the extended interior cells of the 12 and every extended cell of either 13 is below \(5\cdot10^{-11}\) in modulus.

Run `python3 replay.py --quick` to evaluate the integer centers and the rational margin checks. Run `python3 replay.py` to add all original phase panels. An optional argument selects the extracted C101 directory containing `p99`, `p100` and `arc`. The full run uses NumPy and GNU C++ with binary128 and at least 64 significand bits in long double. The panel calculations use floating-point operations with analytic error bounds. The rational checks propagate those bounds and the thresholds asserted in the source programs. They do not replace every floating-point operation by interval arithmetic.
