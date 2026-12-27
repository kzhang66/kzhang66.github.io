/- AI-assisted. Uniform bounds for the finite posterior. -/
import LBPosterior
namespace Four.Post
open Finset
noncomputable section
variable {ι : Type} [Fintype ι] [Nonempty ι] {w : ι → ℝ}
theorem mean_bdd (hw : ∀ i, 0 < w i) (u : ι → ℝ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ y, |mean w u y| ≤ C := by
  let C := ∑ i, |u i|
  refine ⟨C,sum_nonneg (fun i _ => abs_nonneg _),fun y => ?_⟩
  have h := total_pos hw u y
  rw [mean,abs_div,abs_of_pos h,div_le_iff₀ h, mul_comm C, sum_mul]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum ?_)
  intro i _
  rw [abs_mul,abs_of_pos (mass_pos hw u y i)]
  exact mul_le_mul_of_nonneg_left (single_le_sum (f := fun j => |u j|)
    (fun j _ => abs_nonneg _) (mem_univ i)) (mass_pos hw u y i).le
end
end Four.Post
