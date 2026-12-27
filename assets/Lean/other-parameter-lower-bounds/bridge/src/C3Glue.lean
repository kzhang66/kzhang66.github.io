/- AI-assisted. Two-stage paged row stitching. These command elaborators
   only build ordinary theorem terms, with the same kernel verification
   as any theorem. Each numeric equality is proved by reflexivity. -/
import C3RowPacked
import Lean.Elab.Command

namespace ContactsV3.Row.Glue
open Lean Elab Command

private def glueName (tag : Name) (kind : String) (page : Nat) (item : String) : Name :=
  (((`ContactsV3.Row).append tag).str (kind ++ toString page)).str item

private def priorList (n : Nat) (data : Nat) : Array (Nat × Nat) := Id.run do
  let mut ps := #[]
  for j in [:n] do
    let x := data >>> (48*j)
    ps := ps.push ((x >>> 16) % 2^32, x % 65536)
  return ps

private def wire (tag : Name) (b m k n ps ls : Nat) : CoreM Unit := do
  let ns := (`ContactsV3.Row).append tag
  let grid := mkConst (ns.str "grid")
  let fees := mkConst (ns.str "links")
  let word := mkConst (glueName tag "P" b "w")
  let site := mkConst (glueName tag "P" b "checked")
  let hold := mkApp2 (mkConst ``Holds) grid fees
  let target := mkApp2 hold word (mkRawNatLit k)
  let nat := mkConst ``Nat
  let pair := mkApp2 (mkConst ``Prod [0,0]) nat nat
  let tuple := mkApp2 (mkConst ``Prod.mk [0,0]) nat nat
  let cons := mkApp (mkConst ``List.cons [0]) pair
  let mut pages := mkApp (mkConst ``List.nil [0]) pair
  let mut proof := mkApp2 (mkConst ``closedNil) grid fees
  let mut types := #[]
  for (p,c) in (priorList n ps).reverse do
    let w := mkConst (glueName tag "P" p "w")
    let count := mkRawNatLit c
    proof := mkApp7 (mkConst ``closedCons) grid fees w count pages (mkBVar types.size) proof
    pages := mkApp2 cons (mkApp2 tuple w count) pages
    types := types.push (mkApp2 hold w count)
  let eq := mkApp2 (mkConst ``Eq.refl [1]) (mkConst ``Bool) (mkConst ``Bool.true)
  let mut value := mkAppN (mkConst ``Packed.certifyPages) #[grid,fees,word,mkRawNatLit m,
    mkRawNatLit k,pages,site,proof,mkRawNatLit ls,eq]
  let mut type := target
  for arg in types do
    type := .forallE `premise arg type .default
    value := .lam `premise arg value .default
  addDecl (.thmDecl { name := glueName tag "J" b "wired", type, value, levelParams := [] })

private def finish (tag : Name) (b k n ps : Nat) : CoreM Unit := do
  let ns := (`ContactsV3.Row).append tag
  let word := mkConst (glueName tag "P" b "w")
  let type := mkApp4 (mkConst ``Holds) (mkConst (ns.str "grid")) (mkConst (ns.str "links"))
    word (mkRawNatLit k)
  let mut value := mkConst (glueName tag "J" b "wired")
  for (p,_) in priorList n ps do
    value := mkApp value (mkConst (glueName tag "J" p "done"))
  addDecl (.thmDecl { name := glueName tag "J" b "done", type, value, levelParams := [] })

elab "#c3wire " t:ident b:num m:num k:num n:num ps:num ls:num : command =>
  liftCoreM (wire t.getId b.getNat m.getNat k.getNat n.getNat ps.getNat ls.getNat)
elab "#c3finish " t:ident b:num k:num n:num ps:num : command =>
  liftCoreM (finish t.getId b.getNat k.getNat n.getNat ps.getNat)

end ContactsV3.Row.Glue

namespace ContactsV3.Row.Glue
open Lean Elab Command

private def foldOne (tag : Name) (b : Nat) : CoreM Unit := do
  let name := glueName tag "J" b "wired"
  let some decl := (← getEnv).find? name | throwError "Missing wire {name}"
  let mut type := decl.type
  let mut value := mkConst name
  for _ in [:65536] do
    let .forallE _ dom tail _ := type | break
    let some word := dom.appFn!.appArg!.constName? | throwError "Unknown wire input {name}"
    let .str _ page := word.getPrefix | throwError "Unknown producer {word}"
    let some parent := (page.drop 1).toNat? | throwError "Invalid producer {word}"
    if parent >= b || word != glueName tag "P" parent "w" then
      throwError "Unordered producer {word}"
    value := mkApp value (mkConst (glueName tag "J" parent "done"))
    type := tail
  if type.isForall then throwError "Too many wire inputs {name}"
  addDecl (.thmDecl { name := glueName tag "J" b "done", type, value, levelParams := [] })

elab "#c3fold " t:ident lo:num hi:num : command => liftCoreM do
  for b in [lo.getNat:hi.getNat] do foldOne t.getId b

end ContactsV3.Row.Glue
