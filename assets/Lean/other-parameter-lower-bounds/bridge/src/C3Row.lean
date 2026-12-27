/- AI-assisted. WITSROW2 integer semantics. The letter index is signed displacement
   plus the radius. In particular the two signs never share a fee lookup.
   Histories are represented newest first. -/
import RowProof
namespace ContactsV3.Row
open Four.Row
abbrev Links := Nat → Nat → Nat → Nat

def movement (g : Grid) (i a : Nat) : Nat :=
  (g.fees.getD i []).getD a 0

def link (g : Grid) (links : Links) (i a : Nat) : List Nat → Nat
  | [] => 0
  | b::_ => if 0 < i ∧ a < g.star ∧ b < g.star ∧ a ≤ b ∧ b ≤ g.d+a
            then links i b a else 0

def payment (g : Grid) (links : Links) (i a : Nat) (h : List Nat) :=
  movement g i a + link g links i a h

theorem payment_prefix (g : Grid) (links : Links) (i a : Nat) {z h : List Nat}
    (hp : z <+: h) : payment g links i a z ≤ payment g links i a h := by
  obtain ⟨t,rfl⟩ := hp
  unfold payment
  cases z with
  | nil => simp [link]
  | cons b l => exact Nat.le_refl _

def cost (g : Grid) (links : Links) (i : Nat) (h : List Nat) : List Nat → Nat
  | [] => 0
  | a::xs => payment g links i a h + best (scatter g i a) h g.limit +
    cost g links (i+1) (advance g a h) xs

def nextOK (g : Grid) (links : Links) (x : Node) (a : Nat) (y : Node) : Bool :=
  y.site == x.site + 1 && decide (y.hist <+: advance g a x.hist) &&
    (decide (claim x a ≤ payment g links x.site a x.hist + base y) ||
     decide (claim x a ≤ payment g links x.site a x.hist + scatter g x.site a x.hist + base y))

def rowOK (g : Grid) (links : Links) (table : List Node) (x : Node) : Bool :=
  if x.site = g.n then base x == 0 else
    decide (x.hist.length ≤ g.limit) &&
    (List.range (g.star+1)).all fun a =>
       !allowed g a x.hist ||
       (decide (base x ≤ claim x a) &&
       (table.any (inherits x a) || table.any (nextOK g links x a)))

def accept (g : Grid) (links : Links) (table : List Node) (target : Nat) : Bool :=
  table.all (rowOK g links table) &&
  table.any (fun x => x.site == 0 && x.hist == [] && base x == target)

theorem table_sound (g : Grid) (links : Links) (table : List Node)
    (checked : table.all (rowOK g links table) = true)
    {i : Nat} {h xs : List Nat} (legal : Legal g i h xs) :
    ∀ x ∈ table, x.site = i → x.hist <+: h → base x ≤ cost g links i h xs := by
  induction legal with
  | stop h =>
    intro x hx he _
    have hc := List.all_eq_true.mp checked x hx
    simp [rowOK, he] at hc
    simp [cost,hc]
  | step i h a xs lt ha ok _ ih =>
    intro x hx he hp
    have step (n : Nat) :
        ∀ y ∈ table, y.site = i → y.hist <+: h → y.hist.length ≤ n →
          base y ≤ claim y a ∧ claim y a ≤ cost g links i h (a :: xs) := by
      induction n using Nat.strongRecOn with
      | ind n shorter =>
        intro y hy heq fits hn
        have hc := List.all_eq_true.mp checked y hy
        rw [rowOK, if_neg (by omega), Bool.and_eq_true] at hc
        have cap := of_decide_eq_true hc.1
        have t := List.all_eq_true.mp hc.2 a (List.mem_range.mpr (by omega))
        rw [allowed_prefix g a fits ok] at t
        simp only [Bool.not_true, Bool.false_or, Bool.and_eq_true, decide_eq_true_eq,
          Bool.or_eq_true,List.any_eq_true] at t
        refine ⟨t.1, ?_⟩
        rcases t.2 with ⟨z,hz,hin⟩ | ⟨z,hz,hf⟩
        · simp [inherits] at hin
          obtain ⟨⟨⟨hs,hlen⟩,hsuf⟩,hle⟩ := hin
          exact Nat.le_trans hle (shorter z.hist.length (by omega) z hz (hs.symm.trans heq)
            (hsuf.trans fits) (Nat.le_refl _)).2
        · simp [nextOK,heq] at hf
          obtain ⟨⟨hs,hsuf⟩,hle⟩ := hf
          have next := ih z hz hs (hsuf.trans (advance_prefix g a fits))
          have move := payment_prefix g links i a fits
          have hsct := prefix_le_best (scatter g i a) h _ fits _ cap
          rw [cost]
          omega
    have p := step _ x hx he hp (Nat.le_refl _)
    exact Nat.le_trans p.1 p.2

