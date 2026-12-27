/- AI-assisted. The Gaussian row floor for k=3/10, conditional only on
the eight finite integer root inequalities for this parameter. -/
import C3LinkPhysical
import C3RowK3G0P0Match
import C3RowK3G0P14Match
import C3RowK3G0P12Match
import C3RowK3G0PM14Match
import C3RowK3G1P0Match
import C3RowK3G1P14Match
import C3RowK3G1P12Match
import C3RowK3G1PM14Match
open Four.Row ContactsV3.Row ContactK3
noncomputable section
namespace ContactsV3.Link.K3
set_option maxHeartbeats 3000000
set_option maxRecDepth 16384

structure Roots : Prop where
  g0p0 : ∀ xs, Legal C3RowK3G0P0.grid 0 [] xs →
      31537247227 ≤ cost C3RowK3G0P0.grid C3RowK3G0P0.links 0 [] xs
  g0p14 : ∀ xs, Legal C3RowK3G0P14.grid 0 [] xs →
      31548370612 ≤ cost C3RowK3G0P14.grid C3RowK3G0P14.links 0 [] xs
  g0p12 : ∀ xs, Legal C3RowK3G0P12.grid 0 [] xs →
      31561752621 ≤ cost C3RowK3G0P12.grid C3RowK3G0P12.links 0 [] xs
  g0pm14 : ∀ xs, Legal C3RowK3G0PM14.grid 0 [] xs →
      31548318523 ≤ cost C3RowK3G0PM14.grid C3RowK3G0PM14.links 0 [] xs
  g1p0 : ∀ xs, Legal C3RowK3G1P0.grid 0 [] xs →
      31401263104 ≤ cost C3RowK3G1P0.grid C3RowK3G1P0.links 0 [] xs
  g1p14 : ∀ xs, Legal C3RowK3G1P14.grid 0 [] xs →
      31411131861 ≤ cost C3RowK3G1P14.grid C3RowK3G1P14.links 0 [] xs
  g1p12 : ∀ xs, Legal C3RowK3G1P12.grid 0 [] xs →
      31424652922 ≤ cost C3RowK3G1P12.grid C3RowK3G1P12.links 0 [] xs
  g1pm14 : ∀ xs, Legal C3RowK3G1PM14.grid 0 [] xs →
      31410761122 ≤ cost C3RowK3G1PM14.grid C3RowK3G1PM14.links 0 [] xs

theorem from_roots (r : Roots) {G : ℝ → ℝ} (hg : Continuous G)
    (hl : ∃ C, ∀ y, |G y| ≤ C*(1+|y|)) :
    floorRows ≤ average coef dilation stepSize (gaussianRisk G) :=
  floor_bound (regular_gaussian hg hl)
    (C3RowK3G0P0.both r.g0p0
      (direct_quadrature hg hl (fun i hi => (certificates i hi).2.1) sums.1 parameters.1)
      (reflected_quadrature hg hl (fun i hi => (certificates i hi).2.1) sums.1 parameters.1))
    (C3RowK3G0P14.both r.g0p14
      (direct_quadrature hg hl (fun i hi => (certificates i hi).2.1) sums.1 parameters.1)
      (reflected_quadrature hg hl (fun i hi => (certificates i hi).2.1) sums.1 parameters.1))
    (C3RowK3G0P12.both r.g0p12
      (direct_quadrature hg hl (fun i hi => (certificates i hi).2.1) sums.1 parameters.1)
      (reflected_quadrature hg hl (fun i hi => (certificates i hi).2.1) sums.1 parameters.1))
    (C3RowK3G0PM14.both r.g0pm14
      (direct_quadrature hg hl (fun i hi => (certificates i hi).2.1) sums.1 parameters.1)
      (reflected_quadrature hg hl (fun i hi => (certificates i hi).2.1) sums.1 parameters.1))
    (C3RowK3G1P0.both r.g1p0
      (direct_quadrature hg hl (fun i hi => (certificates i hi).2.2) sums.2 parameters.1)
      (reflected_quadrature hg hl (fun i hi => (certificates i hi).2.2) sums.2 parameters.1))
    (C3RowK3G1P14.both r.g1p14
      (direct_quadrature hg hl (fun i hi => (certificates i hi).2.2) sums.2 parameters.1)
      (reflected_quadrature hg hl (fun i hi => (certificates i hi).2.2) sums.2 parameters.1))
    (C3RowK3G1P12.both r.g1p12
      (direct_quadrature hg hl (fun i hi => (certificates i hi).2.2) sums.2 parameters.1)
      (reflected_quadrature hg hl (fun i hi => (certificates i hi).2.2) sums.2 parameters.1))
    (C3RowK3G1PM14.both r.g1pm14
      (direct_quadrature hg hl (fun i hi => (certificates i hi).2.2) sums.2 parameters.1)
      (reflected_quadrature hg hl (fun i hi => (certificates i hi).2.2) sums.2 parameters.1))

#print axioms from_roots
end ContactsV3.Link.K3
