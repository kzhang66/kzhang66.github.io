/- AI-assisted. Exact phase arithmetic for signed WITSROW2 displacement fees.
   The phase is encoded by s = 1 + 4 δ. -/
import C3RowFee
namespace ContactsV3.Row
open Four.Row
noncomputable section
set_option maxHeartbeats 2000000

def price (r : ℕ) (p : ℕ → ℕ) (u : ℤ) : ℝ :=
  if -(r:ℤ) ≤ u ∧ u ≤ r then (p (u+r).toNat:ℝ)/10^6 else 0

def deviation (r s a : ℕ) := Four.Row.dist (4*a+s) (4*r+1)

def caps (r s A B : ℕ) (p : ℕ → ℕ) :=
  (List.range (2*r+1)).all (fun a => decide (B*p a ≤ A*deviation r s a ^ 2*10^6))

structure PriceOK (r s A B : ℕ) (p : ℕ → ℕ) (c h δ : ℝ) : Prop where
  pos : 0 < B
  phase : δ = ((s:ℝ)-1)/4
  small : s ≤ 3
  ratio : (A:ℝ)/B = c*h^2/16
  cost_nn : 0 ≤ c
  verified : caps r s A B p = true

variable {r s A B : ℕ} {p : ℕ → ℕ} {c h δ : ℝ}

theorem price_nonneg (r : ℕ) (p : ℕ → ℕ) (j : ℤ) : 0 ≤ price r p j := by
  unfold price;split <;> positivity

theorem dist_cast (i j : ℕ) : (Four.Row.dist i j : ℝ) = |(i:ℝ)-j| := by
  unfold Four.Row.dist
  rcases le_total i j with h|h
  · rw [Nat.sub_eq_zero_of_le h,zero_add,Nat.cast_sub h,abs_of_nonpos (sub_nonpos.mpr (by exact_mod_cast h))]
    ring
  · rw [Nat.sub_eq_zero_of_le h,add_zero,Nat.cast_sub h,abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast h))]

theorem price_at {a : ℕ} (ha : a < 2*r+1) :
    price r p ((a:ℤ)-r) = (p a:ℝ)/10^6 := by
  rw [price,if_pos (by omega),sub_add_cancel, Int.toNat_natCast]

theorem PriceOK.cap (ok : PriceOK r s A B p c h δ) {a : ℕ} (ha : a < 2*r+1) :
    B*p a ≤ A*deviation r s a ^ 2*10^6 :=
  of_decide_eq_true (List.all_eq_true.mp ok.verified a (List.mem_range.mpr ha))

theorem PriceOK.shift (ok : PriceOK r s A B p c h δ) : |δ| ≤ 1/2 := by
  have hs : (s:ℝ) ≤ 3 := by exact_mod_cast ok.small
  rw [ok.phase,abs_le]
  constructor <;> linarith [Nat.cast_nonneg (α:=ℝ) s]

theorem PriceOK.exact (ok : PriceOK r s A B p c h δ) (a : ℕ) :
    (A:ℝ)/B*(deviation r s a:ℝ)^2 =
      c*h^2*((a:ℝ)-r+δ)^2 := by
  rw [ok.ratio,deviation,dist_cast,sq_abs,ok.phase]
  push_cast;ring

theorem PriceOK.bounds (ok : PriceOK r s A B p c h δ) (u : ℤ) :
    0 ≤ price r p u ∧ price r p u ≤ c*h^2*((u:ℝ)+δ)^2 := by
  refine ⟨price_nonneg r p u,?_⟩
  by_cases hu : -(r:ℤ) ≤ u ∧ u ≤ r
  · let a := (u+r).toNat
    have ha : a < 2*r+1 := by unfold a;omega
    have h : (u:ℝ) = (a:ℝ)-r := by exact_mod_cast (show u=(a:ℤ)-r by unfold a;omega)
    have hb : (0:ℝ)<B := by exact_mod_cast ok.pos
    rw [price,if_pos hu,h,← ok.exact]
    have e : (B:ℝ)*p a ≤ (A:ℝ)*(deviation r s a:ℝ)^2*10^6 := by exact_mod_cast ok.cap ha
    change (p a:ℝ)/10^6 ≤ _
    rw [div_mul_eq_mul_div,div_le_div_iff₀ (by positivity) hb]
    linarith only [e]
  · rw [price,if_neg hu]
    have := ok.cost_nn
    positivity
end
end ContactsV3.Row
