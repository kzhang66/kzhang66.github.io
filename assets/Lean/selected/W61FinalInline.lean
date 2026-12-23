import W61Final
import CstLocate
import CstDesign
import RcvLink
import RcvTheorem31
/-! The inline statements of the paper that quote Theorem 6.1, WITHOUT premises: the table "Locating the actual classical fit", the reduction by
more than 58 percent, the remark after E.30 and the numbers of section 6.1 and appendix app:check400. -/
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Final
open Wits.Gaussian.V14.Inward Wits.Gaussian.V14.Inward.Jumps
open Parameters Reference
set_option maxHeartbeats 9000000
set_option maxRecDepth 30000
set_option autoImplicit false
set_option Elab.async false

section
open MapTable MapTable.Located
/-- The appendix table "Locating the actual classical fit", four rows. -/
theorem locating : classical.cost I94 (classical.fit I94) - classical.optimum ∈ Ioo 0 9.82e-26 ∧
    classical.cost FitTransfer.curve (classical.fit FitTransfer.curve) - classical.optimum ∈
      Ioo 1.3731e-23 1.5831e-23 ∧
    classical.cost (Affine.signal Affine.S2) (classical.fit (Affine.signal Affine.S2)) - classical.optimum ∈
      Ioo 4.06389231731e-16 4.06389233831e-16 ∧
    classical.cost (Affine.signal S2R) (classical.fit (Affine.signal S2R)) - classical.optimum ∈
      Ioo 1.70001075731e-16 1.70001077831e-16 := by
  obtain ⟨S,h,_,_,b⟩ := Receivers.some_body (Claims.sharp_of_prior prior)
  exact MapTable.Located.locating_table (S:=S) (h:=h) b
/-- The reduction by more than 58 percent. -/
theorem reduction : 0.58 < 1 - (classical.cost (Affine.signal S2R) (classical.fit (Affine.signal S2R)) - classical.optimum)/
      (classical.cost (Affine.signal Affine.S2) (classical.fit (Affine.signal Affine.S2)) - classical.optimum) := by
  obtain ⟨S,h,_,_,b⟩ := Receivers.some_body (Claims.sharp_of_prior prior)
  exact (MapTable.Located.table_intervals (S:=S) (h:=h) b).2.2
end
/-- The remark after E.30, for any output of Theorem th:onepair. -/
theorem selected {p : Parameters} {s : ℕ → ℝ → ℝ} {L : ℕ → ℚ} {t u : ℝ → ℝ} (hk : p.k = 1/5) (hσ : p.σ = 5)
    (c : Receivers.Run p s L t u) : Receivers.Selected p s L t u :=
  Receivers.selected_of_run (Claims.sharp_of_prior prior) hk hσ c
section
open V11 V13.Discrete Receivers
theorem numbers :
    FineInterval classical.optimum ∧ round (classical.optimum*10^24) = 166922310095540647682618 ∧
    (5.89868e-7 < fittedCost classical s400-classical.optimum ∧
      fittedCost classical s400-classical.optimum < 5.89869e-7) ∧
    (3.70167e-10 < fittedCost classical s16000-classical.optimum ∧
      fittedCost classical s16000-classical.optimum < 3.70168e-10) ∧
    |(fittedCost classical s400-classical.optimum)/(fittedCost classical s16000-classical.optimum)-1594| < 1/2 ∧
    |400^2*(fittedCost classical s400-fittedCost classical Levels.Fresh.fitSignal)-0.09438| < 5e-6 ∧
    |16000^2*(fittedCost classical s16000-fittedCost classical Levels.Fresh.fitSignal)-0.09476| < 5e-6 :=
  numbers_of_sharp (Claims.sharp_of_prior prior)
end
#print axioms locating
#print axioms reduction
#print axioms selected
#print axioms numbers
end Wits.Gaussian.V14.Final
end
