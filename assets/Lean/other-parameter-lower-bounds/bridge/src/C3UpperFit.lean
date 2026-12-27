/- AI-assisted. Turn the two product-measure identities of a fitted
   pair into the moment interface used by the translated-grid bound. -/
import C3UpperTotal
namespace ContactsV3.Upper
open MeasureTheory ProbabilityTheory Four.Post PhaseLift
noncomputable section
set_option maxHeartbeats 3200000

abbrev law := src.prod (gaussianReal 0 1)

theorem from_normal {F : ℝ → ℝ} (h : Integrable F (gaussianReal 0 1)) : Good F := by
  rw [gaussianReal_of_var_ne_zero _ (by norm_num : (1:NNReal) ≠ 0),
    integrable_withDensity_iff (measurable_gaussianPDF _ _)
      (Filter.Eventually.of_forall (fun _ => gaussianPDF_lt_top))] at h
  simp_rw [gaussianPDF,ENNReal.toReal_ofReal (gaussianPDFReal_nonneg _ _ _),
    ← Four.noise_eq,mul_comm (F _)] at h
  exact h

theorem growth_int {d : ℝ → ℝ} (hc : Continuous d) (hn : ∀ z, 0 ≤ d z)
    {B : ℝ} (hb : 0 ≤ B) (hg : ∀ y, d y ≤ (|y|+B)^2) (a : ℝ) :
    Good (fun z => d (a+z)) ∧ Good (timesZ2 (fun z => d (a+z))) := by
  let C := 2*(|a|+B)^2
  have hm (z) : d (a+z) ≤ C+2*z^2 := by
    apply (hg _).trans
    have h0 := pow_le_pow_left₀ (show 0 ≤ |a+z|+B by positivity)
      (add_le_add_right (abs_add_le a z) B) 2
    unfold C
    nlinarith only [h0,sq_nonneg (|a|+B-|z|),sq_abs z]
  constructor
  · apply ((noise_int.const_mul C).add ((monomial 2).const_mul 2)).mono'
    · apply Continuous.aestronglyMeasurable;unfold Four.noise;fun_prop
    filter_upwards with z
    simp only [Pi.add_apply,Real.norm_eq_abs,abs_mul,abs_of_pos (noise_pos _),abs_of_nonneg (hn _)]
    linarith only [mul_le_mul_of_nonneg_left (hm z) (noise_pos z).le]
  · apply (((monomial 2).const_mul C).add ((monomial 4).const_mul 2)).mono'
    · apply Continuous.aestronglyMeasurable;unfold timesZ2 Four.noise;fun_prop
    filter_upwards with z
    simp only [timesZ2,Pi.add_apply,Real.norm_eq_abs,abs_mul,abs_of_pos (noise_pos _),
      abs_of_nonneg (hn _),abs_of_nonneg (sq_nonneg z)]
    linarith only [mul_le_mul_of_nonneg_left (hm z) (mul_nonneg (noise_pos z).le (sq_nonneg z))]

theorem fitted {s g d : ℝ → ℝ} {R : ℝ}
    (hd : ∀ y, HasDerivAt g (d y) y ∧ 0 ≤ d y) (hc : Continuous d)
    (hg : ∃ B : ℝ, 0 ≤ B ∧ ∀ y, d y ≤ (|y|+B)^2)
    (hv : Integrable (fun p : ℝ × ℝ => (g (s p.1+p.2)-s p.1)^2) law ∧
      (∫ p : ℝ × ℝ, (g (s p.1+p.2)-s p.1)^2 ∂law) = R)
    (hz : Integrable (fun p : ℝ × ℝ => p.2*(g (s p.1+p.2)-s p.1)) law ∧
      (∫ p : ℝ × ℝ, p.2*(g (s p.1+p.2)-s p.1) ∂law) = R) :
    Moments s g d R := by
  obtain ⟨B,hb,hg⟩ := hg
  have he : ∀ᵐ x ∂src, Site (err g (s x)) (fun z => d (s x+z)) := by
    filter_upwards [hv.1.prod_right_ae] with x hx
    obtain ⟨h1,h2⟩ := growth_int hc (fun z => (hd z).2) hb hg (s x)
    refine ⟨fun z => ?_,by fun_prop,fun z => (hd _).2,from_normal hx,h1,h2⟩
    have h0 := ((hd (s x+z)).1.comp z ((hasDerivAt_id' z).const_add (s x))).sub_const (s x)
    simpa only [Function.comp_def,mul_one] using h0
  let U := fun x => ∫ z, (g (s x+z)-s x)^2 ∂gaussianReal 0 1
  let V := fun x => ∫ z, z*(g (s x+z)-s x) ∂gaussianReal 0 1
  have hu : U =ᵐ[src] (fun x => risk g (s x)) := by
    filter_upwards with x
    unfold U risk
    simp_rw [sub_sq_comm (g _) (s x)]
  have hv' : V =ᵐ[src] (fun x => slope d (s x)) := by
    filter_upwards [he] with x hx
    unfold V
    rw [integral_gaussianReal_eq_integral_smul (by norm_num)]
    simp_rw [smul_eq_mul,← Four.noise_eq]
    exact stein hx.diff hx.cost hx.slope
  refine ⟨he,hv.1.integral_prod_left.congr hu,?_,hz.1.integral_prod_left.congr hv',?_⟩
  · exact (integral_congr_ae hu.symm).trans ((integral_prod _ hv.1).symm.trans hv.2)
  · exact (integral_congr_ae hv'.symm).trans ((integral_prod _ hz.1).symm.trans hz.2)

#print axioms fitted
end
end ContactsV3.Upper
