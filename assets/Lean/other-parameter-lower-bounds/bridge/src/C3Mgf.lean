/- AI-assisted. Tilt a finite mixture about a fixed observation.
The absolute moments obey the product comparison by symmetrization. -/
import C3Leibniz
namespace ContactsV3.Quad
open Finset Real
open scoped ContDiff
noncomputable section
set_option maxHeartbeats 1800000
variable {ι : Type} [Fintype ι] (w u : ι → ℝ)
def mg (n : ℕ) (t : ℝ) := ∑ i, w i*u i^n*exp (u i*t)
def mom (n : ℕ) := ∑ i, w i*|u i|^n

theorem mgJet (n j : ℕ) :
    iteratedDeriv j (mg w u n) = mg w u (n+j) := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [iteratedDeriv_succ,ih,← Nat.add_assoc]
    funext x
    apply HasDerivAt.deriv
    unfold mg
    apply HasDerivAt.sum
    intro i _
    convert (((hasDerivAt_id' x).const_mul (u i)).exp.const_mul (w i*u i^(n+j))) using 1
    rw [pow_succ]
    ring

theorem mgSmooth (n : ℕ) : Smooth (mg w u n) := by
  apply contDiff_of_differentiable_iteratedDeriv
  intro j _
  rw [mgJet]
  unfold mg
  fun_prop

variable {w}
theorem mgBound (hw : ∀ i, 0 ≤ w i) (n j : ℕ) :
    |iteratedDeriv j (mg w u n) 0| ≤ mom w u (n+j) := by
  rw [mgJet]
  unfold mg mom
  apply (abs_sum_le_sum_abs _ _).trans
  exact sum_le_sum fun i _ => by simp [abs_mul,abs_pow,abs_of_nonneg (hw i)]

theorem momNN (hw : ∀ i, 0 ≤ w i) (n : ℕ) : 0 ≤ mom w u n :=
  sum_nonneg fun i _ => mul_nonneg (hw i) (by positivity)

theorem momProduct (hw : ∀ i, 0 ≤ w i) (n m : ℕ) :
    mom w u n * mom w u m ≤ mom w u 0 * mom w u (n+m) := by
  have aux (i j : ι) :
      w i*|u i|^n*(w j*|u j|^m) + w i*|u i|^m*(w j*|u j|^n) ≤
      w i*|u i|^0*(w j*|u j|^(n+m)) + w i*|u i|^(n+m)*(w j*|u j|^0) := by
    have he : 0 ≤ (|u i|^n-|u j|^n)*(|u i|^m-|u j|^m) := by
      rcases le_total |u i| |u j| with h|h
      · exact mul_nonneg_of_nonpos_of_nonpos
          (sub_nonpos.mpr (pow_le_pow_left₀ (abs_nonneg _) h _))
          (sub_nonpos.mpr (pow_le_pow_left₀ (abs_nonneg _) h _))
      · exact mul_nonneg (sub_nonneg.mpr (pow_le_pow_left₀ (abs_nonneg _) h _))
          (sub_nonneg.mpr (pow_le_pow_left₀ (abs_nonneg _) h _))
    simp only [pow_zero,pow_add]
    linarith only [mul_nonneg (mul_nonneg (hw i) (hw j)) he]
  have hh : mom w u n*mom w u m + mom w u m*mom w u n ≤
      mom w u 0*mom w u (n+m) + mom w u (n+m)*mom w u 0 := by
    unfold mom
    simp only [sum_mul_sum,← sum_add_distrib]
    exact sum_le_sum fun i _ => sum_le_sum fun j _ => aux i j
  linarith only [hh]
end
end ContactsV3.Quad
