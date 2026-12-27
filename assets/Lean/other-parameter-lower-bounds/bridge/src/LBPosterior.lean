/- AI-assisted. Finite-row posterior projection, including receivers with infinite risk. -/
import LBHermite
import RowCost
namespace Four.Post
open MeasureTheory Finset
open scoped ENNReal
noncomputable section
set_option maxHeartbeats 1600000
variable {ι : Type} [Fintype ι] [Nonempty ι]
def mass (w u : ι → ℝ) (y : ℝ) (i : ι) := w i * noise (y-u i)
def mean (w u : ι → ℝ) (y : ℝ) :=
  (∑ i, mass w u y i * u i) / (∑ i, mass w u y i)
def err (w u : ι → ℝ) (y a : ℝ) := ∑ i, mass w u y i * (a-u i)^2
def R (w u : ι → ℝ) : ℝ := ∫ y, err w u y (mean w u y)
def J (w u : ι → ℝ) (g : ℝ → ℝ) := ∑ i, ENNReal.ofReal (w i) * risk g (u i)
variable {w : ι → ℝ} (hw : ∀ i, 0 < w i) (u : ι → ℝ)
include hw
omit [Fintype ι] [Nonempty ι] in
theorem mass_pos (y : ℝ) (i : ι) : 0 < mass w u y i := mul_pos (hw i) (noise_pos _)
theorem total_pos (y : ℝ) : 0 < ∑ i, mass w u y i :=
  sum_pos (fun i _ => mass_pos hw u y i) univ_nonempty
theorem orthogonal (y : ℝ) :
    ∑ i, mass w u y i * (mean w u y-u i) = 0 := by
  simp only [mul_sub, sum_sub_distrib, ← sum_mul, mean]
  rw [mul_div_cancel₀ _ (total_pos hw u y).ne', sub_self]
theorem pythagoras (y a : ℝ) :
    err w u y a = err w u y (mean w u y) + (∑ i, mass w u y i) * (a-mean w u y)^2 := by
  have h := congrArg (fun z => 2*(a-mean w u y)*z) (orthogonal hw u y)
  simp only [mul_sum, mul_zero] at h
  rw [← add_zero (err w u y (mean w u y) + _), ← h]
  unfold err
  rw [sum_mul, ← sum_add_distrib, ← sum_add_distrib]
  apply sum_congr rfl
  intro i _
  ring
omit [Nonempty ι] in
theorem err_nn (y a : ℝ) : 0 ≤ err w u y a :=
  sum_nonneg fun i _ => mul_nonneg (mass_pos hw u y i).le (sq_nonneg _)
theorem optimal (y a : ℝ) : err w u y (mean w u y) ≤ err w u y a := by
  rw [pythagoras hw u y a]
  exact le_add_of_nonneg_right (mul_nonneg (total_pos hw u y).le (sq_nonneg _))
theorem mean_cont : Continuous (mean w u) := by
  unfold mean
  exact Continuous.div (by unfold mass noise; fun_prop) (by unfold mass noise; fun_prop)
    fun y => (total_pos hw u y).ne'
theorem err_int : Integrable (fun y => err w u y (mean w u y)) := by
  have h : Integrable (fun y => err w u y 0) :=
    integrable_finset_sum _ fun i _ =>
      ((noise_int.comp_sub_right (u i)).const_mul (w i)).mul_const ((0-u i)^2)
  apply h.mono'
  · have hm := mean_cont hw u
    apply Continuous.aestronglyMeasurable
    unfold err mass noise
    fun_prop
  · exact Filter.Eventually.of_forall fun y => by
      rw [Real.norm_eq_abs, abs_of_nonneg (err_nn hw u y _)]
      exact optimal hw u y 0

theorem projected (g : ℝ → ℝ) (hg : Measurable g) :
    ENNReal.ofReal (R w u) ≤ J w u g := by
  have he := ofReal_integral_eq_lintegral_ofReal (err_int hw u)
    (Filter.Eventually.of_forall fun y => err_nn hw u y _)
  unfold R J risk
  rw [he]
  simp_rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  rw [← lintegral_finset_sum _ (f := fun i y => ENNReal.ofReal (w i) *
    ENNReal.ofReal (noise (y-u i) * (u i-g y)^2)) (by intros; unfold noise; fun_prop)]
  apply lintegral_mono
  intro y
  refine (ENNReal.ofReal_le_ofReal (optimal hw u y (g y))).trans ?_
  rw [err, ENNReal.ofReal_sum_of_nonneg (fun i _ =>
    mul_nonneg (mass_pos hw u y i).le (sq_nonneg _))]
  apply sum_le_sum
  intro i _
  rw [mass, mul_assoc, ENNReal.ofReal_mul (hw i).le, sub_sq_comm]
end
end Four.Post
