/- AI-assisted. Exact one-sided Gaussian evaluation using natural numbers. -/
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Data.Real.Pi.Bounds
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.GCongr

namespace Four
open Real
set_option maxHeartbeats 1000000
set_option maxRecDepth 4096

def scale : ℕ := 2^240
def depth : ℕ := 100
theorem posS : (0:ℝ) < scale := by norm_num [scale]
def downSq (v : ℕ) : ℕ → ℕ
  | 0 => v
  | n+1 => let a := downSq v n; a*a / scale

theorem down_le (v n : ℕ) (z : ℝ) (h : (v:ℝ)/scale ≤ exp z) :
    (downSq v n : ℝ)/scale ≤ exp (2^n*z) := by
  induction n with
  | zero => simpa [downSq] using h
  | succ n ih =>
    rw [show (2:ℝ)^(n+1)*z = 2^n*z+2^n*z by ring, exp_add]
    have hp := posS
    rw [downSq]
    refine (div_le_div_of_nonneg_right Nat.cast_div_le hp.le).trans ?_
    rw [Nat.cast_mul, div_div, ← div_mul_div_comm]
    exact mul_self_le_mul_self (by positivity) ih

def negBase (n d : ℕ) := (d*2^depth - n)*scale / (d*2^depth)
def negVal (n d : ℕ) := downSq (negBase n d) depth
theorem negVal_le (n d : ℕ) (hd : 0<d) :
    (negVal n d:ℝ)/scale ≤ exp (-(n:ℝ)/d) := by
  have hp := posS
  have hd' : (0:ℝ)<d := by exact_mod_cast hd
  let z : ℝ := -(n:ℝ) / ((d:ℝ)*2^depth)
  have h : (negBase n d:ℝ)/scale ≤ exp z := by
    unfold negBase
    by_cases hn : n ≤ d*2^depth
    · refine (div_le_div_of_nonneg_right Nat.cast_div_le hp.le).trans ?_
      rw [Nat.cast_mul, Nat.cast_sub hn, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat]
      refine le_trans (le_of_eq ?_) (Real.add_one_le_exp z)
      dsimp [z]
      field_simp
      ring
    · rw [Nat.sub_eq_zero_of_le (by omega), zero_mul, Nat.zero_div, Nat.cast_zero, zero_div]
      exact (Real.exp_pos _).le
  have e := down_le _ depth _ h
  rw [show (2:ℝ)^depth*z = -(n:ℝ)/d by unfold z; field_simp; ring] at e
  exact e

noncomputable def phi0 : ℝ := 1 / √(2*π)
theorem norm_const : 39894228040143267 / (10:ℝ)^17 ≤ phi0 := by
  unfold phi0
  rw [le_div_iff₀ (by positivity)]
  apply le_of_sq_le_sq _ (by norm_num)
  rw [mul_pow, Real.sq_sqrt (by positivity)]
  linarith only [Real.pi_lt_d20]

noncomputable def density5 (x : ℝ) : ℝ := phi0 * exp (-(x^2)/50) / 5

def eval5 (a b : ℕ) : ℕ :=
  (39894228040143267 * negVal (a^2) (50*b^2)) / (5*10^17)

theorem eval5_le (a b : ℕ) (hb : 0 < b) :
    (eval5 a b : ℝ)/scale ≤ density5 ((a:ℝ)/b) := by
  have hp := posS
  have e := negVal_le (a^2) (50*b^2) (by positivity)
  rw [Nat.cast_pow, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat,
    show -(a:ℝ)^2/(50*b^2) = -((a:ℝ)/b)^2/50 by rw [div_pow]; ring] at e
  unfold eval5 density5
  refine (div_le_div_of_nonneg_right Nat.cast_div_le hp.le).trans ?_
  push_cast
  apply le_trans _ (div_le_div_of_nonneg_right
    (mul_le_mul norm_const e (by positivity) (le_trans (by norm_num) norm_const)) (by norm_num : (0:ℝ)≤5))
  exact le_of_eq (by ring)
end Four
