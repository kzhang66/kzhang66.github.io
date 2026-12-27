/- AI-assisted. Kernel rules for combining checked fragments of a table. -/
import RowDAG
namespace Four.Row

def ready (g : Grid) (xs : List Node) : Prop := ∀ x ∈ xs, Supported g x

theorem prep {g : Grid} {x : Node} {xs : List Node}
    (hx : Supported g x) (hs : ready g xs) : ready g (x::xs) := by
  intro y hy
  rcases List.mem_cons.mp hy with rfl | ht
  · exact hx
  · exact hs y ht

def free (i : Nat) : Node := ⟨i,[],0,[]⟩

theorem emptyPay (g : Grid) (i : Nat) : ready g [free i] := by
  intro x hx
  rw [List.mem_singleton.mp hx]
  intro h xs _ _
  refine ⟨Nat.zero_le _, ?_⟩
  intro a ys _
  exact Nat.zero_le _

theorem batchStep {g : Grid} {P : Nat → Nat} {site len : Nat}
    (scope : scopeOK g P site len = true)
    (bounds : g.d ≤ 250 ∧ g.star ≤ 255 ∧ len ≤ 59)
    (x : Node) (metaOK : x.site = site ∧ x.hist.length ≤ len)
    (deps : List Node) (prev : ready g deps)
    (ok : fastLocal P g deps x = true) : Supported g x :=
  support_of_fast g P deps x len (by rw [metaOK.1]; exact scope) bounds.1 bounds.2.1
    metaOK.2 bounds.2.2 prev ok

end Four.Row

namespace Four.Row

theorem site_scope {g : Grid} {P : Nat → Nat}
    (stream : ∀ j < g.n, streamOK g P j = true)
    (i : Nat) (hi : i < g.n) : scopeOK g P i g.limit = true := by
  rw [scopeOK,List.all_eq_true]
  intro k _
  exact stream (i-k) (by omega)

theorem always_nil (g : Grid) : ready g [] := by
  intro x hx
  contradiction

theorem first {g : Grid} {x : Node} {xs : List Node} (h : ready g (x::xs)) :
    Supported g x := h x (List.mem_cons_self)

theorem rest {g : Grid} {x : Node} {xs : List Node} (h : ready g (x::xs)) :
    ready g xs := fun y hy => h y (List.mem_cons_of_mem x hy)

end Four.Row
