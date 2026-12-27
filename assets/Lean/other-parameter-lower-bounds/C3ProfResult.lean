/- AI-assisted. Numeric hints are checked by the Lean kernel. -/
import C3ProfAllRuns
import C3ProfAllVec
import C3ProfAllGrid
import C3AreaSkip
namespace ContactsV3.Hats.Check
noncomputable section
set_option maxRecDepth 160000
set_option maxHeartbeats 180000000
theorem strict_k1 : (523036481898:ℝ)/10^13 < (Four.optimum (1/10)).toReal :=
  assembly Fast.checkedRows certified encoded Fast.skip_before verified
#check strict_k1
#print axioms strict_k1
end
end ContactsV3.Hats.Check
