"""Reference construction for Section 3, positive rational k and sigma.

Run --plan Q or --test. The exhaustive generator stages() is for inspection
and for use with unlimited resources. Even stage one is vastly beyond
physical storage and time. No floating point or unknown optimal value is used.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import count, islice
from math import ceil, floor, gcd, isqrt
from types import SimpleNamespace as Record
from evaluation.gaussian import _normal


def pow2(n):
    return F(1 << n) if n >= 0 else F(1, 1 << (-n))


def tail(a, bits):
    """Mills bounds on the probability and second moment beyond +/-a.

    Rounding the upper bounds up avoids enormous powers for distant tails.
    """
    a = F(a)
    assert a >= 1
    z = pow2(-min(floor(a*a/2), bits+ceil(a).bit_length()))
    return z, (a + 1/a)*z


@lru_cache(32)
def moment_interval(a, c0, c1, c2, bits):
    """Bracket E[(c0+c1|Z|+c2 Z^2) 1_{|Z|>a}] by integration by parts."""
    (cdf_lo, _, _), (q_lo, phi_lo, phi_hi) = _normal(bits)([a])
    unit = 1 << bits
    def moment(Q, phi):
        return 2*((c0+c2)*Q+(c1+c2*a)*phi)/unit
    return moment(q_lo, phi_lo), moment(unit-cdf_lo, phi_hi)


def moment_upper(a, c0, c1, c2, slack):
    """Use a cheap tail bound when it already certifies the requested slack."""
    pr, second = tail(a, slack.denominator.bit_length()+ceil(c0+c1+c2).bit_length()+4)
    # 2 |Z| <= 1+Z^2.
    upper = (c0+c1/2)*pr + (c2+c1/2)*second
    if upper <= slack:
        return upper
    bits = 32
    while True:
        lo, hi = moment_interval(a, c0, c1, c2, bits)
        if hi-lo <= slack:
            return hi
        bits *= 2


def tests(k, sigma, m, q):
    """Rational upper bounds for the five cutoff tests in Appendix C.

    Compare each entry with tau. Each bound has absolute slack <= tau/4.
    All parameters entering this helper are exact fractions or integers.
    """
    assert m*m >= q and m > 8*(sigma+2+(4+2*sigma)/k)
    s, K, u = sigma+1, k*k, m*m
    N, A = 100*u, 3*m+2*s+2
    # H_m = 1+2Km+6A+(A^2+12) E|Z|. The upper bound H is within a
    # factor of two and its additive error is at most A^2+12.
    H = 1+2*K*m+6*A+A*A+12
    slack = pow2(-q-3)/400
    tiny = pow2(-q-12)  # <= tau/4

    # C <= 2^log_C and 1/lambda(m) <= 2^log_inv. Both terms of E_m
    # contain the factor 2^(-95u). Avoid materializing 2^N in a plan.
    log_C = 2+2*ceil(2*sigma**2)
    log_inv = 2+2*ceil(u+4*s*s)
    z = ceil(40*(m+s+1)*(1+m+2*s)*(N*N+2*(N+2)))
    assert z.bit_length()+log_C+log_inv-95*u <= -q-12
    receiver_error = tiny  # upper bound on 20(m+s+1)e_m
    assert ceil(m*(A*A+12)).bit_length()-N <= -q-12
    signal_error = (tiny if ceil(H*m).bit_length()-N <= -q-12
                    else H*m*pow2(-N))

    # Six integer square roots give floor(2^(q+13-u/64)).
    # Round upward and allow an extra unit for 2^(-N).
    nbits = 64*(q+13)-u
    if nbits <= 0:
        omitted = tiny
    else:
        root = 1 << nbits
        for _ in range(6):
            root = isqrt(root)
        omitted = (root+2)*pow2(-q-13)
    tx = moment_upper(F(m,8)/sigma, (3+2*s)**2, F(0), K*sigma**2, slack)
    tz = moment_upper(F(m,2), A*A, 4*A, F(4), slack)
    return Record(N=N, H=H, mesh=lambda: receiver_mesh(m,s,N),
                  upper=(receiver_error,signal_error,omitted,tx,tz))


def plans(k=F(1, 5), sigma=F(5)):
    k, sigma = F(k), F(sigma)
    if min(k, sigma) <= 0:
        raise ValueError("Need positive k and sigma")
    s = sigma+1
    D = (2+2*s)/k
    n = 0
    m = floor(8*(1+s+D))+1
    for q in count(1):
        eta = pow2(-q-3)
        tau = eta/100
        while True:
            if m*m >= q:
                a = tests(k, sigma, m, q)
                if max(a.upper) < tau:
                    break
            m *= 2
        n = max(n+1, a.N)  # n = N_q. Only the leading N by N squares are read.
        xi = tau/(20*(m+s+1))
        yield Record(k=k, sigma=sigma, s=s, D=D, K=k*k, q=q,
                     eta=eta, tau=tau, xi=xi, m=m, n=n, width=2*n*n, a=a)


def rationals():
    """Reduced numerator and positive denominator ordered as in Section 3."""
    for h in count(1):
        v = [F(h-d, d) for d in range(1, h+1) if gcd(h-d, d) == 1]
        yield from sorted(set(v) | {-x for x in v})


def row(prefix, n, j, kind):
    """Decode 1-2 sum of row bits. kind=0 for p, 1 for v. Leading zeros count."""
    if j > n:
        return F(1)
    r = 0
    for l in range(1, n+1):
        h = max(j, l)
        # Within shell h the first h-1 pairs have l=h. Then j=h.
        pos = (h-1)**2 + (j-1 if j < h else h+l-2)
        bit = (prefix >> (2*n*n - 1 - 2*pos - kind)) & 1
        r = 2*r+bit
    return 1-2*F(r, 1 << n)


def exp_down(z, tol):
    """A rational lower approximation to exp(z), z >= 0, absolute error <= tol."""
    assert z >= 0 and tol > 0
    v = t = F(1)
    for j in count(1):
        t = t*z/j
        if j+1 >= 2*z and 2*t <= tol:
            return v
        v += t


def rounded(v, tol):
    """Round down on a common dyadic grid of step at most tol."""
    scale = 1 << max(0, ceil(1/tol).bit_length())
    return F(floor(v*scale), scale)


@lru_cache(4)
def receiver_mesh(m, s, N):
    """Compute the Lipschitz bound only when generating a table."""
    def exp_up(z):
        return exp_down(z, F(1,16)) + F(1,16)
    C = 4*exp_up(2*(s-1)**2)
    inv = 4*exp_up(m*m+4*s*s)
    B = 1+C*N*(N+1)**2*pow2(5*m*m)
    return Record(inv=inv, lip=2+(B+(m+2*s)*(B+2*m))*inv)


def active_prefix(p, prefix):
    """Discard both squares' extra rows and columns beyond N=100m^2."""
    return prefix >> (2*(p.n*p.n-p.a.N*p.a.N))


