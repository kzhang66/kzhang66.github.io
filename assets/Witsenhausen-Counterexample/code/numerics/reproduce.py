"""Reproduce the local fit, slope coefficient, and finite policy costs."""
import argparse
import json
from pathlib import Path

from branch import design, fit, phi
import numpy as np
from numpy.polynomial.chebyshev import chebval, chebder
from numpy.polynomial.legendre import leggauss
from scipy.integrate import simpson
from scipy.special import ndtr

HERE = Path(__file__).resolve().parent
SIGMA, K = 5.0, 0.04


def posterior_risk(values, weights, h):
    """Gaussian observation quadrature for a weighted list of signals."""
    # Evaluate weighted squared errors directly to avoid subtracting moments.
    # Use blocks to keep memory bounded when 16,000 levels are present.
    end = np.ceil(np.max(np.abs(values))) + 12
    grid = np.arange(-end, end + h / 2, h)
    risk = np.longdouble(0.)
    for y in np.array_split(grid, 1 + len(grid) * len(values) // 500000):
        mass = weights * phi(y[:, None] - values)
        estimate = (mass @ values) / mass.sum(1)
        risk += h * np.sum(mass * (values - estimate[:, None])**2, dtype=np.longdouble)
    return risk


def finite_cost(values, cuts, h):
    # Exact Gaussian cell formulas evaluated in floating point.
    a = np.r_[-np.inf, cuts, np.inf] / SIGMA
    p = np.where(a[:-1] >= 0, ndtr(-a[:-1])-ndtr(-a[1:]), ndtr(a[1:])-ndtr(a[:-1]))
    first = -SIGMA * np.diff(phi(a))
    effort = K * (SIGMA**2 + np.sum(values * (p * values - 2 * first), dtype=np.longdouble))
    return effort + posterior_risk(values, p, h)


def fitted_cost(model, h, degree):
    """Integrate over each Chebyshev piece and account for both constant tails."""
    z, w = leggauss(degree)
    cuts = model["cuts"]
    mass, values = [], []
    effort = 0.
    for a, b, c in zip(cuts, cuts[1:], model["coef"]):
        x = (a + b + (b - a) * z) / 2
        p = phi(x / SIGMA) * w * ((b - a) / (2 * SIGMA))
        v = chebval(z, c)
        mass.extend(p)
        values.extend(v)
        effort += p @ (v - x)**2
    t, v = cuts[-1] / SIGMA, model["tail"]
    p = ndtr(-t)
    mass.append(p)
    values.append(v)
    effort += (v**2 + SIGMA**2) * p + (SIGMA**2 * t - 2 * SIGMA * v) * phi(t)
    risk = posterior_risk(np.r_[values, -np.asarray(values)], np.tile(mass, 2), h)
    return 2 * K * effort + risk


def coefficient(model):
    z = np.linspace(-1., 1., 16385)
    cuts = model["cuts"]
    total = 0.
    for a, b, c in zip(cuts, cuts[1:], model["coef"]):
        x = a + (1 + z) * (b - a) / 2
        slope = chebval(z, chebder(c)) * 2 / (b - a)
        assert min(slope) > 0
        total += simpson(np.cbrt(phi(x / SIGMA) / SIGMA * slope), x=x)
    return K / 12 * (2 * total)**3


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--solve", action="store_true", help="fit all branches from their initial levels")
    parser.add_argument("--refine", action="store_true", help="double both quadrature resolutions")
    args = parser.parse_args()
    archive = json.loads((HERE / "fresh.json").read_text())
    if args.solve:
        model = fit()
        for key in ("cuts", "coef", "tail"):
            np.testing.assert_allclose(model[key], archive[key], atol=1e-9, rtol=0.)
    else:
        model = archive
    h, degree = (1/64, 64) if args.refine else (1/32, 32)
    base = fitted_cost(model, h, degree)
    print(f"Fitted cost {base:.16f}   A = {coefficient(model):.10f}")
    for n, pieces in ((400, 5), (16000, 9)):
        for mode in ("grid35", "aligned", "density"):
            v, t = design(model, n, mode, pieces)
            if mode == "density":
                saved = json.loads((HERE / f"signal{n}.json").read_text())
                np.testing.assert_allclose(v, saved["levels"], atol=1e-9, rtol=0.)
                np.testing.assert_allclose(t, saved["cuts"], atol=1e-9, rtol=0.)
            cost = finite_cost(v, t, h)
            print(f"{n:5} {mode:8}   J = {cost:.14f}   N^2 (J - fitted cost) = {n*n*(cost-base):.5f}")


if __name__ == "__main__":
    main()
