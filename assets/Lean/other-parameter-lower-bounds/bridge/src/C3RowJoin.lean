/- AI-assisted. Importing a numerical slot requires equality of the complete
   decoded node, including history, entries and bound. -/
import BitJoin
import C3RowFast
namespace ContactsV3.Row
open Four.Row

def Closed (g : Grid) (fees : Links) (pages : List (Nat × Nat)) : Prop :=
  ∀ p ∈ pages, Holds g fees p.1 p.2

theorem closedNil (g : Grid) (fees : Links) : Closed g fees [] := by
  intro p hp
  contradiction

theorem closedCons {g : Grid} {fees : Links} {w n : Nat} {ps : List (Nat × Nat)}
    (h : Holds g fees w n) (t : Closed g fees ps) : Closed g fees ((w,n)::ps) := by
  intro p hp
  rcases List.mem_cons.mp hp with rfl | ht
  · exact h
  · exact t p ht

theorem joinPages {g : Grid} {fees : Links} {w first count : Nat} {pages : List (Nat × Nat)}
    (checked : Holds g fees w first → Holds g fees w count)
    (prior : Closed g fees pages) (links : Nat)
    (ok : linksOK w first pages links = true) :
    Holds g fees w count := by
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
end ContactsV3.Row
