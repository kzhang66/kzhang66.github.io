/- AI-assisted. The error/receiver cross moment survives averaging. -/
import C3UpperStein
namespace ContactsV3.Upper
open MeasureTheory ProbabilityTheory Four.Average Four.Post PhaseLift
noncomputable section
set_option maxHeartbeats 3400000

structure Site (F D : ℝ → ℝ) : Prop where
  diff : ∀ z, HasDerivAt F (D z) z
  cont : Continuous D
  nn : ∀ z, 0 ≤ D z
  cost : Good (sq F)
  slope : Good D
  second : Good (timesZ2 D)

def cross (h b : ℝ) (F : ℝ → ℝ) (p z : ℝ) := b*tau h p*normal h b F p z
variable {h b : ℝ} {F D : ℝ → ℝ}

theorem cross_joint (ok : Shape h b) (s : Site F D) :
    Integrable (Function.uncurry (cross h b F)) joint := by
  have hc := deriv_cont s.diff
  have ha : Good (fun z => |F z|) := by
    have h0 := (plain hc s.cost).abs
    simp only [abs_mul,abs_of_pos (noise_pos _)] at h0
    exact h0
  have hi := (normal_joint ok hc.abs (fun _ => abs_nonneg _) ha).1
  refine (hi.const_mul (b*(h/2))).mono' ?_ ?_
  · apply Continuous.aestronglyMeasurable
    unfold Function.uncurry cross normal Four.noise tau;fun_prop
  have hs : ∀ᵐ x : ℝ × ℝ ∂joint, x.1 ∈ Set.Ioc (0:ℝ) 1 :=
    (Measure.quasiMeasurePreserving_fst (μ := unitMeasure) (ν := volume)).ae
      (ae_restrict_mem measurableSet_Ioc)
  filter_upwards [hs] with x hx
  have hh := ok.hpos
  have hl : |tau h x.1| ≤ h/2 := by
    unfold tau;rw [abs_le];constructor <;> nlinarith [hx.1,hx.2]
  simp only [Function.uncurry,cross,normal,Real.norm_eq_abs,abs_mul,abs_of_pos ok.bpos,abs_of_pos (noise_pos _)]
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hl ok.bpos.le)
    (mul_nonneg (noise_pos _).le (abs_nonneg _))

theorem cross_z (ok : Shape h b) (s : Site F D) (z : ℝ) :
    avg (fun p => cross h b F p z) =
      avg (fun p => J h p * normal h b D p z) := by
  let U := fun p => b*normal h b F p z
  let U' := fun p => h*normal h b D p z
  let J' := fun p => -h*tau h p
  have hd (p : ℝ) : HasDerivAt (tau h) h p := by
    unfold tau
    simpa only [mul_one] using (((hasDerivAt_id' p).sub_const (1/2)).const_mul h)
  have hJ (p : ℝ) : HasDerivAt (J h) (J' p) p := by
    unfold J J'
    convert (((hd p).pow 2).div_const 2).const_sub (h^2/8) using 1;ring
  have hU (p : ℝ) : HasDerivAt U (U' p) p := by
    have hb := ok.bpos
    have h0 := (s.diff ((tau h p+z)/b)).comp p (((hd p).add_const z).div_const b)
    unfold U U' normal
    convert ((h0.const_mul (Four.noise z)).const_mul b) using 1
    field_simp;ring
  have hc := s.cont
  have he := intervalIntegral.integral_mul_deriv_eq_deriv_mul
    (u := J h) (v := U) (u' := J') (v' := U') (a := 0) (b := 1)
    (fun p _ => hJ p) (fun p _ => hU p)
    ((show Continuous J' by unfold J' tau;fun_prop).intervalIntegrable _ _)
    ((show Continuous U' by unfold U' normal Four.noise tau;fun_prop).intervalIntegrable _ _)
  have e1 (p : ℝ) : J h p * U' p = h*(J h p * normal h b D p z) := by unfold U';ring
  have e2 (p : ℝ) : J' p * U p = -h*cross h b F p z := by unfold J' U cross;ring
  simp_rw [e1,e2,show J h 1=0 by unfold J tau;ring,show J h 0=0 by unfold J tau;ring,
    intervalIntegral.integral_const_mul] at he
  apply mul_left_cancel₀ ok.hpos.ne'
  unfold avg
  linarith only [he]

theorem cross_lower (ok : Shape h b) (s : Site F D) :
    t h*b*r h*(Expect D-(b^2-1)/2*(rho*Expect (timesZ2 D))) ≤
      avg (fun p => ∫ z, cross h b F p z) := by
  apply le_trans (lower_conv ok s.cont s.nn s.slope s.second)
  have hj := (bounded_J ok s.cont s.nn s.slope).2
  unfold avg
  rw [intervalIntegral.integral_of_le zero_le_one,intervalIntegral.integral_of_le zero_le_one,
    integral_integral_swap hj,integral_integral_swap (cross_joint ok s)]
  apply le_of_eq
  apply integral_congr_ae
  filter_upwards with z
  have hh := cross_z ok s z
  rw [avg,avg,intervalIntegral.integral_of_le zero_le_one,intervalIntegral.integral_of_le zero_le_one] at hh
  exact hh.symm

end
end ContactsV3.Upper
