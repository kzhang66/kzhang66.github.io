import Lean.CoreM
import Lean.Replay
import Lean.Util.CollectAxioms
open Lean

unsafe def verifyBody (a : Name) (md : ModuleData) (env : Environment) : IO (Nat × Nat × Nat) := do
  if md.constNames.size != md.constants.size then throw <| IO.userError "bad name count"
  let mut pack : Std.HashMap Name ConstantInfo := {}
  let mut th := 0
  let mut skip := 0
  for n in md.constNames, ci in md.constants do
    unless ci.name == n do throw <| IO.userError s!"inconsistent name {n}"
    if ci.isUnsafe || ci.isPartial then
      skip := skip + 1
    else
      if pack.contains n then throw <| IO.userError s!"duplicate {n}"
      match ci with
      | .axiomInfo _ => throw <| IO.userError s!"project axiom {n}"
      | .thmInfo _ => th := th + 1
      | .quotInfo _ => throw <| IO.userError s!"quotient primitive {n}"
      | _ => pure ()
      for d in ci.getUsedConstantsAsSet do
        if [`sorryAx, `Lean.ofReduceBool, `Lean.ofReduceNat, `Lean.trustCompiler].contains d then
          throw <| IO.userError s!"{a} {n} depends on {d}"
      pack := pack.insert n ci
  let checked ← env.replay pack
  for (n,_) in pack do
    unless (checked.checked.get.find? n).isSome do throw <| IO.userError s!"missing {n}"
  let mut roots := #[]
  for ci in md.constants do
    if let .thmInfo i := ci then roots := roots.push i.name
  let (_,z) := ((roots.forM Lean.CollectAxioms.collect).run checked).run {}
  for ax in z.axioms do
    unless [`propext,`Classical.choice,`Quot.sound].contains ax do
      throw <| IO.userError s!"unapproved axiom {a} {ax}"
  IO.println s!"AXIOMS\t{a}\t{th}\t{z.visited.size}\t{z.axioms}"
  return (pack.size,th,skip)

/-- Single module per fresh process. No imports shared between runs. -/
unsafe def main (args : List String) : IO UInt32 := do
  let [name] := args | throw <| IO.userError "one module per invocation"
  let a := name.toName
  let (md,_) ← readModuleData (← findOLean a)
  let t ← IO.monoMsNow
  let env ← importModules md.imports {} (trustLevel := 0)
  let (n,th,sk) ← verifyBody a md env
  IO.println s!"OK\t{a}\t{n}\t{th}\t{sk}\t{(← IO.monoMsNow)-t}"
  IO.println "END\t1"
  return 0
