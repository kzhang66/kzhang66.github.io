import Mathlib.Probability.Distributions.Gaussian

/- Kaiqing Zhang · AI-assisted.
   Independent X and Z have variances 25 and 1. The first controller
   applies displacement f(X). The receiver g observes X + f(X) + Z. -/
open MeasureTheory ProbabilityTheory
open scoped ENNReal
namespace WitsBounds

noncomputable def optimum (k : ℝ) : ℝ≥0∞ :=
  ⨅ (f : ℝ → ℝ) (_ : Measurable f) (g : ℝ → ℝ) (_ : Measurable g),
    ∫⁻ p : ℝ × ℝ, ENNReal.ofReal
      (k^2 * (f p.1)^2 + (p.1 + f p.1 - g (p.1 + f p.1 + p.2))^2)
      ∂(gaussianReal 0 25).prod (gaussianReal 0 1)

def above (k b : ℝ) : Prop := ENNReal.ofReal b < optimum k

def AllFive : Prop :=
  above (1/10) 0.0523036481898 ∧
  above (1/5)  0.166922310095540647682618169 ∧
  above (3/10) 0.3127834805198 ∧
  above (4/10) 0.4739682537791 ∧
  above (5/10) 0.6353741076769

end WitsBounds
