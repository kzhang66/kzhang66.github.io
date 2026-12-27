/- AI-assisted. Equation (4) and the row floor for k=5/10.
   All eight finite row and observation obligations are explicit. -/
import C3LinkFloor
import C3LinkCase5
import C3RowPrice5
namespace ContactsV3.Link.K5
open Finset ContactK5 ContactsV3.Row.D5
noncomputable section
set_option maxHeartbeats 1200000

def coef := (25/100)*PhaseLift.eta stepSize dilation 5

theorem floor_bound {R : ℝ → ℝ} (hr : Regular R)
    (h0_0 : BothTest 28 4 coef stepSize 0 w p0 R mass0 63955814096)
    (h0_14 : BothTest 28 4 coef stepSize (1/4) w p14 R mass0 63973704178)
    (h0_12 : BothTest 28 4 coef stepSize (1/2) w p12 R mass0 64016044117)
    (h0_m14 : BothTest 28 4 coef stepSize (-1/4) w pm14 R mass0 63973702197)
    (h1_0 : BothTest 28 4 coef stepSize 0 v p0 R mass1 63667076329)
    (h1_14 : BothTest 28 4 coef stepSize (1/4) v p14 R mass1 63683175980)
    (h1_12 : BothTest 28 4 coef stepSize (1/2) v p12 R mass1 63726702548)
    (h1_m14 : BothTest 28 4 coef stepSize (-1/4) v pm14 R mass1 63683648483)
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
end ContactsV3.Link.K5
