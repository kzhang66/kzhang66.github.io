/- AI-assisted. Integrate the Gaussian majorants. -/
import C3Mixture
import LBMeanSlope
namespace ContactsV3.Quad
open MeasureTheory Four Four.Post Finset
noncomputable section
set_option maxHeartbeats 4000000
theorem momentEven (n : ℕ) (hn : n % 2 = 0) :
    (∫ z : ℝ, z^n*noise z) = (gauss n:ℝ) := by
  induction n using Nat.twoStepInduction with
  | zero => simp [gauss,noise_mass]
  | one => omega
  | more n ih _ =>
    have h (x : ℝ) : HasDerivAt (fun z => z^(n+1)*noise z)
        ((n+1:ℝ)*(x^n*noise x) - x^(n+2)*noise x) x := by
      convert ((hasDerivAt_id' x).pow (n+1)).mul (noise_deriv x) using 1
      simp only [Nat.cast_add,Nat.cast_one,Nat.add_sub_cancel]
      ring
    have E := integral_eq_zero_of_hasDerivAt_of_integrable h
      (((monomial n).const_mul (n+1:ℝ)).sub (monomial (n+2))) (monomial (n+1))
    rw [integral_sub ((monomial n).const_mul _) (monomial (n+2)),integral_const_mul,
      ih (by omega)] at E
    rw [gauss,Nat.cast_mul,Nat.cast_add,Nat.cast_one]
    exact (sub_eq_zero.mp E).symm

variable {ι : Type} [Fintype ι] (w u : ι → ℝ)

omit [Fintype ι] in
theorem momentInt (n : ℕ) (i : ι) :
    Integrable (fun x => mass w u x i*|shift u x i|^n) := by
  convert (((monomial n).abs.comp_sub_right (u i)).const_mul (w i)) using 1
  ext x
  simp only [mass,shift,abs_mul,abs_pow,abs_of_pos (noise_pos _),abs_sub_comm (u i) x]
  ring

theorem momInt (n : ℕ) : Integrable (fun x => mom (mass w u x) (shift u x) n) :=
  integrable_finset_sum _ fun i _ => momentInt w u n i

theorem momEq (n : ℕ) (hn : n % 2 = 0) :
    (∫ x, mom (mass w u x) (shift u x) n) = (∑ i, w i)*gauss n := by
  unfold mom
  rw [integral_finset_sum _ (fun i _ => momentInt w u n i),sum_mul]
  apply sum_congr rfl
  intro i _
  have even : Even n := Nat.even_iff.mpr hn
  rw [← momentEven n hn,← integral_sub_right_eq_self (fun z => z^n*noise z) (u i),
    ← integral_const_mul]
  apply integral_congr_ae
  refine .of_forall fun x => ?_
  simp only [mass,shift,abs_sub_comm (u i) x,even.pow_abs]
  ring

def limit (n : ℕ) (x : ℝ) :=
  ∑ i ∈ range (n+1), (coeff n i:ℝ)*mom (mass w u x) (shift u x) (n-i+2)
theorem limitInt (n : ℕ) : Integrable (limit w u n) :=
  integrable_finset_sum _ fun i _ => (momInt w u (n-i+2)).const_mul _

theorem exactConstant :
    (∑ i ∈ range 15, coeff 14 i * gauss (14-i+2)) = 87675733669120006410 := by
  decide +kernel

theorem limitEq :
    (∫ x, limit w u 14 x) = (∑ i, w i)*87675733669120006410 := by
  have par : ∀ i : Fin 15, coeff 14 i.val = 0 ∨ (14-i.val+2)%2 = 0 := by decide +kernel
  have h : (∑ i ∈ range 15, (coeff 14 i:ℝ)*(gauss (14-i+2):ℝ)) = 87675733669120006410 := by
    exact_mod_cast exactConstant
  unfold limit
  rw [integral_finset_sum _ (fun i _ => (momInt w u (14-i+2)).const_mul _),← h,mul_sum]
  apply sum_congr rfl
  intro i hi
  rw [integral_const_mul]
  rcases par ⟨i,mem_range.mp hi⟩ with hc|hc
  · change coeff 14 i = 0 at hc
    simp [hc]
  · rw [momEq w u _ hc]
    ring

variable [Nonempty ι] {w}
theorem jetsInt (hw : ∀ i, 0 < w i) (n : ℕ) (hn : n ≤ 14) :
    Integrable (iteratedDeriv n (loss w u)) := by
  apply (limitInt w u n).mono' (((smoothLoss u hw).continuous_iteratedDeriv n
    (by exact_mod_cast (ENat.coe_lt_top n).le)).aestronglyMeasurable)
  exact .of_forall fun x => by rw [Real.norm_eq_abs]; exact majorant u hw n hn x

theorem derivative14 (hw : ∀ i, 0 < w i) :
    (∫ x, |iteratedDeriv 14 (loss w u) x|) ≤ (∑ i, w i)*87675733669120006410 := by
  rw [← limitEq w u]
  exact integral_mono (jetsInt u hw 14 le_rfl).abs (limitInt w u 14)
    (fun x => majorant u hw 14 le_rfl x)
#print axioms derivative14
end
end ContactsV3.Quad
