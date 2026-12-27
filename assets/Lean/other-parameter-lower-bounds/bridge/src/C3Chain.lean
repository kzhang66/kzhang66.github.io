/- AI-assisted. The row estimates remain explicit analytic obligations. -/
import C3Opt
import C3Classic
import CrossWeight
namespace ContactsV3
open Four
noncomputable section
set_option maxHeartbeats 2600000

theorem previous02 : 0.166922310095540647682618169 <
    (param (2/10) (by norm_num)).optimum := by
  have he : Wits.Gaussian.Reference.classical = param (2/10) (by norm_num) := by
    unfold Wits.Gaussian.Reference.classical param
    congr 1
    norm_num
  rw [← he]
  exact classic02

theorem ordered
    (h3 : ∀ w : Winner (3/10) (by norm_num), ContactK3.floorRows ≤
      ContactK3.mainScale*(9/100*effort w.s+riskTerm w.s w.g) -
        ContactK3.penalty*riskTerm w.s w.g + ContactK3.shiftCost)
    (h4 : ∀ w : Winner (4/10) (by norm_num), ContactK4.floorRows ≤
      ContactK4.mainScale*(16/100*effort w.s+riskTerm w.s w.g) -
        ContactK4.penalty*riskTerm w.s w.g + ContactK4.shiftCost)
    (h5 : ∀ w : Winner (5/10) (by norm_num), ContactK5.floorRows ≤
      ContactK5.mainScale*(25/100*effort w.s+riskTerm w.s w.g) -
        ContactK5.penalty*riskTerm w.s w.g + ContactK5.shiftCost) :
    0.3127834805198 < (optimum (3/10)).toReal ∧
    0.4739682537791 < (optimum (4/10)).toReal ∧
    0.6353741076769 < (optimum (5/10)).toReal := by
  obtain ⟨w3⟩ := existsWinner (show (0:ℝ) < 3/10 by norm_num)
  have e3 := w3.attained
  rw [show (3/10:ℝ)^2 = 9/100 by norm_num] at e3
  have a3 := feasible w3 (show (0:ℝ) < 2/10 by norm_num)
  rw [show (2/10:ℝ)^2 = 4/100 by norm_num] at a3
  have b3 := h3 w3
  rw [← e3] at b3
  obtain ⟨w4⟩ := existsWinner (show (0:ℝ) < 4/10 by norm_num)
  have e4 := w4.attained
  rw [show (4/10:ℝ)^2 = 16/100 by norm_num] at e4
  have a4 := feasible w4 (show (0:ℝ) < 3/10 by norm_num)
  rw [show (3/10:ℝ)^2 = 9/100 by norm_num] at a4
  have b4 := h4 w4
  rw [← e4] at b4
  obtain ⟨w5⟩ := existsWinner (show (0:ℝ) < 5/10 by norm_num)
  have e5 := w5.attained
  rw [show (5/10:ℝ)^2 = 25/100 by norm_num] at e5
  have a5 := feasible w5 (show (0:ℝ) < 4/10 by norm_num)
  rw [show (4/10:ℝ)^2 = 16/100 by norm_num] at a5
  have b5 := h5 w5
  rw [← e5] at b5
  obtain ⟨t3,t4,t5⟩ := CrossWeight.ordered_targets previous02 e3 e4 e5 a3 a4 a5 b3 b4 b5
  refine ⟨?_,?_,?_⟩
  · rw [show (0.3127834805198 : ℝ) = ContactK3.projectedTarget by norm_num [ContactK3.projectedTarget]]
    exact t3.trans_le (original (by norm_num))
  · rw [show (0.4739682537791 : ℝ) = ContactK4.projectedTarget by norm_num [ContactK4.projectedTarget]]
    exact t4.trans_le (original (by norm_num))
  · rw [show (0.6353741076769 : ℝ) = ContactK5.projectedTarget by norm_num [ContactK5.projectedTarget]]
    exact t5.trans_le (original (by norm_num))
#check previous02
#print axioms previous02
#check ordered
#print axioms ordered
end
end ContactsV3
