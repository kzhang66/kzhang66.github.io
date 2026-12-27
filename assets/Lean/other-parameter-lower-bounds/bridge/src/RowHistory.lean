/- AI-assisted. Moment identities for the retained suffix.
   A common shift puts both the signal lattice and observation indices in ℕ. -/
import RowProof
namespace Four.Row

def pos (g : Grid) (i a : Nat) := i*g.d+a

def weight (g : Grid) (i a w : Nat) : Nat :=
  if pos g i a * g.obs ≤ w then mass g i (w - pos g i a * g.obs) else 0

def totals (g : Grid) (w : Nat) (i : Nat) : List Nat → Nat × Nat
  | [] => (0,0)
  | a :: xs =>
    let p := totals g w (i-1) xs
    let m := weight g (i-1) a w
    (m + p.1, m * pos g (i-1) a + p.2)

def ordered (g : Grid) (i u : Nat) : List Nat → Prop
  | [] => True
  | b :: xs => 0 < i ∧ pos g (i-1) b ≤ u ∧ ordered g (i-1) (pos g (i-1) b) xs

theorem ordered_prefix (g : Grid) (i u : Nat) {x y : List Nat} (hp : x <+: y)
    (hy : ordered g i u y) : ordered g i u x := by
  obtain ⟨z,rfl⟩ := hp
  induction x generalizing i u with
  | nil => trivial
  | cons a as ih =>
    simp only [List.cons_append, ordered] at hy ⊢
    exact ⟨hy.1,hy.2.1,ih _ _ hy.2.2⟩

theorem weighted_bound (g : Grid) (w i u : Nat) (h : List Nat) (ho : ordered g i u h) :
    (totals g w i h).2 ≤ (totals g w i h).1 * u := by
  induction h generalizing i u with
  | nil => simp [totals]
  | cons a xs ih =>
    rw [ordered] at ho
    have hh := ih _ _ ho.2.2
    simp only [totals, Nat.add_mul]
    exact Nat.add_le_add (Nat.mul_le_mul_left _ ho.2.1)
      (Nat.le_trans hh (Nat.mul_le_mul_left _ ho.2.1))

theorem total_old (g : Grid) (i a t j : Nat) (h : List Nat)
    (ho : ordered g (i+1-j) (pos g i a) h) :
    let z := totals g (pos g i a * g.obs + t) (i+1-j) h
    let y := old g i a t j h
    y.1 = z.1 ∧ y.2 + z.2 = z.1 * pos g i a := by
  induction h generalizing j with
  | nil => simp [totals,old]
  | cons b xs ih =>
    rw [ordered] at ho
    have hle : j ≤ i := by omega
    have e : i + 1 - j - 1 = i-j := by omega
    have es : i + 1 - (j+1) = i-j := by omega
    rw [e] at ho
    have ho' : ordered g (i+1-(j+1)) (pos g i a) xs := by
      rw [es]
      cases xs with
      | nil => trivial
      | cons c cs =>
        rw [ordered] at ho -- nested property
        exact ⟨ho.2.2.1, Nat.le_trans ho.2.2.2.1 ho.2.1, ho.2.2.2.2⟩
    have hyp := ih (j+1) ho'
    simp only [es] at hyp
    have egap : g.d*j+a-b + pos g (i-j) b = pos g i a := by
      have eq : (i-j)*g.d + g.d*j = i*g.d := by
        rw [Nat.mul_comm g.d j, ← Nat.add_mul, Nat.sub_add_cancel hle]
      unfold pos at *
      omega
    have ew : weight g (i-j) b (pos g i a * g.obs + t) =
        mass g (i-j) (t + (g.d*j+a-b)*g.obs) := by
      unfold weight
      rw [← egap, Nat.add_mul,if_pos (by omega),show
        (g.d*j+a-b)*g.obs + pos g (i-j) b * g.obs + t - pos g (i-j) b * g.obs =
        t + (g.d*j+a-b)*g.obs by omega]
    simp only [totals,old,e,ew,hyp.1]
    refine ⟨trivial, ?_⟩
    rw [Nat.add_mul, Nat.add_add_add_comm, hyp.2,
        Nat.mul_comm (g.d*j+a-b), ← Nat.mul_add, egap]

theorem snoc_totals (g : Grid) (i u w a : Nat) (h : List Nat)
    (ho : ordered g i u (h ++ [a])) :
    let v := pos g (i-h.length-1) a
    let m := weight g (i-h.length-1) a w
    let b := totals g w i h
    let c := totals g w i (h ++ [a])
    v ≤ u ∧ b.1*v ≤ b.2 ∧ c.1 = b.1 + m ∧ c.2 = b.2 + m*v := by
  induction h generalizing i u with
  | nil =>
    simp only [List.nil_append,ordered] at ho
    simp [totals, ho.2.1]
  | cons b xs ih =>
    simp only [List.cons_append, ordered] at ho
    have hyp := ih _ _ ho.2.2
    simp only [List.cons_append, totals, List.length_cons, Nat.sub_add_eq,
      show i-1-xs.length = i-xs.length-1 by omega] at hyp ⊢
    refine ⟨Nat.le_trans hyp.1 ho.2.1, ?_, ?_, ?_⟩
    · rw [Nat.add_mul]
      exact Nat.add_le_add (Nat.mul_le_mul_left _ hyp.1) hyp.2.1
    · rw [hyp.2.2.1, Nat.add_assoc]
    · rw [hyp.2.2.2, Nat.add_assoc]

end Four.Row
