/- AI-assisted. The full ordered lattice lower bound conditional only on
   the finite Bellman lower bound and fourth-order sampling inequality. -/
import LatticeCost
import LBSort
namespace Four.Lattice
open Four.Sample Finset MeasureTheory
open scoped ENNReal
noncomputable section
set_option maxHeartbeats 3000000

def Bellman (p : Params) (w : ℕ → ℕ) (target : ℕ) : Prop :=
  ∀ xs, Row.Legal (make p w) 0 [] xs → ∀ z, (target:ℝ) ≤ Row.sampled (make p w) z 0 xs

theorem from_table (p : Params) (w : ℕ → ℕ) (target : ℕ) (table : List Row.Node)
    (checked : Row.verify (make p w) table target = true) : Bellman p w target :=
  Row.sampled_sound (make p w) table target checked

def Sampling (p : Params) (w : ℕ → ℕ) (N : ℕ) (h : ℝ) : Prop :=
  ∀ (u : Fin (2*N+1) → ℤ) (G : ℝ → ℝ), Measurable G → ∃ z : ℕ → ℝ,
    ENNReal.ofReal (∑ i : Fin (2*N+1), (w i:ℝ)/2^72 * sampledRisk p w N h z (u i)) ≤
      ∑ i : Fin (2*N+1), ENNReal.ofReal ((w i:ℝ)/2^72) * risk G (u i*h)

theorem from_bellman (p : Params) (w : ℕ → ℕ) (N target : ℕ) {c h : ℝ}
    (ok : ValidInput p c h) (hh : 0 < h) (hn : p.n = 2*N+1)
    (bellman : Bellman p w target)
    (u : Fin (2*N+1) → ℤ) (hu : Monotone u) (z : ℕ → ℝ) :
    (target:ℝ)/10^11 ≤ ∑ i : Fin (2*N+1), physical p w N i c h z (u i) := by
  let v (i : ℕ) := if hi : i < 2*N+1 then u ⟨i,hi⟩ else 0
  have hmon (i : ℕ) (hi : i+1 < (make p w).n) : v i ≤ v (i+1) := by
    change i+1 < p.n at hi
    rw [hn] at hi
    rw [show v i = u ⟨i,by omega⟩ by simp [v,show i < 2*N+1 by omega],
      show v (i+1) = u ⟨i+1,hi⟩ by simp [v,hi]]
    apply hu
    exact Nat.le_succ _
  have hb := bellman _ (legal_path (make p w) N v hmon) (recv p N h z)
  apply le_trans (div_le_div_of_nonneg_right hb (by positivity : (0:ℝ) ≤ 10^11))
  apply le_trans (total_le ok hh w N v z 0 p.n (by omega))
  simp only [zero_add]
  rw [hn,← Fin.sum_univ_eq_sum_range]
  apply le_of_eq
  apply Finset.sum_congr rfl
  intro i _
  simp [v]

theorem from_sampling (p : Params) (w : ℕ → ℕ) (N target : ℕ) {c h : ℝ}
    (ok : ValidInput p c h) (hh : 0 < h) (hn : p.n = 2*N+1)
    (bellman : Bellman p w target) (sampling : Sampling p w N h)
    (u : Fin (2*N+1) → ℤ) (hu : Monotone u) (G : ℝ → ℝ) (hg : Measurable G) :
    ENNReal.ofReal ((target:ℝ)/10^11) ≤ ∑ i : Fin (2*N+1),
      ENNReal.ofReal ((w i:ℝ)/2^72) * offer c (risk G) (((i.val:ℝ)-N)*p.d*h) ((u i:ℝ)*h) := by
  obtain ⟨z,hz⟩ := sampling u G hg
  have hb := from_bellman p w N target ok hh hn bellman u hu z
  simp only [physical,mul_add,Finset.sum_add_distrib] at hb
  apply le_trans (ENNReal.ofReal_le_ofReal hb)
  simp only [offer,mul_add,Finset.sum_add_distrib]
  apply le_trans ENNReal.ofReal_add_le
  apply add_le_add _ hz
  have hc : 0 ≤ c := by rw [ok.cost]; positivity
  rw [ENNReal.ofReal_sum_of_nonneg (by intros; positivity)]
  apply le_of_eq
  apply Finset.sum_congr rfl
  intro i _
  rw [ENNReal.ofReal_mul (by positivity)]
end
end Four.Lattice
