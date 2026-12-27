/- AI-assisted. Posterior orthogonality gives the exact second score bound hS. -/
import LBPosterior
namespace Four.Post
open MeasureTheory Finset
noncomputable section
set_option maxHeartbeats 2000000
variable {ι : Type} [Fintype ι] [Nonempty ι]
def score (w u : ι → ℝ) (y : ℝ) :=
  ∑ i, mass w u y i * (((y-u i)^3-2*(y-u i))*(mean w u y-u i))
def S (w u : ι → ℝ) := ∫ y, score w u y
def extra (w u : ι → ℝ) (y : ℝ) := ∑ i, w i * rem (y-u i)
def major (w u : ι → ℝ) (q y : ℝ) :=
  (1+q/2)*err w u y (mean w u y) + (1/(2*q))*extra w u y
variable {w : ι → ℝ} (hw : ∀ i, 0 < w i) (u : ι → ℝ)
omit [Nonempty ι] in
theorem extra_int (w : ι → ℝ) : Integrable (extra w u) :=
  integrable_finset_sum _ fun i _ => (rem_int.comp_sub_right (u i)).const_mul (w i)
omit [Nonempty ι] in
theorem extra_mass (w : ι → ℝ) : (∫ y, extra w u y) = (∑ i, w i)*6 := by
  unfold extra
  rw [integral_finset_sum _ (f := fun i y => w i * rem (y-u i))
    (fun i _ => (rem_int.comp_sub_right (u i)).const_mul (w i)), sum_mul]
  simp_rw [integral_const_mul, integral_sub_right_eq_self rem, rem_mass]
include hw
theorem first (y : ℝ) : (∑ i, mass w u y i * ((y-u i)*(mean w u y-u i))) =
    err w u y (mean w u y) := by
  have h := congrArg (fun z => (y-mean w u y)*z) (orthogonal hw u y)
  simp only [mul_sum, mul_zero] at h
  rw [← add_zero (err w u y _), ← h, err, ← sum_add_distrib]
  apply sum_congr rfl
  intro i _
  ring

theorem score_point {q : ℝ} (hq : 0 < q) (y : ℝ) :
    |score w u y| ≤ major w u q y := by
  have hh : |score w u y - err w u y (mean w u y)| ≤
      q/2*err w u y (mean w u y) + 1/(2*q)*extra w u y := by
    conv => lhs; rw [← first hw u y]
    rw [score, ← sum_sub_distrib,err,extra,mul_sum,mul_sum,← sum_add_distrib]
    apply (abs_sum_le_sum_abs _ _).trans
    apply sum_le_sum
    intro i _
    have h0 := mul_le_mul_of_nonneg_left (young_error q (y-u i) (mean w u y-u i) hq)
      (mass_pos hw u y i).le
    have h1 := mul_le_mul_of_nonneg_left (young_error q (y-u i) (-(mean w u y-u i)) hq)
      (mass_pos hw u y i).le
    unfold rem
    rw [show w i * (((y-u i)^3-3*(y-u i))^2 * noise (y-u i)) =
        mass w u y i * ((y-u i)^3-3*(y-u i))^2 by unfold mass; ring]
    simp only [div_eq_mul_inv] at h0 h1 ⊢
    rw [abs_le]
    constructor <;> linarith only [h0,h1]
  have hn := err_nn hw u y (mean w u y)
  unfold major
  rw [abs_le] at hh ⊢
  constructor <;> linarith only [hh.1,hh.2,hn]
theorem score_int : Integrable (score w u) := by
  have hm := mean_cont hw u
  apply (((err_int hw u).const_mul (1+(1:ℝ)/2)).add
    ((extra_int u w).const_mul (1/(2*1:ℝ)))).mono'
  · apply Continuous.aestronglyMeasurable
    unfold score mass noise
    fun_prop
  exact Filter.Eventually.of_forall fun y => by
    rw [Real.norm_eq_abs]
    exact score_point hw u (by norm_num : (0:ℝ)<1) y
theorem hS {q : ℝ} (hq : 0 < q) :
    S w u ≤ (1+q/2)*R w u + 3*(∑ i, w i)/q := by
  have hm : Integrable (major w u q) :=
    ((err_int hw u).const_mul _).add ((extra_int u w).const_mul _)
  have h := integral_mono (score_int hw u) hm
    (fun y => (le_abs_self _).trans (score_point hw u hq y))
  unfold major at h
  rw [integral_add ((err_int hw u).const_mul _) ((extra_int u w).const_mul _),
    integral_const_mul,integral_const_mul,extra_mass] at h
  exact h.trans_eq (by unfold R; ring)
end
end Four.Post
