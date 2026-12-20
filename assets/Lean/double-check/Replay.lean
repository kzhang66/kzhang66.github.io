/-
Kernel replay of project modules.

For each module named on the command line, this script loads the module's object file,
builds the environment given by the module's imports, and sends every constant of the module
to the Lean kernel again with `Lean.Environment.replay` (from the Lean distribution).
Unsafe and partial constants are skipped, and their number is reported.
-/
import Lean.CoreM
import Lean.Replay

open Lean

unsafe def replayModule (module : Name) : IO (Nat × Nat × Nat × Nat) := do
  let mFile ← findOLean module
  unless (← mFile.pathExists) do
    throw <| IO.userError s!"object file '{mFile}' of module {module} does not exist"
  let (mod, region) ← readModuleData mFile
  let env ← importModules mod.imports {} 0 (loadExts := false)
  let mut newConstants : Std.HashMap Name ConstantInfo := {}
  let mut skipped := 0
  let mut theorems := 0
  let mut axioms := 0
  for name in mod.constNames, ci in mod.constants do
    if ci.isUnsafe || ci.isPartial then
      skipped := skipped + 1
    else
      newConstants := newConstants.insert name ci
      match ci with
      | .thmInfo _ => theorems := theorems + 1
      | .axiomInfo _ => axioms := axioms + 1
      | _ => pure ()
  let n := newConstants.size
  let env ← env.replay newConstants
  env.freeRegions
  region.free
  return (n, theorems, axioms, skipped)

unsafe def main (args : List String) : IO UInt32 := do
  let out ← IO.getStdout
  let mut rc : UInt32 := 0
  for a in args do
    let t0 ← IO.monoMsNow
    try
      let (n, th, ax, s) ← replayModule a.toName
      let t1 ← IO.monoMsNow
      out.putStrLn s!"OK\t{a}\tconstants={n}\ttheorems={th}\taxioms={ax}\tskipped={s}\tms={t1 - t0}"
    catch e =>
      let t1 ← IO.monoMsNow
      out.putStrLn s!"FAIL\t{a}\tms={t1 - t0}\t{(toString e).replace "\n" " | "}"
      rc := 1
    out.flush
  return rc
