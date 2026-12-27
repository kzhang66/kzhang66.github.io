/- AI-assisted. Global regularity of the posterior slope. -/
import C3Fitted
import DensityLimits
namespace ContactsV3.Winner
open Wits.Gaussian MeasureTheory
noncomputable section
variable {k : ℝ} {hk : 0 < k} (w : Winner k hk)

theorem slope_cont : Continuous (deriv w.g) := by
  let μ := X.map w.s
  letI : IsProbabilityMeasure μ := isProbabilityMeasure_map w.ready.sig.aemeasurable
  have hc : Continuous (Z μ) := continuous_iff_continuousAt.mpr
    fun y => (Zderiv μ y).continuousAt
  have hm : Continuous (M μ) := continuous_iff_continuousAt.mpr
    fun y => (Mderiv μ y).continuousAt
  have he : deriv w.g = fun y =>
      (Q μ y - 2*post μ y*M μ y + (post μ y)^2*Z μ y) / Z μ y := by
    rw [w.fitted]
    funext y
    exact (posterior_variance μ y).deriv.trans (by rw [loss_eq])
  rw [he]
  exact (((Q_cont μ).sub ((continuous_const.mul (post_cont μ)).mul hm)).add
    (((post_cont μ).pow 2).mul hc)).div hc (fun y => (Zpos μ y).ne')

theorem slope_bound : ∃ B : ℝ, 0 ≤ B ∧ ∀ y, deriv w.g y ≤ (|y|+B)^2 := by
  letI : IsProbabilityMeasure (X.map w.s) := isProbabilityMeasure_map w.ready.sig.aemeasurable
  have h := (signal_moment sx w.ready).2.1
  rw [w.fitted]
  exact ⟨_,Real.sqrt_nonneg _,fun y => (derivative_bound h y).2⟩
#print axioms slope_cont
#print axioms slope_bound
end
end ContactsV3.Winner
