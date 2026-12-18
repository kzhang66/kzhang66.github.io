# Uniform comparison for independently moving cuts

The statement and proof are in `proof.tex`. The calculation covers the twelve-cell family, its continuation, and the wide and local thirteen-cell families. It proves the quadratic movement estimate on each displacement box. Applying that estimate requires the nominal residuals, the fixed-partition curvature bound along the chosen segment, and the entry of the signal into that box.

## Reproduction

Use Python 3.11 or later and a C++17 compiler with IEEE binary64 directed rounding. On the recorded run the compiler was GCC 14.2 on x86-64. Keep assertions enabled. From this directory run

```sh
PHASE_JOBS=2 python3 repeat.py
python3 audit.py
python3 local_matrix.py
python3 spectral.py
python3 bootstrap.py
```

The first command regenerates 37 records. It takes several minutes with two concurrent panels. The next two commands verify the supporting scalar inequalities and the rational matrix comparisons. They can also be run against the supplied records. The last two commands check additional lift bounds and applications to prescribed fill budgets. The exterior estimate used on the final line of the bootstrap is an input to that line.

## How the checks fit together

* The included input archive contains the two original C100 sources, the arc and lift tables, the source rule, and three earlier notes for context. The executable inputs are identified in INPUTS.sha256. One can instead set the environment variable C100 to the full original archive.
* The generator in directed.py converts the defining rationals to exact hexadecimal constants after checking their conversion errors. It also produces kernel12.cpp and kernel13.cpp from the two original sources. The replay compares the generated code with the included copies. It constructs the appropriate data.hpp separately for each of the three cases.
* The kernel rounds upwards. Signed polynomial coefficients carry analytical error bounds, with directed remainders, directed positive norm sums, and directed lower denominators. Each run checks the mode, gradual underflow and exceptional operations. Mesh choices are free binary64 constants satisfying verified size and separation inequalities. The run uses no approximation guarantee for the logarithm used to propose them.
* The exact scalar checks in scalar.py, finite.py and audit.py bound the continuum quadratures and the error of the nominal signal used to skip negligible cells. In the proof, the observation quadrature acts first on the continuous posterior. The source rule for that posterior is needed only at retained real observations.
* In each record the first eight or eleven lines contain cut centers and scales. The next twelve or thirteen lines give the lift. Each subsequent matrix row contains a positive vector entry and successive triples of center, radius and Gram upper bound. The last line reports the squared lift bound, the midpoint, two raw diagnostic ratios, an endpoint gradient bound and the lift norm. After round-trip the ratios in the proof are recomputed with exact fractions. The positive pivots in local_matrix.py verify the stronger local comparison.

## Recorded results

| Family | Panels | Inner ratio above | Outer ratio above |
|---|---:|---:|---:|
| Twelve | 32 | .023637309 | .072878398 |
| Thirteen wide | 4 | .040876586 | .079632908 |
| Thirteen local | 1 | .043168609 | .091207234 |

All eleven rational pivots in the stronger local comparison exceed .00107. This uses the larger displacement limits, including .45 at the outer cuts. The separate small-displacement matrix test is unnecessary for this result.
