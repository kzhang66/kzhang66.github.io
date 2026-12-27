/- AI-assisted. Gaussian risk for continuous linearly bounded receivers. -/
import C3Moment
import C3LinkFloor
open Four Four.Post MeasureTheory ProbabilityTheory Finset
noncomputable section
namespace ContactsV3.Link
set_option maxHeartbeats 1500000

def gaussianRisk (G : ℝ → ℝ) (s : ℝ) : ℝ :=
  ∫ z, (s - G (s + z))^2 ∂gaussianReal 0 1

def expense (G : ℝ → ℝ) (s z : ℝ) := noise z*(s-G (s+z))^2

theorem risk_noise (G : ℝ → ℝ) (s : ℝ) :
    gaussianRisk G s = ∫ z, expense G s z := by
  rw [gaussianRisk, integral_gaussianReal_eq_integral_smul (by norm_num)]
  simp only [← noise_eq,smul_eq_mul,expense]

def budget (C s z : ℝ) := 3*(1+C)^2*((1+s^2)*noise z + z^2*noise z)

theorem budget_int (C s : ℝ) : Integrable (budget C s) :=
  ((noise_int.const_mul (1+s^2)).add (monomial 2)).const_mul (3*(1+C)^2)

theorem budget_sum (C s : ℝ) : (∫ z, budget C s z) = 3*(1+C)^2*(2+s^2) := by
  unfold budget
  rw [integral_const_mul,integral_add (noise_int.const_mul _) (monomial 2),
    integral_const_mul,noise_mass,Quad.momentEven 2 (by decide)]
  simp only [Quad.gauss,Nat.cast_mul,Nat.cast_add,Nat.cast_one,Nat.cast_zero]
  ring

variable {G : ℝ → ℝ} {C : ℝ} (hg : Continuous G) (hl : ∃ C, ∀ y, |G y| ≤ C*(1+|y|))

theorem expense_le (h : ∀ y, |G y| ≤ C*(1+|y|)) (s z : ℝ) :
    expense G s z ≤ budget C s z := by
  have hc : 0 ≤ C := by simpa using (abs_nonneg (G 0)).trans (h 0)
  have ha : |s-G (s+z)| ≤ (1+C)*(1+|s|+|z|) := calc
    _ ≤ |s| + |G (s+z)| := abs_sub _ _
    _ ≤ |s| + C*(1+|s+z|) := add_le_add le_rfl (h _)
    _ ≤ |s| + C*(1+(|s|+|z|)) := by gcongr; exact abs_add_le _ _
    _ ≤ _ := by linarith [abs_nonneg z]
  have hb : (1+|s|+|z|)^2 ≤ 3*(1+s^2+z^2) := by
    nlinarith only [sq_nonneg (1-|s|),sq_nonneg (1-|z|),sq_nonneg (|s|-|z|),sq_abs s,sq_abs z]
  have hh := pow_le_pow_left₀ (abs_nonneg _) ha 2
  rw [sq_abs, mul_pow] at hh
  apply (mul_le_mul_of_nonneg_left (hh.trans (mul_le_mul_of_nonneg_left hb (sq_nonneg _)))
    (noise_pos z).le).trans
  unfold budget
  exact le_of_eq (by ring)

include hg hl in
theorem expense_int (s : ℝ) : Integrable (expense G s) := by
  obtain ⟨C,h⟩ := hl
  apply (budget_int C s).mono'
  · apply Continuous.aestronglyMeasurable
    unfold expense noise
    fun_prop
  · exact .of_forall fun z => by
      rw [Real.norm_eq_abs,abs_of_nonneg (show 0 ≤ expense G s z from
        mul_nonneg (noise_pos z).le (sq_nonneg _))]
      exact expense_le h s z

include hg hl in
theorem regular_gaussian : Regular (gaussianRisk G) := by
  refine ⟨fun _ => integral_nonneg (fun _ => sq_nonneg _),?_,?_⟩
  · unfold gaussianRisk
    apply StronglyMeasurable.measurable
    apply StronglyMeasurable.integral_prod_right
    apply Continuous.stronglyMeasurable
    unfold Function.uncurry
    fun_prop
  · have he := expense_int hg hl
    obtain ⟨C,h⟩ := hl
    refine ⟨6*(1+C)^2,by positivity,fun s => ?_⟩
    rw [risk_noise]
    apply (integral_mono (he s) (budget_int C s) (expense_le h s)).trans
    rw [budget_sum]
    nlinarith only [sq_nonneg ((1+C)*s)]

variable {ι : Type} [Fintype ι] [Nonempty ι] {w : ι → ℝ}
include hg hl in
theorem integral_loss_le (hw : ∀ i, 0 < w i) (u : ι → ℝ) :
    (∫ x, Quad.loss w u x) ≤ ∑ i, w i * gaussianRisk G (u i) := by
  let F := fun i x => w i * expense G (u i) (x-u i)
  have h : ∀ i, Integrable (F i) := fun i =>
    ((expense_int hg hl (u i)).comp_sub_right (u i)).const_mul (w i)
  calc
    _ ≤ ∫ x, ∑ i, F i x := by
      apply integral_mono (err_int hw u) (integrable_finset_sum _ (fun i _ => h i))
      intro x
      apply (optimal hw u x (G x)).trans
      apply le_of_eq
      apply sum_congr rfl
      intro i _
      unfold F expense mass
      rw [add_sub_cancel, sub_sq_comm]
      ring
    _ = _ := by
      rw [integral_finset_sum _ (fun i _ => h i)]
      apply sum_congr rfl
      intro i _
      unfold F
      rw [integral_const_mul,integral_sub_right_eq_self,risk_noise]

end ContactsV3.Link
