/- AI-assisted. A one-variable Leibniz formula for the finite mixture estimates. -/
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Data.Nat.Choose.Sum
import LBPosterior
namespace ContactsV3.Quad
open Finset
open scoped ContDiff
noncomputable section
set_option maxHeartbeats 2000000
abbrev Smooth (f : ℝ → ℝ) := ContDiff ℝ ∞ f
theorem jet {f : ℝ → ℝ} (hf : Smooth f) (n : ℕ) (x : ℝ) :
    HasDerivAt (iteratedDeriv n f) (iteratedDeriv (n+1) f x) x := by
  rw [iteratedDeriv_succ]
  exact (hf.differentiable_iteratedDeriv n (by exact_mod_cast (show (n : ℕ∞) < ⊤ from ENat.coe_lt_top n)) x).hasDerivAt

theorem pascal (a b : ℕ → ℝ) (n : ℕ) :
    (∑ i ∈ range (n+1), (n.choose i:ℝ)*(a (i+1)*b (n-i) + a i*b (n-i+1))) =
    ∑ i ∈ range (n+2), ((n+1).choose i:ℝ)*(a i*b (n+1-i)) := by
  simp only [mul_add, sum_add_distrib]
  rw [sum_range_succ' (n := n+1) (f := fun i => ((n+1).choose i:ℝ)*(a i*b (n+1-i)))]
  rw [sum_range_succ (n := n) (f := fun i => (n.choose i:ℝ)*(a (i+1)*b (n-i)))]
  rw [sum_range_succ' (n := n) (f := fun i => (n.choose i:ℝ)*(a i*b (n-i+1)))]
  rw [sum_range_succ (n := n) (f := fun i => ((n+1).choose (i+1):ℝ)*(a (i+1)*b (n+1-(i+1))))]
  rw [add_add_add_comm, ← sum_add_distrib, add_assoc]
  congr 1
  · apply sum_congr rfl
    intro i hi
    have hi' := mem_range.mp hi
    rw [Nat.choose_succ_succ, Nat.cast_add, show n-(i+1)+1=n-i by omega, Nat.add_sub_add_right]
    ring
  · simp

theorem leibniz {f g : ℝ → ℝ} (hf : Smooth f) (hg : Smooth g) (n : ℕ) (x : ℝ) :
    iteratedDeriv n (fun t => f t*g t) x =
    ∑ i ∈ range (n+1), (n.choose i:ℝ)*(iteratedDeriv i f x*iteratedDeriv (n-i) g x) := by
  induction n generalizing x with
  | zero => simp
  | succ n ih =>
    rw [iteratedDeriv_succ,funext ih, ← pascal (fun i => iteratedDeriv i f x) (fun i => iteratedDeriv i g x)]
    exact (HasDerivAt.sum (u := range (n+1)) fun i _ =>
      ((jet hf i x).mul (jet hg (n-i) x)).const_mul (n.choose i:ℝ)).deriv
end
end ContactsV3.Quad
