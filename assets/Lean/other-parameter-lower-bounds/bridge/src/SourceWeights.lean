/- AI-assisted. Integer sufficient conditions for both lower Bernstein weights. -/
import SourceBernstein
import TailGrid
namespace Four.Source
open Finset
noncomputable section
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

def good (a b c r p q w : ℕ) : Prop :=
  q ≤ p ∧ w*b*scale*r + a*c*q*2^72 ≤ a*c*p*2^72
instance (a b c r p q w : ℕ) : Decidable (good a b c r p q w) := by
  unfold good; infer_instance

theorem good_bound {a b c r p q w : ℕ} {x D y : ℝ} (hb : 0 < b) (hr : 0 < r)
    (hd : D = (a:ℝ)/b) (hc : (c:ℝ)/scale ≤ density x)
    (hy : y = ((p:ℝ)-q)/r)
    (ok : good a b c r p q w) : (w:ℝ)/2^72 ≤ D*density x*y := by
  have hp := posS
  have hb' : (0:ℝ) < b := by exact_mod_cast hb
  have hr' : (0:ℝ) < r := by exact_mod_cast hr
  have hpq : (q:ℝ) ≤ p := by exact_mod_cast ok.1
  have hn := sub_nonneg.mpr hpq
  have hk : (w:ℝ)*b*scale*r + (a:ℝ)*c*q*2^72 ≤ (a:ℝ)*c*p*2^72 := by exact_mod_cast ok.2
  rw [hd,hy]
  apply le_trans _ (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left hc (by positivity : (0:ℝ) ≤ (a:ℝ)/b))
    (by positivity : (0:ℝ) ≤ ((p:ℝ)-q)/r))
  rw [div_mul_div_comm, div_mul_div_comm, div_le_div_iff₀ (by positivity) (by positivity)]
  linarith only [hk]

def tp (n d : ℕ) := 6*d^3+6*n*d^2+3*n^2*d+n^3
def tm (n d : ℕ) := 6*d^3+3*n^2*d
def tn (n d : ℕ) := 6*n*d^2+n^3
def qp (n d : ℕ) := 6*d^3+2*n*d^2
def qq (n d : ℕ) := n^2*d+n^3
def qm (n d : ℕ) := 6*d^3+n^3
def qn (n d : ℕ) := 2*n*d^2+n^2*d

def site (a b N i w v : ℕ) : Prop :=
  let j := (i-N)+(N-i)
  let c := eval5 (j*a) b
  let n := j*a^2
  let d := 50*b^2
  let r := 6*d^3
  if N ≤ i then
    good a b c r (tp n d) 0 w ∧ good a b c r (qp n d) (qq n d) v
  else
    good a b c r (tm n d) (tn n d) w ∧ good a b c r (qm n d) (qn n d) v
instance (a b N i w v : ℕ) : Decidable (site a b N i w v) := by
  unfold site; dsimp only; infer_instance

theorem positive_formula (n d : ℕ) (hd : 0 < d) :
    T ((n:ℝ)/d) = ((tp n d:ℝ)-(0:ℕ))/(6*d^3:ℕ) ∧
    Q ((n:ℝ)/d) = ((qp n d:ℝ)-qq n d)/(6*d^3:ℕ) := by
  have hp : (0:ℝ) < d := by exact_mod_cast hd
  unfold T Q tp qp qq
  push_cast
  constructor <;> field_simp <;> ring

theorem negative_formula (n d : ℕ) (hd : 0 < d) :
    T (-((n:ℝ)/d)) = ((tm n d:ℝ)-tn n d)/(6*d^3:ℕ) ∧
    Q (-((n:ℝ)/d)) = ((qm n d:ℝ)-qn n d)/(6*d^3:ℕ) := by
  have hp : (0:ℝ) < d := by exact_mod_cast hd
  unfold T Q tm tn qm qn
  push_cast
  constructor <;> field_simp <;> ring

