/- AI-assisted. Consequences of the order of the lattice contacts. -/
import GaussianGrid
namespace ContactOrder

theorem no_skip (a : ℕ → ℤ) (w : ℤ) (d : ℕ)
    (hdec : ∀ i < d, a i - 1 ≤ a (i+1)) (hl : w < a 0) (hr : a d < w) :
    ∃ i, 0 < i ∧ i < d ∧ a i = w := by
  induction d with
  | zero => omega
  | succ d ih =>
    have h := hdec d (by omega)
    by_cases h' : a d < w
    · obtain ⟨i, hi, hi', hw⟩ := ih (fun i h => hdec i (by omega)) h'
      exact ⟨i,hi,by omega,hw⟩
    · have hd : 0 < d := by
        by_contra hzero
        have he : d = 0 := by omega
        subst d
        omega
      exact ⟨d,hd,by omega,by omega⟩

theorem order_implies_step (a b : ℤ) (x e h : ℝ) (hh : 0 < h)
    (ho : x+h*(a+e) ≤ x+h+h*(b+e)) : a-1 ≤ b := by
  have ht : (a : ℝ)-1 ≤ (b : ℝ) := by
    apply le_of_mul_le_mul_left _ hh
    linarith only [ho]
  exact_mod_cast ht

theorem translated_risk (s z r : ℝ) : (s-z-(r-z))^2 = (s-r)^2 := by ring
theorem kernel_weight (h s : ℝ) (hh : 0 < h) (hs : |s| ≤ h/2) :
    0 ≤ (h^2/4-s^2)/(2*h) := by
  have h1 := pow_le_pow_left₀ (abs_nonneg _) hs 2
  rw [sq_abs] at h1
  exact div_nonneg (by linarith) (by positivity)
theorem kernel_value (v h : ℝ) (hh : 0 < h) :
    ((h/2)^2/2 - v^2/2)/h = (h^2/4 - v^2)/(2*h) := by
  field_simp
  ring
end ContactOrder
