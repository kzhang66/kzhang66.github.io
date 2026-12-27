/- AI-assisted. Only the first inequality at the original parameters. -/
import W61Final
namespace ContactsV3
open Wits.Gaussian Wits.Gaussian.Reference
theorem classic02 : (0.166922310095540647682618169 : ℝ) < classical.optimum :=
  Wits.Gaussian.V14.Final.optimum_digits.1
#check Wits.Gaussian.V14.Final.optimum_digits
#print axioms Wits.Gaussian.V14.Final.optimum_digits
#print axioms classic02
#print Wits.Gaussian.Reference.classical
#print Parameters.optimum
#print Parameters.cost
#print Admissible
end ContactsV3
