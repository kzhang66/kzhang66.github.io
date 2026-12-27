/- AI-assisted. Translation by one signal-dependent phase is exact by
   periodicity. A single common receiver gives an upper trial value. -/
import C3LinkAverage
import AveragePure
import KernelBound
import Projected

namespace ContactsV3.Upper
open MeasureTheory ProbabilityTheory Four.Average Four.Post PhaseLift
noncomputable section
set_option maxHeartbeats 2500000

def risk (g : ℝ → ℝ) (s : ℝ) := ∫ z, (s-g (s+z))^2 ∂gaussianReal 0 1
def receiver (b v : ℝ) (g : ℝ → ℝ) (x : ℝ) := (1-v)*(b*g (x/b))+v*x
def main (b h a : ℝ) (R : ℝ → ℝ) (p : ℝ) := R (b*a+tau h p)
def shifted (c b h : ℝ) (R : ℝ → ℝ) (x : ℝ) :=
  ∫ p in (0:ℝ)..1, Link.M c b h R p x

theorem risk_nn (g : ℝ → ℝ) (s : ℝ) : 0 ≤ risk g s :=
  integral_nonneg (fun _ => sq_nonneg _)

theorem density (g : ℝ → ℝ) (s : ℝ) :
    risk g s = ∫ z, Four.noise z * (g (s+z)-s)^2 := by
  unfold risk
  rw [integral_gaussianReal_eq_integral_smul (by norm_num)]
  simp_rw [← Four.noise_eq, smul_eq_mul,show ∀ z : ℝ, (s-z)^2=(z-s)^2 from fun z => by ring]

theorem shifted_nn {c : ℝ} (hc : 0 < c) (b h x : ℝ) {R : ℝ → ℝ}
    (nn : ∀ y, 0 ≤ R y) : 0 ≤ shifted c b h R x :=
  intervalIntegral.integral_nonneg zero_le_one fun _ _ =>
    le_ciInf fun _ => add_nonneg (by positivity) (nn _)

theorem trial {c h : ℝ} (hc : 0 < c) (hh : 0 < h) (b x a : ℝ) {R : ℝ → ℝ}
    (nn : ∀ y, 0 ≤ R y) (hi : Integrable (main b h a R) unitMeasure) :
    shifted c b h R x ≤ c*(b^2*(a-x)^2+t h)+avg (main b h a R) := by
  let d := b*a/h-1/2
  have hp : Function.Periodic (fun θ => Link.M c b h R θ x) 1 := by
    intro θ
    change Link.M c b h R (θ+1) x = Link.M c b h R θ x
    simp only [Link.absolute_eq c b hh R,show θ+1-b*x/h = θ-b*x/h+1 by ring]
    exact Link.periodic_best c b h R x _
  have he : shifted c b h R x = avg (fun p => Link.M c b h R (p+d) x) := by
    unfold shifted avg
    rw [intervalIntegral.integral_comp_add_right (fun p => Link.M c b h R p x)]
    simpa only [zero_add,add_comm (1:ℝ)] using (hp.intervalIntegral_add_eq d 0).symm
  let f := fun p => quad c (2*c*b*(a-x)) (tau h p)
  have hf : Integrable f unitMeasure :=
    (show Continuous f by unfold f quad tau; fun_prop).integrableOn_Icc.mono_set Set.Ioc_subset_Icc_self
  have hm : avg (fun p => f p+main b h a R p+c*b^2*(a-x)^2) =
      c*(b^2*(a-x)^2+t h)+avg (main b h a R) := by
    have hl := avg_lin hf hi 1 1 (c*b^2*(a-x)^2)
    simp only [one_mul] at hl
    rw [hl]
    unfold f
    rw [avg_quad]
    change c* t h + _ + _ = _
    ring
  rw [he,← hm,avg,avg,intervalIntegral.integral_of_le zero_le_one,
    intervalIntegral.integral_of_le zero_le_one]
  refine integral_mono_of_nonneg ?_ ((hf.add hi).add (integrable_const _)) ?_
  · filter_upwards with p
    exact le_ciInf fun j => add_nonneg (by positivity) (nn _)
  filter_upwards with p
  unfold Link.M
  have hlo (j : ℤ) : 0 ≤ c*(h*((j:ℝ)+(p+d))-b*x)^2+R (h*((j:ℝ)+(p+d))) :=
    add_nonneg (by positivity) (nn _)
  refine (ciInf_le (show BddBelow (Set.range (fun j : ℤ =>
      c*(h*((j:ℝ)+(p+d))-b*x)^2+R (h*((j:ℝ)+(p+d))))) from
      ⟨0,by rintro _ ⟨j,rfl⟩;exact hlo j⟩) 0).trans_eq ?_
  simp only [Int.cast_zero,zero_add,show h*(p+d)=b*a+tau h p by unfold d tau;field_simp;ring]
  unfold f main quad
  ring
end
end ContactsV3.Upper
