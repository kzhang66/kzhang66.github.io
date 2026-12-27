/- AI-assisted. Convert extended-valued costs to ordinary integrals. -/
import C3Pair
namespace ContactsV3
open Four MeasureTheory ProbabilityTheory
open scoped ENNReal
noncomputable section

def est (f g : ℝ → ℝ) (p : ℝ × ℝ) :=
  (p.1 + f p.1 - g (p.1 + f p.1 + p.2))^2

theorem finitePair {k : ℝ} {f g : ℝ → ℝ} (hk : 0 < k)
    (hf : Measurable f) (hg : Measurable g) (fin : expected k f g ≠ ⊤) :
    Integrable (fun x => (f x)^2) (gaussianReal 0 25) ∧
    Integrable (est f g) ((gaussianReal 0 25).prod (gaussianReal 0 1)) ∧
    (expected k f g).toReal =
      k^2 * (∫ x, (f x)^2 ∂gaussianReal 0 25) +
        ∫ p, est f g p ∂(gaussianReal 0 25).prod (gaussianReal 0 1) := by
  have hh := (pair hk hf hg fin k).1
  rw [split k f g hf] at fin
  have hr : expected 0 f g ≠ ⊤ := by intro h; simp [h] at fin
  have hp : power f ≠ ⊤ := by
    intro h
    exact fin (by rw [h, ENNReal.mul_top (ENNReal.ofReal_pos.mpr (sq_pos_of_pos hk)).ne', top_add])
  have he : expected 0 f g = ∫⁻ p, ENNReal.ofReal (est f g p)
      ∂(gaussianReal 0 25).prod (gaussianReal 0 1) := by simp [expected,loss,est]
  have hw : power f = ∫⁻ x, ENNReal.ofReal ((f x)^2) ∂gaussianReal 0 25 := by
    rw [power, lintegral_prod _ (by fun_prop)]
    simp
  rw [hw] at hp hh
  rw [he] at hr hh
  have hm : Measurable (fun x => (f x)^2) := by fun_prop
  have hn : Measurable (est f g) := by unfold est; fun_prop
  have h1 : Integrable (fun x => (f x)^2) (gaussianReal 0 25) :=
    ⟨hm.aestronglyMeasurable,(hasFiniteIntegral_iff_ofReal (.of_forall fun _ => sq_nonneg _)).mpr
      (lt_top_iff_ne_top.mpr hp)⟩
  have h2 : Integrable (est f g) ((gaussianReal 0 25).prod (gaussianReal 0 1)) :=
    ⟨hn.aestronglyMeasurable,(hasFiniteIntegral_iff_ofReal (.of_forall fun _ => sq_nonneg _)).mpr
      (lt_top_iff_ne_top.mpr hr)⟩
  refine ⟨h1,h2,?_⟩
  rwa [integral_eq_lintegral_of_nonneg_ae (.of_forall fun _ => sq_nonneg _) h1.1,
       integral_eq_lintegral_of_nonneg_ae (f := est f g) (.of_forall fun _ => sq_nonneg _) h2.1]
end
end ContactsV3
