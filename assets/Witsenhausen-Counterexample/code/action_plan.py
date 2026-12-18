"""Conservative rational cutoff for the action coverage theorem.

Running this file only evaluates the bounds. It never enumerates a grid.
"""
from argparse import ArgumentParser
from fractions import Fraction as F
from series import evaluate, plans, pow2, tail


def squared_error(p):
    m, s, sigma = p.m, p.s, p.sigma
    prob_x, second_x = tail(F(m, 8) / sigma, p.q+32)
    prob_z, second_z = tail(F(m, 2), p.q+32)
    outside = 4 * ((16*m*m + 144*s*s)*(prob_x + prob_z)
                   + 64*sigma*sigma*(second_x + prob_z)
                   + 16*(second_z + prob_x))
    # t = sqrt(eta) and ||f||_infinity <= 1/sigma.
    upper_t = pow2(-((p.q+3)//2))
    U = m*upper_t*(2*m/sigma + 1/(2*p.K))
    # The observation table has uniform error at most 2 xi on [-m,m].
    return (1 + 2*(m+2*sigma)**4)*U + 8*p.xi**2 + outside


def cutoff(b, k=F(1, 5), sigma=F(5)):
    if not isinstance(b, int) or b < 1:
        raise ValueError("b must be a positive integer")
    for p in plans(k, sigma):
        if p.q >= b and squared_error(p) < pow2(-2*b):
            return p


def accepted_tables(p):
    """Yield all marked descriptions. The exhaustive scan is infeasible."""
    lowest = min(evaluate(p, r)[0] for r in range(1 << p.width))
    for r in range(1 << p.width):
        score, signal, receiver = evaluate(p, r)
        if score <= lowest + 3*p.eta:
            yield r, signal, receiver


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("b", type=int)
    parser.add_argument("--k", type=F, default=F(1, 5))
    parser.add_argument("--sigma", type=F, default=F(5))
    args = parser.parse_args()
    p = cutoff(args.b, args.k, args.sigma)
    print("Sufficient stage", p.q, "for list coverage within", pow2(-args.b))
    print("Search size = 2^" + str(p.width))
    print("The coverage guarantee is for the list. No enumeration was run.")
