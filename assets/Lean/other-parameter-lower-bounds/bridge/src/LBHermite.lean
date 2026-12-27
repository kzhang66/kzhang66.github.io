/- AI-assisted. Exact cost of the cubic Hermite remainder in the rounding estimate. -/
import LBExpected
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
namespace Four.Post
open MeasureTheory ProbabilityTheory
noncomputable section
set_option maxHeartbeats 1500000
theorem noise_pos (x : ℝ) : 0 < noise x := by unfold noise phi0; positivity
theorem noise_int : Integrable noise := by
  rw [show noise = gaussianPDFReal 0 1 from funext noise_eq]
  exact integrable_gaussianPDFReal _ _
theorem noise_mass : (∫ z, noise z) = 1 := by
  rw [show noise = gaussianPDFReal 0 1 from funext noise_eq]
  exact integral_gaussianPDFReal_eq_one _ (by norm_num)
theorem monomial (n : ℕ) : Integrable (fun z : ℝ => z^n * noise z) := by
  have h := (integrable_rpow_mul_exp_neg_mul_sq (by norm_num : (0:ℝ)<1/2)
    (show (-1:ℝ) < (n:ℝ) by linarith [Nat.cast_nonneg (α := ℝ) n])).const_mul phi0
  simp only [Real.rpow_natCast] at h
  convert h using 1
  ext z
  unfold noise
  rw [show -(z^2)/2 = -(1/2)*z^2 by ring]
  ring

def rem (z : ℝ) := (z^3-3*z)^2 * noise z
theorem rem_int : Integrable rem := by
  convert ((monomial 6).sub ((monomial 4).const_mul 6)).add ((monomial 2).const_mul 9) using 1
  ext z
  simp only [rem, Pi.add_apply, Pi.sub_apply]
  ring
theorem rem_mass : (∫ z, rem z) = 6 := by
  let F := fun z : ℝ => (-z^5+z^3-6*z) * noise z
  have hi : Integrable F := by
    convert ((monomial 5).neg.add (monomial 3)).sub ((monomial 1).const_mul 6) using 1
    ext z
    simp only [F, Pi.add_apply, Pi.sub_apply, Pi.neg_apply]
    ring
  have hd (z : ℝ) : HasDerivAt F (rem z - 6 * noise z) z := by
    have dn : HasDerivAt noise (-z * noise z) z := by
      unfold noise
      convert (((((hasDerivAt_id' z).pow 2).neg.div_const 2).exp).const_mul phi0) using 1
      ring
    convert (((((hasDerivAt_id' z).pow 5).neg.add ((hasDerivAt_id' z).pow 3)).sub
      ((hasDerivAt_id' z).const_mul 6)).mul dn) using 1
    unfold rem
    ring
  have hh := integral_eq_zero_of_hasDerivAt_of_integrable (f' := fun z => rem z - 6*noise z)
    hd (rem_int.sub (noise_int.const_mul 6)) hi
  rw [integral_sub rem_int (noise_int.const_mul 6), integral_const_mul, noise_mass] at hh
  linarith
end
end Four.Post
