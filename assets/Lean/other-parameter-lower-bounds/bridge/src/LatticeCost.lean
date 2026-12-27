/- AI-assisted. Turn the legal path cost into a sum over physical lattice sites. -/
import LatticePath
import SamplePsi
import RowSampled
namespace Four.Lattice
open Four.Row Four.Sample Finset
noncomputable section
set_option maxHeartbeats 3000000

def shift (p : Params) (N : ℕ) : ℝ := (N:ℝ)*p.d+p.r
def center (p : Params) (N j : ℕ) (h : ℝ) := ((j:ℝ)-p.rad-3*shift p N)*(h/3)
def recv (p : Params) (N : ℕ) (h : ℝ) (z : ℕ → ℝ) (j : ℕ) := z j/h+shift p N
def sampledRisk (p : Params) (w : ℕ → ℕ) (N : ℕ) (h : ℝ) (z : ℕ → ℝ) (u : ℤ) :=
  ∑ j ∈ slots (make p w), h/3 * psi (h/3) (center p N j h - u*h) * (u*h-z j)^2
def physical (p : Params) (w : ℕ → ℕ) (N i : ℕ) (c h : ℝ) (z : ℕ → ℝ) (u : ℤ) :=
  (w i:ℝ)/2^72 * (c*(u*h - ((i:ℝ)-N)*p.d*h)^2 + sampledRisk p w N h z u)

theorem move_le {p : Params} {c h : ℝ} (ok : ValidInput p c h) (w : ℕ → ℕ)
    (N i : ℕ) (hi : i < p.n) (u : ℤ) :
    (fee (make p w) i (letter (make p w) N i u):ℝ)/10^11 ≤
      (w i:ℝ)/2^72 * (c*(u*h - ((i:ℝ)-N)*p.d*h)^2) := by
  apply le_trans (fee_bound ok w hi (letter_le (make p w) N i u))
  rw [mul_pow, mul_assoc ((w i:ℝ)/2^72)]
  have hc : 0 ≤ c := by rw [ok.cost]; positivity
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply mul_le_mul_of_nonneg_left _ hc
  apply le_trans (mul_le_mul_of_nonneg_left (deviation (make p w) N i u) (sq_nonneg h))
  change h^2*((u:ℝ)-((i:ℝ)-N)*p.d)^2 ≤ _
  exact le_of_eq (by ring)

theorem position {p : Params} {w : ℕ → ℕ} {N i : ℕ} {u : ℤ}
    (ha : letter (make p w) N i u ≠ (make p w).star) :
    (pos (make p w) i (letter (make p w) N i u):ℝ) = (u:ℝ)+shift p N := by
  have e := congrArg (fun m : ℤ => (m:ℝ)) (ordinary ha)
  unfold delta at e
  push_cast at e
  unfold pos shift
  push_cast
  rw [e]
  change (i:ℝ)*p.d + ((u:ℝ)+((N:ℝ)*p.d+p.r)-(i:ℝ)*p.d) = _
  ring

theorem charge_le {p : Params} {c h : ℝ} (ok : ValidInput p c h) (hh : 0 < h)
    (w : ℕ → ℕ) (N i : ℕ) (hi : i < p.n) (u : ℤ) (z : ℕ → ℝ) :
    unit (make p w) * Row.charge (make p w) (recv p N h z) i (letter (make p w) N i u)/10^11 ≤
      (w i:ℝ)/2^72 * sampledRisk p w N h z u := by
  unfold Row.charge sampledRisk
  split
  next ha =>
    rw [mul_zero, zero_div]
    apply mul_nonneg (by positivity)
    apply sum_nonneg
    intro j _
    exact mul_nonneg (mul_nonneg (by positivity) (psi_pos _ _).le) (sq_nonneg _)
  next ha =>
    rw [Finset.mul_sum,Finset.sum_div,Finset.mul_sum]
    apply Finset.sum_le_sum
    intro j _
    have h1 := for_slot ok w hi (letter (make p w) N i u) j
    rw [position ha, show ((j:ℝ)-p.rad)*(h/3)-((u:ℝ)+shift p N)*h =
      center p N j h - u*h by unfold center; ring] at h1
    rw [← mul_assoc ((w i:ℝ)/2^72)]
    apply le_trans _ (mul_le_mul_of_nonneg_right h1 (sq_nonneg _))
    rw [position ha,recv,show (u:ℝ)+shift p N-(z j/h+shift p N) = (u*h-z j)/h by field_simp; ring]
    have hu : unit (make p w) = 10^11*h^2/2^56 := by
      change 1000*(p.H:ℝ)^2/2^56 = _
      rw [ok.width]; ring
    rw [hu]
    exact le_of_eq (by field_simp; ring)

theorem total_le {p : Params} {c h : ℝ} (ok : ValidInput p c h) (hh : 0 < h)
    (w : ℕ → ℕ) (N : ℕ) (u : ℕ → ℤ) (z : ℕ → ℝ) (i m : ℕ) (hn : i+m ≤ p.n) :
    sampled (make p w) (recv p N h z) i (path (make p w) N u i m)/10^11 ≤
      ∑ k ∈ range m, physical p w N (i+k) c h z (u (i+k)) := by
  induction m generalizing i with
  | zero => simp [path,sampled]
  | succ m ih =>
    rw [path,sampled,add_div,add_div,Finset.sum_range_succ',add_comm,add_zero]
    apply add_le_add
    · convert ih (i+1) (by omega) using 1
      apply Finset.sum_congr rfl
      intro k _
      rw [show i+(k+1) = i+1+k by omega]
    · rw [physical,mul_add]
      exact add_le_add (move_le ok w N i (by omega) (u i))
        (charge_le ok hh w N i (by omega) (u i) z)
end
end Four.Lattice
