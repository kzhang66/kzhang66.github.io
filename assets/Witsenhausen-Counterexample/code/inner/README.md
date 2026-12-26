# Local variation of the fitted cost

The proof in Appendix E.18 establishes the local price estimates for all phases with |s−d| ≤ 3.5 × 10⁻⁸ and simultaneous free switch displacements of at most .002. It uses the signal bands and diameter bounds stated in the proposition. Appendices E.8–E.16 place every unrestricted optimum in these bands.

Run the checks with Python 3.10 or later and a C++20 compiler named `g++`. Use the default round-to-nearest IEEE binary64 environment, with gradual underflow. The build disables floating-point contraction. The only inputs are `extarc.txt`, `rule.txt`, and `lift13.txt` from the reference directory. No previously computed receiver, cost, or optimization output enters the test.

```sh
python3 run.py ../reference
```

The script runs `geometry.py` for polynomial bounds and the two pair integrals. It passes the checked input bits from `nodes.py` to `hessian.cpp` for the interval calculation. Finally `phase.py` checks the nominal residuals and cost derivatives with integer arithmetic at seven phase values. The last calculation takes several minutes on one CPU. For detailed reasoning about the continuous integrals, see the section on local variation of the fitted cost.

The acceptance tests use the unrounded numbers. For the supplied data the upper bounds on the squared material and switch residuals are below 1.767 × 10⁻³⁰ and 2.66 × 10⁻³², respectively. The lower bound on the second phase derivative exceeds 2.09 × 10⁻⁷. In the scaled switch coordinates the matrix lower bound exceeds .0535 and the upper bound on the squared gradient norm is below .000430.

The concluding corollary bounds the advantage of any signal in this neighborhood over the nominal center by 2.782 × 10⁻²⁷ in the restricted problem. The estimate uses the original source weights on the central interval and refits the receiver there. Appendix E.17 applies the result and bounds the contribution from the two tails.
