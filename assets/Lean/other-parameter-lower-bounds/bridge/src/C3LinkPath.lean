/- AI-assisted. The untruncated row objective including each link once. -/
import C3LinkRecover
namespace ContactsV3.Link
open Finset
noncomputable section

def path (N d : ℕ) (c h δ : ℝ) (w : ℕ → ℝ) (p : ℤ → ℝ) (R : ℝ → ℝ) (a : ℕ → ℤ) :=
  (∑ i ∈ Finset.range (2*N+1), w i * (c*h^2*((a i:ℝ)+δ)^2 - p (a i) +
    R (h*(((i:ℝ)-N)*d+a i+δ)))) +
  ∑ i ∈ Finset.range (2*N), min (w i) (w (i+1)) / ((d:ℝ)-1) *
    ∑ j ∈ Finset.Ioo (a (i+1)) (a i), p j

def Ordered (N d : ℕ) (a : ℕ → ℤ) : Prop :=
  ∀ i < 2*N, a i-(d:ℤ) ≤ a (i+1)

def Test (N d : ℕ) (c h δ : ℝ) (w : ℕ → ℝ) (p : ℤ → ℝ) (R : ℝ → ℝ) (B : ℝ) : Prop :=
  ∀ t : ℝ, ∀ a : ℕ → ℤ, Ordered N d a →
    B ≤ path N d c h δ w p (fun y => R (y+t)) a
end
end ContactsV3.Link
