/- AI-assisted. Nonnegative Fubini uses only the Gaussian-weighted
   integrability of the original functions, no uniform bound on the receiver. -/
import C3UpperKernel
namespace ContactsV3.Upper
open MeasureTheory ProbabilityTheory Four.Average Four.Post PhaseLift Real
noncomputable section
set_option maxHeartbeats 3200000
variable {h b : ℝ} {F : ℝ → ℝ}

def Expect (F : ℝ → ℝ) := ∫ z, Four.noise z*F z
def Good (F : ℝ → ℝ) := Integrable (fun z => Four.noise z*F z)
def normal (h b : ℝ) (F : ℝ → ℝ) (p z : ℝ) :=
  Four.noise z*F ((tau h p+z)/b)
def shiftedDensity (h b : ℝ) (F : ℝ → ℝ) (p w : ℝ) :=
  Four.noise (b*w-tau h p)*F w
abbrev joint := unitMeasure.prod (volume : Measure ℝ)

theorem change (hb : 0 < b) (h p : ℝ) (F : ℝ → ℝ) :
    (∫ z, normal h b F p z) = b * ∫ w, shiftedDensity h b F p w := by
  let f := fun x => Four.noise (x-tau h p)* F (x/b)
  have hi := Measure.integral_comp_mul_left f b
  rw [smul_eq_mul,abs_inv,abs_of_pos hb] at hi
  have he : (fun w => f (b*w)) = shiftedDensity h b F p := by
    ext w
    simp only [f,shiftedDensity,mul_div_cancel_left₀ _ hb.ne']
  rw [he] at hi
  rw [hi,← mul_assoc,mul_inv_cancel₀ hb.ne',one_mul,← integral_add_left_eq_self f (tau h p)]
  simp only [f,normal,add_sub_cancel_left]

theorem change_int (hb : 0 < b) (h p : ℝ) (F : ℝ → ℝ)
    (hi : Integrable (shiftedDensity h b F p)) : Integrable (normal h b F p) := by
  have he := (hi.comp_smul (inv_ne_zero hb.ne')).comp_add_left (tau h p)
  unfold normal
  simpa only [smul_eq_mul,shiftedDensity,normal,mul_inv_cancel_left₀ hb.ne',add_sub_cancel_left,
    div_eq_inv_mul] using he

theorem shift_joint (ok : Shape h b) (hf : Continuous F) (hn : ∀ z, 0 ≤ F z) (hi : Good F) :
    Integrable (Function.uncurry (shiftedDensity h b F)) joint ∧
    (∫ w, ∫ p, shiftedDensity h b F p w ∂unitMeasure) ≤ m h * Expect F := by
  have hc : Continuous (Function.uncurry (shiftedDensity h b F)) := by
    unfold Function.uncurry shiftedDensity Four.noise tau; fun_prop
  have hm (z) : (∫ p, shiftedDensity h b F p z ∂unitMeasure) ≤ m h * (Four.noise z*F z) := by
    have hh := upper ok z
    rw [avg,intervalIntegral.integral_of_le zero_le_one] at hh
    unfold shiftedDensity
    rw [integral_mul_const,← mul_assoc]
    exact mul_le_mul_of_nonneg_right hh (hn z)
  have hg (z) : 0 ≤ (∫ p, shiftedDensity h b F p z ∂unitMeasure) :=
    integral_nonneg (fun _ => mul_nonneg (noise_pos _).le (hn z))
  constructor
  · rw [integrable_prod_iff' hc.aestronglyMeasurable]
    constructor
    · filter_upwards with z
      exact (show Continuous (fun p => shiftedDensity h b F p z) by
        unfold shiftedDensity Four.noise tau;fun_prop).integrableOn_Icc.mono_set Set.Ioc_subset_Icc_self
    · have he (p z) : ‖Function.uncurry (shiftedDensity h b F) (p,z)‖ = shiftedDensity h b F p z :=
        (Real.norm_eq_abs _).trans (abs_of_nonneg (mul_nonneg (noise_pos _).le (hn z)))
      simp_rw [he]
      refine (hi.const_mul (m h)).mono' hc.stronglyMeasurable.integral_prod_left'.aestronglyMeasurable ?_
      filter_upwards with z
      rw [Real.norm_eq_abs, abs_of_nonneg (hg z)]
      exact hm z
  · unfold Expect;rw [← integral_const_mul]
    exact integral_mono_of_nonneg (Filter.Eventually.of_forall hg)
      (hi.const_mul _) (Filter.Eventually.of_forall hm)

theorem normal_joint (ok : Shape h b) (hf : Continuous F) (hn : ∀ z, 0 ≤ F z) (hi : Good F) :
    Integrable (Function.uncurry (normal h b F)) joint ∧
    avg (fun p => ∫ z, normal h b F p z) ≤ b*m h*Expect F := by
  obtain ⟨h1,h2⟩ := shift_joint ok hf hn hi
  constructor
  · rw [integrable_prod_iff (show Continuous (Function.uncurry (normal h b F)) by
        unfold Function.uncurry normal Four.noise tau;fun_prop).aestronglyMeasurable]
    constructor
    · filter_upwards [h1.prod_right_ae] with p hp
      exact change_int ok.bpos h p F hp
    · have he (p z) : ‖Function.uncurry (normal h b F) (p,z)‖ = normal h b F p z :=
        (Real.norm_eq_abs _).trans (abs_of_nonneg (mul_nonneg (noise_pos _).le (hn _)))
      simp_rw [he,change ok.bpos]
      exact h1.integral_prod_left.const_mul _
  · unfold avg
    simp_rw [change ok.bpos]
    rw [intervalIntegral.integral_of_le zero_le_one,integral_const_mul,integral_integral_swap h1,mul_assoc]
    exact mul_le_mul_of_nonneg_left h2 ok.bpos.le

theorem bounded_J (ok : Shape h b) (hf : Continuous F) (hn : ∀ z, 0 ≤ F z) (hi : Good F) :
    Integrable (Function.uncurry (fun p w => J h p * shiftedDensity h b F p w)) joint ∧
    Integrable (Function.uncurry (fun p w => J h p * normal h b F p w)) joint := by
  have aux (f : ℝ → ℝ → ℝ) (hc : Continuous (Function.uncurry f))
      (hf : Integrable (Function.uncurry f) joint) :
      Integrable (Function.uncurry (fun p w => J h p * f p w)) joint := by
    apply (hf.norm.const_mul (h^2/8)).mono'
    · exact ((show Continuous (fun z : ℝ × ℝ => J h z.1) by unfold J tau;fun_prop).mul hc).aestronglyMeasurable
    have hs : ∀ᵐ x : ℝ × ℝ ∂joint, x.1 ∈ Set.Ioc (0:ℝ) 1 :=
      (Measure.quasiMeasurePreserving_fst (μ := unitMeasure) (ν := volume)).ae
        (ae_restrict_mem measurableSet_Ioc)
    filter_upwards [hs] with x hx
    simp only [Function.uncurry,norm_mul,Real.norm_eq_abs,abs_of_nonneg (support ok (Set.Ioc_subset_Icc_self hx))]
    exact mul_le_mul_of_nonneg_right (sub_le_self _ (by positivity)) (abs_nonneg _)
  exact ⟨aux _ (by unfold Function.uncurry shiftedDensity Four.noise tau;fun_prop)
    (shift_joint ok hf hn hi).1,aux _ (by unfold Function.uncurry normal Four.noise tau;fun_prop)
    (normal_joint ok hf hn hi).1⟩

theorem lower_conv (ok : Shape h b) (hf : Continuous F) (hn : ∀ z, 0 ≤ F z) (hi : Good F)
    (hi2 : Good (fun z => z^2 * F z)) :
    t h*b*r h*(Expect F-(b^2-1)/2*(rho*Expect (fun z => z^2 * F z))) ≤
      avg (fun p => ∫ z, J h p * normal h b F p z) := by
  have h1 := (bounded_J ok hf hn hi).1
  have he := integral_integral_swap h1
  unfold avg
  simp_rw [integral_const_mul,change ok.bpos, mul_left_comm (J h _) b]
  rw [intervalIntegral.integral_of_le zero_le_one,integral_const_mul]
  simp_rw [integral_const_mul] at he
  rw [he]
  let g := fun z => (t h*r h)*(Four.noise z*F z)-(t h*r h*(b^2-1)/2*rho)*(Four.noise z*(z^2*F z))
  have hg : Integrable g := (hi.const_mul _).sub (hi2.const_mul _)
  have heq : t h*b*r h*(Expect F-(b^2-1)/2*(rho*Expect (fun z => z^2 * F z))) =
      b*∫ z, g z := by
    unfold g Expect
    rw [integral_sub (hi.const_mul _) (hi2.const_mul _),integral_const_mul,integral_const_mul];ring
  rw [heq]
  apply mul_le_mul_of_nonneg_left _ ok.bpos.le
  apply integral_mono hg h1.integral_prod_right
  intro z
  change g z ≤ ∫ p, J h p * shiftedDensity h b F p z ∂unitMeasure
  unfold shiftedDensity
  simp_rw [← mul_assoc (J h _)]
  rw [integral_mul_const]
  have hh := lower ok z
  rw [avg,intervalIntegral.integral_of_le zero_le_one] at hh
  refine le_trans ?_ (mul_le_mul_of_nonneg_right hh (hn z))
  unfold g u
  exact le_of_eq (by ring)
end
end ContactsV3.Upper
