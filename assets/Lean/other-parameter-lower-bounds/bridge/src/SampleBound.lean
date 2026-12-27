/- AI-assisted. Directed bounds for the five-term observation denominator. -/
import SampleExp
namespace Four.Sample
open Real Finset
noncomputable section
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

def den (e t : ℝ) := E e (t-2) - 4*E e (t-1) + 54*E e t - 4*E e (t+1) + E e (t+2)
def sample (e t : ℝ) := 48*phi0*e / den e t

def outer (f : ℕ → ℕ) (i : ℕ) := f i+54*f (i+2)+f (i+4)
def inner (f : ℕ → ℕ) (i : ℕ) := 4*f (i+1)+4*f (i+3)
def check (H i w : ℕ) : Prop :=
  available H i ∧ available H (i+1) ∧ available H (i+2) ∧
  available H (i+3) ∧ available H (i+4) ∧
  inner (hi H) i < outer (lo H) i ∧
  w*10^17*30000*outer (hi H) i ≤
    48*39894228040143267*H*scale*2^72 + w*10^17*30000*inner (lo H) i
instance (H i w : ℕ) : Decidable (check H i w) := by unfold check; infer_instance

theorem sound {H i w : ℕ} (ok : check H i w) :
    0 < den ((H:ℝ)/30000) i ∧ (w:ℝ)/2^72 ≤ sample ((H:ℝ)/30000) i := by
  obtain ⟨a,b,c,d,f,hlo,hhi⟩ := ok
  have ha := enclose H i a
  have hb := enclose H (i+1) b
  have hc := enclose H (i+2) c
  have hd := enclose H (i+3) d
  have hf := enclose H (i+4) f
  let e := (H:ℝ)/30000
  rw [Nat.cast_add,Nat.cast_one,show (i:ℝ)+1-2=i-1 by ring] at hb
  rw [Nat.cast_add,Nat.cast_ofNat,add_sub_cancel_right] at hc
  rw [Nat.cast_add,Nat.cast_ofNat,show (i:ℝ)+3-2=i+1 by ring] at hd
  rw [Nat.cast_add,Nat.cast_ofNat,show (i:ℝ)+4-2=i+2 by ring] at hf
  have hp := posS
  have hl : (inner (hi H) i:ℝ)/scale < (outer (lo H) i:ℝ)/scale :=
    (div_lt_div_iff_of_pos_right hp).mpr (by exact_mod_cast hlo)
  have hden : 0 < den e i := by
    unfold inner outer at hl
    push_cast at hl
    simp only [add_div, mul_div_assoc] at hl
    unfold den e
    linarith only [hl, ha.1,hb.2,hc.1,hd.2,hf.1]
  have hu : den e i ≤ ((outer (hi H) i:ℝ)-inner (lo H) i)/scale := by
    unfold den e inner outer
    push_cast
    simp only [sub_div, add_div, mul_div_assoc]
    linarith only [ha.2,hb.1,hc.2,hd.1,hf.2]
  refine ⟨hden, ?_⟩
  unfold sample
  rw [le_div_iff₀ hden]
  apply le_trans (mul_le_mul_of_nonneg_left hu (by positivity : (0:ℝ) ≤ (w:ℝ)/2^72))
  apply le_trans _ (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left norm_const (by norm_num : (0:ℝ) ≤ 48))
    (by positivity : (0:ℝ) ≤ (H:ℝ)/30000))
  have hh : (w:ℝ)*10^17*30000*outer (hi H) i ≤
      48*39894228040143267*(H:ℝ)*scale*2^72 + (w:ℝ)*10^17*30000*inner (lo H) i := by
    exact_mod_cast hhi
  rw [div_mul_div_comm, ← mul_div_assoc (48:ℝ), div_mul_div_comm,
    div_le_div_iff₀ (by positivity) (by positivity)]
  linarith only [hh]

def verify (H : ℕ) (y : ℕ → ℕ) : ℕ → Bool
  | 0 => true
  | k+1 => verify H y k && decide (check H k (y k))

theorem covers {H m : ℕ} {y : ℕ → ℕ} (ok : verify H y m = true) (i : ℕ) (hi : i ∈ range m) :
    0 < den ((H:ℝ)/30000) i ∧ (y i:ℝ)/2^72 ≤ sample ((H:ℝ)/30000) i := by
  rw [mem_range] at hi
  induction m with
  | zero => omega
  | succ m ih =>
    rw [verify, Bool.and_eq_true, decide_eq_true_eq] at ok
    by_cases he : i = m
    · subst i; exact sound ok.2
    · exact ih ok.1 (by omega)
end
end Four.Sample
