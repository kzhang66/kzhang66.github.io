/- AI-assisted. Match all lowered inputs for k3g1p-14 and all signed
   costs to the exact real parameters before passing to the row average. -/
import C3RowInput
import C3LinkFloor3
import C3RowK3G1PM14Base
namespace ContactsV3.Row.C3RowK3G1PM14
open D3 Four.Row
noncomputable section
set_option maxHeartbeats 50000000
set_option maxRecDepth 16384

theorem obsVerified : obsOK 1600 104 obs = true := by decide +kernel
theorem meq : grid.masses = massRows grid.n grid.rad vN obs := by decide +kernel
theorem feq : grid.fees = moveRows grid.n grid.r 0 A B pm14N vN := by decide +kernel
theorem leq : ContactsV3.Row.linksOK grid links pm14N vN = true := by decide +kernel

theorem fees : Fees grid links v pm14 Link.K3.coef ContactK3.stepSize (-1/4) :=
  fees_of_rows (by decide) validm14 feq leq

theorem masses : Masses grid v ContactK3.stepSize :=
  masses_of_rows (by change ContactK3.stepSize=(1600:ℝ)/10^4;norm_num [ContactK3.stepSize])
    ContactK3.parameters.1 rfl obsVerified meq

theorem both {R : ℝ → ℝ}
    (hr : ∀ xs, Legal grid 0 [] xs → 31410761122 ≤ cost grid links 0 [] xs)
    (hq : Quadrature grid 28 v ContactK3.stepSize (-1/4) R (ContactK3.mass1*PhaseLift.err ContactK3.stepSize))
    (hq' : Quadrature grid 28 v ContactK3.stepSize (-1/4) (fun x => R (-x)) (ContactK3.mass1*PhaseLift.err ContactK3.stepSize)) :
    Link.BothTest 28 5 Link.K3.coef ContactK3.stepSize (-1/4) v pm14 R ContactK3.mass1 31410761122 :=
  ⟨physical_test rfl fees masses hr hq,physical_test rfl fees masses hr hq'⟩

#print axioms fees
#print axioms masses
#print axioms both
end
end ContactsV3.Row.C3RowK3G1PM14
