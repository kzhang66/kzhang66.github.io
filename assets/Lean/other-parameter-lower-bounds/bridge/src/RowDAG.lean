/- AI-assisted. A separate composition rule for dependency-closed batches.
   The whole table need not be searched for each node. -/
import FastProof
namespace Four.Row

def Supported (g : Grid) (x : Node) : Prop :=
  ∀ h xs, x.hist <+: h → Legal g x.site h xs →
  base x ≤ cost g x.site h xs ∧
  ∀ a ys, xs = a :: ys → claim x a ≤ cost g x.site h xs

theorem support_of_local (g : Grid) (deps : List Node) (x : Node)
    (prev : ∀ y ∈ deps, Supported g y) (ok : localOK g deps x = true) :
    Supported g x := by
  intro h xs fits path
  cases xs with
  | nil =>
    have he : x.site = g.n := by generalize x.site = i at path ⊢; cases path; rfl
    simp [localOK,he] at ok
    simp [ok,cost]
  | cons a ys =>
    have eq : x.site < g.n ∧ a ≤ g.star ∧ allowed g a h = true ∧
        Legal g (x.site+1) (advance g a h) ys := by
      generalize x.site = i at path ⊢
      cases path with
      | step _ _ _ _ hi ha e t => exact ⟨hi,ha,e,t⟩
    rw [localOK,if_neg (Nat.ne_of_lt eq.1),Bool.and_eq_true] at ok
    have cap := of_decide_eq_true ok.1
    have t := List.all_eq_true.mp ok.2 a (List.mem_range.mpr (by omega))
    rw [allowed_prefix g a fits eq.2.2.1] at t
    simp only [Bool.not_true,Bool.false_or,Bool.and_eq_true,decide_eq_true_eq,
      Bool.or_eq_true,List.any_eq_true] at t
    have hclaim : claim x a ≤ cost g x.site h (a::ys) := by
      rcases t.2 with ⟨u,hu,hin⟩ | ⟨u,hu,hf⟩
      · simp [inherits] at hin
        obtain ⟨⟨⟨hs,_⟩,hsuf⟩,hle⟩ := hin
        rw [hs] at path ⊢
        exact Nat.le_trans hle ((prev u hu _ _ (hsuf.trans fits) path).2 _ _ rfl)
      · simp [follows] at hf
        obtain ⟨⟨hs,hsuf⟩,hle⟩ := hf
        have next := (prev u hu _ _ (hsuf.trans (advance_prefix g a fits))
          (by rw [hs]; exact eq.2.2.2)).1
        rw [hs] at next
        have payment := prefix_le_best (scatter g x.site a) h _ fits _ cap
        rw [cost]
        omega
    refine ⟨Nat.le_trans t.1 hclaim, ?_⟩
    intro b bs he
    cases he
    exact hclaim

theorem support_of_fast (g : Grid) (P : Nat → Nat) (deps : List Node) (x : Node)
    (len : Nat) (hs : scopeOK g P x.site len = true) (hd : g.d ≤ 250)
    (ha : g.star ≤ 255) (hl : x.hist.length ≤ len) (cap : len ≤ 59)
    (prev : ∀ y ∈ deps, Supported g y)
    (ok : fastLocal P g deps x = true) : Supported g x :=
  support_of_local g deps x prev (fast_local_sound P g deps x len hs hd ha hl cap ok)

end Four.Row
