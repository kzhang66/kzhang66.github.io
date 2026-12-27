/- AI-assisted. Two symmetric tails, three pairs, eight midpoints each. -/
import GaussianGrid
namespace Four
open Finset
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

def step8 (i : ℕ) := 32*(i / 8)+16+2*(i % 8)+1

noncomputable def samples (T : ℝ) : ℝ :=
  ∑ i ∈ range 24, density5 (T + step8 i/8)
noncomputable def rate (K : ℝ) := (3/5)*K / (K+3/10)
noncomputable def tailExpr (K T : ℝ) := rate K / 2 * samples T

def sumN (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => sumN f n + f n
theorem sumN_cast (f : ℕ → ℕ) (n : ℕ) (s : ℝ) :
    (sumN f n:ℝ)/s = ∑ i ∈ range n, (f i:ℝ)/s := by
  induction n with
  | zero => simp [sumN]
  | succ k ih => rw [sumN, Nat.cast_add, add_div, ih, sum_range_succ]

def atMid (a b i : ℕ) := eval5 (8*a + step8 i*b) (8*b)
def acceptedTail (j a b u : ℕ) : Prop :=
  u * (10*(j^2+30)*scale) ≤ 3*j^2 * sumN (atMid a b) 24 * 10^20
instance (j a b u : ℕ) : Decidable (acceptedTail j a b u) := by
  unfold acceptedTail; infer_instance

theorem tail_rule (j a b u : ℕ) (hb : 0 < b) (h : acceptedTail j a b u) :
    (u:ℝ)/10^20 ≤ tailExpr ((j:ℝ)^2/100) ((a:ℝ)/b) := by
  have hp := posS
  have hd : (0:ℝ) < b := by exact_mod_cast hb
  have s : (sumN (atMid a b) 24:ℝ)/scale ≤ samples ((a:ℝ)/b) := by
    rw [sumN_cast, samples]
    apply sum_le_sum
    intro i _
    have e := eval5_le (8*a + step8 i*b) (8*b) (by positivity)
    push_cast at e
    rw [show (8*(a:ℝ) + step8 i*b)/(8*b) = (a:ℝ)/b + step8 i/8 by field_simp; ring] at e
    exact e
  have r : rate ((j:ℝ)^2/100) / 2 = 3*j^2 / (10*((j:ℝ)^2+30)) := by
    unfold rate; field_simp; ring
  rw [tailExpr, r]
  apply le_trans _ (mul_le_mul_of_nonneg_left s (by positivity))
  rw [div_mul_div_comm, div_le_div_iff₀ (by positivity) (by positivity)]
  unfold acceptedTail at h
  exact_mod_cast h
end Four
