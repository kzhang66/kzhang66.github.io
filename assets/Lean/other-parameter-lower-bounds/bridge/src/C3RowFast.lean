/- AI-assisted. Untrusted dependency pages with parent-action pruning.
   Payload fields are read from arbitrary-precision naturals. -/
import C3Row
import QuickProof
namespace ContactsV3.Row
open Four.Row
abbrev Charge := Nat → Nat → List Nat → Nat
def paid (g : Grid) (links : Links) (sc : Charge) (x : Node) (a : Nat) (y : Node) :=
  y.site == x.site+1 && decide (y.hist <+: advance g a x.hist) &&
    (decide (claim x a ≤ payment g links x.site a x.hist + base y) ||
     decide (claim x a ≤ payment g links x.site a x.hist + sc x.site a x.hist + base y))

def prune (g : Grid) (links : Links) (sc : Charge) (y x : Node) (ds : List Node) :=
  decide (x.hist.length ≤ g.limit) && x.site == y.site &&
  decide (y.hist.length < x.hist.length) && decide (y.hist <+: x.hist) &&
  decide (x.bound ≤ y.bound) && decide (base x ≤ x.bound) &&
  x.entries.all (fun e => decide (base x ≤ e.2) && decide (e.2 ≤ x.bound)) &&
  y.entries.all (fun e => decide (x.bound ≤ e.2) || !allowed g e.1 x.hist ||
    decide (claim x e.1 ≤ e.2) || ds.any (paid g links sc x e.1))

def Correct (g : Grid) (sc : Charge) :=
  ∀ i a (h : List Nat), i < g.n → a ≤ g.star → h.length ≤ g.limit → sc i a h = scatter g i a h

theorem prune_sound (g : Grid) (links : Links) (sc : Charge) (spec : Correct g sc)
    (y x : Node) (ds : List Node) (hi : x.site < g.n) (ok : prune g links sc y x ds = true) :
    rowOK g links (y::ds) x = true := by
  simp only [prune,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq,List.all_eq_true] at ok
  obtain ⟨⟨⟨⟨⟨⟨⟨len,site⟩,short⟩,suf⟩,bound⟩,baseB⟩,bounds⟩,test⟩ := ok
  rw [rowOK,if_neg (Nat.ne_of_lt hi),Bool.and_eq_true,List.all_eq_true]
  refine ⟨decide_eq_true len,?_⟩
  intro a ha'
  have eq : paid g links sc x a = nextOK g links x a := by
    funext z
    have h := List.mem_range.mp ha'
    simp only [paid,nextOK,spec x.site a x.hist hi (by omega) len]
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
        or_false,eq] at ht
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


def quick (g : Grid) (links : Links) (sc : Charge) (ds : List Node) (x : Node) : Bool :=
  match ds with
  | [] => rowOK g links ds x
  | y::ys => if x.hist = [] then rowOK g links ds x else prune g links sc y x ys

theorem quick_sound (g : Grid) (links : Links) (sc : Charge) (spec : Correct g sc)
    (ds : List Node) (x : Node) (hi : x.site < g.n) (ok : quick g links sc ds x = true) :
    rowOK g links ds x = true := by
  cases ds with
  | nil => exact ok
  | cons y ys =>
    simp only [quick] at ok
    split at ok
    · exact ok
    · exact prune_sound _ _ _ spec _ _ _ hi ok

def step (g : Grid) (links : Links) (sc : Charge) (w j : Nat) : Bool :=
  let x := nodeAt w j
  let ds := depsAt w j
  decide (x.site < g.n) && decide (x.hist.length ≤ g.limit) &&
    ds.all (fun i => decide (i<j)) &&
    quick g links sc (ds.map (nodeAt w) ++ [free (x.site+1)]) x

def run (g : Grid) (links : Links) (sc : Charge) (w first count : Nat) :=
  (List.range count).all (fun i => step g links sc w (first+i))

def Holds (g : Grid) (links : Links) (w n : Nat) : Prop :=
  ∀ i < n, Supported g links (nodeAt w i)

theorem run_sound {g : Grid} {links : Links} {sc : Charge} (spec : Correct g sc)
    (w first count : Nat) (ok : run g links sc w first count = true) :
    Holds g links w first → Holds g links w (first+count) := by
  intro old j
  induction j using Nat.strongRecOn with
  | ind j ih =>
    intro hj
    by_cases lt : j < first
    · exact old j lt
    have test := List.all_eq_true.mp ok (j-first) (List.mem_range.mpr (by omega))
    rw [Nat.add_sub_of_le (by omega)] at test
    simp only [step,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true] at test
    obtain ⟨⟨⟨hi,_⟩,pred⟩,checked⟩ := test
    refine support_of_local g links _ _ ?_ (quick_sound _ _ _ spec _ _ hi checked)
    intro x hx
    rcases List.mem_append.mp hx with h | h
    · obtain ⟨k,hk,rfl⟩ := List.mem_map.mp h
      exact ih k (pred k hk) (by have := pred k hk; omega)
    · rw [List.mem_singleton.mp h]
      intro h xs _ _
      exact ⟨Nat.zero_le _,fun _ _ _ => Nat.zero_le _⟩

theorem none_needed (g : Grid) (links : Links) (w : Nat) : Holds g links w 0 := by
  intro i hi
  omega
end ContactsV3.Row