def receiver(p, prefix):
    """Lookup rule for the observation table, with zero exterior cells."""
    m, s, N = p.m, p.s, p.a.N
    prefix = active_prefix(p, prefix)
    a = p.a.mesh()
    zeta = p.xi/(16*(1+m+2*s)*a.inv)
    # Unscaled polynomial terms and derivative sums are bounded by G.
    G = N*(N+1)*pow2(5*m*m)
    C = 4*exp_down(2*p.sigma**2, zeta/(4*G))
    def coefficient(j):
        return C*F(2, isqrt(j))**j*row(prefix, N, j, 0)
    def sample(y):
        P, dP = F(1), F(0)
        t = F(1)
        for j in range(1, N+1):
            a_j = coefficient(j)
            dP += j*a_j*t
            t *= y
            P += a_j*t
        lam = F(1, 4)/exp_down(y*y+4*s*s, zeta)
        z = dP/max(P, lam, 1/a.inv)
        rad = abs(y)+2*s
        return rounded(y+max(-rad, min(z, rad)), p.xi/4)
    return Table(-F(m), F(m), p.xi/a.lip, sample)


class Table:
    """Uniform table generated on demand. The last endpoint uses the last cell."""
    def __init__(self, left, right, step, sample):
        self.left, self.right, self.sample = F(left), F(right), sample
        self.n = 1 << max(1, ceil((right-left)/step).bit_length())
        self.dx = (self.right-self.left)/self.n

    def at(self, i):
        return self.sample(self.left + (i+F(1, 2))*self.dx)

    def __call__(self, x):
        x = F(x)
        if not self.left <= x <= self.right:
            return F(0)
        return self.at(min(self.n-1, (x-self.left)//self.dx))


def integral(table, mean, std, fn, outside, bound, tol):
    """Integrate nonnegative cell values and two equal exterior values.

    All values are bounded by bound. _normal returns lower cell masses in
    units 2^-bits. Increase precision until unallocated mass costs <= tol.
    """
    bits = 16
    while True:
        cuts = ((table.left+i*table.dx-mean)/std for i in range(table.n+1))
        bins = _normal(bits)(cuts)
        mass, ans = 0, F(0)
        for i, (w, _, _) in enumerate(bins):
            mass += w
            if w:
                value = outside if i == 0 or i > table.n else fn(table.at(i-1))
                assert 0 <= value <= bound
                ans += w*value
        unit = 1 << bits
        if (unit-mass)*bound <= unit*tol:
            return ans/unit
        bits *= 2


def evaluate(p, prefix, *, probes=True):
    """Compute a rational trial score and the two finite lookup rules."""
    d = receiver(p, prefix)
    m, tau, N = p.m, p.tau, p.a.N
    step = tau/p.a.H
    count_v = 1 << max(1, ceil(m/step).bit_length())
    b = (3*m+2*p.s+2)**2
    def cost(x, v):
        return p.K*(v-x)**2 + integral(
            d, v, F(1), lambda h: (v-h)**2, v*v, b, tau)
    def best(x):
        V = (F(m*i, count_v)-F(m, 2) for i in range(count_v+1))
        return min((cost(x, v), v) for v in V)
    table = Table(-F(m, 8), F(m, 8), step, best)
    score = integral(table, F(0), p.sigma, lambda item: item[0],
                     F(0), p.K*m*m+b, tau)
    if not probes:
        return score
    overrides = {}
    prefix = active_prefix(p, prefix)
    for j, x in zip(range(1, N+1), rationals()):
        if abs(x) <= F(m, 8):
            # For rational parameters the truncated V_j is rational already.
            v = (2*abs(x)+p.D)*row(prefix, N, j, 1)
            overrides[x] = v
            gap = cost(x, v)-table(x)[0]
            score += pow2(-j-ceil(x*x))*max(F(0), min(F(1), gap))
    def signal(x):
        x = F(x)
        if x in overrides:
            return overrides[x]
        return table(x)[1] if abs(x) <= F(m, 8) else F(0)
    return score, signal, d


def receiver_prefix(a, size):
    """Insert zero probe bits after each of the size receiver bits."""
    result=0
    for j in range(size-1,-1,-1):
        result=(result<<2) | (((a>>j)&1)<<1)
    return result


def value_scan(size, eta, score):
    """Single resolution, no monotone selection, no rational action probes."""
    m=min(score(receiver_prefix(a,size)) for a in range(1<<size))
    return Record(estimate=m, error=eta/2, interval=(m-eta/2,m+eta/2))


def value_only(q, k=F(1,5), sigma=F(5)):
    """Mathematical reference only. Scans 2**(N_q**2) trials, still impractical."""
    if q<1 or k<=0 or sigma<=0: raise ValueError("positive parameters required")
    p=next(islice(plans(k,sigma),q-1,None))
    return value_scan(p.n**2,p.eta,lambda prefix:evaluate(p,prefix,probes=False))


def select(width, prev, prev_width, eta, score):
    """Choose the first marked prefix at or above the previous choice."""
    low = prev << (width-prev_width)
    end = 1 << width
    floor_value = min(score(a) for a in range(end))
    winner = next(a for a in range(low, end) if score(a) <= floor_value+3*eta)
    return winner, floor_value


def stage_certificate(f, eta):
    """Joint stage certificate. Encloses the optimum and the implemented cost."""
    return f-eta/2, f+7*eta/2


def stages(k=F(1, 5), sigma=F(5)):
    """Exhaustive mathematical reference. Use plans() for actual size calculations."""
    prev = w = 0
    for p in plans(k, sigma):
        prev, f = select(p.width, prev, w, p.eta, lambda a: evaluate(p, a)[0])
        w = p.width
        _, signal, d = evaluate(p, prev)
        yield Record(stage=p.q, prefix=prev, width=w, signal=signal,
                     u1=lambda x, S=signal: S(F(x))-F(x), u2=d,
                     interval=(f-p.eta/2, f+p.eta/2),
                     joint_interval=stage_certificate(f, p.eta),
                     excess=4*p.eta)

def test():
    """Small exact tests of the arithmetic. No full Witsenhausen enumeration."""
    from random import Random
    rng = Random(271828)
    assert list(islice(rationals(), 7)) == [0, -1, 1, -2, F(-1, 2), F(1, 2), 2]
    for n in range(1, 9):
        order = sorted((max(j, l), j, l, c) for j in range(1, n+1)
                       for l in range(1, n+1) for c in range(2))
        for _ in range(8):
            a = rng.getrandbits(2*n*n)
            bits = {(j,l,c):(a >> (len(order)-1-i)) & 1
                    for i, (_,j,l,c) in enumerate(order)}
            for j in range(1, n+1):
                for c in range(2):
                    y = sum(pow2(-l)*bits[j,l,c] for l in range(1, n+1))
                    assert row(a,n,j,c) == 1-2*y
    assert 2718281828 < 10**9*exp_down(F(1), pow2(-40)) < 2718281829
    t = Table(-F(1), F(1), F(3,4), lambda x: x)
    assert t(0) == F(1,4) and t(-1) == F(-3,4) and t(1) == F(3,4)
    assert t(F(3,2)) == 0
    part = integral(t, F(0), F(1), lambda x: F(1), F(0), F(1), pow2(-42))
    assert 68268949213 < 10**11*part < 68268949214
    # Exercise every link from Taylor coefficients through the finite tables.
    # These artificial mesh parameters do not enclose the Gaussian optimum.
    a = Record(N=2, H=F(1), mesh=lambda: Record(lip=F(1), inv=pow2(28)))
    t = Record(k=F(1), sigma=F(1), K=F(1), s=F(2), D=F(6), m=1,
               tau=F(1,2), xi=F(1), n=2, a=a)
    value, signal, d = evaluate(t, 0x40)
    assert isinstance(value, F) and value >= 0
    assert signal(F(0)) == 0 and signal(F(2)) == 0 and d(F(2)) == 0
    assert abs(signal(F(1,16))) <= F(1,2)
    assert all(isinstance(d.at(i),F) for i in range(d.n))
    assert evaluate(t,0x40,probes=False)==evaluate(t,0x15,probes=False)
    # A repeated integration cutoff can have N_q > N. All unused trailing
    # bits must be irrelevant to the tables and score.
    t.n = 3
    for tail_bits in (0, 0x155, 0x3ff):
        v, s1, d1 = evaluate(t, (0x40 << 10) | tail_bits)
        assert v == value
        assert all(s1(x)==signal(x) for x in [F(0), F(1,16), F(2)])
        assert all(d1.at(i)==d.at(i) for i in range(d.n))
    for size in range(1,9):
        assert [receiver_prefix(x,size) for x in range(2**size)]==[
            x for x in range(4**size) if x & ((4**size-1)//3)==0]
    check=value_scan(4,F(1,16),lambda a:F((a-10)**2,64))
    assert check.estimate==0 and check.error==F(1,32)
    assert check.interval==(-F(1,32),F(1,32))
    # Exact toy objective on the Cantor set with two tied minima.
    # 1/4 and 3/4 have ternary expansions 0.0202... and 0.2020....
    prev = 0
    for w in range(1, 13):
        eta = F(4,3**w)  # truncation and score rounding each cost at most eta/4
        def number(a):
            return sum(2*((a >> (w-j)) & 1)*F(1,3**j) for j in range(1,w+1))
        def objective(a):
            return min(abs(number(a)-F(1,4)),abs(number(a)-F(3,4)))
        old = prev << 1
        prev, f = select(w, prev, w-1, eta,
                         lambda a: objective(a)+(-1)**(w+a)*eta/4)
        assert old <= prev and number(prev) <= F(1,4)
        assert 0 <= F(1,4)-number(prev) <= 4*eta
        assert f-eta/2 <= 0 <= f+eta/2
        lower, upper = stage_certificate(f, eta)
        assert lower <= 0 <= objective(prev) <= upper
        assert upper-lower == 4*eta
    for k, s in [(F(1,5),F(5)), (F(2),F(1,2)), (F(1),F(1))]:
        last = 0
        for p in islice(plans(k,s), 4):
            assert p.width > last and max(p.a.upper) < p.tau
            assert p.xi == p.tau/(20*(p.m+p.s+1)) and p.a.N <= p.n
            last = p.width
    print("Passed rational ordering, bit decoding, value-only scan, Gaussian integration, a toy table,")
    print("12 stages with tied toy minima and 12 parameter plans.")
    print("No full Witsenhausen enumeration was performed.")


if __name__ == "__main__":
    from argparse import ArgumentParser
    cli = ArgumentParser(description=__doc__)
    cli.add_argument("--test", action="store_true")
    cli.add_argument("--plan", type=int, help="cost tolerance 2^(-Q)", metavar="Q")
    cli.add_argument("--k", default="1/5", type=F)
    cli.add_argument("--sigma", default="5", type=F)
    args = cli.parse_args()
    if args.test:
        test()
    if args.plan is not None:
        if min(args.plan,args.k,args.sigma) <= 0:
            cli.error("Q, k and sigma must be positive")
        p = next(islice(plans(args.k,args.sigma), args.plan-1, None))
        print("Stage",p.q,"target excess cost <=",pow2(-p.q))
        print("Cutoff",p.m,"row width",p.n,"prefix bits",p.width)
        print("Number of trials = 2^"+str(p.width))
        print("Value alone = 2^"+str(p.width//2),"trials, absolute error <=",p.eta/2)
        print("A size calculation only. No control law was evaluated.")
    if not args.test and args.plan is None:
        cli.print_help()
