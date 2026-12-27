/- AI-assisted. Experimental optimized checker. -/
import BitPages
namespace Four.Row

def fastLane (x t : Nat) := Nat.mod (Nat.shiftRight x (Nat.mul 96 t)) 79228162514264337593543950336

def scalar (b m v t : Nat) :=
  let x := fastLane b t
  let y := fastLane m t
  let z := fastLane v t
  Nat.div (Nat.mul y (Nat.div (Nat.mul y z) (Nat.add z x))) x

def qSum (b m v : Nat) : Nat → Nat
  | 0 => 0
  | t+1 => Nat.add (scalar b m v t) (qSum b m v t)

def qScatter (P : Nat → Nat) (g : Grid) (i a : Nat) (h : List Nat) : Nat :=
  if a = g.star ∨ h = [] then 0 else
  let p := aggregate P g.d g.obs i a 1 h
  qSum p.1 p.2 (P i) (2*g.rad+1) * 1000 * g.mesh * g.mesh / 2^56

def qNext (P : Nat → Nat) (g : Grid) (x : Node) (a : Nat) (y : Node) : Bool :=
  y.site == x.site + 1 && decide (y.hist <+: advance g a x.hist) &&
    (decide (claim x a ≤ fee g x.site a + base y) ||
     decide (claim x a ≤ fee g x.site a + qScatter P g x.site a x.hist + base y))

def qInherit (P : Nat → Nat) (g : Grid) (y x : Node) (ds : List Node) : Bool :=
  decide (x.hist.length ≤ g.limit) && x.site == y.site &&
  decide (y.hist.length < x.hist.length) && decide (y.hist <+: x.hist) &&
  decide (x.bound ≤ y.bound) && decide (base x ≤ x.bound) &&
  x.entries.all (fun e => decide (base x ≤ e.2) && decide (e.2 ≤ x.bound)) &&
  y.entries.all (fun e => decide (x.bound ≤ e.2) || !allowed g e.1 x.hist ||
    decide (claim x e.1 ≤ e.2) || ds.any (qNext P g x e.1))

def compact (P : Nat → Nat) (g : Grid) (ds : List Node) (x : Node) : Bool :=
  match ds with
  | [] => fastLocal P g ds x
  | y::ys => if x.hist = [] then fastLocal P g ds x else qInherit P g y x ys

def qStep (g : Grid) (P : Nat → Nat) (w j : Nat) : Bool :=
  let x := nodeAt w j
  let ds := depsAt w j
  decide (x.site < g.n) && decide (x.hist.length ≤ g.limit) &&
    ds.all (fun i => decide (i<j)) &&
    compact P g (ds.map (nodeAt w) ++ [free (x.site+1)]) x

def qRun (g : Grid) (P : Nat → Nat) (w first count : Nat) :=
  (List.range count).all (fun i => qStep g P w (first+i))

end Four.Row
