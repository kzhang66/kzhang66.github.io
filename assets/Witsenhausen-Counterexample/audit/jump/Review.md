# From the rank bounds through the comparison at 48.5

The argument applies to any unrestricted optimum, after reflecting both coordinates so that a nearest cut is nonnegative. The two rays are estimated separately. The last comparison gives the original bound $J(I)-J^\star<1.18\cdot10^{-22}$. Keeping part of the optimal cost beyond the end of the source interval improves it to **$8.29\cdot10^{-23}$** with the same inputs. The improvement is derived below.

## Inputs and indexing

Let $f$ and $Q$ denote the density and upper tail of $N(0,25)$, and $K=.04$. The rank and capture results in C100 supply the initial bounds on cut positions, spacings and branch means, as well as the two lower tests for the sixth cut. The slope, variance and posterior estimates come from the complete-branch and tie calculations. The separated-cell convexity and terminal exclusion results are the two theorems in `ext/gaps.tex`. The remaining inputs are the nominal prices and the moving-cut lower bound. The checks here test the implications of these results.

Use $s=a_6$, with no clipping at $d=3.29462462351828166$. In the 12-cell family the actual cuts are $a_2,\ldots,a_{10}$, and the free outer pair is $2,10$. In the 13-cell family the common cuts $a_1,\ldots,a_{10}$ have indices $2,\ldots,11$. The pin has index 7. The outer pair $1,12$ is fixed for the wide comparison, then set at the actual sixth cuts for the local comparisons.

For a modified signal $S$ on $D$, put
$$
 V^2=\sum_i f(c_i)v_i^2,\qquad W=\|S-P_i-q_i\|_{L^2(D,f)}.
$$
Here $v_i$ is the cut displacement, $q_i$ the lift, and $P_i$ is evaluated at the physical source on the actual cell. Let $E=.017V_{\rm in}^2+.060V_{\rm out}^2+.007W^2$. With $j(s)$ the nominal fitted cost, the two comparisons are
$$
 j(s)+E-e\le J_D(S)\le J^\star+\delta,
$$
where $e=6\cdot10^{-20}$ on the first two families and $7\cdot10^{-25}$ on the local family. The upper inequality follows by using a particular receiver and comparing the changed source rows under that receiver. In particular
$$
 J(I)-J^\star+E\le J(I)-j(s)+e+\delta .
$$
The term $J(I)-J^\star$ is nonnegative and may be dropped when bounding displacements.

## The two 12-cell comparisons and the wide family

The unclipped capture bounds put every cut within the specified radii and give $|T-U_i|<.426$ on the eight interior cells. A complete cell here has diameter at most $.042(8.35)$, and a penultimate cell at most $.04164(10.06)$. Both are below .42.

The clipping range includes the retained signals and their constant extensions. A false override on a retained row at distance $l$ from the new level costs at most $l^2\bar\Phi(l-t_0)$, decreasing over each range used. On a new terminal row, if $a$ is the last retained value, monotonicity and $R(a)<.283$ imply $h(a)\ge a-.76$. Even an override on the other ray is covered by the full range charge on observations below $a$. The charge is taken once per ray. The initial fill ends at $b$ and starts at $z=\min(b-.67,34.5)$, inside the true branch by capture. The first budget gives $|s-d|<.12$.

In the second comparison on the left ray, the strip of width at most .43 between the nominal and actual fifth cuts costs at most $.70|x-w|$ per row. This follows by integrating the minimized row derivative with $.08(8.37+.042\cdot.43)<.70$. Beyond both cuts and through $w+4.2$, the charge is $.00168(x-w)^2$. The outgoing branch lasts at least that long. The price of its constant starting value is below 5 through 44. These charges give $|s-d|<.021$, errors below .070 at indices 2 and 9 and below .004 at indices 3 through 8. The conditional capture tests now apply from 9 to 10 and 2 to 1.

The 13-cell nominal cut and center changes on the common portion are below .00002 and .0001. The new fifth cut errors are below .30302. The fourth cut errors are below .071, and the other inner errors below .00402. The two newly interior cells meet the .57 condition by the fourth-cut mean bounds and the .042 slope. The fifth cut $p$ lies in $[31.59,32.36]$, so the branch persists to 39.65. The terminal constants and preceding extensions satisfy the separation test. The budget gives $|s-d|<.00026$, $V<6.14\cdot10^{-7}$ and $W<9.6\cdot10^{-7}$. Consequently $31.90\le p\le32.04$ and $24.167\le r_4\le24.17$. The second lower test on the next cut gives $c>39.93$.

## Why the sixth cut must precede 40.81

Suppose the branch persists to $t=40.81$. The profile error $W+2.8V$ on the retained fourth-to-fifth interval bounds the mean error by .0035 after dividing by the square root of its mass. The nominal starting value, speed, slope and rank bound on the mean gap give $\mu<35.99986$ for the next mean. The conditional signal variance there is below $.0012$ and the diameter below .42.

