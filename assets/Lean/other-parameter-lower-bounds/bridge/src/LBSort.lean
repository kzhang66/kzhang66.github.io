/- AI-assisted. Single crossing on a finite menu. This avoids any global
   quantile rearrangement or assumptions on the signal and receiver. -/
import LBModel
namespace Four
open scoped ENNReal
noncomputable section
def offer (K : ℝ) (r : ℝ → ℝ≥0∞) (x u : ℝ) :=
  ENNReal.ofReal (K*(u-x)^2) + r u

theorem ordered_menu {ι : Type*} [LinearOrder ι] [Fintype ι] [Nonempty ι]
    {K : ℝ} (hK : 0 < K) (r : ℝ → ℝ≥0∞) (x u : ι → ℝ) (hx : StrictMono x) :
    ∃ v : ι → ℝ, Monotone v ∧ (∀ i, ∃ j, v i = u j) ∧
      ∀ i, offer K r (x i) (v i) ≤ offer K r (x i) (u i) := by
  classical
  by_cases h : ∀ j, r (u j) = ⊤
  · obtain ⟨j⟩ := ‹Nonempty ι›
    exact ⟨fun _ => u j, monotone_const, fun _ => ⟨j,rfl⟩, fun i => by simp [offer,h]⟩
  push_neg at h
  obtain ⟨a,ha⟩ := h
  have ex : ∀ i, ∃ j, ∀ l, offer K r (x i) (u j) ≤ offer K r (x i) (u l) := by
    intro i
    obtain ⟨j,_,hj⟩ := Finset.exists_min_image Finset.univ
      (fun j => offer K r (x i) (u j)) Finset.univ_nonempty
    exact ⟨j, fun l => hj l (Finset.mem_univ _)⟩
  choose p hp using ex
  have hf (i) : r (u (p i)) ≠ ⊤ := by
    have hh : offer K r (x i) (u a) < ⊤ :=
      ENNReal.add_lt_top.mpr ⟨ENNReal.ofReal_lt_top,lt_top_iff_ne_top.mpr ha⟩
    exact (ENNReal.add_lt_top.mp ((hp i a).trans_lt hh)).2.ne
  refine ⟨fun i => u (p i), ?_, fun i => ⟨p i,rfl⟩, fun i => hp i i⟩
  have cmp (i j) : K*(u (p i)-x i)^2 + (r (u (p i))).toReal ≤
      K*(u (p j)-x i)^2 + (r (u (p j))).toReal := by
    have ht (l) : offer K r (x i) (u (p l)) ≠ ⊤ :=
      (ENNReal.add_lt_top.mpr ⟨ENNReal.ofReal_lt_top,lt_top_iff_ne_top.mpr (hf l)⟩).ne
    have hh := (ENNReal.toReal_le_toReal (ht i) (ht j)).mpr (hp i (p j))
    simpa only [offer, ENNReal.toReal_add ENNReal.ofReal_ne_top (hf _),
      ENNReal.toReal_ofReal (mul_nonneg hK.le (sq_nonneg _))] using hh
  intro i j hij
  rcases hij.eq_or_lt with h | h
  · rw [h]
  change u (p i) ≤ u (p j)
  by_contra! bad
  have pp := mul_pos (mul_pos hK (sub_pos.mpr (hx h))) (sub_pos.mpr bad)
  linarith only [pp, cmp i j, cmp j i]
end
end Four
