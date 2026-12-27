/- AI-assisted. Consequences of the fitted receiver for an arbitrary
   winner. All expectations are at its actual coefficient. -/
import C3Opt
import SharedObservation
namespace ContactsV3.Winner
open Wits.Gaussian MeasureTheory ProbabilityTheory
noncomputable section
set_option maxHeartbeats 3200000
abbrev X := gaussianReal 0 25
abbrev law := X.prod noise
variable {k : ℝ} {hk : 0 < k} (w : Winner k hk)

theorem sx : Integrable (fun x : ℝ => x^2) X := by
  have h := (param (1:ℝ) (by norm_num)).source_moment.1
  rw [param_source] at h
  exact h

theorem growth :
    Continuous w.g ∧ ∃ B, 0 ≤ B ∧ ∀ y, |w.g y| ≤ 2*|y|+B := by
  letI : IsProbabilityMeasure (X.map w.s) := isProbabilityMeasure_map w.ready.sig.aemeasurable
  have h := (signal_moment sx w.ready).2.1
  rw [w.fitted]
  exact ⟨post_cont _,_,Real.sqrt_nonneg _,post_growth h⟩

theorem slope (y : ℝ) : HasDerivAt w.g (deriv w.g y) y ∧ 0 ≤ deriv w.g y := by
  letI : IsProbabilityMeasure (X.map w.s) := isProbabilityMeasure_map w.ready.sig.aemeasurable
  rw [w.fitted, (posterior_variance _ y).deriv]
  exact ⟨posterior_variance _ y,div_nonneg (loss_nonneg _ _ _) (Zpos _ _).le⟩

theorem slope_density (y : ℝ) :
    deriv w.g y * density (X.map w.s) y = densityLoss (X.map w.s) w.g y := by
  letI : IsProbabilityMeasure (X.map w.s) := isProbabilityMeasure_map w.ready.sig.aemeasurable
  rw [w.fitted,density_loss_eq,density_eq,(posterior_variance _ y).deriv]
  have hz := (Zpos (X.map w.s) y).ne'
  field_simp
  unfold X
  ring

theorem slope_mean :
    Integrable (fun y => deriv w.g y * density (X.map w.s) y) ∧
    (∫ y, deriv w.g y * density (X.map w.s) y) = riskTerm w.s w.g := by
  simp_rw [w.slope_density]
  exact ⟨(law_risk w.ready).1,(law_risk w.ready).2.symm⟩

def V (p : ℝ × ℝ) := w.g (w.s p.1+p.2)-w.s p.1

theorem Vsq : Integrable (fun p => w.V p ^ 2) law ∧
    (∫ p, w.V p ^ 2 ∂law) = riskTerm w.s w.g := by
  have e : (fun p => w.V p ^ 2) = squareErr w.s w.g := by
    ext p; exact sub_sq_comm _ _
  rw [e]
  exact ⟨w.ready.est,rfl⟩

theorem noiseSq : Integrable (fun p : ℝ × ℝ => p.2^2) law ∧
    (∫ p, p.2^2 ∂law) = 1 := by
  have hi : Integrable (fun p : ℝ × ℝ => p.2^2) law := by
    apply (integrable_prod_iff (by apply Measurable.aestronglyMeasurable; fun_prop)).mpr
    exact ⟨.of_forall fun _ => unit_second.1, integrable_const (μ := X) (∫ y : ℝ, ‖y^2‖ ∂noise)⟩
  refine ⟨hi,?_⟩
  rw [integral_prod _ hi]
  simp [noise,unit_second.2]

theorem output_id : Admissible X w.s id := by
  refine ⟨w.ready.sig,measurable_id,w.ready.effort,?_⟩
  have h : squareErr w.s id = fun p => p.2^2 := by
    ext p; simp [squareErr]
  rw [h]
  exact noiseSq.1

theorem zv : Integrable (fun p => p.2*w.V p) law ∧
    (∫ p, p.2*w.V p ∂law) = riskTerm w.s w.g := by
  have hi := diffSq_int w.output_id w.ready
  have h := shared_projection sx w.output_id (0:ℝ)
  rw [← w.fitted] at h
  have he : (fun p => p.2*w.V p) = fun p =>
      (p.2^2+w.V p^2-diffSq w.s id w.g p)/2 := by
    funext p
    simp only [V,diffSq,executed,id_eq]
    ring
  have hd : squareErr w.s id = fun p => p.2^2 := by ext p; simp [squareErr]
  simp only [J,zero_mul,zero_add,hd] at h
  rw [he]
  refine ⟨((noiseSq.1.add w.Vsq.1).sub hi).div_const _,?_⟩
  have hA : Integrable (fun p => p.2^2+w.V p^2) law := noiseSq.1.add w.Vsq.1
  rw [integral_div,integral_sub hA hi,
      integral_add noiseSq.1 w.Vsq.1,w.Vsq.2]
  change (∫ p, diffSq w.s id w.g p ∂law) = (∫ p, p.2^2 ∂law) - riskTerm w.s w.g at h
  rw [h];ring

#print axioms growth
#print axioms slope_mean
#print axioms zv
end
end ContactsV3.Winner
