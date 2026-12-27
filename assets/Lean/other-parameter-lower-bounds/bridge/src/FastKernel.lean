import RowProof
namespace Four.Row

def W : Nat := 2^96
def lane (word t : Nat) := (word >>> (96*t)) % W

def aggregate (P : Nat → Nat) (d o i a j : Nat) : List Nat → Nat × Nat
  | [] => (0,0)
  | z::zs =>
    let gap := d*j+a-z
    let v := P (i-j) >>> (96*(gap*o))
    let p := aggregate P d o i a (j+1) zs
    (v+p.1, gap*v+p.2)

def subtotal (b m v : Nat) : Nat → Nat
  | 0 => 0
  | t+1 =>
    let bb := lane b t
    let mm := lane m t
    let vv := lane v t
    mm * (mm * vv / (vv + bb)) / bb + subtotal b m v t

def faster (P : Nat → Nat) (g : Grid) (i a : Nat) (h : List Nat) : Nat :=
  if a = g.star ∨ h = [] then 0 else
  let p := aggregate P g.d g.obs i a 1 h
  subtotal p.1 p.2 (P i) (2*g.rad + 1) * 1000 * g.mesh * g.mesh / 2^56

end Four.Row