At $\mu-z$ the preceding group has relative mass above 7000, and its centered likelihood is at least $.9948$. The adverse higher likelihood is bounded by the tie estimate. The integer lower sum for the resulting squared error on $0\le z\le6$ exceeds .06194327. Convexity of $R$ on this branch and the integrated slope bound then give $m(t)>.8738$, where $m$ is the optimal row cost. The Lipschitz property of $\sqrt m$ gives a conditional cost beyond $t$ above .659.

For the competing constant $\mu+8.87$ beyond $t$, the variance identity after refitting gives the overlap integral in `jump6.tex`. The last prefix group contributes less than .15813448 on the integration mesh, with the two omitted tails below $10^{-11}$. The rest contributes less than .00004. To justify its central mass directly, $J^\star<.167$ gives
$$
 \Pr(|X|\le1,|T|\le8)\ge 2f(1)-.167/(49K)>.01 .
$$
These rows all precede $p$. The Gaussian likelihood denominator and conditional Jensen then give $|H_i(y)|\le 2|y|+12$. The total trial cost per unit suffix mass is below .656, contradicting optimality. Thus the sixth switch is in $(39.93,40.81)$ on each ray.

## Local comparisons and an improved final estimate

Changing to the local family costs less than .00070 per nominal cut. The actual terminal cut errors are below .45, with the preceding cut on the same complete branch. Terminal exclusion allows a constant fill from 47 through 49.4. The first comparison puts $40.36<c<40.382$ and gives a terminal $L^2$ error below $8.7\cdot10^{-10}$. The mass of $[c,c+.5]$ decreases with $c$, so it exceeds $Q(40.382)-Q(40.88)$. A point of discrepancy below .10 there gives $u=T(c+)>44.45$. The second terminal exclusion therefore applies through 48.5.

| Comparison | Upper bound for the budget |
|---|---:|
| First 12 | $1.064\cdot10^{-9}$ |
| Second 12 | $2.125\cdot10^{-11}$ |
| Wide 13 | $5.928\cdot10^{-15}$ |
| Local 13 through 47 | $3.044\cdot10^{-21}$ |
| Local 13 through 48.5 with the original charge | $1.173\cdot10^{-22}$ |

The second local comparison gives $|s-d|<3.45\cdot10^{-8}$ and maximum displacement below .00189. The physical polynomial errors are below $3.65\cdot10^{-10}$ on the retained inner cells and $1.70\cdot10^{-10}$ on either terminal interval, with a constant extension from 48.5. The same point argument gives $44.49<u<44.66$.

**A smaller charge using the original optimal rows.** Write $z=48.5$, $b=49.4$, $L=b-z$, $a=T(z-)$ in outward coordinates. We need only $a\ge44.40$. Put $r=\sqrt{m(z)/K}$. The function $\sqrt{m(x)/K}$ is 1-Lipschitz as an infimum of distances from $(x,0)$ to $(v,\sqrt{R(v)/K})$. Hence for $t\ge0$
$$
 m(z+t)\ge K(r-t)_+^2,\qquad
 C_{z+t}(a)=K\{r^2+2(z-a)t+t^2\},\qquad
 z-a\le\min(r,4.1).
$$
For $r\ge L$, subtract the original cost on $0\le t\le L$ and keep the negative contribution of all omitted rows beyond $b$. Conditional Jensen on the latter, using the mean excess at most $25/b$, bounds each ray's charge by
$$
 K\left[2M\{r+\min(r,4.1)\}-Q(b)(r-L-25/b)_+^2\right],
 \qquad M=\int_0^L t f(z+t)\,dt .
$$
For $r<L$ the simpler bound $4KLM$ follows by splitting at $t=r$. The exponential envelope gives $M<4.09\cdot10^{-23}$ and Mills' inequality gives $Q(b)>2.54\cdot10^{-23}$. Use $L+25/b<1.407$. The resulting piecewise quadratic upper bound is maximized at 4.1, since $1.407+4.09/2.54<4.1<1.407+2(4.09)/2.54$. The two rays together with the original phase and residual allowances give
$$
 J(I)-J^\star+10^{-7}(s-d)^2+E
 \le \{4.394+2K[4(4.09)(4.1)-2.54(4.1-1.407)^2]\}\,10^{-23}
 <8.29\cdot10^{-23}.
$$
No further switch location is needed.

## Reproduction

Run `python3 -B verify.py` for the independent replay. An optional argument selects the C100 source directory. The default uses the included raw coefficients. The nominal-phase inequalities are linear combinations of degree-20 polynomials. The program converts each to the Bernstein basis over its entire phase interval, where coefficient bounds enclose the polynomial. The two suffix integrals use the original outward integer routine with tighter final comparison thresholds. The upper overlap sum in the floating-point log is slightly larger because that check uses the looser lower bound on the denominator in its mass ratio. All remaining decisions use rational arithmetic. The displayed floating-point summaries are informational. The original run logs and relevant source text are included with the replay.
