# Cost bounds for piecewise affine signals

See [README.md](README.md) for inputs, reproduction instructions, and the cost comparisons.

## Problem and policy definitions

Let $X$ and $Z$ be independent with laws $N(0,25)$ and $N(0,1)$. For each $j\in\{1,2,3,4,5\}$ set $k=j/10$ exactly. For the supplied signal $S$ at that setting, we calculate

$$
J_k(S)=\inf_h\int f(x)C_x^h(S(x))\,dx,\qquad
C_x^h(v)=k^2(v-x)^2+\int_{\mathbb R}(v-h(y))^2\phi(y-v)\,dy .
$$

Here $f(x)=\phi(x/5)/5$ and $\phi$ is the standard normal density. The infimum is over measurable receivers. The minimizing receiver is the posterior mean under the signal being evaluated. The first control is $S(x)-x$.

For each table we use the odd extension of the listed positive-side affine formulas $u+vx$. The final formula extends to infinity. Values at breakpoints do not matter for the continuous Gaussian source. The verifier first reads numerical coefficients and breakpoints as binary64 numbers and regards those values as exact dyadic rationals. The computations thereafter use integers and fractions. They enclose the mathematical cost of these signals, including the full Gaussian tails.

## 1. Truncating the source

Restrict the integral to $|x|\le50$ without renormalizing. The retained signals lie in $[-A,A]$, $A=56$, by the coefficient checks below. The posterior mean for the restricted measure also lies in that interval. Removing states can only decrease the minimum for fixed $S$. Conversely, using the restricted receiver on all states gives an upper bound.

On the full line all tested signals satisfy $|S(x)|\le56+|x|/2$ by the bounds on $u,v$. For $|x|\ge50$ and $k\le1/2$, the cost using the restricted receiver satisfies

$$
C_x^h(S(x))
 \le \tfrac14(56+\tfrac32|x|)^2+(112+\tfrac12|x|)^2
 \le16x^2.
$$

Gaussian integration by parts and the normal upper tail inequality $\overline\Phi(t)\le\phi(t)/t$ bound the omitted cost by $16\cdot 50(10+1/10)\phi(10)<2\cdot10^{-18}$. We used $\phi(10)<10^{-22}$, which follows from $\pi>25/8$ and $e^{50}>2.71^{50}>4\cdot10^{21}$.

## 2. A uniform quadrature bound before fitting the receiver

Restrict to $|h|\le A$, which leaves the truncated minimum unchanged. Divide each retained signal branch into panels of length at most one. Write $x=m+rt$ on each panel, $|t|\le1$, where $m$ is its midpoint and $r$ its half-length. Extend just that branch to the complex disk $|t|\le6$. In this disk $|x|\le53$ and $|\operatorname{Im} x|\le3$.

The coefficient checks give $|u|+53|v|\le56$ and $2|v|\le1$ on every affine piece $u+vx$. Hence, the continued signal has modulus at most 56 and absolute imaginary part at most $3/2$ on the disk of each panel.

For a fixed real measurable receiver with $|h|\le56$, extend the square in the cost algebraically. The Gaussian kernel is entire in its center with integrable domination on compact disks. Its absolute integral on the real observation line is $\exp((\operatorname{Im} S)^2/2)$. Thus, both $f(x)$ and $f(x) C_x^h(S(x))$ are analytic on the disk with modulus at most $10^5$, since $|f(x)|\le e^{9/50}/(5\sqrt{2\pi})$ and the cost factor is bounded by $109^2/4+112^2 e^{9/8}$.

The code uses positive-side panels and reflects their nodes and weights. Reflection preserves all the following moment error bounds. The dyadic rule on $[-1,1]$ has positive weights with sum below three. The checker tests every monomial through degree 47 against its exact integral with error less than $10^{-32}$. For a function bounded as above the coefficient of degree $j$ is at most $10^5 6^{-j}$ in absolute value by Cauchy's estimate. At higher degrees the moment error is below five. The sum of the panel half-lengths is 50. The total error of source integration, including both halves, is bounded by

$$
50\cdot 10^5\cdot\frac65 (10^{-32}+5\cdot 6^{-48}) < 10^{-24}.
$$

The code checks the slightly larger bound obtained with $100$ and $3$ in place of $50$ and $5$. This holds uniformly in $h$. Taking infima over the same set of bounded receivers preserves the error bound. Applying the same argument to $f$ bounds the total quadrature mass by $1+10^{-24}$.

## 3. Rounding the source measure

