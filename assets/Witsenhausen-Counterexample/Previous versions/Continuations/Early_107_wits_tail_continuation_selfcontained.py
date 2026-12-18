#!/usr/bin/env python3
"""Self-contained binary64 continuation of the recovered count-6 tail.

This intentionally does not import the lost causal-overlap module.  It
reconstructs the six stored cubic cells, retains their exact Gaussian source
weights in log scale, and slides a two-cell Maxwell/Bellman window outward.
The omitted inner law can optionally be represented by one synthetic atom;
the effect of that atom is audited by rerunning at several log masses.

This is a numerical discovery program, not an interval certificate.
"""

from __future__ import annotations

import argparse
import math
from dataclasses import dataclass

import numpy as np
from scipy.optimize import root
from scipy.special import logsumexp


K = 1.0 / 25.0
SIGMA_X = 5.0
SQRT2PI = math.sqrt(2.0 * math.pi)
QSTAR = 1.07729338968122
SSTAR = 2.00350347797836
ETA = 5.0 / math.sqrt(26.0)
HSTAR = (QSTAR + ETA) / (QSTAR * (1.0 + ETA))
TAIL_SLOPE = 1.0 - HSTAR
# From phi(L)=2K(C-A)/(C-C_old)^2 in the limiting two-owner geometry.
ELLSTAR = -2.0 * math.log(
    SQRT2PI
    * 2.0
    * K
    * (1.0 - HSTAR)
    / ((1.0 - 1.0 / QSTAR) ** 2)
)

# Six Chebyshev coefficients per co-varied cell.  The recovered rows are
# cubic and are padded by two zero modes at the first continuation step.
ORDER = 6
LOBATTO = np.cos(math.pi * np.arange(ORDER) / (ORDER - 1.0))[::-1]

# Exact binary64 payload recovered from prototype_gap8_causal_extension.py.
COUNT6_CENTER = np.array(
    [
        87.27576055589311,
        0.16983813631937272,
        0.005392219495648417,
        7.749892229980158e-06,
        100.16680742961657,
        0.1796134457643655,
        0.006507104439449078,
        2.906033144388694e-05,
        114.10434369178914,
        0.19003240242111252,
        0.007804969569197006,
        6.114628300312031e-05,
        129.17133429250467,
        0.201276660692135,
        0.00932578459339566,
        0.0001112208939778878,
        145.46151882272585,
        0.21377572501807082,
        0.011125416946595955,
        0.00016847749518270028,
        163.08387090162446,
        0.2261077160663534,
        0.01310804183507164,
        0.00028456952057921296,
        2.51801179873584,
        2.596077736371074,
        2.6741618213089158,
        2.7527928368629175,
        2.8329534187215497,
        2.908393957031976,
        2.9212643201344526,
    ],
    dtype=float,
)

# The original replay printed these outer coordinates.  Together with the
# stored log increments they determine the otherwise-lost first boundary.
RECOVERED_OUTER_A = 172.639477871
RECOVERED_OUTER_C = 181.8881156372688


def decode_count6() -> tuple[np.ndarray, np.ndarray, float]:
    recovered = COUNT6_CENTER[:24].reshape(6, 4)
    coefficient = np.c_[recovered, np.zeros((6, ORDER - 4))]
    increments = np.exp(COUNT6_CENTER[24:30])
    start_a = RECOVERED_OUTER_A - float(np.sum(increments))
    switches = np.r_[start_a, start_a + np.cumsum(increments)]
    final_b = float(np.polynomial.chebyshev.chebval(1.0, coefficient[-1]))
    final_c = final_b + math.exp(float(COUNT6_CENTER[-1]))
    return coefficient, switches, final_c


def next_recurrence(previous_c: float) -> tuple[float, float, float]:
    value = QSTAR * previous_c + SSTAR * math.sqrt(
        2.0 * math.log(previous_c) + ELLSTAR
    )
    for _ in range(20):
        level = math.sqrt(2.0 * math.log(value) + ELLSTAR)
        residual = value - QSTAR * previous_c - SSTAR * level
        derivative = 1.0 - SSTAR / (value * level)
        value -= residual / derivative
    level = math.sqrt(2.0 * math.log(value) + ELLSTAR)
    switch = (
        (value + ETA * previous_c) / (1.0 + ETA)
        + 1.0 / ((1.0 + ETA) * level)
    )
    old_trace = previous_c + (1.0 - ETA) * (value - previous_c)
    return switch, old_trace, value


def append_interval(
    action_parts: list[np.ndarray],
    log_weight_parts: list[np.ndarray],
    left: float,
    right: float,
    action_function,
    order: int,
) -> None:
    rule, weight = np.polynomial.legendre.leggauss(order)
    half = 0.5 * (right - left)
    source = 0.5 * (left + right) + half * rule
    action_parts.append(np.asarray(action_function(source), dtype=float))
    log_weight_parts.append(
        np.log(half * weight)
        - 0.5 * (source / SIGMA_X) ** 2
        - math.log(SIGMA_X * SQRT2PI)
    )


