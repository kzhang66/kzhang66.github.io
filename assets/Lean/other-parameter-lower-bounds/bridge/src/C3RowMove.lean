/- AI-assisted. The movement numerator is evaluated before the division.
   PriceOK supplies the cap needed for an exact natural subtraction. -/
import C3RowMass
namespace ContactsV3.Row
open Four.Row
noncomputable section
set_option maxHeartbeats 3000000

def moveFloor (A B u p w : ℕ) :=
  w*(A*u^2*10^6-B*p)*10^11 / (2^72*B*10^6)

theorem moveFloor_le {A B u p w : ℕ} (hb : 0 < B) (hc : B*p ≤ A*u^2*10^6) :
    (moveFloor A B u p w:ℝ)/10^11 ≤ (w:ℝ)/2^72 * ((A:ℝ)/B*(u:ℝ)^2-(p:ℝ)/10^6) := by
  unfold moveFloor
  apply le_trans (div_le_div_of_nonneg_right Nat.cast_div_le (by positivity : (0:ℝ)≤10^11))
  have hp : (0:ℝ)<B := by exact_mod_cast hb
  rw [Nat.cast_mul,Nat.cast_mul,Nat.cast_sub hc]
  push_cast
  exact le_of_eq (by field_simp;ring)

def outside (r s : ℕ) := 4*(r+1) - Four.Row.dist s 1

theorem PriceOK.outside {r s A B : ℕ} {p : ℕ → ℕ} {c h δ : ℝ}
    (ok : PriceOK r s A B p c h δ) :
    (A:ℝ)/B * (outside r s:ℝ)^2 = c*h^2*((r:ℝ)+1-|δ|)^2 := by
  have hs := ok.small
  rw [ok.ratio,Row.outside,Nat.cast_sub (by unfold Four.Row.dist;omega),
    dist_cast,ok.phase,abs_div,abs_of_pos (by norm_num : (0:ℝ) < 4)]
  push_cast; ring

def moveRow (r s A B : ℕ) (p : ℕ → ℕ) (wi a : ℕ) :=
  if a=2*r+1 then moveFloor A B (outside r s) 0 wi
  else moveFloor A B (deviation r s a) (p a) wi

def moveRows (n r s A B : ℕ) (p w : ℕ → ℕ) :=
  (List.range n).map fun i => (List.range (2*r+2)).map (moveRow r s A B p (w i))

theorem movement_eq {g : Grid} {s A B : ℕ} {p w : ℕ → ℕ}
    (hm : g.fees=moveRows g.n g.r s A B p w)
    {i a : ℕ} (hi : i < g.n) (ha : a ≤ g.star) :
    movement g i a = moveRow g.r s A B p (w i) a := by
  unfold Grid.star at ha
  rw [movement,hm,moveRows,get_map _ hi,get_map _ (by omega : a < 2*g.r+2)]

end
end ContactsV3.Row
