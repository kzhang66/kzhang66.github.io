/- AI-assisted. WITSROW2 mass and slot interface. The retained observations
   are bounded by full Gaussian sample losses for one common receiver. -/
import C3RowLink
namespace ContactsV3.Row
open Four.Row Finset
noncomputable section
set_option maxHeartbeats 2000000

structure Masses (g : Grid) (w : ℕ → ℝ) (h : ℝ) : Prop where
  step : h = (g.mesh:ℝ)/10^4
  positive : 0 < h
  resolution : g.obs = 3
  weight_nn : ∀ i < g.n, 0 ≤ w i
  lowered : ∀ i < g.n, ∀ t ≤ 2*g.rad, (mass g i t:ℝ)/2^56 ≤
    w i * (h/3) * Four.noise (((t:ℝ)-g.rad)*(h/3))

def signal (N d : ℕ) (h δ : ℝ) (a : ℕ → ℤ) (i : ℕ) : ℝ :=
  h * (((i:ℝ)-N)*d + a i + δ)
def offset (g : Grid) (N : ℕ) : ℝ := (N:ℝ)*g.d+g.r
def center (g : Grid) (N : ℕ) (h δ : ℝ) (j : ℕ) :=
  h*δ+((j:ℝ)-g.rad-3*offset g N)*(h/3)
def recv (g : Grid) (N : ℕ) (h δ : ℝ) (z : ℕ → ℝ) (j : ℕ) :=
  z j / h + offset g N - δ

def full (g : Grid) (N : ℕ) (h δ : ℝ) (w : ℕ → ℝ) (a : ℕ → ℤ)
    (z : ℕ → ℝ) (i : ℕ) :=
  ∑ j ∈ slots g, w i*(h/3)*Four.noise (center g N h δ j-signal N g.d h δ a i)*
    (signal N g.d h δ a i-z j)^2

variable {g : Grid} {N : ℕ} {w : ℕ → ℝ} {h δ : ℝ}

theorem align (a : ℕ → ℤ) (i : ℕ) (ha : act g (a i) ≠ g.star) :
    (pos g i (act g (a i)):ℝ) = i*(g.d:ℝ)+a i+g.r := by
  have e := congrArg (fun x : ℤ => (x:ℝ)) (ordinary ha)
  push_cast at e
  unfold pos;push_cast
  linarith

theorem weight_le (ok : Masses g w h) (N : ℕ) (δ : ℝ) (a : ℕ → ℤ)
    {i : ℕ} (hi : i < g.n) (ha : act g (a i) ≠ g.star) (j : ℕ) :
    (weight g i (act g (a i)) j:ℝ)/2^56 ≤
      w i*(h/3)*Four.noise (center g N h δ j-signal N g.d h δ a i) := by
  have hn : 0 ≤ w i*(h/3)*Four.noise (center g N h δ j-signal N g.d h δ a i) :=
    mul_nonneg (mul_nonneg (ok.weight_nn i hi) (by have := ok.positive;positivity))
      (by unfold Four.noise Four.phi0; positivity)
  rw [weight]
  split
  next hj =>
    by_cases hm : j-pos g i (act g (a i))*g.obs ≤ 2*g.rad
    · apply le_trans (ok.lowered i hi _ hm)
      have he : (((j-pos g i (act g (a i))*g.obs:ℕ):ℝ)-g.rad)*(h/3) =
          center g N h δ j-signal N g.d h δ a i := by
        rw [Nat.cast_sub hj,Nat.cast_mul,align a i ha,ok.resolution]
        unfold center signal offset;push_cast;ring
      rw [he]
    · rwa [mass,if_neg hm,Nat.cast_zero,zero_div]
  · rwa [Nat.cast_zero,zero_div]

theorem observation_le (ok : Masses g w h) (N : ℕ) (δ : ℝ) (a : ℕ → ℤ)
    {i : ℕ} (hi : i < g.n) (z : ℕ → ℝ) :
    observation g (recv g N h δ z) a i ≤ full g N h δ w a z i := by
  have hh := ok.positive
  have hw := ok.weight_nn i hi
  unfold observation full charge
  split
  · rw [mul_zero,zero_div]
    apply Finset.sum_nonneg
    intro j _
    unfold Four.noise Four.phi0
    positivity
  next ha =>
    rw [Finset.mul_sum,Finset.sum_div]
    apply Finset.sum_le_sum
    intro j _
    apply le_trans _ (mul_le_mul_of_nonneg_right (weight_le ok N δ a hi ha j) (sq_nonneg _))
    have he : (pos g i (act g (a i)):ℝ) - recv g N h δ z j =
        (signal N g.d h δ a i - z j)/h := by
      rw [align a i ha]
      unfold recv offset signal;field_simp;ring
    rw [he,mul_div_right_comm,scatter_units,← ok.step]
    exact le_of_eq (by field_simp;ring)

def Quadrature (g : Grid) (N : ℕ) (w : ℕ → ℝ) (h δ : ℝ) (R : ℝ → ℝ) (E : ℝ) :=
  ∀ t : ℝ, ∀ a : ℕ → ℤ, Link.Ordered N g.d a → ∃ z : ℕ → ℝ,
    (∑ i ∈ range (2*N+1), full g N h δ w a z i) ≤
      (∑ i ∈ range (2*N+1), w i * R (signal N g.d h δ a i+t)) + E

theorem sampling_of_full {R : ℝ → ℝ} {E : ℝ}
    (hn : g.n = 2*N+1) (ok : Masses g w h)
    (quad : Quadrature g N w h δ R E) : Sampling g N w h δ R E := by
  intro t a ord
  obtain ⟨z,hz⟩ := quad t a ord
  refine ⟨recv g N h δ z,le_trans ?_ hz⟩
  exact Finset.sum_le_sum (fun i hi => observation_le ok N δ a (by rw [hn];exact mem_range.mp hi) z)

theorem physical_test {links : Links} {target : ℕ} {p : ℤ → ℝ} {c E : ℝ} {R : ℝ → ℝ}
    (hn : g.n = 2*N+1) (fees : Fees g links w p c h δ) (ms : Masses g w h)
    (root : ∀ xs, Legal g 0 [] xs → target ≤ cost g links 0 [] xs)
    (quad : Quadrature g N w h δ R E) :
    Link.Test N g.d c h δ w p R ((target:ℝ)/10^11-E) :=
  test_from_root hn fees root (sampling_of_full hn ms quad)

end
end ContactsV3.Row
