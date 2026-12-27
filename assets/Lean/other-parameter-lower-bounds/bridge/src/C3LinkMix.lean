/- AI-assisted. Bernstein lower weights for the movements, risks and
   links. The latter require the minimum at each pair of adjacent sites. -/
import C3LinkSource
import C3LinkReflect
namespace ContactsV3.Link
open Four MeasureTheory Finset
noncomputable section
set_option maxHeartbeats 1400000

def lifted (N : ℕ) (D v : ℝ) (i : ℕ) := D * density (slice N D i v)

def Weights (N : ℕ) (D : ℝ) (w q : ℕ → ℝ) :=
  ∀ i ∈ range (2*N+1), Source.Weights D (Source.X N D i) (w i) (q i)

theorem at_site {N : ℕ} {D v : ℝ} {w q : ℕ → ℝ} (hw : Weights N D w q)
    (hd : 0 ≤ D) (hu : D ≤ 2) (hv : v ∈ Set.Icc (0:ℝ) 1)
    {i : ℕ} (hi : i ∈ range (2*N+1)) :
    mix D v (w i) (q i) (rev N w i) (rev N q i) ≤ lifted N D v i := by
  have hr := hw (2*N-i) (by rw [mem_range]; omega)
  rw [Source.X_rev D hi] at hr
  exact Source.envelope hd hu hv (hw i hi) hr

theorem at_edge {N : ℕ} {D v : ℝ} {w q : ℕ → ℝ} (hw : Weights N D w q)
    (hd : 0 ≤ D) (hu : D ≤ 2) (hv : v ∈ Set.Icc (0:ℝ) 1)
    {i : ℕ} (hi : i ∈ range (2*N)) :
    mix D v (min (w i) (w (i+1))) (min (q i) (q (i+1)))
      (min (rev N w i) (rev N w (i+1))) (min (rev N q i) (rev N q (i+1))) ≤
      min (lifted N D v i) (lifted N D v (i+1)) := by
  rw [mem_range] at hi
  refine le_min ?_ ?_
  · exact (mix_mono hd hu hv (min_le_left _ _) (min_le_left _ _)
      (min_le_left _ _) (min_le_left _ _)).trans (at_site hw hd hu hv (mem_range.mpr (by omega)))
  · exact (mix_mono hd hu hv (min_le_right _ _) (min_le_right _ _)
      (min_le_right _ _) (min_le_right _ _)).trans (at_site hw hd hu hv (mem_range.mpr (by omega)))

theorem mix_add (D v A B C E a b c e : ℝ) :
    mix D v (A+a) (B+b) (C+c) (E+e) = mix D v A B C E + mix D v a b c e := by
  unfold mix; ring

theorem mix_sum (D v : ℝ) (S : Finset ℕ) (A B C E : ℕ → ℝ) :
    mix D v (∑ i ∈ S, A i) (∑ i ∈ S, B i) (∑ i ∈ S, C i) (∑ i ∈ S, E i) =
      ∑ i ∈ S, mix D v (A i) (B i) (C i) (E i) := by
  simp only [mix,Finset.mul_sum,Finset.sum_add_distrib]

theorem mix_mul (D v A B C E U : ℝ) :
    mix D v (A*U) (B*U) (C*U) (E*U) = mix D v A B C E * U := by
  unfold mix; ring

theorem mix_edge (D v A B C E L U : ℝ) :
    mix D v (A/L*U) (B/L*U) (C/L*U) (E/L*U) = mix D v A B C E / L * U := by
  unfold mix; ring

theorem mix_path {N d : ℕ} {D v : ℝ} {w q : ℕ → ℝ} (hw : Weights N D w q)
    (hD : 0 ≤ D) (hu : D ≤ 2) (hv : v ∈ Set.Icc (0:ℝ) 1)
    {c h δ : ℝ} {R : ℝ → ℝ} {p : ℤ → ℝ} (hr : ∀ y, 0 ≤ R y)
    (hp : ∀ j, 0 ≤ p j) (hcap : ∀ j : ℤ, p j ≤ c*h^2*((j:ℝ)+δ)^2)
    (hd : 2 ≤ d) (a : ℕ → ℤ) :
    mix D v (path N d c h δ w p R a) (path N d c h δ q p R a)
      (path N d c h δ (rev N w) p R a) (path N d c h δ (rev N q) p R a) ≤
      path N d c h δ (lifted N D v) p R a := by
  unfold path
  rw [mix_add,mix_sum,mix_sum]
  apply add_le_add
  · apply Finset.sum_le_sum
    intro i hi
    rw [mix_mul]
    exact mul_le_mul_of_nonneg_right (at_site hw hD hu hv hi)
      (add_nonneg (sub_nonneg.mpr (hcap _)) (hr _))
  · apply Finset.sum_le_sum
    intro i hi
    rw [mix_edge]
    have hd' : (2:ℝ) ≤ d := by exact_mod_cast hd
    exact mul_le_mul_of_nonneg_right
      (div_le_div_of_nonneg_right (at_edge hw hD hu hv hi) (by linarith))
      (Finset.sum_nonneg (fun j _ => hp j))
end
end ContactsV3.Link
