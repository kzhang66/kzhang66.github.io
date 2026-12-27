/- AI-assisted. A uniform bound for the infimum from a comparison
   at a smaller movement coefficient. No minimizer is required. -/
import LBMoment
import CrossWeight
namespace ContactsV3
open Four MeasureTheory ProbabilityTheory
open scoped ENNReal
noncomputable section
set_option maxHeartbeats 1800000

def power (f : ℝ → ℝ) : ℝ≥0∞ :=
  ∫⁻ p : ℝ × ℝ, ENNReal.ofReal ((f p.1)^2) ∂(gaussianReal 0 25).prod (gaussianReal 0 1)

theorem split (k : ℝ) (f g : ℝ → ℝ) (hf : Measurable f) :
    expected k f g = ENNReal.ofReal (k^2)*power f + expected 0 f g := by
  simp only [expected, loss, zero_pow (by decide : 2 ≠ 0), zero_mul, zero_add,
    ENNReal.ofReal_add (mul_nonneg (sq_nonneg k) (sq_nonneg _)) (sq_nonneg _),
    ENNReal.ofReal_mul (sq_nonneg k)]
  rw [lintegral_add_left (by fun_prop), lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  rfl

theorem pair {k : ℝ} {f g : ℝ → ℝ} (hk : 0 < k) (hf : Measurable f)
    (hg : Measurable g) (fin : expected k f g ≠ ⊤) (a : ℝ) :
    (expected k f g).toReal = k^2*(power f).toReal+(expected 0 f g).toReal ∧
    (optimum a).toReal ≤ a^2*(power f).toReal+(expected 0 f g).toReal := by
  rw [split k f g hf] at fin ⊢
  have hr : expected 0 f g ≠ ⊤ := by intro h; simp [h] at fin
  have hp : power f ≠ ⊤ := by
    intro h
    exact fin (by rw [h, ENNReal.mul_top (ENNReal.ofReal_pos.mpr (sq_pos_of_pos hk)).ne', top_add])
  have ht (x : ℝ) := ENNReal.mul_ne_top (ENNReal.ofReal_ne_top (r := x^2)) hp
  constructor
  · rw [ENNReal.toReal_add (ht k) hr, ENNReal.toReal_mul, ENNReal.toReal_ofReal (sq_nonneg k)]
  · have h := optimum_le a f g hf hg
    rw [split a f g hf] at h
    have hh := ENNReal.toReal_mono (ENNReal.add_ne_top.mpr ⟨ht a,hr⟩) h
    rwa [ENNReal.toReal_add (ht a) hr, ENNReal.toReal_mul, ENNReal.toReal_ofReal (sq_nonneg a)] at hh

theorem uniform {k L B : ℝ} (hL : 0 ≤ L) (hB : L < B)
    (bound : ∀ f g : ℝ → ℝ, Measurable f → Measurable g → expected k f g ≠ ⊤ →
      B ≤ (expected k f g).toReal) : L < (optimum k).toReal := by
  apply real_uniform hL
  refine lt_of_lt_of_le ((ENNReal.ofReal_lt_ofReal_iff (hL.trans_lt hB)).2 hB) ?_
  refine le_iInf fun f => le_iInf fun hf => le_iInf fun g => le_iInf fun hg => ?_
  by_cases ht : expected k f g = ⊤
  · rw [ht]; exact le_top
  exact (ENNReal.ofReal_le_ofReal (bound f g hf hg ht)).trans_eq (ENNReal.ofReal_toReal ht)

theorem contraction {k a u A H B E L z : ℝ}
    (hk : 0 < k) (hu : 0 ≤ u) (hw : u < 1) (hu' : u*k^2 = a^2)
    (hp : 0 < A) (hh : 0 ≤ H) (hz : 0 ≤ z)
    (prev : L ≤ (optimum a).toReal)
    (margin : ((1-u)*A+u*H)*z < (1-u)*(B-E)+H*L)
    (row : ∀ f g : ℝ → ℝ, Measurable f → Measurable g → expected k f g ≠ ⊤ →
      B ≤ A*(expected k f g).toReal-H*(expected 0 f g).toReal+E) :
    z < (optimum k).toReal := by
  have hd : 0 < (1-u)*A+u*H := by have := sub_pos.mpr hw; positivity
  apply uniform hz ((lt_div_iff₀' hd).mpr margin)
  intro f g hf hg fin
  obtain ⟨hj,ha⟩ := pair hk hf hg fin a
  rw [← hu', Projected.other_weight, ← hj] at ha
  rw [div_le_iff₀' hd]
  linarith only [mul_le_mul_of_nonneg_left (prev.trans ha) hh,
    mul_le_mul_of_nonneg_left (row f g hf hg fin) (sub_nonneg.mpr hw.le)]
end
end ContactsV3
