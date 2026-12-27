/- AI-assisted. From the order-fourteen integral bound to WITSROW2's
common receiver. Reflection is an isometry of the entire observation grid. -/
import C3RowPhysical
import C3LinkGaussian
import C3LinkFourier
open Four Four.Post MeasureTheory ProbabilityTheory Finset Four.Row
noncomputable section
namespace ContactsV3.Link
open ContactsV3.Row
set_option maxHeartbeats 2000000

variable {G : ℝ → ℝ} (hg : Continuous G) (hl : ∃ C, ∀ y, |G y| ≤ C*(1+|y|))
  {h δ W : ℝ}

include hg hl in
theorem sampled_loss {ι : Type} [Fintype ι] [Nonempty ι] {w : ι → ℝ} (u : ι → ℝ)
    (hw : ∀ i, 0 < w i) (hs : ∑ i, w i = W) (hh : 0 < h) (S : Finset ℤ) (t : ℝ) :
    (h/3) * (∑ i ∈ S, Quad.loss w u (t+i*(h/3))) ≤
      (∑ i, w i * gaussianRisk G (u i)) + W*PhaseLift.err h := by
  have hj := quadrature (f := fun i => iteratedDeriv i (Quad.loss w u))
    (fun i _ => Quad.jet (Quad.smoothLoss u hw) i) (Quad.jetsInt u hw)
    (by simp only [iteratedDeriv_zero]; exact fun x => err_nn hw u x _) hh (Quad.derivative14 u hw) S t
  simp only [iteratedDeriv_zero] at hj
  rw [hs,mul_comm (PhaseLift.err h)] at hj
  exact hj.trans (add_le_add (integral_loss_le hg hl hw u) le_rfl)

theorem iso (σ x y m : ℝ) (hσ : σ^2 = 1) :
    noise x * (y-σ*m)^2 = noise (σ*x) * (m-σ*y)^2 := by
  have h : (y-σ*m)^2 = (m-σ*y)^2 := by
    rw [sub_sq, sub_sq, mul_pow, mul_pow, hσ]
    ring
  unfold noise
  rw [h,mul_pow,hσ,one_mul]

variable {g : Grid} {N : ℕ} {w : ℕ → ℝ}

include hg hl in
theorem signed_quadrature (hw : ∀ i ∈ range (2*N+1), 0 < w i)
    (hs : (∑ i ∈ range (2*N+1), w i) = W) (hh : 0 < h)
    (σ : ℤ) (hσ : (σ:ℝ)^2 = 1) :
    Quadrature g N w h δ (fun s => gaussianRisk G (σ*s)) (W*PhaseLift.err h) := by
  intro t a _
  let v := fun i : Fin (2*N+1) => w i
  let u := fun i : Fin (2*N+1) => (σ:ℝ)*(signal N g.d h δ a i+t)
  let b := fun j => (σ:ℝ)*(center g N h δ j+t)
  let ι := fun j : ℕ => σ*(j:ℤ)
  let z := fun j => (σ:ℝ)*mean v u (b j)-t
  have hv : ∀ i, 0 < v i := fun i => hw i (mem_range.mpr i.isLt)
  have hsum : ∑ i, v i = W := (Fin.sum_univ_eq_sum_range w _).trans hs
  have hne : σ ≠ 0 := by intro h; simp [h] at hσ
  have hι : ∀ i ∈ slots g, ∀ j ∈ slots g, ι i = ι j → i = j := by
    intro i _ j _ hij
    exact Int.ofNat_inj.mp (mul_left_cancel₀ hne hij)
  have hp := sampled_loss hg hl u hv hsum hh ((slots g).image ι) (b 0)
  rw [sum_image hι] at hp
  refine ⟨z, ?_⟩
  rw [← Fin.sum_univ_eq_sum_range (fun i => w i * _) (2*N+1)]
  refine le_trans (le_of_eq ?_) hp
  unfold full
  rw [sum_comm,mul_sum]
  apply sum_congr rfl
  intro j _
  have hb : b 0 + (ι j:ℝ) * (h/3) = b j := by
    unfold b ι center
    push_cast
    ring
  rw [hb, Quad.loss, err, mul_sum, ← Fin.sum_univ_eq_sum_range]
  apply sum_congr rfl
  intro i _
  let x := center g N h δ j-signal N g.d h δ a i
  let y := signal N g.d h δ a i+t
  let m := mean v u (b j)
  have hd : b j-u i = (σ:ℝ)*x := by unfold b u x; ring
  have hz : signal N g.d h δ a i-z j = y-(σ:ℝ)*m := by unfold y z m; ring
  rw [hz,Four.Post.mass,hd]
  change w i * (h/3) * noise x * (y-(σ:ℝ)*m)^2 =
    h/3 * (w i * noise ((σ:ℝ)*x) * (m-(σ:ℝ)*y)^2)
  linear_combination (w i * (h/3)) * iso σ x y m hσ

include hg hl in
theorem direct_quadrature (hw : ∀ i ∈ range (2*N+1), 0 < w i)
    (hs : (∑ i ∈ range (2*N+1), w i) = W) (hh : 0 < h) :
    Quadrature g N w h δ (gaussianRisk G) (W*PhaseLift.err h) := by
  simpa only [Int.cast_one, one_mul] using
    signed_quadrature (g := g) (δ := δ) hg hl hw hs hh 1 (by norm_num)

include hg hl in
theorem reflected_quadrature (hw : ∀ i ∈ range (2*N+1), 0 < w i)
    (hs : (∑ i ∈ range (2*N+1), w i) = W) (hh : 0 < h) :
    Quadrature g N w h δ (fun y => gaussianRisk G (-y)) (W*PhaseLift.err h) := by
  simpa only [Int.cast_neg, Int.cast_one, neg_mul, one_mul] using
    signed_quadrature (g := g) (δ := δ) hg hl hw hs hh (-1) (by norm_num)

include hg hl in
theorem row_both {links : Links} {target : ℕ} {p : ℤ → ℝ} {c : ℝ}
    (hn : g.n = 2*N+1) (hw : ∀ i ∈ range (2*N+1), 0 < w i)
    (hs : (∑ i ∈ range (2*N+1), w i) = W) (fees : Fees g links w p c h δ)
    (ms : Masses g w h) (root : ∀ xs, Legal g 0 [] xs → target ≤ cost g links 0 [] xs) :
    BothTest N g.d c h δ w p (gaussianRisk G) W target :=
  ⟨physical_test hn fees ms root (direct_quadrature hg hl hw hs ms.positive),
    physical_test hn fees ms root (reflected_quadrature hg hl hw hs ms.positive)⟩

end ContactsV3.Link
