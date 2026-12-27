/- AI-assisted. Opposite directed fixed-point enclosures for positive exponents. -/
import GaussianGrid
namespace Four.Sample
open Real
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

def upBase (n d : ℕ) := (d*2^depth+n)*scale / (d*2^depth)
def upVal (n d : ℕ) := downSq (upBase n d) depth
def ceiling (n d : ℕ) := scale^2 / negVal n d + 1

theorem upVal_le (n d : ℕ) (hd : 0 < d) : (upVal n d:ℝ)/scale ≤ exp ((n:ℝ)/d) := by
  have hp := posS
  have hd' : (0:ℝ)<d := by exact_mod_cast hd
  let z : ℝ := (n:ℝ) / ((d:ℝ)*2^depth)
  have h : (upBase n d:ℝ)/scale ≤ exp z := by
    unfold upBase
    apply le_trans (div_le_div_of_nonneg_right Nat.cast_div_le hp.le)
    push_cast
    apply le_trans _ (Real.add_one_le_exp z)
    exact le_of_eq (by unfold z; field_simp; ring)
  have e := down_le _ depth _ h
  rw [show (2:ℝ)^depth*z = (n:ℝ)/d by unfold z; field_simp; ring] at e
  exact e

theorem ceiling_ge (n d : ℕ) (hd : 0 < d) (hn : 0 < negVal n d) :
    exp ((n:ℝ)/d) ≤ (ceiling n d:ℝ)/scale := by
  have hp := posS
  have hc : scale^2 < (ceiling n d) * negVal n d := by
    rw [← Nat.div_lt_iff_lt_mul hn]
    exact Nat.lt_succ_self _
  have hc' : (scale:ℝ)^2 < (ceiling n d:ℝ) * negVal n d := by exact_mod_cast hc
  have hm := negVal_le n d hd
  rw [neg_div, Real.exp_neg] at hm
  have ha := mul_le_mul_of_nonneg_left hm (show (0:ℝ) ≤ (ceiling n d:ℝ) by positivity)
  rw [← div_eq_mul_inv, ← mul_div_assoc, div_le_div_iff₀ hp (Real.exp_pos _)] at ha
  rw [le_div_iff₀ hp]
  have he := mul_le_mul_of_nonneg_right hc'.le (Real.exp_pos ((n:ℝ)/d)).le
  apply le_of_mul_le_mul_right _ hp
  linarith only [ha, he]

def sqDist (i j : ℕ) := ((i-j)+(j-i))^2
def num (H i : ℕ) := sqDist i 2 * H^2
def divr : ℕ := 2*30000^2
def lo (H i : ℕ) := upVal (num H i) divr
def hi (H i : ℕ) := ceiling (num H i) divr
def available (H i : ℕ) : Prop := 0 < negVal (num H i) divr
instance (H i : ℕ) : Decidable (available H i) := by unfold available; infer_instance

def E (e t : ℝ) := Real.exp ((t*e)^2/2)

theorem exponent (H i : ℕ) :
    (num H i:ℝ)/divr = (((i:ℝ)-2)*((H:ℝ)/30000))^2/2 := by
  unfold num sqDist divr
  by_cases h : 2 ≤ i
  · rw [Nat.sub_eq_zero_of_le h, add_zero]
    push_cast [Nat.cast_sub h]
    ring
  · have h' : i ≤ 2 := by omega
    rw [Nat.sub_eq_zero_of_le h', zero_add]
    push_cast [Nat.cast_sub h']
    ring

theorem enclose (H i : ℕ) (ok : available H i) :
    (lo H i:ℝ)/scale ≤ E ((H:ℝ)/30000) ((i:ℝ)-2) ∧
      E ((H:ℝ)/30000) ((i:ℝ)-2) ≤ (hi H i:ℝ)/scale := by
  unfold E
  rw [← exponent]
  exact ⟨upVal_le _ _ (by decide),ceiling_ge _ _ (by decide) ok⟩
end
end Four.Sample
