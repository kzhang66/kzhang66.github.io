import Statement
import LBExpected

open scoped ENNReal
namespace WitsBounds

theorem same (k : ℝ) : optimum k = Four.optimum k := rfl

-- Positivity rules out infinity because ENNReal.toReal sends infinity to zero.
theorem transfer {k b : ℝ} (hb : 0 ≤ b)
    (h : b < (Four.optimum k).toReal) : above k b := by
  unfold above
  rw [same]
  have hp : 0 < (Four.optimum k).toReal := hb.trans_lt h
  have hn : Four.optimum k ≠ ⊤ := by
    intro ht
    rw [ht, ENNReal.toReal_top] at hp
    exact lt_irrefl _ hp
  exact ((ENNReal.ofReal_lt_ofReal_iff hp).2 h).trans_eq (ENNReal.ofReal_toReal hn)

end WitsBounds
