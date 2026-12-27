/- AI-assisted. The non-convolution terms have an exact dither average. -/
import AverageMain
namespace Four.Average
open Real Set Post MeasureTheory
noncomputable section
set_option maxHeartbeats 2500000

def eps (h b a p : ℝ) := epsilon h b p a

theorem eps_meas (h b a : ℝ) : Measurable (eps h b a) := by
  have hm : Monotone (fun p => (label h b p a:ℝ)) := by
    intro p q hp
    exact Int.cast_le.mpr (Int.floor_mono (add_le_add_left hp _))
  exact ((hm.measurable.mul measurable_const).sub measurable_const).sub
    (show Measurable (tau h) by unfold tau; fun_prop)

theorem eps_int {h : ℝ} (hh : 0 < h) (b a : ℝ) {F : ℝ → ℝ} (hf : Continuous F) :
    Integrable (fun p => F (eps h b a p)) unitMeasure := by
  obtain ⟨C,hC⟩ : BddAbove ((fun x => |F x|) '' Set.Icc (-(h/2)) (h/2)) :=
    isCompact_Icc.bddAbove_image hf.abs.continuousOn
  apply (integrable_const C).mono'
  · exact (hf.measurable.comp (eps_meas h b a)).aestronglyMeasurable
  exact Filter.Eventually.of_forall fun p => hC ⟨_,abs_le.mp (epsilon_abs hh b p a),rfl⟩

theorem avg_lin {f g : ℝ → ℝ} (hf : Integrable f unitMeasure) (hg : Integrable g unitMeasure)
    (a b c : ℝ) : avg (fun p => a*f p+b*g p+c) = a*avg f + b*avg g + c := by
  unfold avg
  simp only [intervalIntegral.integral_of_le zero_le_one]
  have hi : Integrable (fun p => a*f p+b*g p) (volume.restrict (Set.Ioc (0:ℝ) 1)) :=
    (hf.const_mul a).add (hg.const_mul b)
  rw [integral_add hi (integrable_const _),
    integral_add (hf.const_mul a) (hg.const_mul b),integral_const_mul,integral_const_mul,
    ← intervalIntegral.integral_of_le zero_le_one,← intervalIntegral.integral_of_le zero_le_one,
    ← intervalIntegral.integral_of_le zero_le_one,intervalIntegral.integral_const]
  simp

def quad (A B x : ℝ) := A*x^2 + B*x
def alpha (b c x a : ℝ) := 2*c*b*(a-x)+2*b*a
def beta (b c x a : ℝ) := 2*c*b*(a-x)-2*c*b*a

def pure (h b c x a p : ℝ) :=
  quad (1+c) (alpha b c x a) (eps h b a p) +
  quad ((1+c)*c) (beta b c x a) (tau h p) + c*b^2*(a-x)^2

theorem pure_int {h : ℝ} (hh : 0 < h) (b c x a : ℝ) :
    Integrable (pure h b c x a) unitMeasure := by
  have hi := eps_int hh b a (F := quad (1+c) (alpha b c x a)) (by unfold quad; fun_prop)
  have hj : Integrable (fun p => quad ((1+c)*c) (beta b c x a) (tau h p)) unitMeasure :=
    (show Continuous (fun p => quad ((1+c)*c) (beta b c x a) (tau h p)) by
      unfold quad tau; fun_prop).integrableOn_Icc.mono_set Set.Ioc_subset_Icc_self
  exact (hi.add hj).add (integrable_const _)

theorem avg_quad (h A B : ℝ) : avg (fun p => quad A B (tau h p)) = A*t h := by
  have h1 := linear (f := fun p => (tau h p)^2) (g := fun p => (tau h p)^1)
    (by unfold tau; fun_prop) (by unfold tau; fun_prop) A B 0
  rw [moment,moment] at h1
  simp only [pow_one,add_zero] at h1
  apply h1.trans
  unfold t
  norm_num
  ring_nf
  simp

theorem pure_avg {h : ℝ} (hh : 0 < h) (b c x a : ℝ) :
    avg (pure h b c x a) = c*b^2*(a-x)^2+(1+c)^2*t h := by
  have hi := eps_int hh b a (F := quad (1+c) (alpha b c x a)) (by unfold quad; fun_prop)
  have hj : Integrable (fun p => quad ((1+c)*c) (beta b c x a) (tau h p)) unitMeasure :=
    (show Continuous (fun p => quad ((1+c)*c) (beta b c x a) (tau h p)) by
      unfold quad tau; fun_prop).integrableOn_Icc.mono_set Set.Ioc_subset_Icc_self
  have he := avg_lin hi hj 1 1 (c*b^2*(a-x)^2)
  simp only [one_mul] at he
  have h0 (A B : ℝ) : avg (fun p => quad A B (eps h b a p)) = A*t h :=
    (dither_eq hh b a (quad A B)).trans (avg_quad h A B)
  rw [h0,avg_quad] at he
  apply he.trans
  ring
end
end Four.Average
