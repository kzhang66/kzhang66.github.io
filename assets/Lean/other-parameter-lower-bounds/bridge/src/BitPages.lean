/- AI-assisted. Arbitrary-precision packed pages. Every dependency is either
   imported explicitly or proved earlier in this same page. A slot stores
   a bit offset into the same Nat. Aliases are harmless. -/
import PackedBatch
namespace Four.Row

def piece (x i n : Nat) := (x >>> i) % (2^n)
def recAt (w j : Nat) := w >>> piece w (24*j) 24

def letters (w : Nat) : Nat → List Nat
  | 0 => []
  | k+1 => w%64 :: letters (w >>> 6) k

def pairs (w : Nat) : Nat → List (Nat × Nat)
  | 0 => []
  | k+1 => (w%64, piece w 6 40) :: pairs (w >>> 46) k

def nodeAt (w j : Nat) : Node :=
  let p := recAt w j
  let l := piece p 7 5
  ⟨p % 128, letters (p >>> 58) l, piece p 12 40,
    pairs (p >>> (58+6*l)) (piece p 52 6)⟩

def refs (raw : Nat) : Nat → List Nat
  | 0 => []
  | k+1 => raw%65536 :: refs (raw >>> 16) k

def depsAt (w j : Nat) : List Nat :=
  let p := recAt w j
  let q := p >>> (58+6*piece p 7 5 + 46*piece p 52 6)
  refs (q >>> 6) (q%64)

def pageStep (g : Grid) (P : Nat → Nat) (w j : Nat) : Bool :=
  let x := nodeAt w j
  let ds := depsAt w j
  decide (x.site < g.n) && decide (x.hist.length ≤ g.limit) &&
    ds.all (fun i => decide (i<j)) &&
    fastLocal P g (ds.map (nodeAt w) ++ [free (x.site+1)]) x

def runPage (g : Grid) (P : Nat → Nat) (w first count : Nat) :=
  (List.range count).all (fun i => pageStep g P w (first+i))

def Holds (g : Grid) (w n : Nat) : Prop :=
  ∀ i < n, Supported g (nodeAt w i)

theorem run_sound {g : Grid} {P : Nat → Nat}
    (stream : ∀ j < g.n, streamOK g P j = true)
    (bounds : g.d ≤ 250 ∧ g.star ≤ 255 ∧ g.limit ≤ 59)
    (w first count : Nat) (ok : runPage g P w first count = true) :
    Holds g w first → Holds g w (first+count) := by
  intro old j
  induction j using Nat.strongRecOn with
  | ind j ih =>
    intro hj
    by_cases lt : j < first
    · exact old j lt
    have step := List.all_eq_true.mp ok (j-first) (List.mem_range.mpr (by omega))
    rw [Nat.add_sub_of_le (by omega)] at step
    simp only [pageStep,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true] at step
    obtain ⟨⟨⟨hi,hist⟩,pred⟩,checked⟩ := step
    refine batchStep (site_scope stream _ hi) bounds _ ⟨rfl,hist⟩ _ ?_ checked
    intro x hx
    rcases List.mem_append.mp hx with h | h
    · obtain ⟨k,hk,rfl⟩ := List.mem_map.mp h
      exact ih k (pred k hk) (by have := pred k hk; omega)
    · exact emptyPay g _ x h

theorem noInputs (g : Grid) (w : Nat) : Holds g w 0 := by
  intro i hi
  omega

end Four.Row
