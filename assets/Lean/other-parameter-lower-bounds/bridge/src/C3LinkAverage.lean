/- AI-assisted. Relative phase equals an average over absolute grids. -/
import C3LinkPhase
namespace ContactsV3.Link
open Four MeasureTheory ProbabilityTheory
noncomputable section
set_option maxHeartbeats 1000000

def M (c b h : ℝ) (R : ℝ → ℝ) (θ x : ℝ) :=
  ⨅ j : ℤ, c*(h*((j:ℝ)+θ)-b*x)^2 + R (h*((j:ℝ)+θ))

def average (c b h : ℝ) (R : ℝ → ℝ) :=
  ∫ x, (∫ θ in (0:ℝ)..1, M c b h R θ x) ∂gaussianReal 0 25

theorem periodic_best (c b h : ℝ) (R : ℝ → ℝ) (x : ℝ) :
    Function.Periodic (fun δ => best c b h δ R x) 1 := by
  intro δ
  change best c b h (δ+1) R x = best c b h δ R x
  have he : offer c b h (δ+1) R x = offer c b h δ R x ∘ Equiv.addRight (1:ℤ) := by
    funext j
    change offer c b h (δ+1) R x j = offer c b h δ R x (j+1)
    unfold offer
    rw [Int.cast_add,Int.cast_one,show (j:ℝ)+1+δ=j+(δ+1) by ring]
  rw [best,best,he]
  exact (Equiv.addRight (1:ℤ)).iInf_comp (g:=offer c b h δ R x)

theorem periodic_phase (c b h : ℝ) (R : ℝ → ℝ) : Function.Periodic (fun δ => phase c b h δ R) 1 := by
  intro δ
  change phase c b h (δ+1) R = phase c b h δ R
  unfold phase
  have he (x) : best c b h (δ+1) R x = best c b h δ R x := periodic_best c b h R x δ
  simp_rw [he]

theorem absolute_eq (c b : ℝ) {h : ℝ} (hh : 0 < h) (R : ℝ → ℝ) (θ x : ℝ) :
    M c b h R θ x = best c b h (θ-b*x/h) R x := by
  unfold M best
  congr 1
  funext j
  unfold offer
  have he : h*((j:ℝ)+(θ-b*x/h)) = h*(j+θ)-b*x := by field_simp; ring
  rw [mul_assoc c (h^2), ← mul_pow h _, he, show b*x+(h*((j:ℝ)+θ)-b*x)=h*(j+θ) by ring]

theorem shift_mean (c b : ℝ) {h : ℝ} (hh : 0 < h) (R : ℝ → ℝ) (x : ℝ) :
    (∫ θ in (0:ℝ)..1, M c b h R θ x) = ∫ δ in (0:ℝ)..1, best c b h δ R x := by
  simp_rw [absolute_eq c b hh R,sub_eq_add_neg]
  rw [intervalIntegral.integral_comp_add_right (fun δ => best c b h δ R x)]
  have he := (periodic_best c b h R x).intervalIntegral_add_eq (-(b*x/h)) 0
  simpa only [zero_add,add_comm (1:ℝ)] using he

theorem average_eq {c h : ℝ} (hc : 0 < c) (hh : 0 < h) {R : ℝ → ℝ} (hr : Regular R)
    (b : ℝ) :
    average c b h R = ∫ δ in (0:ℝ)..1, phase c b h δ R := by
  unfold average phase
  rw [integral_gaussianReal_eq_integral_smul (by norm_num)]
  simp_rw [← source_eq,smul_eq_mul,shift_mean c b hh R,intervalIntegral.integral_of_le zero_le_one,
    ← integral_const_mul]
  exact integral_integral_swap (joint_int hc hr b h (volume.restrict (Set.Ioc 0 1)))
end
end ContactsV3.Link
