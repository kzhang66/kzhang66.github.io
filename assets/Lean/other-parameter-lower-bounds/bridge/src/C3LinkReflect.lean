/- AI-assisted. Reflect the unrestricted row before truncating the alphabet.
   The shift k accounts for the phase 1/2 being its own opposite modulo 1. -/
import C3LinkPath
namespace ContactsV3.Link
open Finset
noncomputable section
set_option maxHeartbeats 1500000

def rev (N : ℕ) (w : ℕ → ℝ) (i : ℕ) := w (2*N-i)
def mirror (N : ℕ) (k : ℤ) (a : ℕ → ℤ) (i : ℕ) := -a (2*N-i)-k

theorem mirror_order {N d : ℕ} {a : ℕ → ℤ} (ha : Ordered N d a) (k : ℤ) :
    Ordered N d (mirror N k a) := by
  intro i hi
  have h := ha (2*N-(i+1)) (by omega)
  rw [show 2*N-(i+1)+1=2*N-i by omega] at h
  unfold mirror
  omega

theorem mirror_sum {k : ℤ} {p p' : ℤ → ℝ}
    (hp : ∀ j, p' (-j-k)=p j) (u v : ℤ) :
    (∑ j ∈ Finset.Ioo (-u-k) (-v-k), p' j) = ∑ j ∈ Finset.Ioo v u, p j := by
  symm
  apply Finset.sum_bij (fun j _ => -j-k)
  · intro j hj
    rw [Finset.mem_Ioo] at hj ⊢
    omega
  · intro j _ i _ h
    omega
  · intro i hi
    rw [Finset.mem_Ioo] at hi
    exact ⟨-i-k,Finset.mem_Ioo.mpr (by omega),by omega⟩
  · intro i _
    exact (hp i).symm

theorem mirror_path {N d : ℕ} {δ δ' : ℝ} {k : ℤ} (hk : δ+δ' = k)
    {p p' : ℤ → ℝ} (hp : ∀ j, p' (-j-k)=p j)
    (c h : ℝ) (w : ℕ → ℝ) (a : ℕ → ℤ) (R : ℝ → ℝ) :
    path N d c h δ' w p' (fun y => R (-y)) (mirror N k a) =
      path N d c h δ (rev N w) p R a := by
  unfold path
  apply congrArg₂ (· + ·)
  · rw [← Finset.sum_range_reflect]
    apply Finset.sum_congr rfl
    intro i hi
    rw [Finset.mem_range] at hi
    simp only [Nat.add_sub_cancel,mirror,rev,show 2*N-(2*N-i)=i by omega,hp,Int.cast_sub,
      Int.cast_neg,Nat.cast_sub (by omega : i ≤ 2*N)]
    push_cast
    rw [show -(a i:ℝ)-k+δ' = -((a i:ℝ)+δ) by linarith,neg_sq]
    congr 3
    rw [← hk]; ring
  · rw [← Finset.sum_range_reflect]
    apply Finset.sum_congr rfl
    intro i hi
    rw [mem_range] at hi
    rw [show 2*N-1-i=2*N-(i+1) by omega, show 2*N-(i+1)+1=2*N-i by omega]
    simp only [rev,mirror,show 2*N-(2*N-i)=i by omega,show 2*N-(2*N-(i+1))=i+1 by omega,
      mirror_sum hp]
    rw [min_comm]

theorem reflect_test {N d : ℕ} {δ δ' : ℝ} {k : ℤ} (hk : δ+δ' = k)
    {p p' : ℤ → ℝ} (hp : ∀ j, p' (-j-k)=p j)
    {c h : ℝ} {w : ℕ → ℝ} {R : ℝ → ℝ} {B : ℝ}
    (ht : Test N d c h δ' w p' (fun y => R (-y)) B) :
    Test N d c h δ (rev N w) p R B := by
  intro t a ha
  rw [← mirror_path hk hp]
  have he : (fun y => R (-(y+ -t))) = fun y => R (-y+t) := by
    funext y; congr 1; ring
  have hb := ht (-t) _ (mirror_order ha k)
  rw [he] at hb
  exact hb
end
end ContactsV3.Link
