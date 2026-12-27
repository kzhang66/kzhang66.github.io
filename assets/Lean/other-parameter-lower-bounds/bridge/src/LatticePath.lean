/- AI-assisted. Ordered integer transmissions induce an admissible finite-row path.
   Overflow truncates only the tests; it imposes no bound on the transmission. -/
import RowHistory
import GaussianGrid
namespace Four.Lattice
open Four.Row Finset
set_option maxHeartbeats 1500000

def delta (g : Grid) (N i : ℕ) (u : ℤ) := u + (N*g.d + g.r:ℕ) - (i*g.d:ℕ)
def letter (g : Grid) (N i : ℕ) (u : ℤ) : ℕ :=
  if 0 ≤ delta g N i u ∧ delta g N i u ≤ 2*(g.r:ℤ) then (delta g N i u).toNat else g.star

theorem letter_le (g : Grid) (N i : ℕ) (u : ℤ) : letter g N i u ≤ g.star := by
  unfold letter Grid.star
  split <;> omega

theorem ordinary {g : Grid} {N i : ℕ} {u : ℤ} (h : letter g N i u ≠ g.star) :
    (letter g N i u:ℤ) = delta g N i u := by
  unfold letter at *
  split at h <;> simp_all

theorem can_follow (g : Grid) (N i : ℕ) {u v : ℤ} (hu : u ≤ v) (h : List ℕ) :
    allowed g (letter g N (i+1) v) (advance g (letter g N i u) h) = true := by
  by_cases ha : letter g N (i+1) v = g.star
  · simp [allowed,ha]
  by_cases hb : letter g N i u = g.star
  · simp [advance,hb,allowed,List.headD]
  have h1 := ordinary ha
  have h2 := ordinary hb
  unfold delta at h1 h2
  rw [Nat.succ_mul] at h1
  have hz : letter g N i u ≤ g.d + letter g N (i+1) v := by omega
  simp [allowed,advance,hb,List.headD,hz]

def path (g : Grid) (N : ℕ) (u : ℕ → ℤ) (i : ℕ) : ℕ → List ℕ
  | 0 => []
  | m+1 => letter g N i (u i) :: path g N u (i+1) m

theorem legal_path_aux (g : Grid) (N : ℕ) (u : ℕ → ℤ)
    (hu : ∀ i, i+1 < g.n → u i ≤ u (i+1))
    (i m : ℕ) (h : List ℕ) (hn : i+m = g.n)
    (ha : i < g.n → allowed g (letter g N i (u i)) h = true) :
    Legal g i h (path g N u i m) := by
  induction m generalizing i h with
  | zero =>
    rw [Nat.add_zero] at hn
    rw [path,hn]
    exact .stop h
  | succ m ih =>
    rw [path]
    apply Legal.step _ _ _ _ (by omega) (letter_le _ _ _ _) (ha (by omega))
    apply ih _ _ (by omega)
    intro hl
    exact can_follow g N i (hu i hl) h

theorem legal_path (g : Grid) (N : ℕ) (u : ℕ → ℤ)
    (hu : ∀ i, i+1 < g.n → u i ≤ u (i+1)) :
    Legal g 0 [] (path g N u 0 g.n) := by
  apply legal_path_aux g N u hu _ _ _ (by omega)
  intro _
  simp [allowed,List.headD]

theorem deviation (g : Grid) (N i : ℕ) (u : ℤ) :
    (Row.dist (letter g N i u) g.r:ℝ)^2 ≤
      ((u:ℝ) - ((i:ℝ)-N)*g.d)^2 := by
  have h : (Row.dist (letter g N i u) g.r:ℤ) ≤ |delta g N i u - (g.r:ℤ)| := by
    unfold letter Row.dist
    split
    · rw [le_abs]; omega
    · unfold Grid.star; rw [le_abs]; omega
  have h' : (Row.dist (letter g N i u) g.r:ℝ) ≤
      |(delta g N i u:ℝ)-(g.r:ℝ)| := by exact_mod_cast h
  have hh := pow_le_pow_left₀ (by positivity) h' 2
  rw [sq_abs] at hh
  unfold delta at hh
  push_cast at hh
  convert hh using 2
  ring
end Four.Lattice
