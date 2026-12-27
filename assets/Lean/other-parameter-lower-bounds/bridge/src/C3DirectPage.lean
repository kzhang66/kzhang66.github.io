/- AI-assisted. Emit ordinary kernel-checked proofs via run_sound. -/
import C3RowUnroll
import Lean.Elab.Command
namespace ContactsV3.Row
open Lean Elab Command
private def vCheck (base page : Name) (raw first count slice : Nat) : CoreM Unit := do
  let ns := (`ContactsV3.Row).append base
  let grid := mkConst (ns.str "grid")
  let fees := mkConst (ns.str "links")
  let charge := mkApp2 (mkConst ``fast) (mkConst (ns.str "P")) grid
  let spec := mkConst (ns.str "spec")
  let wordName := (ns.append page).str "w"
  addDecl (.defnDecl {name := wordName, type := mkConst ``Nat, value := mkRawNatLit raw, levelParams := [], hints := .abbrev, safety := .safe})
  let word := mkConst wordName
  let holds := mkApp3 (mkConst ``Holds) grid fees word
  let old := mkApp holds (mkRawNatLit first)
  let eq := mkApp2 (mkConst ``Eq.refl [1]) (mkConst ``Bool) (mkConst ``Bool.true)
  let mut result := mkBVar 0
  for x in [:(count+slice-1)/slice] do
    let j := x*slice
    let lo := first+j
    let hi := min (first+count) (lo+slice)
    let v := mkAppN (mkConst ``run_sound) #[grid,fees,charge,spec,word,mkRawNatLit lo,mkRawNatLit (hi-lo),eq]
    let t := Expr.forallE `h (mkApp holds (mkRawNatLit lo)) (mkApp holds (mkRawNatLit hi)) .default
    let name := (ns.append page).str ("slice" ++ toString j)
    addDecl (.thmDecl {name, type := t, value := v, levelParams := []})
    result := mkApp (mkConst name) result
  let type := Expr.forallE `h old (mkApp holds (mkRawNatLit (first+count))) .default
  let value := Expr.lam `h old result .default
  addDecl (.thmDecl {name := (ns.append page).str "checked", type, value, levelParams := []})
elab "#c3page " t:ident p:ident w:num m:num k:num n:num : command =>
  liftCoreM (vCheck t.getId p.getId w.getNat m.getNat k.getNat n.getNat)
end ContactsV3.Row
