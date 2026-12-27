/- AI-assisted. Equation (4) and the row floor for k=4/10.
   All eight finite row and observation obligations are explicit. -/
import C3LinkFloor
import C3LinkCase4
import C3RowPrice4
namespace ContactsV3.Link.K4
open Finset ContactK4 ContactsV3.Row.D4
noncomputable section
set_option maxHeartbeats 1200000

def coef := (16/100)*PhaseLift.eta stepSize dilation 7

theorem floor_bound {R : ℝ → ℝ} (hr : Regular R)
    (h0_0 : BothTest 29 4 coef stepSize 0 w p0 R mass0 47746796462)
    (h0_14 : BothTest 29 4 coef stepSize (1/4) w p14 R mass0 47748296591)
    (h0_12 : BothTest 29 4 coef stepSize (1/2) w p12 R mass0 47746403920)
    (h0_m14 : BothTest 29 4 coef stepSize (-1/4) w pm14 R mass0 47748177994)
    (h1_0 : BothTest 29 4 coef stepSize 0 v p0 R mass1 47561575304)
    (h1_14 : BothTest 29 4 coef stepSize (1/4) v p14 R mass1 47562743223)
    (h1_12 : BothTest 29 4 coef stepSize (1/2) v p12 R mass1 47560004303)
    (h1_m14 : BothTest 29 4 coef stepSize (-1/4) v pm14 R mass1 47563498217)
    : floorRows ≤ average coef dilation stepSize R := by
  obtain ⟨hh,_,hb,_,_,_,ht,_,he,hD,hu,_⟩ := parameters
  have hc : 0 < coef := by unfold coef; positivity
  have hd : spacing = (4:ℕ)*(stepSize/dilation) := by
    rw [he]; push_cast; ring
  have h := rows hc hb hh (by decide : 2 ≤ 4) hD hu.le hd hr weights flip0 flip14 flip12
    (knot_from_tests bounds0 h0_0 h1_0)
    (knot_from_tests bounds14 h0_14 h1_14)
    (knot_from_tests bounds12 h0_12 h1_12)
    (knot_from_tests boundsm14 h0_m14 h1_m14)
  apply le_trans _ h
  unfold floorRows B0 B1 coef
  push_cast
  exact le_of_eq (by ring)
end
end ContactsV3.Link.K4
