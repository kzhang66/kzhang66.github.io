/- AI-assisted. The only use of the classical theorem is at its original k. -/
import C3UpperFinal
import C3Sites3
import C3Sites4
import C3Sites5
namespace ContactsV3
theorem lower3 : (0.3127834805198 : ℝ) < (Four.optimum (3/10)).toReal :=
  (Upper.endpoints sites3 sites4 sites5).1
theorem lower4 : (0.4739682537791 : ℝ) < (Four.optimum (4/10)).toReal :=
  (Upper.endpoints sites3 sites4 sites5).2.1
theorem lower5 : (0.6353741076769 : ℝ) < (Four.optimum (5/10)).toReal :=
  (Upper.endpoints sites3 sites4 sites5).2.2
end ContactsV3
