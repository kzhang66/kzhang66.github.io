/- AI-assisted. Match all lowered inputs for k4g0p12 and all signed
   costs to the exact real parameters before passing to the row average. -/
import C3RowInput
import C3LinkFloor4
import C3RowK4G0P12Base
namespace ContactsV3.Row.C3RowK4G0P12
open D4 Four.Row
noncomputable section
set_option maxHeartbeats 50000000
set_option maxRecDepth 16384

theorem obsVerified : obsOK 1895 87 obs = true := by decide +kernel
theorem meq : grid.masses = massRows grid.n grid.rad wN obs := by decide +kernel
theorem feq : grid.fees = moveRows grid.n grid.r 3 A B p12N wN := by decide +kernel
theorem leq : ContactsV3.Row.linksOK grid links p12N wN = true := by decide +kernel

theorem fees : Fees grid links w p12 Link.K4.coef ContactK4.stepSize (1/2) :=
  fees_of_rows (by decide) valid12 feq leq

theorem masses : Masses grid w ContactK4.stepSize :=
  masses_of_rows (by change ContactK4.stepSize=(1895:ℝ)/10^4;norm_num [ContactK4.stepSize])
    ContactK4.parameters.1 rfl obsVerified meq

theorem both {R : ℝ → ℝ}
    (hr : ∀ xs, Legal grid 0 [] xs → 47746403920 ≤ cost grid links 0 [] xs)
    (hq : Quadrature grid 29 w ContactK4.stepSize (1/2) R (ContactK4.mass0*PhaseLift.err ContactK4.stepSize))
    (hq' : Quadrature grid 29 w ContactK4.stepSize (1/2) (fun x => R (-x)) (ContactK4.mass0*PhaseLift.err ContactK4.stepSize)) :
    Link.BothTest 29 4 Link.K4.coef ContactK4.stepSize (1/2) w p12 R ContactK4.mass0 47746403920 :=
  ⟨physical_test rfl fees masses hr hq,physical_test rfl fees masses hr hq'⟩

#print axioms fees
#print axioms masses
#print axioms both
end
end ContactsV3.Row.C3RowK4G0P12
