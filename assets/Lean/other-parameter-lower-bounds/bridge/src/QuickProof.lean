/- AI-assisted. Soundness of reducing the action checks to the parent's listed
   entries. Even malformed or duplicate entries cannot create a false bound. -/
import Quick
namespace Four.Row

theorem q_sum_eq (b m v t : Nat) : qSum b m v t = subtotal b m v t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [qSum,subtotal,ih]
    rfl

theorem q_next_eq (P : Nat → Nat) (g : Grid) (x : Node) (a : Nat) :
    qNext P g x a = fastFollows P g x a := by
  funext y
  simp only [qNext,fastFollows,qScatter,faster,q_sum_eq]

theorem lookup_member {e : List (Nat × Nat)} {a b : Nat} (h : e.lookup a = some b) :
    (a,b) ∈ e := by
  obtain ⟨l,r,he,_⟩ := List.lookup_eq_some_iff.mp h
  rw [he]
  exact List.mem_append_right _ List.mem_cons_self

theorem q_inherit_sound (P : Nat → Nat) (g : Grid) (y x : Node) (ds : List Node)
    (hi : x.site < g.n) (ok : qInherit P g y x ds = true) :
    fastLocal P g (y::ds) x = true := by
  simp only [qInherit,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq,List.all_eq_true] at ok
  obtain ⟨⟨⟨⟨⟨⟨⟨len,site⟩,short⟩,suf⟩,bound⟩,baseB⟩,bounds⟩,test⟩ := ok
  rw [fastLocal,if_neg (Nat.ne_of_lt hi),Bool.and_eq_true,List.all_eq_true]
  refine ⟨decide_eq_true len,?_⟩
  intro a _
  by_cases ha : allowed g a x.hist = true
  · simp only [ha,Bool.not_true,Bool.false_or,Bool.and_eq_true,decide_eq_true_eq,Bool.or_eq_true]
    have hx : base x ≤ claim x a ∧ claim x a ≤ x.bound := by
      unfold claim
      cases e : x.entries.lookup a with
      | none => exact ⟨baseB,Nat.le_refl _⟩
      | some v => exact bounds (a,v) (lookup_member e)
    refine ⟨hx.1,?_⟩
    have use_parent (h : claim x a ≤ claim y a) :
        (y::ds).any (inherits x a) = true := by
      apply List.any_eq_true.mpr
      exact ⟨y,List.mem_cons_self,by simp [inherits,site,short,suf,h]⟩
    cases e : y.entries.lookup a with
    | none =>
      left
      apply use_parent
      simpa [claim,e] using (Nat.le_trans hx.2 bound)
    | some v =>
      have ht := test (a,v) (lookup_member e)
      simp only [Bool.or_eq_true,decide_eq_true_eq,ha,Bool.not_true,Bool.false_eq_true,
        or_false,q_next_eq] at ht
      rcases ht with (hb|hle) | hf
      · left
        apply use_parent
        simpa [claim,e] using Nat.le_trans hx.2 hb
      · left
        apply use_parent
        simpa [claim,e] using hle
      · right
        simp [hf]
  · simp [ha]

theorem compact_sound (P : Nat → Nat) (g : Grid) (ds : List Node) (x : Node)
    (hi : x.site < g.n) (ok : compact P g ds x = true) :
    fastLocal P g ds x = true := by
  cases ds with
  | nil => exact ok
  | cons y ys =>
    simp only [compact] at ok
    split at ok
    · exact ok
    · exact q_inherit_sound _ _ _ _ _ hi ok

theorem q_run_sound {g : Grid} {P : Nat → Nat}
    (stream : ∀ j < g.n, streamOK g P j = true)
    (bounds : g.d ≤ 250 ∧ g.star ≤ 255 ∧ g.limit ≤ 59)
    (w first count : Nat) (ok : qRun g P w first count = true) :
    Holds g w first → Holds g w (first+count) := by
  apply run_sound stream bounds
  rw [runPage,List.all_eq_true]
  intro i hi
  have h := List.all_eq_true.mp ok i hi
  simp only [qStep,Bool.and_eq_true,decide_eq_true_eq] at h
  simp only [pageStep,Bool.and_eq_true,decide_eq_true_eq]
  exact ⟨h.1,compact_sound _ _ _ _ h.1.1.1 h.2⟩

end Four.Row
