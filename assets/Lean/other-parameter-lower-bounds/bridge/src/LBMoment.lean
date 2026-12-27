/- AI-assisted. Existence of finite-cost policies and the second moment reduction. -/
import LBExpected
namespace Four
open MeasureTheory ProbabilityTheory
open scoped ENNReal
noncomputable section
set_option maxHeartbeats 900000
theorem source_moment :
    (∫⁻ x, ENNReal.ofReal (x^2) ∂gaussianReal 0 25) < ⊤ := by
  rw [gaussianReal_of_var_ne_zero _ (by norm_num : (25 : NNReal) ≠ 0),
    lintegral_withDensity_eq_lintegral_mul _ (measurable_gaussianPDF _ _)
      (show Measurable (fun x : ℝ => ENNReal.ofReal (x^2)) by fun_prop)]
  have hi := integrable_rpow_mul_exp_neg_mul_sq (by norm_num : (0:ℝ) < 1/50)
    (by norm_num : (-1:ℝ) < 2)
  have hh := (hi.const_mul (phi0/5)).lintegral_lt_top
  refine lt_of_eq_of_lt ?_ hh
  apply lintegral_congr
  intro x
  simp only [Pi.mul_apply, gaussianPDF, ← source_eq, density_eq, density5, Real.rpow_two]
  rw [← ENNReal.ofReal_mul (by unfold phi0; positivity)]
  congr 1
  rw [show -(x^2)/50 = -(1/50)*x^2 by ring]
  ring

theorem finite_optimum (k : ℝ) : optimum k < ⊤ := by
  refine lt_of_le_of_lt (optimum_le k (fun x => -x) (fun _ => 0) (by fun_prop)
    measurable_const) ?_
  rw [expected, lintegral_prod _ (by unfold loss; fun_prop)]
  simp only [loss, neg_sq, add_neg_cancel, sub_self, ne_eq, OfNat.ofNat_ne_zero,
    not_false_eq_true, zero_pow, add_zero, lintegral_const, measure_univ, mul_one]
  simp_rw [ENNReal.ofReal_mul (sq_nonneg k)]
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  exact ENNReal.mul_lt_top ENNReal.ofReal_lt_top source_moment

theorem signal_moment {k : ℝ} (hk : 0 < k) (f g : ℝ → ℝ)
    (hf : Measurable f) (hg : Measurable g) (h : expected k f g ≠ ⊤) :
    (∫⁻ x, ENNReal.ofReal ((x + f x)^2) ∂gaussianReal 0 25) < ⊤ := by
  have low : ENNReal.ofReal (k^2) * (∫⁻ x, ENNReal.ofReal ((f x)^2) ∂gaussianReal 0 25)
      ≤ expected k f g := by
    rw [expected, lintegral_prod _ (by unfold loss; fun_prop),
      ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    apply lintegral_mono
    intro x
    dsimp only
    rw [← ENNReal.ofReal_mul (sq_nonneg k)]
    calc
      _ = ∫⁻ _z, ENNReal.ofReal (k^2*(f x)^2) ∂gaussianReal 0 1 := by simp
      _ ≤ _ := lintegral_mono fun z => ENNReal.ofReal_le_ofReal
        (le_add_of_nonneg_right (sq_nonneg _))
  have f_fin : (∫⁻ x, ENNReal.ofReal ((f x)^2) ∂gaussianReal 0 25) < ⊤ := by
    apply lt_top_iff_ne_top.mpr; intro htop
    exact (lt_of_le_of_lt low (lt_top_iff_ne_top.mpr h)).ne
      (ENNReal.mul_eq_top.mpr (Or.inl ⟨(ENNReal.ofReal_pos.mpr (by positivity)).ne',
        htop⟩))
  calc
    _ ≤ ∫⁻ x, ENNReal.ofReal 2 * (ENNReal.ofReal (x^2) + ENNReal.ofReal ((f x)^2))
        ∂gaussianReal 0 25 := by
      apply lintegral_mono
      intro x
      dsimp only
      rw [← ENNReal.ofReal_add (sq_nonneg _) (sq_nonneg _), ← ENNReal.ofReal_mul (by norm_num)]
      exact ENNReal.ofReal_le_ofReal (by nlinarith only [sq_nonneg (x - f x)])
    _ < ⊤ := by
      rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, lintegral_add_left (by fun_prop)]
      exact ENNReal.mul_lt_top ENNReal.ofReal_lt_top (ENNReal.add_lt_top.mpr ⟨source_moment,f_fin⟩)

theorem real_uniform {k L : ℝ} (hL : 0 ≤ L) (h : ENNReal.ofReal L < optimum k) :
    L < (optimum k).toReal := by
  exact lt_of_eq_of_lt (ENNReal.toReal_ofReal hL).symm
    ((ENNReal.toReal_lt_toReal ENNReal.ofReal_ne_top (finite_optimum k).ne).mpr h)
end
end Four
