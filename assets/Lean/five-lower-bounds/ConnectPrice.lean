import Conversion
import C3ProfResult

namespace WitsBounds

theorem k1 : above (1/10) 0.0523036481898 := by
  apply transfer (by norm_num)
  rw [show (0.0523036481898 : ℝ) = 523036481898/10^13 by norm_num]
  exact ContactsV3.Hats.Check.strict_k1

end WitsBounds
