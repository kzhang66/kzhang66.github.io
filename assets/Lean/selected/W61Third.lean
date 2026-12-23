import W61Central
import S61ThirdCost
/-! The third pass of the printed proof of Theorem 6.1, without premises, for every optimal pair:
"After three iterations, each tail costs at least 2.15590e-23", and the last entry of the third row of the table of passes. -/
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Final
open Inward Inward.Jumps Parameters Reference
set_option autoImplicit false
theorem third_pass {S h : ℝ → ℝ}
    (hs : Admissible classical.source S h) (hp : classical.cost S h = classical.optimum) :
    (∀ s, 2.15590e-23 ≤ Third.tailCost S s) ∧ (∀ s, 2.1559030540e-23 ≤ Third.tailCost S s) ∧
    Third.tailCost S true + Third.tailCost S false =
      classical.optimum - Allocation.inside classical TwoPass.D S :=
  ⟨Third.each_tail_costs prior hs hp,Third.third_row_cost prior hs hp,Third.tails_split hs hp⟩
/-- The subtraction printed at the end of the proof: central gain and the two tails give `J(ι) - J* < 9.82e-26`. -/
theorem printed_subtraction {S h : ℝ → ℝ}
    (hs : Admissible classical.source S h) (hp : classical.cost S h = classical.optimum) :
    benchmark - classical.optimum < 4.32162e-23 - 2*2.15590e-23 ∧
    (4.32162e-23 - 2*2.15590e-23 : ℝ) = 9.82e-26 := by
  have a := (central_gain hs hp).1
  have b := (third_pass hs hp).1 true
  have c := (third_pass hs hp).1 false
  have d := (third_pass hs hp).2.2
  have e : Allocation.inside classical TwoPass.D S = Allocation.inside classical (Icc (-49.4) 49.4) S := rfl
  constructor
  · linarith
  · norm_num
#print axioms third_pass
#print axioms printed_subtraction
end Wits.Gaussian.V14.Final
end
