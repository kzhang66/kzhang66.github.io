/- AI-assisted. Compare the full bit strings of decoded nodes, including
   every cost and event. Truncation removes only fields outside that node. -/
import C3RowJoin
namespace ContactsV3.Row
open Four.Row
namespace Packed

theorem drop (p b i : Nat) (h : i ≤ b) :
    (p % 2^b) >>> i = (p >>> i) % 2^(b-i) := by
  rw [Nat.shiftRight_eq_div_pow,Nat.shiftRight_eq_div_pow,
    show 2^b = 2^i * 2^(b-i) by rw [← Nat.pow_add,Nat.add_sub_of_le h],
    Nat.mod_mul_right_div_self]

theorem cut (p b i n : Nat) (h : i+n ≤ b) : piece (p%2^b) i n = piece p i n := by
  unfold piece
  rw [drop _ _ _ (by omega),Nat.mod_mod_of_dvd _ (Nat.pow_dvd_pow _ (by omega))]

theorem takeLetters (p b n : Nat) (h : 6*n ≤ b) :
    letters (p%2^b) n = letters p n := by
  induction n generalizing p b with
  | zero => rfl
  | succ n ih =>
    rw [letters,letters,show 64 = (2:Nat)^6 by decide,
      Nat.mod_mod_of_dvd _ (Nat.pow_dvd_pow _ (by omega)),
      drop _ _ _ (by omega),ih _ _ (by omega)]

theorem takePairs (p b n : Nat) (h : 46*n ≤ b) :
    pairs (p%2^b) n = pairs p n := by
  induction n generalizing p b with
  | zero => rfl
  | succ n ih =>
    rw [pairs,pairs,show 64 = (2:Nat)^6 by decide,
      Nat.mod_mod_of_dvd _ (Nat.pow_dvd_pow _ (by omega)),
      cut _ _ _ _ (by omega),drop _ _ _ (by omega),ih _ _ (by omega)]

def width (p : Nat) := 58 + 6 * piece p 7 5 + 46 * piece p 52 6
def decode (p : Nat) : Node :=
  ⟨p%128, letters (p >>> 58) (piece p 7 5), piece p 12 40,
   pairs (p >>> (58+6*piece p 7 5)) (piece p 52 6)⟩
def code (w i : Nat) : Nat :=
  let p := recAt w i
  p % (2^width p)

theorem keep (p : Nat) : decode (p%2^width p) = decode p := by
  unfold decode width
  rw [show 128 = (2:Nat)^7 by decide,
      Nat.mod_mod_of_dvd _ (Nat.pow_dvd_pow _ (by omega)),
      cut _ _ _ _ (by omega),cut _ _ _ _ (by omega),cut _ _ _ _ (by omega),
      drop _ _ _ (by omega),drop _ _ _ (by omega),
      takeLetters _ _ _ (by omega),takePairs _ _ _ (by omega)]

theorem decode_code (w i : Nat) : decode (code w i) = nodeAt w i := by
  exact keep (recAt w i)

def link (w : Nat) (pages : List (Nat × Nat)) (links i : Nat) : Bool :=
  let n := piece links (32*i) 16
  let k := piece links (32*i + 16) 16
  match pages[n]? with
  | none => false
  | some (q,count) => decide (k < count) && decide (code w i = code q k)

def check (w first : Nat) (pages : List (Nat × Nat)) (links : Nat) :=
  (List.range first).all (link w pages links)

theorem certifyPages {g : Grid} {linksFn : Links} {w first count : Nat} {pages : List (Nat × Nat)}
    (checked : Holds g linksFn w first → Holds g linksFn w count)
    (prior : Closed g linksFn pages) (links : Nat)
    (ok : check w first pages links = true) :
    Holds g linksFn w count := by
  apply checked
  intro i hi
  have p := List.all_eq_true.mp ok i (List.mem_range.mpr hi)
  unfold link at p
  simp only at p
  split at p
  · contradiction
  · rename_i q m eq
    rw [Bool.and_eq_true,decide_eq_true_eq,decide_eq_true_eq] at p
    rw [← decode_code,p.2,decode_code]
    exact prior (q,m) (List.mem_of_getElem? eq) _ p.1
end Packed
end ContactsV3.Row
