/- AI-assisted. Importing a numerical slot requires equality of the complete
   decoded node, including history, entries and bound. -/
import BitPages
namespace Four.Row

def Closed (g : Grid) (pages : List (Nat × Nat)) : Prop :=
  ∀ p ∈ pages, Holds g p.1 p.2

theorem closedNil (g : Grid) : Closed g [] := by
  intro p hp
  contradiction

theorem closedCons {g : Grid} {w n : Nat} {ps : List (Nat × Nat)}
    (h : Holds g w n) (t : Closed g ps) : Closed g ((w,n)::ps) := by
  intro p hp
  rcases List.mem_cons.mp hp with rfl | ht
  · exact h
  · exact t p ht

def linkOK (w : Nat) (pages : List (Nat × Nat)) (links i : Nat) : Bool :=
  let n := piece links (32*i) 16
  let k := piece links (32*i + 16) 16
  match pages[n]? with
  | none => false
  | some (q,count) => decide (k < count) && decide (nodeAt w i = nodeAt q k)

def linksOK (w first : Nat) (pages : List (Nat × Nat)) (links : Nat) :=
  (List.range first).all (linkOK w pages links)

theorem joinPages {g : Grid} {w first count : Nat} {pages : List (Nat × Nat)}
    (checked : Holds g w first → Holds g w count)
    (prior : Closed g pages) (links : Nat)
    (ok : linksOK w first pages links = true) :
    Holds g w count := by
  apply checked
  intro i hi
  have p := List.all_eq_true.mp ok i (List.mem_range.mpr hi)
  unfold linkOK at p
  simp only at p
  split at p
  · contradiction
  · rename_i q m eq
    rw [Bool.and_eq_true,decide_eq_true_eq,decide_eq_true_eq] at p
    rw [p.2]
    exact prior (q,m) (List.mem_of_getElem? eq) _ p.1
end Four.Row
