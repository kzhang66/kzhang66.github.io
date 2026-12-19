import V14E5InlinePrices
import V14RefPrice
/- The interval for the optimal cost at k = 1/5 and sigma = 5, obtained from the
   two modules that carry its proof. `FineGate.classical_interval` in
   V14EightResult has the same statement and the same two-line proof, but that
   module imports the files of the conditional comparison as well. -/
set_option autoImplicit false
open Wits.Gaussian in
theorem interval_from_two_modules :
    0.165771925745309 < Reference.classical.optimum ∧
    Reference.classical.optimum < 0.166922310095540647682618269 :=
  ⟨(V14.E5.sharpened (p := Reference.classical)
      (by norm_num [Reference.classical]) (by norm_num [Reference.classical])).1,
    Reference.Rule.Block.Half.eq_6_6_right⟩
#check @Wits.Gaussian.V14.E5.sharpened
#print axioms Wits.Gaussian.V14.E5.sharpened
#check @Wits.Gaussian.V14.E5.from_16000
#print axioms Wits.Gaussian.V14.E5.from_16000
#check @interval_from_two_modules
#print axioms interval_from_two_modules
