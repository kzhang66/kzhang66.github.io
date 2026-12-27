/- AI-assisted. Pointwise intermediate-level charge used before source discretization. -/
import ContactOrder
namespace Intermediate
open Finset
theorem charge (a : ℕ → ℤ) (p : ℤ → ℝ) (f : ℕ → ℝ) (d : ℕ)
    (hdec : ∀ i < d, a i - 1 ≤ a (i+1))
    (hp : ∀ z, 0 ≤ p z) (hf : ∀ i, 0 ≤ f i)
    (hm : ∀ i ∈ Ioo 0 d, min (f 0) (f d) ≤ f i) :
    min (f 0) (f d) * ∑ j ∈ Ioo (a d) (a 0), p j ≤
      ∑ i ∈ Ioo 0 d, f i * p (a i) := by
  classical
  have hsub : Ioo (a d) (a 0) ⊆ (Ioo 0 d).image a := by
    intro z hz
    obtain ⟨i, hi, hi', hi''⟩ :=
      ContactOrder.no_skip a z d hdec (mem_Ioo.mp hz).2 (mem_Ioo.mp hz).1
    exact mem_image.mpr ⟨i,mem_Ioo.mpr ⟨hi,hi'⟩,hi''⟩
  have hsum : ∑ j ∈ Ioo (a d) (a 0), p j ≤ ∑ i ∈ Ioo 0 d, p (a i) := by
    refine le_trans (sum_le_sum_of_subset_of_nonneg hsub (fun j _ _ => hp j)) ?_
    have aux (s : Finset ℕ) : ∑ z ∈ s.image a, p z ≤ ∑ i ∈ s, p (a i) := by
      induction s using Finset.induction_on with
      | empty => simp
      | @insert i s hi ih =>
        rw [image_insert, sum_insert hi]
        by_cases h : a i ∈ s.image a
        · rw [insert_eq_of_mem h]
          exact ih.trans (le_add_of_nonneg_left (hp _))
        · rw [sum_insert h]
          exact add_le_add (le_refl _) ih
    exact aux _
  refine le_trans (mul_le_mul_of_nonneg_left hsum (le_min (hf 0) (hf d))) ?_
  rw [Finset.mul_sum]
  exact sum_le_sum (fun i hi => mul_le_mul_of_nonneg_right (hm i hi) (hp _))
end Intermediate
