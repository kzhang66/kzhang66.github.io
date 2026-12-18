# Numerical example at k = 1/5 and σ = 5

Run these commands in this directory. The tested versions are Python 3.12.16,
NumPy 2.3.5, SciPy 1.17.0 and Matplotlib 3.10.8.

```sh
python -m pip install numpy==2.3.5 scipy==1.17.0 matplotlib==3.10.8
python reproduce.py
python reproduce.py --solve --refine
python plot.py
python actions.py
```

The first run constructs all six finite policies from the fitted coefficients in
`fresh.json`. The second run solves the 162 equations from the prescribed
initialization, checks the result against the saved fit, then constructs the
policies from the new solution. The flag `--refine` doubles the resolution
for evaluating costs. It leaves the nonlinear solve unchanged. Both runs compare
the signal levels and thresholds with `signal400.json` and `signal16000.json`
to an absolute tolerance of 1e-9. The plot scripts write `branches.pdf`
and `actions.pdf` in this directory. The paper uses the copies under
`../../figures`. The command `python ../check_costs.py --both` independently
checks the costs of the two stored policies using the bounds in the appendix on finite-policy cost evaluation.

## Fit and allocation

The function `fit` in `branch.py` uses 17 Chebyshev extrema on each of nine
positive pieces, a constant tail and odd reflection. It refits the posterior
mean at each trial using 32 Gauss–Legendre nodes per piece and the exact tail
mass. It evaluates the stationarity and indifference equations on an observation
mesh of width 1/16. The reported residual measures the discretized equations.

The function `design` returns signal values and interior state thresholds. All
three designs extend the outermost cells to infinity and evaluate the fitted
signal at each cell's Gaussian centroid.

* `grid35` places thresholds halfway between adjacent sites on a uniform grid
  from −35 to 35.
* `aligned` uses equal widths within each retained piece. With
  g = f times the fitted slope, the allocation weight cubed is the squared
  piece length times the integral of g.
* `density` uses the integral of the cube root of g as the allocation weight.
  Each cell on a piece gets the same share of this integral before extending
  the outer cells.

Both aligned designs start with one cell per retained piece. Each step adds
a reflected pair of cells where the predicted decrease in the sum of cubed
weights divided by squared cell counts is largest. We retain five positive
pieces at 400 levels and nine at 16,000.

## Cost evaluation

The finite designs use Gaussian cell probabilities and first moments. The
continuous fit uses 32 Gauss–Legendre nodes per piece and exact tail formulas.
For each design the program refits the posterior mean and integrates weighted
squared residuals on an observation grid of width 1/32 extending at least
12 noise standard deviations beyond the signal range. The refined evaluation
uses 64 nodes per piece and a grid width of 1/64.

The fitted cost is approximately 0.16692231009554. The coefficient calculated
from the fitted slopes is 0.0946961154. The scaled cost differences for
`density` are approximately 0.09438 and 0.09476. These are floating-point
comparisons with a local fit. The global construction and its error bounds
are proved separately in the paper.
