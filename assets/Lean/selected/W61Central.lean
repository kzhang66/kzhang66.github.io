import W61Final
import S61Central
/-! The two central statements of the printed proof of Theorem 6.1, without premises. -/
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Final
open Inward Inward.Jumps Inward.Jumps.Claims
open Parameters Reference ClassicalBounds ClassicalBounds.Strips Trace Central
open Reach Remote MatrixProof Joint Outer.Debit ClosedGrid Outer.Rows.Thirteen
open Joint.Transfer23 V13.FixedPath SplitTotals Allocation
set_option maxRecDepth 26000
set_option autoImplicit false
theorem central_debit {S h : ℝ → ℝ}
    (hs : Admissible classical.source S h) (hp : classical.cost S h = classical.optimum) :
    ∃ t, (t = S ∨ t = flipLaw S) ∧
      inside classical (Icc (-49.4) 49.4) t = inside classical (Icc (-49.4) 49.4) S ∧
      ∃ T ∈ classical.canonical, t =ᵐ[classical.source] T ∧
      ∃ θ c, Reached T θ c ∧
        (∀ i : Fin 13, ∀ x ∈ Ioc (c i.castSucc) (c i.succ), trialSignal θ c x = nominalPoly θ i x +
          ∑ k : Fin 11, ((atIndex (Arc.liftRows i) k.val:ℝ)/Arc.liftScale)*
            (c (Arc.freeIndex k)-refcut θ (Arc.freeIndex k))) ∧
        CentralDebit t θ c :=
  Claims.central_debit prior hs hp

theorem central_gain {S h : ℝ → ℝ}
    (hs : Admissible classical.source S h) (hp : classical.cost S h = classical.optimum) :
    benchmark-inside classical (Icc (-49.4) 49.4) S < 4.32162e-23 ∧
    benchmark-inside classical (Icc (-49.4) 49.4) S < 4.32139833e-23 ∧
    inside classical (Icc (-49.4) 49.4) S ≤ classical.optimum ∧
    inside classical (Icc (-49.4) 49.4) S = (∫ x in Icc (-49.4:ℝ) 49.4,
      (0.04*(S x-x)^2+R (innerFit classical (Icc (-49.4) 49.4) S) (S x)) ∂classical.source) ∧
    ∀ d, Admissible classical.source S d → inside classical (Icc (-49.4) 49.4) S ≤
      ∫ x in Icc (-49.4:ℝ) 49.4, (0.04*(S x-x)^2+R d (S x)) ∂classical.source :=
  Claims.central_gain prior hs hp

#print axioms Final.central_debit
#print axioms Final.central_gain
end Wits.Gaussian.V14.Final
end
