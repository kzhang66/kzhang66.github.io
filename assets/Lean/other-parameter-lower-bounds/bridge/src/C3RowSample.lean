/- AI-assisted. Changing the additive site payment leaves the observation
   potential unchanged. Both integer and sampled paths use the new payment. -/
import C3Row
import RowSampled
namespace ContactsV3.Row
open Four.Row
noncomputable section
set_option maxHeartbeats 2000000

def sampled (g : Grid) (links : Links) (z : ℕ → ℝ) (i : ℕ) (h : List ℕ) : List ℕ → ℝ
  | [] => 0
  | a::xs => payment g links i a h + unit g * charge g z i a +
      sampled g links z (i+1) (advance g a h) xs

theorem payment_cancel (g : Grid) (links : Links) (z : ℕ → ℝ)
    (i : ℕ) (h xs : List ℕ) :
    (cost g links i h xs : ℝ) + Four.Row.sampled g z i xs =
      (Four.Row.cost g i h xs : ℝ) + sampled g links z i h xs := by
  induction xs generalizing i h with
  | nil => simp [cost,Four.Row.cost,sampled,Four.Row.sampled]
  | cons a xs ih =>
    rw [cost,sampled,Four.Row.cost,Four.Row.sampled]
    push_cast
    linarith only [ih (i+1) (advance g a h)]

theorem path_bound (g : Grid) (links : Links) (z : ℕ → ℝ) {i : ℕ} {h xs : List ℕ}
    (legal : Legal g i h xs) (ready : ∃ u, ordered g i u h) :
    (cost g links i h xs : ℝ) ≤ sampled g links z i h xs + unit g * phi g z i h := by
  linarith only [payment_cancel g links z i h xs, Four.Row.path_bound g z legal ready]

theorem from_root {g : Grid} {links : Links} {target : ℕ}
    (root : ∀ xs, Legal g 0 [] xs → target ≤ cost g links 0 [] xs)
    (xs : List ℕ) (legal : Legal g 0 [] xs) (z : ℕ → ℝ) :
    (target : ℝ) ≤ sampled g links z 0 [] xs := by
  have h := path_bound g links z legal ⟨0,True.intro⟩
  rw [phi_empty,mul_zero,add_zero] at h
  exact le_trans (by exact_mod_cast root xs legal) h

theorem sampled_sound (g : Grid) (links : Links) (table : List Node) (target : ℕ)
    (checked : accept g links table target = true)
    (xs : List ℕ) (legal : Legal g 0 [] xs) (z : ℕ → ℝ) :
    (target : ℝ) ≤ sampled g links z 0 [] xs :=
  from_root (accept_sound g links table target checked) xs legal z

theorem scatter_units (g : Grid) :
    unit g / 10^11 = ((g.mesh:ℝ)/10^4)^2 / 2^56 := by
  unfold unit
  ring

end
end ContactsV3.Row
