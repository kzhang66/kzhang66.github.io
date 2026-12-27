/- AI-assisted. Measurability and Gaussian integrability of the contact
   envelope. A quadratic upper bound on risk is sufficient. -/
import C3LinkLift
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
namespace ContactsV3.Link
open Four MeasureTheory ProbabilityTheory
noncomputable section
set_option maxHeartbeats 1000000

structure Regular (R : ℝ → ℝ) : Prop where
  nn : ∀ y, 0 ≤ R y
  meas : Measurable R
  growth : ∃ C : ℝ, 0 ≤ C ∧ ∀ y, R y ≤ C*(1+y^2)

theorem Regular.shift {R : ℝ → ℝ} (hr : Regular R) (t : ℝ) :
    Regular (fun y => R (y+t)) := by
  obtain ⟨C,hc,he⟩ := hr.growth
  refine ⟨fun y => hr.nn _,hr.meas.comp (measurable_id.add measurable_const),
    C*(2+2*t^2),by positivity,fun y => (he _).trans ?_⟩
  rw [mul_assoc]
  apply mul_le_mul_of_nonneg_left _ hc
  nlinarith only [sq_nonneg (y-t),sq_nonneg (t*y)]

theorem Regular.flip {R : ℝ → ℝ} (hr : Regular R) : Regular (fun y => R (-y)) := by
  obtain ⟨C,hc,he⟩ := hr.growth
  exact ⟨fun _ => hr.nn _,hr.meas.comp measurable_neg,C,hc,fun y => by simpa using he (-y)⟩

theorem density_sq : Integrable (fun x => density x * x^2) := by
  have hi := integrable_rpow_mul_exp_neg_mul_sq (by norm_num : (0:ℝ) < 1/50)
    (by norm_num : (-1:ℝ) < 2)
  convert hi.const_mul (phi0/5) using 1
  funext x
  rw [density_eq,density5,Real.rpow_two]
  rw [show -(x^2)/50 = -(1/50)*x^2 by ring]; ring

theorem density_poly (A B : ℝ) : Integrable (fun x => density x*(A+B*x^2)) := by
  convert (density_int.mul_const A).add (density_sq.mul_const B) using 1
  funext x; simp only [Pi.add_apply]; ring

theorem best_nn {c : ℝ} (hc : 0 < c) {R : ℝ → ℝ} (hr : Regular R) (b h δ x : ℝ) :
    0 ≤ best c b h δ R x :=
  le_ciInf (offer_nn hc hr.nn _ _ _)

theorem best_le {c : ℝ} (hc : 0 < c) {R : ℝ → ℝ} (hr : Regular R)
    (b h δ x : ℝ) (j : ℤ) : best c b h δ R x ≤ offer c b h δ R x j :=
  ciInf_le (show BddBelow (Set.range (offer c b h δ R x)) from
    ⟨0,fun _ ⟨i,hi⟩ => hi ▸ offer_nn hc hr.nn _ _ _ i⟩) j

theorem best_meas {R : ℝ → ℝ} (hr : Regular R) (c b h : ℝ) :
    Measurable (fun t : ℝ × ℝ => best c b h t.2 R t.1) := by
  have hm := hr.meas
  unfold best offer
  apply Measurable.iInf
  intro j; fun_prop

theorem zero_int {c : ℝ} (hc : 0 < c) {R : ℝ → ℝ} (hr : Regular R) (b h δ : ℝ) :
    Integrable (fun x => density x*offer c b h δ R x 0) := by
  obtain ⟨C,hC,he⟩ := hr.growth
  apply (density_poly (c*h^2*δ^2+C*(1+2*(h*δ)^2)) (2*C*b^2)).mono'
    (density_meas.mul (selected_meas hr.meas (measurable_const (a := (0:ℤ))) c b h δ)).aestronglyMeasurable
  filter_upwards with x
  rw [Real.norm_eq_abs,abs_of_nonneg (mul_nonneg (density_nn _) (offer_nn hc hr.nn _ _ _ _))]
  apply mul_le_mul_of_nonneg_left _ (density_nn _)
  simp only [offer,Int.cast_zero,zero_add]
  linarith only [he (b*x+h*δ),mul_nonneg hC (sq_nonneg (b*x-h*δ))]

theorem value_int {c : ℝ} (hc : 0 < c) {R : ℝ → ℝ} (hr : Regular R) (b h δ : ℝ) :
    Integrable (fun x => density x*best c b h δ R x) := by
  apply (zero_int hc hr b h δ).mono'
    (density_meas.mul ((best_meas hr c b h).comp
      (measurable_id.prodMk (measurable_const (a:=δ))))).aestronglyMeasurable
  filter_upwards with x
  simp only [Function.comp_apply,id_eq]
  rw [Real.norm_eq_abs,abs_of_nonneg (mul_nonneg (density_nn _) (best_nn hc hr _ _ _ _))]
  exact mul_le_mul_of_nonneg_left (best_le hc hr _ _ _ _ _) (density_nn _)

theorem uniform_bound {c : ℝ} (hc : 0 < c) {R : ℝ → ℝ} (hr : Regular R) (b h : ℝ) :
    ∃ A B : ℝ, ∀ x δ, best c b h δ R x ≤ A+B*x^2 := by
  obtain ⟨C,hC,he⟩ := hr.growth
  refine ⟨c*h^2+C*(1+2*h^2),2*C*b^2,fun x δ => (best_le hc hr _ _ _ _ (-⌊δ⌋)).trans ?_⟩
  let t := Int.fract δ
  have ht : t^2 ≤ 1 := by
    simpa using pow_le_pow_left₀ (Int.fract_nonneg δ) (Int.fract_lt_one δ).le 2
  rw [offer,Int.cast_neg,show -(⌊δ⌋:ℝ)+δ=t by unfold t Int.fract; ring]
  have h1 := mul_le_mul_of_nonneg_left ht (show 0 ≤ c*h^2 by positivity)
  have h2 := mul_le_mul_of_nonneg_left ht (show 0 ≤ 2*C*h^2 by positivity)
  linarith only [h1,h2,he (b*x+h*t),mul_nonneg hC (sq_nonneg (b*x-h*t))]

theorem joint_int {c : ℝ} (hc : 0 < c) {R : ℝ → ℝ} (hr : Regular R) (b h : ℝ)
    (ν : Measure ℝ) [IsFiniteMeasure ν] :
    Integrable (Function.uncurry (fun x δ => density x * best c b h δ R x)) (volume.prod ν) := by
  obtain ⟨A,B,hAB⟩ := uniform_bound hc hr b h
  apply ((density_poly A B).mul_prod (integrable_const (μ:=ν) (1:ℝ))).mono'
    ((density_meas.comp measurable_fst).mul (best_meas hr c b h)).aestronglyMeasurable
  filter_upwards with t
  simp only [Function.comp_apply,mul_one]
  rw [Real.norm_eq_abs,abs_of_nonneg (mul_nonneg (density_nn _) (best_nn hc hr _ _ _ _))]
  exact mul_le_mul_of_nonneg_left (hAB _ _) (density_nn _)

theorem phase_int {c : ℝ} (hc : 0 < c) {R : ℝ → ℝ} (hr : Regular R) (b h l u : ℝ) :
    IntervalIntegrable (fun δ => phase c b h δ R) volume l u := by
  rw [intervalIntegrable_iff]
  exact (joint_int hc hr b h (volume.restrict (Set.Ioc (min l u) (max l u)))).integral_prod_right
end
end ContactsV3.Link
