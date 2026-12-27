/- AI-assisted. The slope of a finite posterior is the conditional variance. -/
import LBMean
namespace Four.Post
open MeasureTheory Finset
noncomputable section
set_option maxHeartbeats 1600000
variable {ι : Type} [Fintype ι] [Nonempty ι] {w : ι → ℝ}
def slope (w u : ι → ℝ) (y : ℝ) :=
  err w u y (mean w u y) / (∑ i, mass w u y i)
theorem nonneg (hw : ∀ i, 0 < w i) (u : ι → ℝ) (y : ℝ) : 0 ≤ slope w u y :=
  div_nonneg (err_nn hw u y _) (total_pos hw u y).le

theorem slope_bdd (hw : ∀ i, 0 < w i) (u : ι → ℝ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ y, slope w u y ≤ C := by
  let C := ∑ i, (0-u i)^2
  refine ⟨C, sum_nonneg (fun i _ => sq_nonneg _), fun y => ?_⟩
  rw [slope,div_le_iff₀ (total_pos hw u y), mul_comm C, sum_mul]
  apply (optimal hw u y 0).trans
  exact sum_le_sum fun i _ => mul_le_mul_of_nonneg_left
    (single_le_sum (f := fun j => (0-u j)^2) (fun j _ => sq_nonneg _) (mem_univ i))
    (mass_pos hw u y i).le

theorem slope_cont (hw : ∀ i, 0 < w i) (u : ι → ℝ) : Continuous (slope w u) := by
  have hm := mean_cont hw u
  unfold slope err mass noise
  exact Continuous.div (by fun_prop) (by fun_prop) (fun y => (total_pos hw u y).ne')

theorem noise_deriv (z : ℝ) : HasDerivAt noise (-z * noise z) z := by
  unfold noise
  convert (((((hasDerivAt_id' z).pow 2).neg.div_const 2).exp).const_mul phi0) using 1
  ring

theorem mean_deriv (hw : ∀ i, 0 < w i) (u : ι → ℝ) (y : ℝ) :
    HasDerivAt (mean w u) (slope w u y) y := by
  let A := ∑ i, mass w u y i
  let B := ∑ i, mass w u y i * u i
  let v i := mass w u y i * (u i - y)
  have hA : 0 < A := total_pos hw u y
  have m (i : ι) : HasDerivAt (fun t => mass w u t i) (v i) y := by
    have hd := ((noise_deriv (y-u i)).comp y ((hasDerivAt_id' y).sub_const (u i))).const_mul (w i)
    convert hd using 1
    unfold v mass
    ring
  have ha : HasDerivAt (fun t => ∑ i, mass w u t i) (∑ i, v i) y :=
    HasDerivAt.sum fun i _ => m i
  have hb : HasDerivAt (fun t => ∑ i, mass w u t i * u i) (∑ i, v i*u i) y :=
    HasDerivAt.sum fun i _ => (m i).mul_const _
  have eq : err w u y (mean w u y) = ∑ i, v i * (u i - mean w u y) := by
    have h := congrArg (fun z => (mean w u y-y)*z) (orthogonal hw u y)
    simp only [mul_sum,mul_zero] at h
    rw [← add_zero (∑ i, v i * _), ← h, ← sum_add_distrib]
    apply sum_congr rfl
    intro i _
    unfold v
    ring
  have h := hb.div ha hA.ne'
  unfold mean
  convert h using 1
  rw [slope, eq]
  simp only [mul_sub,sum_sub_distrib,← sum_mul]
  change ((∑ i, v i * u i) - (∑ i, v i) * (B/A)) / A =
    ((∑ i, v i * u i)*A - B*(∑ i,v i))/A^2
  field_simp
  ring
end
end Four.Post
