/- AI-assisted. The product-space formulation and the density formulation agree
   even for policies with infinite cost. The decision variables are the movement
   and receiver, each an arbitrary Borel map. -/
import LBModel
namespace Four
open MeasureTheory ProbabilityTheory
open scoped ENNReal
noncomputable section
set_option maxHeartbeats 1000000
def loss (k : ℝ) (f g : ℝ → ℝ) (p : ℝ × ℝ) : ℝ :=
  k^2 * (f p.1)^2 + (p.1 + f p.1 - g (p.1 + f p.1 + p.2))^2
def expected (k : ℝ) (f g : ℝ → ℝ) : ℝ≥0∞ :=
  ∫⁻ p, ENNReal.ofReal (loss k f g p) ∂(gaussianReal 0 25).prod (gaussianReal 0 1)
def optimum (k : ℝ) : ℝ≥0∞ :=
  ⨅ (f : ℝ → ℝ) (_ : Measurable f) (g : ℝ → ℝ) (_ : Measurable g), expected k f g

theorem noise_eq (y : ℝ) : noise y = gaussianPDFReal 0 1 y := by
  simp [noise, phi0, gaussianPDFReal, one_div]
theorem source_eq (x : ℝ) : density x = gaussianPDFReal 0 25 x := by
  rw [density_eq, density5, phi0, gaussianPDFReal, Real.sqrt_mul (by positivity)]
  norm_num [show Real.sqrt 25 = 5 by rw [Real.sqrt_eq_iff_eq_sq] <;> norm_num]
  ring

theorem risk_eq (g : ℝ → ℝ) (hg : Measurable g) (s : ℝ) :
    risk g s = ∫⁻ z, ENNReal.ofReal ((s - g (s+z))^2) ∂gaussianReal 0 1 := by
  have hm : Measurable (fun y => ENNReal.ofReal ((s - g y)^2)) := by fun_prop
  rw [← lintegral_map hm (show Measurable (fun z : ℝ => s + z) by fun_prop), gaussianReal_map_const_add,
    gaussianReal_of_var_ne_zero _ (by norm_num : (1 : NNReal) ≠ 0),
    lintegral_withDensity_eq_lintegral_mul _ (measurable_gaussianPDF _ _) hm]
  apply lintegral_congr
  intro y
  simp only [Pi.mul_apply, gaussianPDF, noise_eq, gaussianPDFReal_sub,
    ENNReal.ofReal_mul (gaussianPDFReal_nonneg _ _ _)]

theorem measurable_risk (g : ℝ → ℝ) (hg : Measurable g) : Measurable (risk g) := by
  simp_rw [show risk g = fun s => ∫⁻ z, ENNReal.ofReal ((s - g (s+z))^2)
    ∂gaussianReal 0 1 from funext (risk_eq g hg)]
  apply Measurable.lintegral_prod_right
  unfold Function.uncurry
  fun_prop

theorem measurable_charge (K : ℝ) (s g : ℝ → ℝ) (hs : Measurable s) (hg : Measurable g) :
    Measurable (charge K s g) := by
  unfold charge
  exact Measurable.add (by fun_prop) ((measurable_risk g hg).comp hs)

theorem expected_eq (k : ℝ) (f g : ℝ → ℝ) (hf : Measurable f) (hg : Measurable g) :
    expected k f g = cost (k^2) (fun x => x + f x) g := by
  have hm : Measurable (fun p => ENNReal.ofReal (loss k f g p)) := by unfold loss; fun_prop
  rw [expected, lintegral_prod _ hm.aemeasurable]
  let s := fun x => x + f x
  have h : ∀ x, (∫⁻ z, ENNReal.ofReal (loss k f g (x,z)) ∂gaussianReal 0 1) =
      charge (k^2) s g x := by
    intro x
    simp only [loss, ENNReal.ofReal_add (mul_nonneg (sq_nonneg k) (sq_nonneg _)) (sq_nonneg _)]
    rw [lintegral_add_left measurable_const, lintegral_const, measure_univ, mul_one,
      charge, risk_eq _ hg]
    simp [s]
  simp_rw [h]
  rw [gaussianReal_of_var_ne_zero _ (by norm_num : (25 : NNReal) ≠ 0),
    lintegral_withDensity_eq_lintegral_mul _ (measurable_gaussianPDF _ _)
      (measurable_charge (k^2) s g (measurable_id.add hf) hg)]
  simp only [cost, source_eq, Pi.mul_apply, gaussianPDF, s]

theorem optimum_le (k : ℝ) (f g : ℝ → ℝ) (hf : Measurable f) (hg : Measurable g) :
    optimum k ≤ expected k f g :=
  iInf_le_of_le f (iInf_le_of_le hf (iInf_le_of_le g (iInf_le _ hg)))

theorem uniform_bound {k B L : ℝ} (hL : 0 ≤ L) (h : L < B)
    (uniform : ∀ s g : ℝ → ℝ, Measurable s → Measurable g →
      cost (k^2) s g ≠ ⊤ → ENNReal.ofReal B ≤ cost (k^2) s g) :
    ENNReal.ofReal L < optimum k := by
  refine lt_of_lt_of_le ((ENNReal.ofReal_lt_ofReal_iff (hL.trans_lt h)).2 h) ?_
  refine le_iInf fun f => le_iInf fun hf => le_iInf fun g => le_iInf fun hg => ?_
  rw [expected_eq k f g hf hg]
  by_cases ht : cost (k^2) (fun x => x + f x) g = ⊤
  · rw [ht]; exact le_top
  exact uniform _ _ (measurable_id.add hf) hg ht
end
end Four
