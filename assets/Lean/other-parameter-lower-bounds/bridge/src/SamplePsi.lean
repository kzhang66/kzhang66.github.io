/- AI-assisted. Identification of the five-term reciprocal-density expression
   and application to every observation slot, including truncated positions. -/
import LBModel
import SampleGrid
import RowHistory
namespace Four.Sample
open Real
noncomputable section
set_option maxHeartbeats 3000000

def Q (x : ℝ) := (noise x)⁻¹
def raw (e x : ℝ) := Q (x-2*e) - 4*Q (x-e) + 54*Q x - 4*Q (x+e) + Q (x+2*e)
def psi (e x : ℝ) := 48 / raw e x

theorem Q_eq (x : ℝ) : Q x = Real.exp (x^2/2) / phi0 := by
  unfold Q noise
  rw [neg_div,Real.exp_neg,mul_inv_rev,inv_inv]
  simp only [div_eq_mul_inv]

theorem Q_pos (x : ℝ) : 0 < Q x := by rw [Q_eq]; unfold phi0; positivity

theorem outer_pair (x e : ℝ) : 4*Q (x+e) ≤ Q (x+2*e)+4*Q x := by
  have hp := Q_pos x
  have he : Q (x+e)^2 ≤ Q (x+2*e)*Q x := by
    simp only [Q_eq, div_pow, sq, div_mul_div_comm, ← Real.exp_add]
    apply div_le_div_of_nonneg_right _ (by unfold phi0; positivity)
    apply Real.exp_le_exp.mpr
    nlinarith only [sq_nonneg e]
  apply le_of_mul_le_mul_right _ hp
  nlinarith only [he, sq_nonneg (Q (x+e)-2*Q x)]

theorem raw_pos (e x : ℝ) : 0 < raw e x := by
  have hn := outer_pair x (-e)
  rw [mul_neg, ← sub_eq_add_neg, ← sub_eq_add_neg] at hn
  unfold raw
  linarith only [hn, outer_pair x e, Q_pos x]

theorem psi_pos (e x : ℝ) : 0 < psi e x := div_pos (by norm_num) (raw_pos _ _)

theorem psi_neg (e x : ℝ) : psi e (-x) = psi e x := by
  have h (y : ℝ) : Q (-y) = Q y := by simp [Q_eq]
  unfold psi raw
  rw [show -x-2*e=-(x+2*e) by ring,show -x-e=-(x+e) by ring,
    show -x+e=-(x-e) by ring,show -x+2*e=-(x-2*e) by ring,h,h,h,h,h]
  congr 1
  ring

theorem identify (e t : ℝ) : sample e t = e * psi e (t*e) := by
  have h : raw e (t*e) = den e t / phi0 := by
    unfold raw den E
    simp only [Q_eq]
    rw [show t*e-2*e=(t-2)*e by ring, show t*e-e=(t-1)*e by ring,
      show t*e+e=(t+1)*e by ring, show t*e+2*e=(t+2)*e by ring]
    ring
  unfold psi sample
  rw [h,div_div_eq_mul_div]
  ring

theorem for_slot {p : Params} {c h : ℝ} (ok : ValidInput p c h) (w : ℕ → ℕ)
    {i : ℕ} (hi : i < p.n) (a j : ℕ) :
    (Row.weight (make p w) i a j:ℝ)/2^56 ≤ (w i:ℝ)/2^72 *
       (h/3 * psi (h/3) (((j:ℝ)-p.rad)*(h/3) - (Row.pos (make p w) i a:ℝ)*h)) := by
  let k := Row.pos (make p w) i a
  let t := j-k*3
  have hh : 0 ≤ h := by rw [ok.width]; positivity
  have hz : 0 ≤ (w i:ℝ)/2^72 *
       (h/3 * psi (h/3) (((j:ℝ)-p.rad)*(h/3) - (k:ℝ)*h)) := by
    exact mul_nonneg (by positivity) (mul_nonneg (by positivity) (psi_pos _ _).le)
  unfold Row.weight
  by_cases h0 : k*3 ≤ j
  · rw [if_pos (show k*(make p w).obs ≤ j from h0)]
    by_cases h1 : t ≤ 2*p.rad
    · have hb := (obs_bound ok w hi h1).2
      rw [identify] at hb
      have he : ((j:ℝ)-p.rad)*(h/3) - (k:ℝ)*h = ((t:ℝ)-p.rad)*(h/3) := by
        unfold t
        rw [Nat.cast_sub h0]
        push_cast
        ring
      rw [he]
      by_cases h2 : p.rad ≤ t
      · rw [show Row.dist t p.rad = t-p.rad by unfold Row.dist; omega,
          Nat.cast_sub h2] at hb
        exact hb
      · have h3 : t ≤ p.rad := by omega
        rw [show Row.dist t p.rad = p.rad-t by unfold Row.dist; omega,
          Nat.cast_sub h3, show ((p.rad:ℝ)-t)*(h/3) = -(((t:ℝ)-p.rad)*(h/3)) by ring,
          psi_neg] at hb
        exact hb
    · have hn : ¬ j-k*(make p w).obs ≤ 2*(make p w).rad := h1
      rw [Row.mass,if_neg hn,Nat.cast_zero,zero_div]
      exact hz
  · rw [if_neg (show ¬ k*(make p w).obs ≤ j from h0),Nat.cast_zero,zero_div]
    exact hz
end
end Four.Sample
