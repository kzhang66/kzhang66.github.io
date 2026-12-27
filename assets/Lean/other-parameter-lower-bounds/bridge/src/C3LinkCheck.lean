/- AI-assisted. Check the price reflection on an integer range large
   enough to cover the support and its shifted reflection. -/
import C3LinkAssemble
import SourceWeights
namespace ContactsV3.Link
noncomputable section
set_option maxHeartbeats 600000

def digit (r : ℤ) (f : ℕ → ℕ) (x : ℤ) :=
  if -r ≤ x ∧ x ≤ r then f (x+r).toNat else 0

def symmetric (r k : ℤ) (f g : ℕ → ℕ) : ℕ → Bool
  | 0 => true
  | i+1 => let x := (i:ℤ)-r-1
           symmetric r k f g i && (digit r g (-x-k) == digit r f x)

theorem symm_at {r k : ℤ} {f g : ℕ → ℕ} {n : ℕ} (h : symmetric r k f g n = true)
    {i : ℕ} (hi : i < n) :
    digit r g (-((i:ℤ)-r-1)-k) = digit r f (i-r-1) := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [symmetric,Bool.and_eq_true,beq_iff_eq] at h
    by_cases he : i = n
    · subst i; exact h.2
    exact ih h.1 (by omega)

def micro (r : ℤ) (f : ℕ → ℕ) (x : ℤ) : ℝ :=
  if -r ≤ x ∧ x ≤ r then (f (x+r).toNat:ℝ)/10^6 else 0

theorem micro_eq (r : ℤ) (f : ℕ → ℕ) (x : ℤ) :
    micro r f x = (digit r f x:ℝ)/10^6 := by
  unfold micro digit
  split <;> simp

theorem symmetry {r k : ℤ} {f g : ℕ → ℕ} (hk : k=0 ∨ k=1)
    (h : symmetric r k f g (2*r+3).toNat = true) (x : ℤ) :
    micro r g (-x-k) = micro r f x := by
  rw [micro_eq,micro_eq]
  by_cases hx : -r-1 ≤ x ∧ x ≤ r+1
  · have he := symm_at h (i := (x+r+1).toNat) (by omega)
    rw [show ((x+r+1).toNat:ℤ)-r-1=x by omega] at he
    rw [he]
  · unfold digit
    rw [if_neg (by omega),if_neg (by omega)]
end
end ContactsV3.Link
