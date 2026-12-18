"""Step 3: couple the shared inverse-coordinate mode to a shared slope-reweighting layer.

This extends the step-2 family on the extrapolated five-well handoff scaffold.
The new low-dimensional variables are:

- shared multiplicative slope mode for [0,t1] and the well half-slopes,
- optional shared later-well scale to absorb uncertainty in extrapolated later slopes,
- explicit monotonicity checks across *jumps* at thresholds.

The goal is to test the next live hypothesis from the handoff:
small gains may require coupling inverse/free-boundary motion to a tiny slope
reweighting across wells 1--3 (and possibly the later affine scaffold), rather
than either ingredient by itself.
"""

from __future__ import annotations

from dataclasses import asdict, dataclass
from math import exp, inf
from typing import Dict, List, Sequence, Tuple

import numpy as np
from scipy.optimize import minimize

from wits_step1_discontinuous import (
    AffineCell,
    ContinuousCertifier,
    FullPolicy,
    _cell_from_endpoints,
    odd_reflect_positive_cells,
)
from wits_step2_inverse_shared_mode import (
    ExtrapolatedSlopes,
    HandoffFiveWellGeometry,
    default_extrapolated_slopes,
)

ArrayLike = Sequence[float] | np.ndarray


@dataclass(frozen=True)
class BoundaryState:
    t1: float
    c1: float
    t2: float
    c2: float
    t3: float
    c3: float


@dataclass(frozen=True)
class InverseModeState:
    a_left: float
    b_left: float
    a_right: float
    b_right: float
    rho_inv: float


@dataclass(frozen=True)
class SlopeModeState:
    eta0: float
    eta_left: float
    eta_right: float
    rho_slope: float
    eta_late: float


@dataclass(frozen=True)
class RawState:
    boundaries: BoundaryState
    inverse_mode: InverseModeState
    slope_mode: SlopeModeState


@dataclass(frozen=True)
class SolveSummary:
    baseline_cost: float
    search_cost: float
    certified_cost: float
    delta_vs_baseline: float
    raw: Tuple[float, ...]