theorem accept_sound (g : Grid) (links : Links) (table : List Node) (target : Nat)
    (checked : accept g links table target = true) :
    ∀ xs, Legal g 0 [] xs → target ≤ cost g links 0 [] xs := by
  intro xs legal
  rw [accept,Bool.and_eq_true,List.any_eq_true] at checked
  obtain ⟨all,x,hx,hc⟩ := checked
  simp at hc
  rw [← hc.2]
  exact table_sound g links table all legal x hx hc.1.1 (by rw [hc.1.2]; exact List.prefix_refl _)


def Supported (g : Grid) (links : Links) (x : Node) : Prop :=
  ∀ h xs, x.hist <+: h → Legal g x.site h xs →
  base x ≤ cost g links x.site h xs ∧
  ∀ a ys, xs = a :: ys → claim x a ≤ cost g links x.site h xs

theorem support_of_local (g : Grid) (links : Links) (deps : List Node) (x : Node)
    (prev : ∀ y ∈ deps, Supported g links y) (ok : rowOK g links deps x = true) :
    Supported g links x := by
  intro h xs fits path
  cases xs with
  | nil =>
    have he : x.site = g.n := by generalize x.site = i at path ⊢; cases path; rfl
    simp [rowOK,he] at ok
    simp [ok,cost]
  | cons a ys =>
    have eq : x.site < g.n ∧ a ≤ g.star ∧ allowed g a h = true ∧
        Legal g (x.site+1) (advance g a h) ys := by
      generalize x.site = i at path ⊢
      cases path with
      | step _ _ _ _ hi ha e t => exact ⟨hi,ha,e,t⟩
    rw [rowOK,if_neg (Nat.ne_of_lt eq.1),Bool.and_eq_true] at ok
    have cap := of_decide_eq_true ok.1
    have t := List.all_eq_true.mp ok.2 a (List.mem_range.mpr (by omega))
    rw [allowed_prefix g a fits eq.2.2.1] at t
    simp only [Bool.not_true,Bool.false_or,Bool.and_eq_true,decide_eq_true_eq,
      Bool.or_eq_true,List.any_eq_true] at t
    have hclaim : claim x a ≤ cost g links x.site h (a::ys) := by
      rcases t.2 with ⟨u,hu,hin⟩ | ⟨u,hu,hf⟩
      · simp [inherits] at hin
        obtain ⟨⟨⟨hs,_⟩,hsuf⟩,hle⟩ := hin
        rw [hs] at path ⊢
        exact Nat.le_trans hle ((prev u hu _ _ (hsuf.trans fits) path).2 _ _ rfl)
      · simp [nextOK] at hf
        obtain ⟨⟨hs,hsuf⟩,hle⟩ := hf
        have next := (prev u hu _ _ (hsuf.trans (advance_prefix g a fits))
          (by rw [hs]; exact eq.2.2.2)).1
        rw [hs] at next
        have move := payment_prefix g links x.site a fits
        have hsct := prefix_le_best (scatter g x.site a) h _ fits _ cap
        rw [cost]
        omega
    refine ⟨Nat.le_trans t.1 hclaim, ?_⟩
    intro b bs he
    cases he
    exact hclaim

end ContactsV3.Row
