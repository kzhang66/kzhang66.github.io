/- AI-assisted. An untrusted finite Bellman table, checked with arbitrary-precision
   natural number arithmetic. Histories are newest first, so suffixes in time
   order are list prefixes. A star clears the history. -/
import Std
namespace Four.Row

structure Grid where
  n : Nat
  d : Nat
  r : Nat
  rad : Nat
  limit : Nat
  obs : Nat
  mesh : Nat
  fees : List (List Nat)
  masses : List (List Nat)

def Grid.star (g : Grid) : Nat := 2*g.r + 1

def dist (a b : Nat) := (a - b) + (b - a)

def fee (g : Grid) (i a : Nat) := ((g.fees.getD i []).getD (dist a g.r) 0)

def mass (g : Grid) (i t : Nat) :=
  if t ≤ 2*g.rad then (g.masses.getD i []).getD (dist t g.rad) 0 else 0

def old (g : Grid) (i a t j : Nat) : List Nat → Nat × Nat
  | [] => (0,0)
  | z :: zs =>
    let gap := g.d * j + a - z
    let m := mass g (i-j) (t + gap * g.obs)
    let p := old g i a t (j+1) zs
    (m + p.1, gap*m + p.2)

def sample (g : Grid) (i a : Nat) (h : List Nat) (t : Nat) : Nat :=
  let bm := old g i a t 1 h
  let v := mass g i t
  bm.2 * (bm.2 * v / (v + bm.1)) / bm.1

def sumSeq (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | t+1 => f t + sumSeq f t

def scatter (g : Grid) (i a : Nat) (h : List Nat) : Nat :=
  if a = g.star ∨ h = [] then 0 else
  sumSeq (sample g i a h) (2*g.rad + 1) * 1000 * g.mesh * g.mesh / 2^56

def best (f : List Nat → Nat) (h : List Nat) : Nat → Nat
  | 0 => f []
  | l+1 => max (f (h.take (l+1))) (best f h l)

theorem prefix_le_best (f : List Nat → Nat) (h z : List Nat)
    (hp : z <+: h) (l : Nat) (hl : z.length ≤ l) : f z ≤ best f h l := by
  induction l with
  | zero =>
    have hz : z = [] := List.length_eq_zero_iff.mp (by omega)
    rw [hz,best]; exact Nat.le_refl _
  | succ l ih =>
    rw [best]
    by_cases hlen : z.length = l+1
    · have e := List.prefix_iff_eq_take.mp hp
      rw [hlen] at e
      exact Nat.le_trans (Nat.le_of_eq (congrArg f e)) (Nat.le_max_left _ _)
    · exact Nat.le_trans (ih (by omega)) (Nat.le_max_right _ _)

def allowed (g : Grid) (a : Nat) (h : List Nat) : Bool :=
  a == g.star || decide (h.headD 0 ≤ g.d + a)

def advance (g : Grid) (a : Nat) (h : List Nat) : List Nat :=
  if a = g.star then [] else a :: h

theorem allowed_prefix (g : Grid) (a : Nat) {z h : List Nat} (hp : z <+: h)
    (ha : allowed g a h = true) : allowed g a z = true := by
  obtain ⟨t,rfl⟩ := hp
  cases z with
  | nil => simp [allowed,List.headD]
  | cons x xs => exact ha

theorem advance_prefix (g : Grid) (a : Nat) {z h : List Nat} (hp : z <+: h) :
    advance g a z <+: advance g a h := by
  unfold advance
  split
  · exact List.prefix_refl _
  · exact (List.prefix_cons_inj _).mpr hp

inductive Legal (g : Grid) : Nat → List Nat → List Nat → Prop where
  | stop (h) : Legal g g.n h []
  | step (i h a xs) (lt : i < g.n) (ha : a ≤ g.star)
      (ok : allowed g a h = true) (tail : Legal g (i+1) (advance g a h) xs) :
      Legal g i h (a :: xs)

def cost (g : Grid) (i : Nat) (h : List Nat) : List Nat → Nat
  | [] => 0
  | a :: xs =>
    fee g i a + best (scatter g i a) h g.limit +
      cost g (i+1) (advance g a h) xs

structure Node where
  site : Nat
  hist : List Nat
  bound : Nat
  entries : List (Nat × Nat)
deriving DecidableEq, Repr

def claim (x : Node) (a : Nat) : Nat :=
  match x.entries.lookup a with
  | some u => u
  | none => x.bound

def base (x : Node) : Nat :=
  match x.entries with
  | [] => x.bound
  | (_,v) :: _ => v

def inherits (x : Node) (a : Nat) (y : Node) : Bool :=
  x.site == y.site && decide (y.hist.length < x.hist.length) &&
  decide (y.hist <+: x.hist) && decide (claim x a ≤ claim y a)

def follows (g : Grid) (x : Node) (a : Nat) (y : Node) : Bool :=
  y.site == x.site + 1 && decide (y.hist <+: advance g a x.hist) &&
    (decide (claim x a ≤ fee g x.site a + base y) ||
     decide (claim x a ≤ fee g x.site a + scatter g x.site a x.hist + base y))

def localOK (g : Grid) (table : List Node) (x : Node) : Bool :=
  if x.site = g.n then base x == 0 else
    decide (x.hist.length ≤ g.limit) &&
    (List.range (g.star+1)).all fun a =>
       !allowed g a x.hist ||
       (decide (base x ≤ claim x a) &&
       (table.any (inherits x a) || table.any (follows g x a)))

def verify (g : Grid) (table : List Node) (target : Nat) : Bool :=
  table.all (localOK g table) &&
  table.any (fun x => x.site == 0 && x.hist == [] && base x == target)

theorem table_sound (g : Grid) (table : List Node)
    (checked : table.all (localOK g table) = true)
    {i : Nat} {h xs : List Nat} (legal : Legal g i h xs) :
    ∀ x ∈ table, x.site = i → x.hist <+: h → base x ≤ cost g i h xs := by
  induction legal with
  | stop h =>
    intro x hx he _
    have hc := List.all_eq_true.mp checked x hx
    simp [localOK, he] at hc
    simp [cost,hc]
  | step i h a xs lt ha ok _ ih =>
    intro x hx he hp
    have step (n : Nat) :
        ∀ y ∈ table, y.site = i → y.hist <+: h → y.hist.length ≤ n →
          base y ≤ claim y a ∧ claim y a ≤ cost g i h (a :: xs) := by
      induction n using Nat.strongRecOn with
      | ind n shorter =>
        intro y hy heq fits hn
        have hc := List.all_eq_true.mp checked y hy
        rw [localOK, if_neg (by omega), Bool.and_eq_true] at hc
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
        · simp [follows,heq] at hf
          obtain ⟨⟨hs,hsuf⟩,hle⟩ := hf
          have next := ih z hz hs (hsuf.trans (advance_prefix g a fits))
          have payment := prefix_le_best (scatter g i a) h _ fits _ cap
          rw [cost]
          omega
    have p := step _ x hx he hp (Nat.le_refl _)
    exact Nat.le_trans p.1 p.2

theorem verify_sound (g : Grid) (table : List Node) (target : Nat)
    (checked : verify g table target = true) :
    ∀ xs, Legal g 0 [] xs → target ≤ cost g 0 [] xs := by
  intro xs legal
  rw [verify,Bool.and_eq_true,List.any_eq_true] at checked
  obtain ⟨all,x,hx,hc⟩ := checked
  simp at hc
  rw [← hc.2]
  exact table_sound g table all legal x hx hc.1.1 (by rw [hc.1.2]; exact List.prefix_refl _)

end Four.Row