class SharedInverseSlopeFiveWellFamily:
    """Step-3 low-dimensional family.

    Raw coordinates are:
    - z[0:6]: log-scales for t1 and the five positive x-gaps up to c3,
    - z[6:10]: shared inverse-mode coefficients (left/right, 2 basis functions each),
    - z[10]: logistic raw variable for rho_inv in (0, 1),
    - z[11]: eta0, multiplicative log-scale for the initial slope on [0,t1],
    - z[12]: eta_left, shared left-half log-scale amplitude,
    - z[13]: eta_right, shared right-half log-scale amplitude,
    - z[14]: logistic raw variable for rho_slope in (0, 1),
    - z[15]: eta_late, extra multiplicative log-scale for extrapolated later slopes.
    """

    def __init__(
        self,
        geometry: HandoffFiveWellGeometry | None = None,
        later_slopes: ExtrapolatedSlopes | None = None,
        *,
        search_certifier: ContinuousCertifier | None = None,
        final_certifier: ContinuousCertifier | None = None,
    ) -> None:
        self.geometry = geometry or HandoffFiveWellGeometry()
        self.later_slopes = later_slopes or default_extrapolated_slopes(self.geometry)
        self.search_certifier = search_certifier or ContinuousCertifier(
            quad_epsabs=1e-9,
            quad_epsrel=1e-8,
            quad_limit=180,
        )
        self.final_certifier = final_certifier or ContinuousCertifier()
        self._base_gaps = self.geometry.base_gap_vector()

    @staticmethod
    def raw0() -> np.ndarray:
        return np.zeros(16, dtype=float)

    @staticmethod
    def _sigmoid(x: float) -> float:
        return 1.0 / (1.0 + exp(-x))

    @staticmethod
    def _inverse_segment_shares(a: float, b: float) -> np.ndarray:
        psi1 = np.array([-1.0, 0.0, 1.0], dtype=float)
        psi2 = np.array([1.0, -2.0, 1.0], dtype=float)
        z = a * psi1 + b * psi2
        z -= np.max(z)
        w = np.exp(z)
        return w / np.sum(w)

    @staticmethod
    def _cells_from_inverse_block(
        x0: float,
        x1: float,
        y0: float,
        y1: float,
        shares: np.ndarray,
        *,
        name: str,
    ) -> List[AffineCell]:
        y_knots = np.array([y0, y0 + (y1 - y0) / 3.0, y0 + 2.0 * (y1 - y0) / 3.0, y1], dtype=float)
        x_knots = x0 + (x1 - x0) * np.concatenate(([0.0], np.cumsum(shares)))
        x_knots[-1] = x1
        out: List[AffineCell] = []
        for i in range(3):
            out.append(
                _cell_from_endpoints(
                    float(x_knots[i]),
                    float(x_knots[i + 1]),
                    float(y_knots[i]),
                    float(y_knots[i + 1]),
                    f"{name}:inv{i+1}",
                )
            )
        return out

    def raw_to_state(self, raw: ArrayLike) -> RawState:
        raw = np.asarray(raw, dtype=float)
        if raw.shape != (16,):
            raise ValueError(f"Expected a raw vector of length 16, received {raw.shape}.")
        scales = np.exp(raw[:6])
        gaps = self._base_gaps * scales
        t1 = float(gaps[0])
        c1 = t1 + float(gaps[1])
        t2 = c1 + float(gaps[2])
        c2 = t2 + float(gaps[3])
        t3 = c2 + float(gaps[4])
        c3 = t3 + float(gaps[5])
        boundaries = BoundaryState(t1=t1, c1=c1, t2=t2, c2=c2, t3=t3, c3=c3)
        inverse_mode = InverseModeState(
            a_left=float(raw[6]),
            b_left=float(raw[7]),
            a_right=float(raw[8]),
            b_right=float(raw[9]),
            rho_inv=float(self._sigmoid(float(raw[10]))),
        )
        slope_mode = SlopeModeState(
            eta0=float(raw[11]),
            eta_left=float(raw[12]),
            eta_right=float(raw[13]),
            rho_slope=float(self._sigmoid(float(raw[14]))),
            eta_late=float(raw[15]),
        )
        return RawState(boundaries=boundaries, inverse_mode=inverse_mode, slope_mode=slope_mode)

    def _scaled_slopes(self, st: RawState) -> Dict[str, float]:
        g = self.geometry
        s = self.later_slopes
        sm = st.slope_mode
        r = sm.rho_slope

        def left_scale(well: int) -> float:
            return exp(sm.eta_left * (r ** (well - 1)))

        def right_scale(well: int) -> float:
            return exp(sm.eta_right * (r ** (well - 1)))

        late_scale = exp(sm.eta_late)
        out = {
            "s0": g.s0 * exp(sm.eta0),
            "sL1": g.sL1 * left_scale(1),
            "sR1": g.sR1 * right_scale(1),
            "sL2": g.sL2 * left_scale(2),
            "sR2": g.sR2 * right_scale(2),
            "sL3": g.sL3 * left_scale(3),
            "sR3": s.sR3 * right_scale(3),
            "sL4": s.sL4 * left_scale(4) * late_scale,
            "sR4": s.sR4 * right_scale(4) * late_scale,
            "sL5": s.sL5 * left_scale(5) * late_scale,
            "sTail": s.sTail * left_scale(5) * late_scale,
        }
        return out

    @staticmethod
    def _check_positive_monotonicity(cells: Sequence[AffineCell]) -> None:
        prev_x1 = 0.0
        prev_y1 = -inf
        for idx, cell in enumerate(cells):
            if idx == 0 and abs(cell.x0) > 1e-10:
                raise ValueError("The first positive cell must start at x=0.")
            if abs(cell.x0 - prev_x1) > 1e-8:
                raise ValueError("Positive cells must tile x contiguously.")
            if cell.slope < -1e-14:
                raise ValueError("All positive cell slopes must be nonnegative.")
            if cell.y0 < prev_y1 - 1e-10:
                raise ValueError("Detected a downward jump between adjacent positive cells.")
            if cell.y1 < cell.y0 - 1e-12:
                raise ValueError("Detected a decreasing cell.")
            prev_x1 = cell.x1
            prev_y1 = cell.y1

    def build_positive_cells(self, raw: ArrayLike) -> List[AffineCell]:
        g = self.geometry
        st = self.raw_to_state(raw)
        b = st.boundaries
        m = st.inverse_mode
        sl = self._scaled_slopes(st)

        pos: List[AffineCell] = []
        pos.append(_cell_from_endpoints(0.0, b.t1, 0.0, sl["s0"] * b.t1, "[0,t1]"))

        selected = [
            ("L1", 1, b.t1, b.c1, b.c1 + sl["sL1"] * (b.t1 - b.c1), b.c1, True),
            ("R1", 1, b.c1, b.t2, b.c1, b.c1 + sl["sR1"] * (b.t2 - b.c1), False),
            ("L2", 2, b.t2, b.c2, b.c2 + sl["sL2"] * (b.t2 - b.c2), b.c2, True),
            ("R2", 2, b.c2, b.t3, b.c2, b.c2 + sl["sR2"] * (b.t3 - b.c2), False),
            ("L3", 3, b.t3, b.c3, b.c3 + sl["sL3"] * (b.t3 - b.c3), b.c3, True),
            ("R3", 3, b.c3, g.t4, b.c3, b.c3 + sl["sR3"] * (g.t4 - b.c3), False),
        ]
        for name, well, x0, x1, y0, y1, is_left in selected:
            amp = m.rho_inv ** (well - 1)
            shares = self._inverse_segment_shares(
                amp * (m.a_left if is_left else m.a_right),
                amp * (m.b_left if is_left else m.b_right),
            )
            pos.extend(self._cells_from_inverse_block(x0, x1, y0, y1, shares, name=name))

        pos.append(_cell_from_endpoints(g.t4, g.c4, g.c4 + sl["sL4"] * (g.t4 - g.c4), g.c4, "L4"))
        pos.append(_cell_from_endpoints(g.c4, g.t5, g.c4, g.c4 + sl["sR4"] * (g.t5 - g.c4), "R4"))
        pos.append(_cell_from_endpoints(g.t5, g.c5, g.c5 + sl["sL5"] * (g.t5 - g.c5), g.c5, "L5"))
        pos.append(AffineCell(x0=g.c5, x1=inf, slope=sl["sTail"], intercept=g.c5 - sl["sTail"] * g.c5, name="tail"))
        self._check_positive_monotonicity(pos)
        return pos

    def build_full_policy(self, raw: ArrayLike) -> FullPolicy:
        return FullPolicy(cells=tuple(odd_reflect_positive_cells(self.build_positive_cells(raw))))

    def search_cost(self, raw: ArrayLike) -> float:
        try:
            return self.search_certifier.cost(self.build_full_policy(raw).cells)
        except Exception:
            return 1e2

    def certified_cost(self, raw: ArrayLike) -> float:
        return self.final_certifier.cost(self.build_full_policy(raw).cells)

    def default_bounds(self) -> List[Tuple[float, float]]:
        return [(-0.05, 0.05)] * 6 + [(-1.25, 1.25)] * 4 + [(-2.0, 5.0)] + [(-0.12, 0.12)] * 3 + [(-2.0, 5.0)] + [(-0.1, 0.1)]

    def solve(self, raw0: ArrayLike | None = None, *, run_powell: bool = True) -> SolveSummary:
        if raw0 is None:
            raw0 = self.raw0()
        raw0 = np.asarray(raw0, dtype=float)
        bounds = self.default_bounds()
        base = self.certified_cost(raw0)

        stage1 = minimize(
            self.search_cost,
            raw0,
            method="L-BFGS-B",
            bounds=bounds,
            options={"maxiter": 120, "ftol": 1e-14, "maxls": 30},
        )
        best_x = np.asarray(stage1.x, dtype=float)
        if run_powell:
            stage2 = minimize(
                self.search_cost,
                best_x,
                method="Powell",
                bounds=bounds,
                options={"maxiter": 8, "maxfev": 600, "xtol": 1e-3, "ftol": 1e-11, "disp": False},
            )
            best_x = np.asarray(stage2.x, dtype=float)
            best_search = float(stage2.fun)
        else:
            best_search = float(stage1.fun)

        best_cert = float(self.certified_cost(best_x))
        return SolveSummary(
            baseline_cost=float(base),
            search_cost=float(best_search),
            certified_cost=best_cert,
            delta_vs_baseline=float(best_cert - base),
            raw=tuple(float(v) for v in best_x),
        )

    def baseline_report(self) -> Dict[str, float | Dict[str, float]]:
        raw0 = self.raw0()
        return {
            "baseline_cost": float(self.certified_cost(raw0)),
            "later_slopes": asdict(self.later_slopes),
        }


__all__ = [
    "BoundaryState",
    "InverseModeState",
    "SlopeModeState",
    "RawState",
    "SolveSummary",
    "SharedInverseSlopeFiveWellFamily",
]
