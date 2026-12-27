/- AI-assisted. End-to-end link from the integer movement, intermediate and
   observation arrays to the phase test. -/
import C3RowAdjacent
import C3RowMove
namespace ContactsV3.Row
open Four.Row
noncomputable section
set_option maxHeartbeats 2000000

variable {g : Grid} {links : Links} {s A B : ℕ} {p w y : ℕ → ℕ} {c h δ : ℝ}

theorem fees_of_rows
    (hd : 2 ≤ g.d) (ok : PriceOK g.r s A B p c h δ)
    (hm : g.fees = moveRows g.n g.r s A B p w)
    (hl : linksOK g links p w = true) :
    Fees g links (weight72 w) (price g.r p) c h δ := by
  refine ⟨hd,ok.shift,ok.cost_nn,fun _ _ => by unfold weight72;positivity,
    price_nonneg _ _,fun u hu => if_neg hu,?_,?_,?_⟩
  · intro i hi a ha
    rw [movement_eq hm hi ha.le,moveRow,if_neg (show a≠2*g.r+1 from ha.ne)]
    apply le_trans (moveFloor_le ok.pos (ok.cap ha))
    rw [ok.exact,net,price_at ha]
    push_cast
    exact le_rfl
  · intro i hi
    rw [movement_eq hm hi le_rfl,moveRow,Grid.star,if_pos rfl]
    apply le_trans (moveFloor_le ok.pos (by simp))
    rw [ok.outside,Nat.cast_zero,zero_div,sub_zero]
    exact le_rfl
  · exact fun _ hi hi' _ hb _ ha h => links_sound hd hl hi hi' hb ha h

theorem input_test {N t : ℕ} {R : ℝ → ℝ} {E : ℝ}
    (hn : g.n = 2*N+1) (hd : 2 ≤ g.d) (ok : PriceOK g.r s A B p c h δ)
    (hf : g.fees = moveRows g.n g.r s A B p w) (hl : linksOK g links p w = true)
    (hh : h=(g.mesh:ℝ)/10^4) (hp : 0<h) (ho : g.obs=3)
    (hs : obsOK g.mesh g.rad y = true) (hm : g.masses = massRows g.n g.rad w y)
    (root : ∀ xs, Legal g 0 [] xs → t ≤ cost g links 0 [] xs)
    (quad : Quadrature g N (weight72 w) h δ R E) :
    Link.Test N g.d c h δ (weight72 w) (price g.r p) R ((t:ℝ)/10^11-E) :=
  physical_test hn (fees_of_rows hd ok hf hl) (masses_of_rows hh hp ho hs hm) root quad

end
end ContactsV3.Row
