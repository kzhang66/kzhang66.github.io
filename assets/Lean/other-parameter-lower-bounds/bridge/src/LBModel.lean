/- AI-assisted. Independent Gaussian source and noise, with nonnegative extended costs. -/
import GaussianGrid
import Mathlib.Probability.Distributions.Gaussian
import Mathlib.MeasureTheory.Integral.Prod
namespace Four
open MeasureTheory
open scoped ENNReal
noncomputable section
def noise (y : ℝ) : ℝ := phi0 * Real.exp (-(y^2)/2)
def density (x : ℝ) : ℝ := noise (x/5) / 5
def risk (g : ℝ → ℝ) (s : ℝ) : ℝ≥0∞ :=
  ∫⁻ y, ENNReal.ofReal (noise (y-s) * (s - g y)^2)
def charge (K : ℝ) (s g : ℝ → ℝ) (x : ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal (K*(s x-x)^2) + risk g (s x)
def cost (K : ℝ) (s g : ℝ → ℝ) : ℝ≥0∞ :=
  ∫⁻ x, ENNReal.ofReal (density x) * charge K s g x
theorem density_eq (x : ℝ) : density x = density5 x := by
  unfold density noise density5
  rw [show -((x/5)^2)/2 = -(x^2)/50 by ring]
end
end Four
