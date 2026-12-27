import Statement
import W61Final

/- Kaiqing Zhang · AI-assisted. Only the first inequality of optimum_digits is used. -/
open MeasureTheory ProbabilityTheory Wits.Gaussian Wits.Gaussian.Reference
open scoped ENNReal
set_option maxHeartbeats 3000000

theorem WitsBounds.k2 : WitsBounds.above (1/5) 0.166922310095540647682618169 := by
  have h := Wits.Gaussian.V14.Final.optimum_digits.1
  have pos : 0 < classical.optimum := lt_trans (by norm_num) h
  unfold WitsBounds.above WitsBounds.optimum
  refine lt_of_lt_of_le ((ENNReal.ofReal_lt_ofReal_iff pos).2 h) ?_
  refine le_iInf fun f => le_iInf fun hf => le_iInf fun g => le_iInf fun hg => ?_
  let μ := gaussianReal 0 25
  let ν := (gaussianReal 0 25).prod (gaussianReal 0 1)
  let s := fun x : ℝ => x + f x
  let e := fun p : ℝ × ℝ => (s p.1 - g (s p.1 + p.2))^2
  let a := ∫⁻ x, ENNReal.ofReal ((f x)^2) ∂μ
  let b := ∫⁻ p, ENNReal.ofReal (e p) ∂ν
  have k : 0 < ((1:ℝ)/5)^2 := by norm_num
  have separate : (∫⁻ p : ℝ × ℝ, ENNReal.ofReal ((f p.1)^2) ∂ν) = a := by
    unfold ν a μ
    rw [lintegral_prod _ (by fun_prop)]
    simp
  change ENNReal.ofReal classical.optimum ≤
    ∫⁻ p : ℝ × ℝ, ENNReal.ofReal (((1:ℝ)/5)^2 * (f p.1)^2 + e p) ∂ν
  have ep : ∀ p, 0 ≤ e p := fun _ => sq_nonneg _
  simp only [ENNReal.ofReal_add (mul_nonneg k.le (sq_nonneg _)) (ep _),
    ENNReal.ofReal_mul k.le]
  rw [lintegral_add_left (by fun_prop), lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, separate]
  change ENNReal.ofReal classical.optimum ≤ ENNReal.ofReal (((1:ℝ)/5)^2) * a + b
  by_cases ha : a = ⊤
  · rw [ha, ENNReal.mul_top (ENNReal.ofReal_pos.mpr k).ne', top_add]; exact le_top
  by_cases hb : b = ⊤
  · rw [hb, add_top]; exact le_top
  have hu : Integrable (fun x => (f x)^2) μ :=
    ⟨(by fun_prop : Measurable (fun x => (f x)^2)).aestronglyMeasurable,
      (hasFiniteIntegral_iff_ofReal (.of_forall fun _ => sq_nonneg _)).mpr (lt_top_iff_ne_top.mpr ha)⟩
  have hv : Integrable e ν :=
    ⟨(by unfold e s; fun_prop : Measurable e).aestronglyMeasurable,
      (hasFiniteIntegral_iff_ofReal (.of_forall fun _ => sq_nonneg _)).mpr (lt_top_iff_ne_top.mpr hb)⟩
  have hd : ∀ x, s x - x = f x := fun x => by simp [s]
  have adm : Admissible μ s g :=
    ⟨measurable_id.add hf, hg, by simp_rw [hd]; exact hu, hv⟩
  have src : classical.source = μ := by
    unfold Parameters.source μ
    congr 1
    ext
    norm_num [classical]
  rw [ENNReal.ofReal_le_iff_le_toReal (ENNReal.add_ne_top.mpr
    ⟨ENNReal.mul_ne_top ENNReal.ofReal_ne_top ha,hb⟩),
    ENNReal.toReal_add (ENNReal.mul_ne_top ENNReal.ofReal_ne_top ha) hb,
    ENNReal.toReal_mul, ENNReal.toReal_ofReal k.le, Parameters.optimum, src]
  have lower := cost_lower k adm
  unfold J at lower
  simp_rw [hd] at lower
  change Jstar μ (((1:ℝ)/5)^2) ≤ _ * (∫ x, (f x)^2 ∂μ) + ∫ p, e p ∂ν at lower
  rw [integral_eq_lintegral_of_nonneg_ae (.of_forall fun _ => sq_nonneg _) hu.1,
      integral_eq_lintegral_of_nonneg_ae (f := e) (.of_forall fun _ => sq_nonneg _) hv.1] at lower
  exact lower

