/- AI-assisted. Moment majorants for the tilted first moment squared
   divided by the tilted mass. No symbolic polynomial matching is needed. -/
import C3Mgf
namespace ContactsV3.Quad
open Finset Real
open scoped ContDiff
noncomputable section
set_option maxHeartbeats 5000000
set_option maxRecDepth 30000
def factor (n : Nat) := ([1, 3, 11, 51, 299, 2163, 18731, 189171, 2183339, 28349043, 408990251, 6490530291, 112366270379, 2107433393523, 42565371881771] : List Nat).getD n 0
theorem recurrence (n : ℕ) (hn : n ≤ 14) :
    factor n = 2^n + ∑ i ∈ range n, n.choose i * factor i := by
  have hh : ∀ i : Fin 15, factor i.val = 2^i.val +
      ∑ j ∈ range i.val, i.val.choose j * factor j := by decide +kernel
  exact hh ⟨n,by omega⟩
variable {ι : Type} [Fintype ι] [Nonempty ι] (w u : ι → ℝ)
def quotient (t : ℝ) := mg w u 1 t * mg w u 1 t / mg w u 0 t
variable {w}
theorem pos (hw : ∀ i, 0 < w i) (x : ℝ) : 0 < mg w u 0 x := by
  unfold mg
  exact sum_pos (fun i _ => by have := hw i; positivity) univ_nonempty

theorem smoothQuot (hw : ∀ i, 0 < w i) : Smooth (quotient w u) :=
  ((mgSmooth w u 1).mul (mgSmooth w u 1)).div (mgSmooth w u 0) (fun x => (pos u hw x).ne')

omit [Nonempty ι] in
theorem sqBound (hw : ∀ i, 0 < w i) (n : ℕ) :
    |iteratedDeriv n (fun t => mg w u 1 t*mg w u 1 t) 0| ≤
      (2:ℝ)^n*(mom w u 0*mom w u (n+2)) := by
  have hn := fun i => (hw i).le
  rw [leibniz (mgSmooth w u 1) (mgSmooth w u 1)]
  have he : (2:ℝ)^n = ∑ i ∈ range (n+1), (n.choose i:ℝ) := by
    exact_mod_cast (Nat.sum_range_choose n).symm
  rw [he,sum_mul]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum ?_)
  intro i hi
  have hi' := mem_range.mp hi
  rw [abs_mul, abs_of_nonneg (Nat.cast_nonneg _),abs_mul]
  apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
  refine (mul_le_mul (mgBound u hn 1 i) (mgBound u hn 1 (n-i)) (abs_nonneg _) (momNN u hn _)).trans ?_
  simpa only [show 1+i+(1+(n-i))=n+2 by omega] using momProduct u hn (1+i) (1+(n-i))

theorem quotBound (hw : ∀ i, 0 < w i) (n : ℕ) (hn : n ≤ 14) :
    |iteratedDeriv n (quotient w u) 0| ≤ factor n * mom w u (n+2) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    have hw' := fun i => (hw i).le
    have hp : 0 < mom w u 0 := by simpa [mg,mom] using pos u hw 0
    have he : (fun x => quotient w u x*mg w u 0 x) = fun x => mg w u 1 x*mg w u 1 x := by
      funext x; exact div_mul_cancel₀ _ (pos u hw x).ne'
    have h := sqBound u hw n
    rw [← he, leibniz (smoothQuot u hw) (mgSmooth w u 0),sum_range_succ,
      Nat.choose_self,Nat.cast_one,one_mul,Nat.sub_self,iteratedDeriv_zero,
      show mg w u 0 0 = mom w u 0 by simp [mg,mom]] at h
    have aux :
        |∑ i ∈ range n, (n.choose i:ℝ)*(iteratedDeriv i (quotient w u) 0 *
            iteratedDeriv (n-i) (mg w u 0) 0)| ≤
        (∑ i ∈ range n, (n.choose i:ℝ)*(factor i:ℝ))*(mom w u 0*mom w u (n+2)) := by
      rw [sum_mul]
      refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum ?_)
      intro i hi
      have hi' := mem_range.mp hi
      rw [abs_mul,abs_of_nonneg (Nat.cast_nonneg _),abs_mul,mul_assoc (n.choose i:ℝ) (factor i:ℝ)]
      apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
      refine (mul_le_mul (ih i hi' (by omega)) (mgBound u hw' 0 (n-i))
        (abs_nonneg _) (mul_nonneg (Nat.cast_nonneg _) (momNN u hw' _))).trans ?_
      rw [mul_assoc,zero_add]
      apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
      simpa only [show i+2+(n-i)=n+2 by omega] using momProduct u hw' (i+2) (n-i)
    apply le_of_mul_le_mul_right _ hp
    rw [recurrence n hn,Nat.cast_add,Nat.cast_pow,Nat.cast_ofNat,Nat.cast_sum]
    simp only [Nat.cast_mul]
    have lemmaAbs (a b : ℝ) : |b| ≤ |a+b|+|a| := by
      simpa using abs_sub (a+b) a
    have combine {a b c d : ℝ} (h₁ : |a+b| ≤ c) (h₂ : |a| ≤ d) :
        |b| ≤ c+d := (lemmaAbs a b).trans (add_le_add h₁ h₂)
    have H := combine h aux
    rw [abs_mul,abs_of_pos hp] at H
    linarith only [H]
end
end ContactsV3.Quad
