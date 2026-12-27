/- AI-assisted. Form the exact integer Grid consumed by the Bellman checker.
   Each generated fee and mass is bounded pointwise from above by the charge. -/
import SampleBound
import RowProof
namespace Four.Sample
open Finset
noncomputable section
set_option maxHeartbeats 3000000

structure Params where
  n : ℕ
  d : ℕ
  r : ℕ
  rad : ℕ
  limit : ℕ
  H : ℕ
  A : ℕ
  B : ℕ
  y : ℕ → ℕ

structure ValidInput (p : Params) (c h : ℝ) : Prop where
  Bpos : 0 < p.B
  cost : c = (p.A:ℝ)/p.B
  width : h = (p.H:ℝ)/10000
  verified : verify p.H p.y (p.rad+1) = true

def moveInt (p : Params) (w l : ℕ) := w*1000*p.A*p.H^2*l^2/(p.B*2^72)
def obsInt (p : Params) (w l : ℕ) := w*p.y l/2^88

def make (p : Params) (w : ℕ → ℕ) : Row.Grid :=
  ⟨p.n,p.d,p.r,p.rad,p.limit,3,p.H,
    (List.range p.n).map fun i => (List.range (p.r+2)).map (moveInt p (w i)),
    (List.range p.n).map fun i => (List.range (p.rad+1)).map (obsInt p (w i))⟩

theorem mapped {α : Type} (f : ℕ → α) {n i : ℕ} (hi : i < n) (a : α) :
    ((List.range n).map f).getD i a = f i := by
  rw [List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range hi]
  rfl

theorem fee_eq (p : Params) (w : ℕ → ℕ) {i a : ℕ} (hi : i < p.n)
    (ha : a ≤ (make p w).star) :
    Row.fee (make p w) i a = moveInt p (w i) (Row.dist a p.r) := by
  have hl : Row.dist a p.r < p.r+2 := by
    change a ≤ 2*p.r+1 at ha
    unfold Row.dist
    omega
  unfold Row.fee make
  dsimp only
  rw [mapped _ hi, mapped _ hl]

theorem mass_eq (p : Params) (w : ℕ → ℕ) {i t : ℕ} (hi : i < p.n)
    (ht : t ≤ 2*p.rad) :
    Row.mass (make p w) i t = obsInt p (w i) (Row.dist t p.rad) := by
  have hl : Row.dist t p.rad < p.rad+1 := by unfold Row.dist; omega
  unfold Row.mass make
  dsimp only
  rw [if_pos ht, mapped _ hi, mapped _ hl]

theorem fee_bound {p : Params} {c h : ℝ} (ok : ValidInput p c h) (w : ℕ → ℕ)
    {i a : ℕ} (hi : i < p.n) (ha : a ≤ (make p w).star) :
    (Row.fee (make p w) i a:ℝ)/10^11 ≤ (w i:ℝ)/2^72*c*(h*Row.dist a p.r)^2 := by
  rw [fee_eq p w hi ha, ok.cost, ok.width]
  unfold moveInt
  apply le_trans (div_le_div_of_nonneg_right Nat.cast_div_le (by positivity : (0:ℝ) ≤ 10^11))
  have hp : (0:ℝ) < p.B := by exact_mod_cast ok.Bpos
  push_cast
  exact le_of_eq (by field_simp; ring)

theorem obs_bound {p : Params} {c h : ℝ} (ok : ValidInput p c h) (w : ℕ → ℕ)
    {i t : ℕ} (hi : i < p.n) (ht : t ≤ 2*p.rad) :
    0 < den (h/3) (Row.dist t p.rad) ∧
    (Row.mass (make p w) i t:ℝ)/2^56 ≤ (w i:ℝ)/2^72*sample (h/3) (Row.dist t p.rad) := by
  have hl : Row.dist t p.rad ∈ range (p.rad+1) := by rw [mem_range]; unfold Row.dist; omega
  have hex := covers ok.verified _ hl
  rw [show h/3=(p.H:ℝ)/30000 by rw [ok.width]; ring, mass_eq p w hi ht]
  refine ⟨hex.1, ?_⟩
  apply le_trans _ (mul_le_mul_of_nonneg_left hex.2 (by positivity : (0:ℝ) ≤ (w i:ℝ)/2^72))
  unfold obsInt
  apply le_trans (div_le_div_of_nonneg_right Nat.cast_div_le (by positivity : (0:ℝ) ≤ 2^56))
  push_cast
  exact le_of_eq (by ring)
end
end Four.Sample
