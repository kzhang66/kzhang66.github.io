# Slope bounds and analytic inputs to the switch calculation

Run `bash run.sh` with GNU C++20 on an IEEE binary64 system with round-to-nearest arithmetic, correctly rounded basic operations and square root, and gradual underflow. The script compiles in a temporary directory. No sampled controller, receiver, or precomputed density enters this calculation.

The hypotheses from the preceding geometry and continuation sections are stated explicitly in `proof.tex`. The check allows center risk below .16 and incoming length up to 4 on the first exterior branch. Its interval arithmetic uses a binary64 neighbor on either side of rounded values, a Taylor enclosure for each exponential, and a Machin formula enclosure for the standard normal constant. The header adapts the interval arithmetic of the preceding geometry checks to C++20 bit operations.

The log `replay.log` gives a diagnostic readout of the successful run. The comparisons in `slopes.cpp` use interval endpoints before printing. The three initial rows for radii .46 and .90 test an average half curvature, subsequent rows test a pointwise lower bound, and the eight final rows are upper bounds. The first two of those eight rows cover the central and first exterior branches. The other six use the subcases of the upper curvature table.

The resulting slope interval (.021,.042), diameter below .498 and variance below .0102 supply the analytic inputs to the adjacent switch comparison. The separate pressure calculation uses the conditional mean equations and force bounds from the same proof.
