/- AI-assisted. Main squared-error term, using Fubini after the shift of the noise. -/
import AverageKernel
import LBEpsilon
namespace Four.Average
open Real Set Post MeasureTheory
noncomputable section
set_option maxHeartbeats 3000000

abbrev unitMeasure := (volume : Measure ℝ).restrict (Set.Ioc 0 1)
def Bounded (F : ℝ → ℝ) := ∃ C, ∀ z, |F z| ≤ C

theorem noise_times {F : ℝ → ℝ} (hf : Continuous F) (hb : Bounded F) :
    Integrable (fun y => noise y*F y) := by
  obtain ⟨C,hC⟩ := hb
  apply (noise_int.mul_const C).mono'
  · apply Continuous.aestronglyMeasurable
    unfold noise
    fun_prop
  exact Filter.Eventually.of_forall fun y => by
    rw [Real.norm_eq_abs,abs_mul,abs_of_pos (noise_pos _)]
    exact mul_le_mul_of_nonneg_left (hC y) (noise_pos _).le

theorem fubini {h b : ℝ} (hh : 0 < h) (hh' : h ≤ 1/4)
    {F : ℝ → ℝ} (hf : Continuous F) (hb : Bounded F) :
    Integrable (Function.uncurry (fun p y => noise (y-tau h p)*F (y/b))) (unitMeasure.prod volume) := by
  obtain ⟨C,hC⟩ := hb
  have hp : 0 ≤ C := (abs_nonneg _).trans (hC 0)
  have he : Integrable (fun y => noise (y/2)) := by
    simpa only [smul_eq_mul,one_div,div_eq_inv_mul] using
      noise_int.comp_smul (by norm_num : (2:ℝ)⁻¹ ≠ 0)
  apply ((integrable_const (μ := unitMeasure) (exp 1*C)).mul_prod he).mono'
  · apply Continuous.aestronglyMeasurable
    unfold Function.uncurry noise tau
    fun_prop
  have hs : ∀ᵐ x : ℝ × ℝ ∂unitMeasure.prod volume, x.1 ∈ Set.Ioc (0:ℝ) 1 :=
    (Measure.quasiMeasurePreserving_fst (μ := unitMeasure) (ν := volume)).ae
      (ae_restrict_mem measurableSet_Ioc)
  filter_upwards [hs] with x hx
  have hu : |tau h x.1| ≤ 1 := by
    unfold tau
    rw [abs_le]; constructor <;> nlinarith [hx.1,hx.2]
  have ht := pow_le_pow_left₀ (abs_nonneg _) hu 2
  rw [sq_abs] at ht
  have hd : noise (x.2-tau h x.1) ≤ exp 1 * noise (x.2/2) := by
    unfold noise
    rw [mul_left_comm (exp 1),← exp_add]
    apply mul_le_mul_of_nonneg_left _ (by unfold phi0; positivity)
    rw [exp_le_exp]
    nlinarith only [ht,sq_nonneg (x.2-2*tau h x.1),sq_nonneg x.2]
  simp only [Function.uncurry,Real.norm_eq_abs,abs_mul,abs_of_pos (noise_pos _)]
  rw [mul_right_comm (exp 1) C]
  exact mul_le_mul hd (hC _) (abs_nonneg _) (mul_nonneg (exp_pos _).le (noise_pos _).le)

theorem main {K h b c q : ℝ} (ok : Valid K h b c q) (a : ℝ)
    {F : ℝ → ℝ} (hf : Continuous F) (hb : Bounded F) (hn : ∀ y, 0 ≤ F y) :
    avg (fun p => ∫ z, noise z * F ((epsilon h b p a+z)/b)) ≤
      b*m h * ∫ y, noise y * F y := by
  have hp := ok.bpos
  have hd := dither_eq ok.hpos b a (fun u => ∫ z, noise z * F ((u+z)/b))
  have ht (p : ℝ) : (∫ z, noise z * F ((tau h p+z)/b)) =
      ∫ y, noise (y-tau h p)*F (y/b) := by
    conv => rhs; rw [← integral_add_left_eq_self _ (tau h p)]
    simp only [add_sub_cancel_left]
  unfold avg
  rw [hd]
  simp_rw [ht]
  rw [intervalIntegral.integral_of_le zero_le_one]
  have fi := fubini (b := b) ok.hpos ok.hsmall hf hb
  rw [integral_integral_swap fi]
  let g := fun y => m h * (noise (y/b) * F (y/b))
  have hg : Integrable g := by
    have hi := ((noise_times hf hb).comp_smul (inv_ne_zero hp.ne')).const_mul (m h)
    simpa only [g,smul_eq_mul,div_eq_inv_mul] using hi
  apply le_trans (integral_mono fi.integral_prod_right hg ?_)
  · apply le_of_eq
    unfold g
    rw [integral_const_mul]
    have he := Measure.integral_comp_inv_mul_left (fun y => noise y*F y) b
    simp only [abs_of_pos hp,smul_eq_mul,← div_eq_inv_mul] at he
    rw [he]; ring
  intro y
  simp only [Function.uncurry,g]
  rw [integral_mul_const, ← mul_assoc]
  apply mul_le_mul_of_nonneg_right _ (hn _)
  have he := kernel ok (y/b)
  rw [mul_div_cancel₀ _ hp.ne',avg,intervalIntegral.integral_of_le zero_le_one] at he
  exact he
end
end Four.Average
