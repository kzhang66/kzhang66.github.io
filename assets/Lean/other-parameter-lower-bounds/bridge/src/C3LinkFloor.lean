/- AI-assisted. Each integer target includes the observation correction
   in physical units. The reflected test uses the same integer witness. -/
import C3LinkAssemble
namespace ContactsV3.Link
noncomputable section

def BothTest (N d : ℕ) (c h δ : ℝ) (w : ℕ → ℝ) (p : ℤ → ℝ) (R : ℝ → ℝ)
    (W : ℝ) (target : ℕ) : Prop :=
  Test N d c h δ w p R ((target:ℝ)/10^11 - W*PhaseLift.err h) ∧
  Test N d c h δ w p (fun y => R (-y)) ((target:ℝ)/10^11 - W*PhaseLift.err h)

theorem knot_from_tests {N d : ℕ} {c h δ : ℝ} {w q : ℕ → ℝ} {p : ℤ → ℝ}
    {R : ℝ → ℝ} {W V : ℝ} {A B : ℕ}
    (hp : ∀ j : ℤ, 0 ≤ p j ∧ p j ≤ c*h^2*((j:ℝ)+δ)^2)
    (ha : BothTest N d c h δ w p R W A) (hb : BothTest N d c h δ q p R V B) :
    Knot N d c h δ w q p R ((A:ℝ)/10^11-W*PhaseLift.err h)
      ((B:ℝ)/10^11-V*PhaseLift.err h) :=
  ⟨fun j => (hp j).1,fun j => (hp j).2,ha.1,hb.1,ha.2,hb.2⟩
end
end ContactsV3.Link
