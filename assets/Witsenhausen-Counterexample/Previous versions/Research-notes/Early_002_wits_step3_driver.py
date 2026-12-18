"""Driver for the step-3 coupled inverse+slope family."""

from __future__ import annotations

import json
from dataclasses import asdict

import numpy as np
from scipy.optimize import minimize

from wits_step3_inverse_slope_mode import SharedInverseSlopeFiveWellFamily


def main() -> None:
    family = SharedInverseSlopeFiveWellFamily()
    baseline = family.baseline_report()

    # Warm start from the step-2 winner with zero slope-mode coordinates.
    with open('/mnt/data/wits_step2_results.json') as f:
        step2 = json.load(f)
    raw0 = np.zeros(16)
    raw0[:11] = np.array(step2['solve_summary']['raw'], dtype=float)

    seed_cert = float(family.certified_cost(raw0))
    res = minimize(
        family.search_cost,
        raw0,
        method='L-BFGS-B',
        bounds=family.default_bounds(),
        options={'maxiter': 80, 'ftol': 1e-13, 'maxls': 25},
    )
    cert = float(family.certified_cost(res.x))
    out = {
        'baseline': baseline,
        'seeded_from_step2_certified_cost': seed_cert,
        'solve_summary': {
            'baseline_cost': baseline['baseline_cost'],
            'search_cost': float(res.fun),
            'certified_cost': cert,
            'delta_vs_baseline': float(cert - baseline['baseline_cost']),
            'delta_vs_seed_step2': float(cert - seed_cert),
            'raw': [float(v) for v in res.x],
        },
    }
    print(json.dumps(out, indent=2, sort_keys=True))


if __name__ == '__main__':
    main()
