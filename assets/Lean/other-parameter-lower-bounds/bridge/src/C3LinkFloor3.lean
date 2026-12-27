/- AI-assisted. Equation (4) and the row floor for k=3/10.
   All eight finite row and observation obligations are explicit. -/
import C3LinkFloor
import C3LinkCase3
import C3RowPrice3
namespace ContactsV3.Link.K3
open Finset ContactK3 ContactsV3.Row.D3
noncomputable section
set_option maxHeartbeats 1200000

def coef := (9/100)*PhaseLift.eta stepSize dilation 9

theorem floor_bound {R : ℝ → ℝ} (hr : Regular R)
    (h0_0 : BothTest 28 5 coef stepSize 0 w p0 R mass0 31537247227)
    (h0_14 : BothTest 28 5 coef stepSize (1/4) w p14 R mass0 31548370612)
    (h0_12 : BothTest 28 5 coef stepSize (1/2) w p12 R mass0 31561752621)
    (h0_m14 : BothTest 28 5 coef stepSize (-1/4) w pm14 R mass0 31548318523)
    (h1_0 : BothTest 28 5 coef stepSize 0 v p0 R mass1 31401263104)
    (h1_14 : BothTest 28 5 coef stepSize (1/4) v p14 R mass1 31411131861)
    (h1_12 : BothTest 28 5 coef stepSize (1/2) v p12 R mass1 31424652922)
    (h1_m14 : BothTest 28 5 coef stepSize (-1/4) v pm14 R mass1 31410761122)
    : floorRows ≤ average coef dilation stepSize R := by
  obtain ⟨hh,_,hb,_,_,_,ht,_,he,hD,hu,_⟩ := parameters
  have hc : 0 < coef := by unfold coef; positivity
  have hd : spacing = (5:ℕ)*(stepSize/dilation) := by
    rw [he]; push_cast; ring
  have h := rows hc hb hh (by decide : 2 ≤ 5) hD hu.le hd hr weights flip0 flip14 flip12
    (knot_from_tests bounds0 h0_0 h1_0)
    (knot_from_tests bounds14 h0_14 h1_14)
    (knot_from_tests bounds12 h0_12 h1_12)
    (knot_from_tests boundsm14 h0_m14 h1_m14)
  apply le_trans _ h
  unfold floorRows B0 B1 coef
  push_cast
  exact le_of_eq (by ring)
end
end ContactsV3.Link.K3
