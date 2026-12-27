/- AI-assisted. The single-phase source estimate, including both
   quadrature-weight vectors and their opposite phases. -/
import C3LinkMix
namespace ContactsV3.Link
open Four MeasureTheory Finset
noncomputable section
set_option maxHeartbeats 2000000

theorem row_order {b h : ℝ} {a : ℝ → ℤ} (ha : ∀ x, a x-1 ≤ a (x+h/b))
    (N d : ℕ) {D : ℝ} (he : D = d*(h/b)) (v : ℝ) :
    Ordered N d (fun i => a (slice N D i v)) := by
  intro i _
  dsimp only
  rw [slice_next]
  exact (show a (slice N D i v)-d ≤ a (slice N D i v+D) by
    simpa only [← he] using jump ha (slice N D i v) d)

theorem row_bound (N : ℕ) {d : ℕ} (hd : 2 ≤ d)
    {c b h δ : ℝ} (hb : 0 < b) {D : ℝ} (hD : 0 < D) (he : D = d*(h/b))
    (R : ℝ → ℝ) (a : ℝ → ℤ) {p : ℤ → ℝ} (hp : ∀ j, 0 ≤ p j) (v : ℝ) :
    path N d c h δ (lifted N D v) p (fun y => R (y+b*(D*(v-1/2))))
      (fun i => a (slice N D i v)) ≤
    ∑ i ∈ range (2*N+1), D*restored c b h δ R a p d (slice N D i v) := by
  have ht (i : ℕ) :
      h*(((i:ℝ)-N)*d+a (slice N D i v)+δ)+b*(D*(v-1/2)) =
      b*slice N D i v+h*((a (slice N D i v):ℝ)+δ) := by
    unfold slice Source.X
    rw [he]
    field_simp
    ring
  have hs (i : ℕ) :
      D*restored c b h δ R a p d (slice N D i v) =
      D*reduced c b h δ R a p (slice N D i v)+D*link a p d D (slice N D i v) := by
    rw [restored,← he,mul_add]
  simp_rw [hs]
  rw [Finset.sum_add_distrib]
  unfold path
  apply add_le_add
  · apply Finset.sum_le_sum
    intro i _
    dsimp only
    rw [ht,lifted,reduced,mul_assoc]
  · rw [Finset.sum_range_succ (fun i => D*link a p d D (slice N D i v))]
    refine le_trans ?_ (le_add_of_nonneg_right (mul_nonneg hD.le (link_nn a hp hd _ _)))
    apply Finset.sum_le_sum
    intro i _
    dsimp only
    unfold lifted link levels
    rw [slice_next,← mul_min_of_nonneg _ _ hD.le]
    exact le_of_eq (by ring)

theorem single_phase {N d : ℕ} {D c b h δ : ℝ}
    (hc : 0 < c) (hb : 0 < b) (hh : 0 < h) (hd : 2 ≤ d)
    (hD : 0 < D) (hu : D ≤ 2) (he : D = d*(h/b))
    {R : ℝ → ℝ} (hr : ∀ y, 0 ≤ R y) (hm : Measurable R)
    (hi : Integrable (fun x => density x * offer c b h δ R x 0))
    {p : ℤ → ℝ} (hp : ∀ j, 0 ≤ p j) (hcap : ∀ j : ℤ, p j ≤ c*h^2*((j:ℝ)+δ)^2)
    {w q : ℕ → ℝ} (hw : Weights N D w q)
    {A B C E : ℝ}
    (hA : Test N d c h δ w p R A) (hB : Test N d c h δ q p R B)
    (hC : Test N d c h δ (rev N w) p R C) (hE : Test N d c h δ (rev N q) p R E) :
    PhaseLift.m0 D*((A+C)/2)+PhaseLift.m1 D*((B+E)/2) ≤ phase c b h δ R := by
  obtain ⟨a,_,ha,_,_,_,hn,hI,hL⟩ := recover hc hb hh hr hm hi hp hcap hd
  rw [← mix_int]
  apply le_trans _ hL
  apply bins N hD hI hn (by unfold mix Source.b0 Source.b1 Source.T; fun_prop)
  intro v hv
  let t := b*(D*(v-1/2))
  let u := fun i => a (slice N D i v)
  have ho := row_order ha N d he v
  apply le_trans (mix_mono hD.le hu hv (hA t u ho) (hB t u ho) (hC t u ho) (hE t u ho))
  exact (mix_path hw hD.le hu hv (fun y => hr (y+t)) hp hcap hd u).trans
    (row_bound N hd hb hD he R a hp v)

theorem phase_link {N d : ℕ} {D c b h δ : ℝ}
    (hc : 0 < c) (hb : 0 < b) (hh : 0 < h) (hd : 2 ≤ d)
    (hD : 0 < D) (hu : D ≤ 2) (he : D = d*(h/b))
    {R : ℝ → ℝ} (hr : ∀ y, 0 ≤ R y) (hm : Measurable R)
    (hi : Integrable (fun x => density x * offer c b h δ R x 0))
    {p : ℤ → ℝ} (hp : ∀ j, 0 ≤ p j) (hcap : ∀ j : ℤ, p j ≤ c*h^2*((j:ℝ)+δ)^2)
    {w q : ℕ → ℝ} (hw : Weights N D w q)
    {δ' : ℝ} {k : ℤ} (hk : δ+δ' = k) {p' : ℤ → ℝ} (hp' : ∀ j, p' (-j-k)=p j)
    {A B C E : ℝ}
    (hA : Test N d c h δ w p R A) (hB : Test N d c h δ q p R B)
    (hC : Test N d c h δ' w p' (fun y => R (-y)) C)
    (hE : Test N d c h δ' q p' (fun y => R (-y)) E) :
    PhaseLift.m0 D*((A+C)/2)+PhaseLift.m1 D*((B+E)/2) ≤ phase c b h δ R :=
  single_phase hc hb hh hd hD hu he hr hm hi hp hcap hw hA hB
    (reflect_test hk hp' hC) (reflect_test hk hp' hE)
end
end ContactsV3.Link
