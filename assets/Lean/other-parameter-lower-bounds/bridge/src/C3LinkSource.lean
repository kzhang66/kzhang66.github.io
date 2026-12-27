/- AI-assisted. Source cells for real integrands and the non-symmetric
   Bernstein combination at a single contact phase. -/
import C3LinkRecover
import SourceBernstein
import LBTranslate
namespace ContactsV3.Link
open Four MeasureTheory Source Finset
noncomputable section
set_option maxHeartbeats 1200000

def slice (N : ℕ) (D : ℝ) (i : ℕ) (v : ℝ) := X N D i + D*(v-1/2)

theorem slice_next (N : ℕ) (D : ℝ) (i : ℕ) (v : ℝ) :
    slice N D (i+1) v = slice N D i v + D := by
  unfold slice X; push_cast; ring

theorem bins (N : ℕ) {D : ℝ} (hd : 0 < D) {f : ℝ → ℝ}
    (hf : Integrable f) (hn : ∀ x, 0 ≤ f x)
    {G : ℝ → ℝ} (hg : Continuous G)
    (hm : ∀ v ∈ Set.Icc (0:ℝ) 1,
      G v ≤ ∑ i ∈ range (2*N+1), D*f (slice N D i v)) :
    (∫ v in (0:ℝ)..1, G v) ≤ ∫ x, f x := by
  let L := fun i : ℕ => X N D i-D/2
  let F := fun (i : ℕ) v => D*f (slice N D i v)
  have hF (i : ℕ) : F i = fun v => D*f (L i + D*v) := by
    funext v; unfold F slice L; rw [show X N D i+D*(v-1/2)=X N D i-D/2+D*v by ring]
  have hi (i : ℕ) (_ : i ∈ range (2*N+1)) : IntervalIntegrable (F i) volume 0 1 := by
    rw [hF]
    exact (((hf.comp_add_left (L i)).comp_smul hd.ne').const_mul D).intervalIntegrable
  have hj : IntervalIntegrable (fun v => ∑ i ∈ range (2*N+1), F i v) volume 0 1 := by
    simpa only [← Finset.sum_apply] using IntervalIntegrable.sum _ hi
  have he (i : ℕ) :
      (∫ v in (0:ℝ)..1, F i v) = ∫ x in (L i)..(L (i+1)), f x := by
    rw [hF,intervalIntegral.integral_const_mul,intervalIntegral.integral_comp_mul_left
      (fun x => f (L i+x)) hd.ne',mul_zero,mul_one,intervalIntegral.integral_comp_add_left,
      add_zero,show L i+D=L (i+1) by unfold L X; push_cast; ring,
      smul_eq_mul,← mul_assoc,mul_inv_cancel₀ hd.ne',one_mul]
  have h := intervalIntegral.integral_mono_on zero_le_one (hg.intervalIntegrable _ _) hj hm
  rw [intervalIntegral.integral_finset_sum hi] at h
  simp_rw [he] at h
  rw [intervalIntegral.sum_integral_adjacent_intervals (fun _ _ => hf.intervalIntegrable)] at h
  have hl : L 0 ≤ L (2*N+1) := by unfold L X; push_cast; gcongr; linarith [Nat.cast_nonneg (α:=ℝ) N]
  rw [intervalIntegral.integral_of_le hl] at h
  exact h.trans (setIntegral_le_integral hf (Filter.Eventually.of_forall hn))

def mix (D v A B C E : ℝ) :=
  b0 D v*A + b1 D v*B + b0 D (1-v)*C + b1 D (1-v)*E

theorem mix_mono {D v A B C E A' B' C' E' : ℝ} (hd : 0 ≤ D) (hu : D ≤ 2)
    (hv : v ∈ Set.Icc (0:ℝ) 1) (h1 : A ≤ A') (h2 : B ≤ B')
    (h3 : C ≤ C') (h4 : E ≤ E') : mix D v A B C E ≤ mix D v A' B' C' E' := by
  have hv' : 1-v ∈ Set.Icc (0:ℝ) 1 := ⟨by linarith [hv.2],by linarith [hv.1]⟩
  exact add_le_add (add_le_add (add_le_add
    (mul_le_mul_of_nonneg_left h1 (b0_nn hd hu hv))
    (mul_le_mul_of_nonneg_left h2 (b1_nn hd hu hv)))
    (mul_le_mul_of_nonneg_left h3 (b0_nn hd hu hv')))
    (mul_le_mul_of_nonneg_left h4 (b1_nn hd hu hv'))

theorem mix_int (D A B C E : ℝ) :
    (∫ v in (0:ℝ)..1, mix D v A B C E) =
      PhaseLift.m0 D * ((A+C)/2) + PhaseLift.m1 D * ((B+E)/2) := by
  let F := fun v => mix D v A B C E
  let G := fun v => mix D v (A+C) (B+E) (A+C) (B+E)
  have hF : Continuous F := by unfold F mix b0 b1 T; fun_prop
  have he : G = fun v => F v + F (1-v) := by
    funext v; unfold F G mix; rw [sub_sub_cancel]; ring
  have hm : (∫ v in (0:ℝ)..1, G v) = Four.m0 D*(A+C)+Four.m1 D*(B+E) :=
    Source.integrate D _ _
  rw [he,intervalIntegral.integral_add (hF.intervalIntegrable _ _)
    (Continuous.intervalIntegrable (by fun_prop) _ _),intervalIntegral.integral_comp_sub_left,
    sub_self,sub_zero] at hm
  change (∫ v in (0:ℝ)..1, F v) = Four.m0 D*((A+C)/2)+Four.m1 D*((B+E)/2)
  linarith only [hm]
end
end ContactsV3.Link