def reflect_law(
    action_parts: list[np.ndarray], log_weight_parts: list[np.ndarray]
) -> tuple[np.ndarray, np.ndarray]:
    positive_action = np.concatenate(action_parts)
    positive_log_weight = np.concatenate(log_weight_parts)
    return (
        np.r_[-positive_action[::-1], positive_action],
        np.r_[positive_log_weight[::-1], positive_log_weight],
    )


def inverse_field_fixed(
    law_action: np.ndarray,
    law_log_weight: np.ndarray,
    evaluation: np.ndarray,
    quadrature_order: int,
) -> np.ndarray:
    """Return G(t)=t+E[(t-h(t+Z))(1-h'(t+Z))]/K."""
    # A single Gauss--Hermite rule is catastrophically nonuniform here:
    # remote adjacent actions are separated by O(C), so the posterior changes
    # on z-width O(1/C).  Composite Gauss--Legendre resolves those interfaces.
    panel_count = max(40, quadrature_order // 2)
    panel_rule, panel_weight = np.polynomial.legendre.leggauss(12)
    edges = np.linspace(-10.0, 10.0, panel_count + 1)
    half = 0.5 * (edges[1] - edges[0])
    center = 0.5 * (edges[:-1] + edges[1:])
    z = (center[:, None] + half * panel_rule[None, :]).ravel()
    z_weight = (
        half
        * np.broadcast_to(panel_weight[None, :], (panel_count, 12)).ravel()
        * np.exp(-0.5 * z * z)
        / SQRT2PI
    )
    evaluation = np.atleast_1d(np.asarray(evaluation, dtype=float))
    output = evaluation[:, None] + z[None, :]
    flat_y = output.ravel()
    posterior_mean = np.empty_like(flat_y)
    posterior_variance = np.empty_like(flat_y)
    for begin in range(0, len(flat_y), 256):
        y = flat_y[begin : begin + 256]
        score = (
            law_log_weight[None, :]
            - 0.5 * (y[:, None] - law_action[None, :]) ** 2
        )
        normalizer = logsumexp(score, axis=1)
        posterior = np.exp(score - normalizer[:, None])
        mean = posterior @ law_action
        variance = np.sum(
            posterior * (law_action[None, :] - mean[:, None]) ** 2,
            axis=1,
        )
        posterior_mean[begin : begin + len(y)] = mean
        posterior_variance[begin : begin + len(y)] = variance
    posterior_mean = posterior_mean.reshape(output.shape)
    posterior_variance = posterior_variance.reshape(output.shape)
    integral = np.sum(
        z_weight[None, :]
        * (evaluation[:, None] - posterior_mean)
        * (1.0 - posterior_variance),
        axis=1,
    )
    return evaluation + integral / K


def append_seed(
    coefficient: np.ndarray, switches: np.ndarray, final_c: float
) -> tuple[np.ndarray, np.ndarray, float]:
    next_a, next_b, next_c = next_recurrence(final_c)
    new_row = np.zeros(ORDER)
    new_row[:2] = [0.5 * (final_c + next_b), 0.5 * (next_b - final_c)]
    return (
        np.vstack([coefficient[-1], new_row]),
        np.r_[switches[-2:], next_a],
        next_c,
    )


def encode_window(
    coefficient: np.ndarray, switches: np.ndarray, final_c: float
) -> np.ndarray:
    final_b = float(np.polynomial.chebyshev.chebval(1.0, coefficient[-1]))
    return np.r_[
        coefficient.ravel(),
        np.log(np.diff(switches)),
        math.log(final_c - final_b),
    ]


def decode_window(parameter: np.ndarray, start_a: float):
    coefficient = parameter[: 2 * ORDER].reshape(2, ORDER)
    increments = np.exp(parameter[2 * ORDER : 2 * ORDER + 2])
    switches = np.r_[start_a, start_a + np.cumsum(increments)]
    old_trace = np.r_[
        math.nan,
        [np.polynomial.chebyshev.chebval(1.0, row) for row in coefficient],
    ]
    new_trace = np.empty(3)
    new_trace[:2] = [
        np.polynomial.chebyshev.chebval(-1.0, row) for row in coefficient
    ]
    new_trace[-1] = old_trace[-1] + math.exp(float(parameter[-1]))
    return coefficient, switches, old_trace, new_trace


@dataclass
class TailState:
    coefficient: np.ndarray
    switches: np.ndarray
    final_c: float


def build_law(
    parameter: np.ndarray,
    frozen_coefficient: np.ndarray,
    frozen_switches: np.ndarray,
    band_order: int,
    tail_cutoff_extra: float,
    inner_atom_log_mass: float | None,
):
    start_a = float(frozen_switches[-1])
    coefficient, switches, old_trace, new_trace = decode_window(
        parameter, start_a
    )
    action_parts: list[np.ndarray] = []
    log_weight_parts: list[np.ndarray] = []
    # Optional deliberately crude representation of all omitted source below
    # the first recovered boundary.  A direct atom append avoids pretending
    # that this has continuum quadrature accuracy.
    if inner_atom_log_mass is not None:
        first_c = float(
            np.polynomial.chebyshev.chebval(-1.0, frozen_coefficient[0])
        )
        action_parts.append(np.array([first_c - 12.0]))
        log_weight_parts.append(np.array([inner_atom_log_mass]))
    for index, row in enumerate(frozen_coefficient):
        left, right = frozen_switches[index], frozen_switches[index + 1]
        append_interval(
            action_parts,
            log_weight_parts,
            left,
            right,
            lambda x, left=left, right=right, row=row: np.polynomial.chebyshev.chebval(
                2.0 * (x - left) / (right - left) - 1.0, row
            ),
            band_order,
        )
    for index, row in enumerate(coefficient):
        left, right = switches[index], switches[index + 1]
        append_interval(
            action_parts,
            log_weight_parts,
            left,
            right,
            lambda x, left=left, right=right, row=row: np.polynomial.chebyshev.chebval(
                2.0 * (x - left) / (right - left) - 1.0, row
            ),
            band_order,
        )
    left = float(switches[-1])
    intercept = float(new_trace[-1]) - TAIL_SLOPE * left
    cutoff = left + tail_cutoff_extra
    while left < cutoff:
        right = min(left + 5.0, cutoff)
        append_interval(
            action_parts,
            log_weight_parts,
            left,
            right,
            lambda x, intercept=intercept: TAIL_SLOPE * x + intercept,
            max(12, band_order // 2),
        )
        left = right
    law_action, law_log_weight = reflect_law(action_parts, log_weight_parts)
    return law_action, law_log_weight, (
        coefficient,
        switches,
        old_trace,
        new_trace,
    )


def residual(
    parameter: np.ndarray,
    frozen_coefficient: np.ndarray,
    frozen_switches: np.ndarray,
    start_c: float,
    gh_order: int,
    band_order: int,
    tail_cutoff_extra: float,
    inner_atom_log_mass: float | None,
):
    law_action, law_log_weight, decoded = build_law(
        parameter,
        frozen_coefficient,
        frozen_switches,
        band_order,
        tail_cutoff_extra,
        inner_atom_log_mass,
    )
    coefficient, switches, old_trace, new_trace = decoded
    sources = []
    actions = []
    for index, row in enumerate(coefficient):
        sources.append(
            0.5 * (switches[index] + switches[index + 1])
            + 0.5 * (switches[index + 1] - switches[index]) * LOBATTO
        )
        actions.append(np.polynomial.chebyshev.chebval(LOBATTO, row))
    sources = np.concatenate(sources)
    actions = np.concatenate(actions)
    gap_rule, gap_weight = np.polynomial.legendre.leggauss(16)
    gaps = [
        0.5 * (old_trace[index] + new_trace[index])
        + 0.5 * (new_trace[index] - old_trace[index]) * gap_rule
        for index in range(1, 3)
    ]
    evaluation = np.r_[actions, new_trace[-1], *gaps]
    returned = inverse_field_fixed(
        law_action, law_log_weight, evaluation, gh_order
    )
    offset = len(sources) + 1
    area = np.array(
        [
            0.5
            * np.dot(
                gap_weight,
                returned[
                    offset + index * len(gap_rule) :
                    offset + (index + 1) * len(gap_rule)
                ]
                - switches[index + 1],
            )
            for index in range(2)
        ]
    )
    shape_count = len(sources)
    return np.r_[
        returned[1:shape_count] - sources[1:shape_count],
        returned[shape_count] - switches[-1],
        area,
        np.polynomial.chebyshev.chebval(-1.0, coefficient[0]) - start_c,
    ]


def dense_audit(
    state: TailState,
    gh_order: int,
    band_order: int,
    tail_cutoff_extra: float,
    inner_atom_log_mass: float | None,
) -> tuple[float, float]:
    # Audit only the outermost two bands, rebuilt as a window without solving.
    frozen_coef = state.coefficient[:-2]
    frozen_switches = state.switches[: len(frozen_coef) + 1]
    window_coef = state.coefficient[-2:]
    window_switches = state.switches[-3:]
    parameter = encode_window(window_coef, window_switches, state.final_c)
    law_action, law_log_weight, _ = build_law(
        parameter,
        frozen_coef,
        frozen_switches,
        band_order,
        tail_cutoff_extra,
        inner_atom_log_mass,
    )
    rule = np.cos(math.pi * (np.arange(33) + 0.5) / 33.0)
    source_parts = []
    action_parts = []
    derivative_min = math.inf
    for index, row in enumerate(window_coef):
        left, right = window_switches[index], window_switches[index + 1]
        source_parts.append(0.5 * (left + right) + 0.5 * (right - left) * rule)
        action_parts.append(np.polynomial.chebyshev.chebval(rule, row))
        derivative = (
            np.polynomial.chebyshev.chebval(
                np.linspace(-1.0, 1.0, 501),
                np.polynomial.chebyshev.chebder(row),
            )
            * 2.0
            / (right - left)
        )
        derivative_min = min(derivative_min, float(np.min(derivative)))
    source = np.concatenate(source_parts)
    action = np.concatenate(action_parts)
    returned = inverse_field_fixed(law_action, law_log_weight, action, gh_order)
    return float(np.max(np.abs(returned - source))), derivative_min


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--additional", type=int, default=16)
    parser.add_argument("--gh-order", type=int, default=120)
    parser.add_argument("--audit-gh-order", type=int, default=240)
    parser.add_argument("--band-order", type=int, default=24)
    parser.add_argument("--maxfev", type=int, default=100)
    parser.add_argument("--tail-extra", type=float, default=80.0)
    parser.add_argument(
        "--inner-atom-log-mass",
        type=float,
        default=None,
        help="optional synthetic omitted-core log mass",
    )
    args = parser.parse_args()

    coefficient, switches, final_c = decode_count6()
    state = TailState(coefficient, switches, final_c)
    print("NON-CERTIFIED SELF-CONTAINED COUNT-6 OUTWARD CONTINUATION")
    print(
        f"constants q={QSTAR:.17g} s={SSTAR:.17g} ell={ELLSTAR:.17g} "
        f"tail_slope={TAIL_SLOPE:.17g}"
    )
    print(
        f"recovered bands=6 A={state.switches[-1]:.12g} "
        f"C={state.final_c:.12g}"
    )

    for step in range(args.additional):
        variable_coef, variable_switches, seed_c = append_seed(
            state.coefficient, state.switches, state.final_c
        )
        frozen_coef = state.coefficient[:-1].copy()
        frozen_switches = state.switches[: len(frozen_coef) + 1].copy()
        start_c = float(
            np.polynomial.chebyshev.chebval(-1.0, variable_coef[0])
        )
        initial = encode_window(variable_coef, variable_switches, seed_c)
        function = lambda p: residual(
            p,
            frozen_coef,
            frozen_switches,
            start_c,
            args.gh_order,
            args.band_order,
            args.tail_extra,
            args.inner_atom_log_mass,
        )
        initial_norm = float(np.max(np.abs(function(initial))))
        solution = root(
            function,
            initial,
            method="hybr",
            options={"xtol": 1.0e-9, "maxfev": args.maxfev},
        )
        final_norm = float(np.max(np.abs(function(solution.x))))
        decoded = decode_window(solution.x, float(frozen_switches[-1]))
        variable_coef, variable_switches, _, new_trace = decoded
        state = TailState(
            np.vstack([frozen_coef, variable_coef]),
            np.r_[frozen_switches, variable_switches[1:]],
            float(new_trace[-1]),
        )
        dense, derivative_min = dense_audit(
            state,
            args.audit_gh_order,
            max(args.band_order, 30),
            args.tail_extra,
            args.inner_atom_log_mass,
        )
        previous_c = float(
            np.polynomial.chebyshev.chebval(-1.0, state.coefficient[-1])
        )
        print(
            f"step={step+1} bands={len(state.coefficient)} "
            f"success={solution.success} nfev={solution.nfev} "
            f"initial={initial_norm:.6g} projected={final_norm:.6g} "
            f"dense={dense:.6g} A={state.switches[-1]:.12g} "
            f"C={state.final_c:.12g} "
            f"Cratio={state.final_c/previous_c:.9g} "
            f"AoverC={state.switches[-1]/state.final_c:.9g} "
            f"min_derivative={derivative_min:.6g}",
            flush=True,
        )
        if (
            not np.all(np.isfinite(solution.x))
            or final_norm > 1.0e-3
            or derivative_min <= 0.0
        ):
            print("STOP: discovery acceptance threshold failed")
            break

    print("FINAL_SWITCHES " + " ".join(f"{x:.17g}" for x in state.switches))
    print("FINAL_COEFFICIENTS")
    for row in state.coefficient:
        print(" ".join(f"{x:.17g}" for x in row))
    print(f"FINAL_C {state.final_c:.17g}")
    print(
        "STATUS: finite binary64 discovery; omitted-core, quadrature, affine "
        "terminal closure, and interval errors are not certified"
    )


if __name__ == "__main__":
    main()
