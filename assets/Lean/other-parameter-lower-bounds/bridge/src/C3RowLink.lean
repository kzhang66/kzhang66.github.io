/- AI-assisted. Bridge to the shifted charged-path objective of II.4.
   The observation sampling obligation is explicit and applies to the full
   ordered sequence before overflow truncation. -/
import C3RowFee
import C3LinkPath
namespace ContactsV3.Row
open Four.Row Finset
noncomputable section
set_option maxHeartbeats 2000000

def preceding (g : Grid) (a : ℕ → ℤ) (i : ℕ) (l : List ℕ) :=
  if i=0 then l=[] else ∃ q, l=advance g (act g (a (i-1))) q

def incoming (g : Grid) (w : ℕ → ℝ) (p : ℤ → ℝ) (a : ℕ → ℤ) (i : ℕ) : ℝ :=
  if i=0 then 0 else edge w p g.d i (a (i-1)) (a i)

def observation (g : Grid) (z : ℕ → ℝ) (a : ℕ → ℤ) (i : ℕ) :=
  unit g * charge g z i (act g (a i)) / 10^11

variable {g : Grid} {links : Links} {w : ℕ → ℝ} {p : ℤ → ℝ} {c h δ : ℝ}

theorem incoming_le (ok : Fees g links w p c h δ) {a : ℕ → ℤ} {i : ℕ} {l : List ℕ}
    (hi : i < g.n) (prev : preceding g a i l) :
    (link g links i (act g (a i)) l:ℝ)/10^11 ≤ incoming g w p a i := by
  unfold preceding at prev
  unfold incoming
  split at prev
  next he => simp [he,prev,link]
  next he =>
    obtain ⟨q,rfl⟩ := prev
    rw [if_neg he]
    exact edge_le ok hi (by omega) _ _ _

theorem paths_le (ok : Fees g links w p c h δ) (a : ℕ → ℤ) (z : ℕ → ℝ)
    (i m : ℕ) (l : List ℕ) (hs : i+m ≤ g.n) (prev : preceding g a i l) :
    sampled g links z i l (path g a i m) / 10^11 ≤
      ∑ k ∈ range m, (w (i+k)*net c h δ p (a (i+k)) + incoming g w p a (i+k)
        + observation g z a (i+k)) := by
  induction m generalizing i l with
  | zero => simp [path,sampled]
  | succ m ih =>
    rw [path,sampled,add_div,add_div,sum_range_succ',add_comm,add_zero]
    apply add_le_add
    · have hprev : preceding g a (i+1) (advance g (act g (a i)) l) := by
        simp only [preceding,Nat.succ_ne_zero,if_false,Nat.add_sub_cancel]
        exact ⟨l,rfl⟩
      apply le_trans (ih (i+1) _ (by omega) hprev)
      exact le_of_eq (Finset.sum_congr rfl fun k _ => by rw [show i+(k+1)=i+1+k by omega])
    · rw [payment,Nat.cast_add,add_div]
      exact add_le_add (add_le_add (movement_le ok (by omega) _) (incoming_le ok (by omega) prev)) le_rfl

def Sampling (g : Grid) (N : ℕ) (w : ℕ → ℝ) (h δ : ℝ) (R : ℝ → ℝ) (E : ℝ) :=
  ∀ t : ℝ, ∀ a : ℕ → ℤ, Link.Ordered N g.d a → ∃ z : ℕ → ℝ,
   (∑ i ∈ range (2*N+1), observation g z a i) ≤
   (∑ i ∈ range (2*N+1), w i * R (h*(((i:ℝ)-N)*g.d+a i+δ)+t)) + E

theorem test_from_root {N target : ℕ} {R : ℝ → ℝ} {E : ℝ}
    (hn : g.n = 2*N+1) (ok : Fees g links w p c h δ)
    (root : ∀ xs, Legal g 0 [] xs → target ≤ cost g links 0 [] xs)
    (obs : Sampling g N w h δ R E) :
    Link.Test N g.d c h δ w p R ((target:ℝ)/10^11-E) := by
  intro t a ha
  obtain ⟨z,hz⟩ := obs t a ha
  have ho : Ordered g a := by
    intro i hi
    have he := ha i (by omega)
    omega
  have h1 := div_le_div_of_nonneg_right (from_root root _ (path_legal ho) z)
    (show (0:ℝ) ≤ 10^11 by norm_num)
  have h2 := h1.trans (paths_le ok a z 0 g.n [] (by omega) (by simp [preceding]))
  rw [hn] at h2
  simp only [zero_add,Finset.sum_add_distrib] at h2
  have he : (∑ i ∈ range (2*N+1), incoming g w p a i) =
      ∑ i ∈ range (2*N), min (w i) (w (i+1)) / ((g.d:ℝ)-1) *
        ∑ j ∈ Finset.Ioo (a (i+1)) (a i), p j := by
    rw [Finset.sum_range_succ']
    simp [incoming,edge]
  rw [he] at h2
  unfold Link.path
  simp only [mul_add,Finset.sum_add_distrib] at hz ⊢
  unfold net at h2
  linarith only [h2,hz]

end
end ContactsV3.Row
