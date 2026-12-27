/- AI-assisted. Eliminate the analytic prerequisites of the projected
   transfer. The only remaining hypotheses are the finite integer roots. -/
import C3UpperFit
import C3UpperCases
import C3Slope
import C3Chain
import C3LinkRoots3
import C3LinkRoots4
import C3LinkRoots5

namespace ContactsV3.Upper
noncomputable section
set_option maxHeartbeats 7000000
set_option maxRecDepth 16384

theorem win {k : ℝ} {hk : 0 < k} (w : Winner k hk) :
    Moments w.s w.g (deriv w.g) (riskTerm w.s w.g) :=
  fitted (s := w.s) (g := w.g) (d := deriv w.g)
    w.slope w.slope_cont w.slope_bound w.Vsq w.zv

theorem endpoints (r3 : Link.K3.Roots) (r4 : Link.K4.Roots) (r5 : Link.K5.Roots) :
    0.3127834805198 < (Four.optimum (3/10)).toReal ∧
    0.4739682537791 < (Four.optimum (4/10)).toReal ∧
    0.6353741076769 < (Four.optimum (5/10)).toReal := by
  apply ContactsV3.ordered
  · intro w
    exact row3 (fun _ hc hl => Link.K3.from_roots r3 hc hl) (win w) w.ready.effort w.growth
  · intro w
    exact row4 (fun _ hc hl => Link.K4.from_roots r4 hc hl) (win w) w.ready.effort w.growth
  · intro w
    exact row5 (fun _ hc hl => Link.K5.from_roots r5 hc hl) (win w) w.ready.effort w.growth

#print axioms win
#check endpoints
#print axioms endpoints
end
end ContactsV3.Upper
