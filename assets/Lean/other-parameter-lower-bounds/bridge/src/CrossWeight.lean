/- AI-assisted. Conditional algebraic interface. The inequalities for feasible pairs
   and the three comparisons for actual row costs must be supplied by analysis. -/
import ContactK3
import ContactK4
import ContactK5
namespace CrossWeight

theorem classical_target :
    ContactK3.prior = (0.166922310095540647682618169 : ℝ) := by
  norm_num [ContactK3.prior]

theorem next_targets :
    ContactK4.prior = ContactK3.projectedTarget ∧
    ContactK5.prior = ContactK4.projectedTarget := by
  constructor <;> rfl

theorem ordered_targets {J2 J3 J4 J5 P3 P4 P5 R3 R4 R5 : ℝ}
    (classical_floor : (0.166922310095540647682618169 : ℝ) < J2)
    (j3 : J3 = 9/100 * P3 + R3)
    (j4 : J4 = 16/100 * P4 + R4)
    (j5 : J5 = 25/100 * P5 + R5)
    (prev3 : J2 ≤ 4/100 * P3 + R3)
    (prev4 : J3 ≤ 9/100 * P4 + R4)
    (prev5 : J4 ≤ 16/100 * P5 + R5)
    (row3 : ContactK3.floorRows ≤ ContactK3.mainScale*J3 - ContactK3.penalty*R3 + ContactK3.shiftCost)
    (row4 : ContactK4.floorRows ≤ ContactK4.mainScale*J4 - ContactK4.penalty*R4 + ContactK4.shiftCost)
    (row5 : ContactK5.floorRows ≤ ContactK5.mainScale*J5 - ContactK5.penalty*R5 + ContactK5.shiftCost) :
    ContactK3.projectedTarget < J3 ∧ ContactK4.projectedTarget < J4 ∧
    ContactK5.projectedTarget < J5 := by
  have a3 : ContactK3.projectedTarget < J3 := by
    apply ContactK3.combine _ row3
    rw [classical_target]
    unfold ContactK3.ratio
    linarith only [classical_floor,j3,prev3]
  have a4 : ContactK4.projectedTarget < J4 := by
    apply ContactK4.combine _ row4
    rw [next_targets.1]
    unfold ContactK4.ratio
    linarith only [a3,j4,prev4]
  have a5 : ContactK5.projectedTarget < J5 := by
    apply ContactK5.combine _ row5
    rw [next_targets.2]
    unfold ContactK5.ratio
    linarith only [a4,j5,prev5]
  exact ⟨a3,a4,a5⟩
end CrossWeight
