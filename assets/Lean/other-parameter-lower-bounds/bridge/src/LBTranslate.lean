/- AI-assisted. A translated and reflected row can use arbitrary receivers. -/
import LBExpected
import LBSort
namespace Four.Source
open MeasureTheory
open scoped ENNReal
noncomputable section
set_option maxHeartbeats 1000000
def X (N : ℕ) (D : ℝ) (i : ℕ) := ((i:ℝ)-N)*D
def Test (N : ℕ) (D K : ℝ) (w : ℕ → ℝ) (V : ℝ) : Prop :=
  ∀ (u : Fin (2*N+1) → ℝ) (g : ℝ → ℝ), Monotone u → Measurable g →
    ENNReal.ofReal V ≤ ∑ i : Fin (2*N+1), ENNReal.ofReal (w i) * offer K (risk g) (X N D i) (u i)
theorem arbitrary {N : ℕ} {D K V : ℝ} {w : ℕ → ℝ} (ht : Test N D K w V)
    (hd : 0 < D) (hk : 0 < K) (u : ℕ → ℝ) (g : ℝ → ℝ) (hg : Measurable g) :
    ENNReal.ofReal V ≤ ∑ i ∈ Finset.range (2*N+1),
      ENNReal.ofReal (w i) * offer K (risk g) (X N D i) (u i) := by
  have hx : StrictMono (fun i : Fin (2*N+1) => X N D i) := by
    intro i j h
    exact mul_lt_mul_of_pos_right (sub_lt_sub_right
      (Nat.cast_lt.mpr (show i.val < j.val from h)) _) hd
  obtain ⟨v,hv,_,ha⟩ := ordered_menu hk (risk g) _ (fun i => u i.val) hx
  rw [← Fin.sum_univ_eq_sum_range]
  exact (ht v g hv hg).trans (Finset.sum_le_sum fun i _ => mul_le_mul_left' (ha i) _)

theorem translate (K x u z : ℝ) (g : ℝ → ℝ) :
    offer K (risk (fun y => g (y+z)-z)) x (u-z) = offer K (risk g) (x+z) u := by
  unfold offer risk
  rw [show u-z-x = u-(x+z) by ring]
  congr 1
  conv => rhs; rw [← lintegral_add_right_eq_self _ z]
  apply lintegral_congr
  intro y
  rw [show y-(u-z) = y+z-u by ring, show u-z-(g (y+z)-z) = u-g (y+z) by ring]

theorem flip (K x u : ℝ) (g : ℝ → ℝ) :
    offer K (risk (fun y => -g (-y))) x (-u) = offer K (risk g) (-x) u := by
  unfold offer risk
  rw [show (-u-x)^2 = (u- -x)^2 by ring]
  congr 1
  conv => rhs; rw [← lintegral_neg_eq_self]
  apply lintegral_congr
  intro y
  unfold noise
  rw [show (y- -u)^2 = (-y-u)^2 by ring, show (-u- -g (-y))^2 = (u-g (-y))^2 by ring]

theorem X_rev {N i : ℕ} (D : ℝ) (hi : i ∈ Finset.range (2*N+1)) :
    X N D (2*N-i) = -X N D i := by
  have hii := Finset.mem_range.mp hi
  unfold X
  rw [Nat.cast_sub (by omega : i ≤ 2*N)]
  push_cast
  ring

theorem both {N : ℕ} {D K V : ℝ} {w : ℕ → ℝ} (ht : Test N D K w V)
    (hd : 0 < D) (hk : 0 < K) (z : ℝ) (s g : ℝ → ℝ) (hg : Measurable g) :
    (ENNReal.ofReal V ≤ ∑ i ∈ Finset.range (2*N+1), ENNReal.ofReal (w i) *
      charge K s g (X N D i+z)) ∧
    (ENNReal.ofReal V ≤ ∑ i ∈ Finset.range (2*N+1), ENNReal.ofReal (w (2*N-i)) *
      charge K s g (X N D i+z)) := by
  let G := fun y => g (y+z)-z
  have hG : Measurable G := by unfold G; fun_prop
  constructor
  · have hh := arbitrary ht hd hk (fun i => s (X N D i+z)-z) G hG
    simp only [G,translate] at hh
    exact hh
  · have hh := arbitrary ht hd hk (fun i => -(s (-X N D i+z)-z))
      (fun y => -G (-y)) (by fun_prop)
    simp only [flip K _ _ G] at hh
    simp only [G,translate] at hh
    rw [← Finset.sum_range_reflect]
    refine hh.trans (le_of_eq (Finset.sum_congr rfl ?_))
    intro i hi
    have hii := Finset.mem_range.mp hi
    rw [Nat.add_sub_cancel, X_rev D hi, Nat.sub_sub_self (by omega : i ≤ 2*N)]
    rfl
end
end Four.Source
