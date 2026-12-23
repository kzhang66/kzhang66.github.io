import W61Final
import LssParagraph
import KfCosts
import RvwFinal
/-! Inline numbers of section 5 and the remarks that quote Theorem 6.1, WITHOUT premises. -/
noncomputable section
namespace Wits.Gaussian.V14.Final
open Wits.Gaussian.V14.Inward Wits.Gaussian.V14.Inward.Jumps
open Parameters Reference
set_option autoImplicit false
theorem sharp : Claims.Sharp := Claims.sharp_of_prior prior
/-- "The excess cost falls from about 4.064e-16 to 1.700e-16, a reduction of over 58%". -/
theorem excess :
    |AffinePiece.J (Affine.signal Affine.S2)-classical.optimum-4.064e-16| < 5e-20 ∧
    |AffinePiece.J (Affine.signal MapTable.S2R)-classical.optimum-1.700e-16| < 5e-20 ∧
    0.58 < 1-(AffinePiece.J (Affine.signal MapTable.S2R)-classical.optimum)/
      (AffinePiece.J (Affine.signal Affine.S2)-classical.optimum) := by
  obtain ⟨S,h,hs,hp,b⟩ := Receivers.some_body sharp
  exact AffinePiece.excess b
#print axioms sharp
#print axioms excess
#print axioms AffinePiece.losses
#print axioms MapTable.budget_change4
end Wits.Gaussian.V14.Final
end
