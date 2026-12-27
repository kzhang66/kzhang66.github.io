/- AI-assisted. A variance-sharp moment generating function for uniform dither. -/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Integrals
import RowCost
namespace Four.Average
open Real Set
noncomputable section
set_option maxHeartbeats 2500000

theorem rise {f d : ℝ → ℝ} (hd : ∀ x, HasDerivAt f (d x) x)
    (hn : ∀ x, 0 ≤ x → 0 ≤ d x) {x : ℝ} (hx : 0 ≤ x) : f 0 ≤ f x := by
  have h : MonotoneOn f (Ici (0:ℝ)) :=
    monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici _)
      ((continuous_iff_continuousAt.mpr fun y => (hd y).continuousAt).continuousOn)
      (fun y _ => (hd y).hasDerivWithinAt)
      (fun y hy => hn y (Set.mem_Ici.mp (interior_subset hy)))
  exact h (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr hx) hx

theorem cosh_affine {x : ℝ} (hx : 0 ≤ x) : cosh x-1 ≤ x*sinh x := by
  have h := rise (fun y => ((hasDerivAt_id' y).mul (Real.hasDerivAt_sinh y)).sub
    (Real.hasDerivAt_cosh y)) (fun y hy => by
      linarith only [mul_nonneg hy (cosh_pos y).le]) hx
  simp only [zero_mul,Real.cosh_zero] at h
  linarith

theorem sinh_mid {x : ℝ} (hx : 0 ≤ x) : 2*sinh x ≤ x*(cosh x+1) := by
  have h := rise (fun y => ((hasDerivAt_id' y).mul ((Real.hasDerivAt_cosh y).add_const 1)).sub
    ((Real.hasDerivAt_sinh y).const_mul 2)) (fun y hy => by linarith only [cosh_affine hy]) hx
  simpa [sub_nonneg] using h

theorem gap {x : ℝ} (hx : 0 ≤ x) : cosh x-(x/3)*sinh x ≤ x^2/6+1 := by
  have h := rise (fun y => (((hasDerivAt_id' y).pow 2).div_const 6).sub
    ((Real.hasDerivAt_cosh y).sub (((hasDerivAt_id' y).div_const 3).mul
      (Real.hasDerivAt_sinh y)))) (fun y hy => by
        norm_num
        linarith only [sinh_mid hy]) hx
  norm_num at h
  linarith

theorem sinh_exp {x : ℝ} (hx : 0 ≤ x) : sinh x ≤ x*exp (x^2/6) := by
  have h := rise (fun y => (hasDerivAt_id' y).sub
    ((Real.hasDerivAt_sinh y).mul ((((hasDerivAt_id' y).pow 2).div_const 6).neg.exp)))
    (fun y hy => by
      have ha := mul_le_mul_of_nonneg_right ((gap hy).trans (Real.add_one_le_exp (y^2/6)))
        (exp_pos (-(y^2/6))).le
      rw [← exp_add,add_neg_cancel,exp_zero] at ha
      norm_num
      linarith only [ha]) hx
  simp only [Real.sinh_zero,zero_mul,zero_div,sub_zero,sub_nonneg,Real.exp_neg,← div_eq_mul_inv] at h
  exact (div_le_iff₀ (exp_pos _)).mp h

theorem sinh_quot (x : ℝ) : sinh x / x ≤ exp (x^2/6) := by
  rcases lt_trichotomy x 0 with h|h|h
  · rw [div_le_iff_of_neg h]
    have he := sinh_exp (neg_nonneg.mpr h.le)
    rw [sinh_neg,neg_sq,neg_mul] at he
    linarith
  · rw [h,div_zero]; exact (exp_pos _).le
  · rw [div_le_iff₀ h,mul_comm]
    exact sinh_exp h.le

theorem negative_exp {x : ℝ} (hx : 0 ≤ x) : exp (-x) ≤ 1-x+x^2/2 := by
  have h := rise (fun y => ((((hasDerivAt_id' y).const_sub 1).add
    (((hasDerivAt_id' y).pow 2).div_const 2))).sub (hasDerivAt_id' y).neg.exp)
    (fun y _ => by norm_num; linarith only [Real.add_one_le_exp (-y)]) hx
  norm_num at h
  linarith
end
end Four.Average
