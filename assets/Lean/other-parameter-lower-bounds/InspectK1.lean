import C3ProfResult
#check ContactsV3.Hats.Check.strict_k1
#print axioms ContactsV3.Hats.Check.strict_k1
example : (0.0523036481898 : ℝ) < (Four.optimum (1/10)).toReal := by
  rw [show (0.0523036481898 : ℝ) = 523036481898/10^13 by norm_num]
  exact ContactsV3.Hats.Check.strict_k1
#print Four.optimum
#print Four.expected
