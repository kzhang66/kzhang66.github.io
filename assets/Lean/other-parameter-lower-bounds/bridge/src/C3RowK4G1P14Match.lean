/- AI-assisted. Match all lowered inputs for k4g1p14 and all signed
   costs to the exact real parameters before passing to the row average. -/
import C3RowInput
import C3LinkFloor4
import C3RowK4G1P14Base
namespace ContactsV3.Row.C3RowK4G1P14
open D4 Four.Row
noncomputable section
set_option maxHeartbeats 50000000
set_option maxRecDepth 16384

theorem obsVerified : obsOK 1895 87 obs = true := by decide +kernel
theorem meq : grid.masses = massRows grid.n grid.rad vN obs := by decide +kernel
theorem feq : grid.fees = moveRows grid.n grid.r 2 A B p14N vN := by decide +kernel
theorem leq : ContactsV3.Row.linksOK grid links p14N vN = true := by decide +kernel

theorem fees : Fees grid links v p14 Link.K4.coef ContactK4.stepSize (1/4) :=
  fees_of_rows (by decide) valid14 feq leq

theorem masses : Masses grid v ContactK4.stepSize :=
  masses_of_rows (by change ContactK4.stepSize=(1895:ℝ)/10^4;norm_num [ContactK4.stepSize])
    ContactK4.parameters.1 rfl obsVerified meq

theorem both {R : ℝ → ℝ}
    (hr : ∀ xs, Legal grid 0 [] xs → 47562743223 ≤ cost grid links 0 [] xs)
    (hq : Quadrature grid 29 v ContactK4.stepSize (1/4) R (ContactK4.mass1*PhaseLift.err ContactK4.stepSize))
    (hq' : Quadrature grid 29 v ContactK4.stepSize (1/4) (fun x => R (-x)) (ContactK4.mass1*PhaseLift.err ContactK4.stepSize)) :
    Link.BothTest 29 4 Link.K4.coef ContactK4.stepSize (1/4) v p14 R ContactK4.mass1 47562743223 :=
  ⟨physical_test rfl fees masses hr hq,physical_test rfl fees masses hr hq'⟩

#print axioms fees
#print axioms masses
#print axioms both
end
end ContactsV3.Row.C3RowK4G1P14