theorem site_sound {a b N i w v : ℕ} {D : ℝ} (hb : 0 < b) (hd : D = (a:ℝ)/b)
    (ok : site a b N i w v) :
    Weights D (((i:ℝ)-N)*D) ((w:ℝ)/2^72) ((v:ℝ)/2^72) := by
  let j := (i-N)+(N-i)
  let n := j*a^2
  let d := 50*b^2
  have hd' : 0 < d := by unfold d; positivity
  have hr : 0 < 6*d^3 := by positivity
  have hb' : (0:ℝ) < b := by exact_mod_cast hb
  have hc := eval5_le (j*a) b hb
  have aux : (((j*a:ℕ):ℝ)/b) = (j:ℝ)*D := by rw [hd]; push_cast; ring
  rw [aux, ← density_eq] at hc
  have hz : (j:ℝ)*D*D/50 = (n:ℝ)/d := by
    unfold n d
    rw [hd]
    push_cast
    field_simp; ring
  unfold site at ok
  dsimp only at ok
  by_cases hi : N ≤ i
  · rw [if_pos hi] at ok
    have hx : (i:ℝ)-N = j := by
      unfold j
      rw [Nat.sub_eq_zero_of_le hi, add_zero, Nat.cast_sub hi]
    rw [hx]
    obtain ⟨h1,h2⟩ := positive_formula n d hd'
    rw [← hz] at h1 h2
    exact ⟨good_bound hb hr hd hc h1 ok.1, good_bound hb hr hd hc h2 ok.2⟩
  · rw [if_neg hi] at ok
    have hn := le_of_not_ge hi
    have hx : (i:ℝ)-N = -(j:ℝ) := by
      unfold j
      rw [Nat.sub_eq_zero_of_le hn, zero_add, Nat.cast_sub hn]; ring
    rw [hx, neg_mul]
    have hc' : (eval5 (j*a) b:ℝ)/scale ≤ density (-(j*D)) := by
      simpa [density_eq, density5] using hc
    obtain ⟨h1,h2⟩ := negative_formula n d hd'
    rw [← hz, ← neg_div, ← neg_mul] at h1 h2
    exact ⟨good_bound hb hr hd hc' h1 ok.1, good_bound hb hr hd hc' h2 ok.2⟩

def pairTest (a b N i w v : ℕ) : Prop := site a b N i w v ∧ 0 < w ∧ 0 < v
instance (a b N i w v : ℕ) : Decidable (pairTest a b N i w v) := by
  unfold pairTest; infer_instance

def verify (a b N : ℕ) (w v : ℕ → ℕ) : ℕ → Bool
  | 0 => true
  | k+1 => verify a b N w v k && decide (pairTest a b N k (w k) (v k))

theorem covers {a b N : ℕ} {w v : ℕ → ℕ} {D : ℝ} (hb : 0 < b) (hd : D = (a:ℝ)/b)
    {m : ℕ} (ok : verify a b N w v m = true) (i : ℕ) (hi : i ∈ range m) :
    Weights D (((i:ℝ)-N)*D) ((w i:ℝ)/2^72) ((v i:ℝ)/2^72) ∧
      0 < (w i:ℝ)/2^72 ∧ 0 < (v i:ℝ)/2^72 := by
  rw [mem_range] at hi
  induction m with
  | zero => omega
  | succ m ih =>
    rw [verify, Bool.and_eq_true, decide_eq_true_eq] at ok
    by_cases he : i = m
    · subst i
      obtain ⟨h,h1,h2⟩ := ok.2
      exact ⟨site_sound hb hd h, by positivity, by positivity⟩
    · exact ih ok.1 (by omega)

theorem mass_sum {f : ℕ → ℕ} {m s : ℕ} (h : sumN f m = s) :
    (∑ i ∈ range m, (f i:ℝ)/2^72) = (s:ℝ)/2^72 := by
  rw [← h,sumN_cast]
end
end Four.Source