Round each positive-side signal to a multiple of $2^{-100}$ and reflect. On the retained real intervals and for bounded receivers the pointwise cost is at most $112^2+106^2/4=15353<16000$. The constant 16000 bounds the pointwise loss independently of the number of quadrature nodes. Its derivative in the signal argument has modulus at most

$$
2\cdot106/4+2\cdot112+112^2\,\mathbb E|Z|<16000 .
$$

This follows by differentiating the shifted Gaussian kernel. Since the quadrature mass is below two, the change in the optimum is below $2\cdot16000\cdot 2^{-100}<10^{-20}$.

The weights are rounded down in units $1/U$, $U=2^{160}$. Machin's identity and alternating arctangent series give a lower normalizing constant. For $0\le z\le1$, the Taylor polynomial of odd degree for $e^{-z}$ is a lower bound. The calculation rounds positive terms down and negative terms up in magnitude. For the source use $z=x^2/3200$, then square six times, rounding down. Let $m_0$ be the retained mass. The discarded mass is at most $1+10^{-24}-m_0$. Restoring it increases the cost by at most 16000 times this amount, uniformly over bounded receivers. The effort term for the resulting measure is evaluated exactly.

## 4. Integrating the observation loss

For the rounded discrete measure with masses $p_i$, signals $v_i$ and total mass $m_0<2$, put

$$
\rho_j(z)=\sum_i p_i v_i^j\phi(z-v_i),\qquad
R(z)=\rho_2(z)-\rho_1(z)^2/\rho_0(z).
$$

The minimum estimation cost equals the real-line integral of $R$. For $z=y+it$ with $|t|\le1/A$, the complex terms in $\rho_0$ have phases $e^{itv_i}$ after removing a common phase. Thus,

$$
|\rho_0(z)|\ge e^{t^2/2}\cos(1)\rho_0(y),\qquad
|\rho_j(z)|\le A^j e^{t^2/2}\rho_0(y).
$$

The denominator is nonzero because $\cos(1)>1/2$. The analytic integrand has Gaussian decay. Its absolute integral on each horizontal line in the strip is below $12A^2$ by $e^{1/(2A^2)}<2$, $1+1/\cos(1)<3$ and $m_0<2$. For $M=10A$, periodize $R$ as $M^{-1}\sum_{j\in\mathbb Z}R((j+x)/M)$. Its Fourier coefficient at integer $n$ is the Fourier transform at $nM$. For nonzero $n$, shifting the contour by $-i\operatorname{sign}(n)/A$ bounds this coefficient by $12A^2 e^{-20\pi|n|}$. Summing at $x=0$ bounds the infinite trapezoid error by $24A^2/(e^{20\pi}-1)<10^{-19}$. The same calculation with $\rho_0$ gives mass error below $8/(e^{20\pi}-1)<10^{-24}$. For the numerical bounds, $e^{20\pi}>2.7^{62}>10^{26}$.

At grid nodes on either side of $v_i$, start with a lower bound on $p_i\phi(j/M-v_i)/M$. Moving outward from distance $z$ multiplies the true weight by $\exp(-z/M-1/(2M^2))$. That ratio itself is multiplied by $\exp(-1/M^2)$ at each step. Use the odd-degree Taylor bound above to initialize each recursion and round each product down. Retain at most $12M$ grid nodes in each direction. Negative-state contributions are added by reflection, including a sign reversal for the first moment.

If $s$ is the retained grid mass, the missing mass is at most $m_0+10^{-24}-s$. The minimum squared loss at each node can only increase when mass is restored. Keeping its previous bounded minimizer, or zero if empty, limits the increase to $4A^2$ per unit of restored mass. In computing the retained loss, rounding down the square of the first moment divided by total mass overestimates the loss by at most $1/(U 2^{200})$ per grid node. The code subtracts this allowance for the lower bound and includes the trapezoid error on both sides.

## 5. Combining the enclosures

Let $E$ be the exact effort computed for the rounded discrete measure, and let $[a,b]$ be the observation interval from Section 4. Set $Q=10^{-24}$, $\epsilon_R=10^{-20}$, $T=2\cdot 10^{-18}$ and $\eta=1+Q-m_0$. The bounds above give

$$
 E+a-Q-\epsilon_R\le J_k(S)\le E+b+Q+\epsilon_R+16000\eta+T.
$$

We round the endpoints outward to 19 decimal places. The interval encloses the cost for this particular signal with its own optimal receiver. Only the right endpoint provides a global upper bound on the unrestricted infimum. None of these evaluations uses stationarity or assumes the signal under evaluation is optimal.
