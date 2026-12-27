/- AI-assisted. Exact mean decoder loss at one signal, including the
   projection onto the identity receiver on the translated grids. -/
import C3UpperCross
namespace ContactsV3.Upper
open MeasureTheory ProbabilityTheory Four.Average Four.Post PhaseLift
noncomputable section
set_option maxHeartbeats 4400000

def err (g : ℝ → ℝ) (a z : ℝ) := g (a+z)-a
def res (h b : ℝ) (F : ℝ → ℝ) (p z : ℝ) := b*F ((tau h p+z)/b)-tau h p
def bare (h b : ℝ) (F : ℝ → ℝ) (p : ℝ) :=
  b^2*(∫ z, normal h b (sq F) p z)+(-2)*(∫ z, cross h b F p z)+(tau h p)^2
def mix (h b v : ℝ) (F D : ℝ → ℝ) (p : ℝ) :=
  (1-v)^2*bare h b F p+2*v*(1-v)*(∫ z, normal h b D p z)+v^2

variable {h b : ℝ} {F D : ℝ → ℝ}
theorem res_sq (h b p : ℝ) (F : ℝ → ℝ)
    (h1 : Integrable (normal h b (sq F) p)) (h2 : Integrable (cross h b F p)) :
    Good (sq (res h b F p)) ∧ Expect (sq (res h b F p)) = bare h b F p := by
  have he (z : ℝ) : Four.noise z*sq (res h b F p) z =
      b^2*normal h b (sq F) p z+(-2)*cross h b F p z+(tau h p)^2*Four.noise z := by
    unfold res cross normal sq;ring
  have hg : Integrable (fun z => b^2*normal h b (sq F) p z+(-2)*cross h b F p z) :=
    (h1.const_mul _).add (h2.const_mul _)
  unfold Good Expect bare
  simp_rw [he]
  constructor
  · exact hg.add (noise_int.const_mul _)
  rw [integral_add hg (noise_int.const_mul _),integral_add (h1.const_mul _) (h2.const_mul _),
    integral_const_mul,integral_const_mul,integral_const_mul,noise_mass,mul_one]

theorem mix_eq (ok : Shape h b) {g : ℝ → ℝ} {a : ℝ} (s : Site (err g a) D)
    (v p : ℝ)
    (h1 : Integrable (normal h b (sq (err g a)) p))
    (h2 : Integrable (cross h b (err g a) p))
    (h3 : Integrable (normal h b D p)) :
    main b h a (risk (receiver b v g)) p = mix h b v (err g a) D p := by
  let V := res h b (err g a) p
  have hb := ok.bpos
  have hd (z : ℝ) : HasDerivAt V (D ((tau h p+z)/b)) z := by
    have hd0 := (s.diff ((tau h p+z)/b)).comp z
      (((hasDerivAt_id' z).const_add (tau h p)).div_const b)
    unfold V res
    convert (hd0.const_mul b).sub_const (tau h p) using 1
    field_simp
  obtain ⟨hv,he⟩ := res_sq h b p (err g a) h1 h2
  have hz : Good (timesZ V) := product continuous_id' (deriv_cont hd) z2_good hv
  have hs := stein hd hv h3
  have hex (z : ℝ) : Four.noise z*(receiver b v g (b*a+tau h p+z)-(b*a+tau h p))^2 =
      (1-v)^2*(Four.noise z*sq V z)+2*v*(1-v)*(Four.noise z*timesZ V z)+v^2*(Four.noise z*z2 z) := by
    have H : receiver b v g (b*a+tau h p+z)-(b*a+tau h p) = (1-v)*V z+v*z := by
      unfold receiver V res err
      rw [show (b*a+tau h p+z)/b = a+(tau h p+z)/b by field_simp;ring]
      ring
    rw [H,Projected.projected_square]
    unfold sq timesZ z2;ring
  have ha : Integrable (fun z => (1-v)^2*(Four.noise z*sq V z)+
      2*v*(1-v)*(Four.noise z*timesZ V z)) := (hv.const_mul _).add (hz.const_mul _)
  unfold main mix
  rw [density]
  simp_rw [hex]
  rw [integral_add ha (z2_good.const_mul _),integral_add (hv.const_mul _) (hz.const_mul _),
    integral_const_mul,integral_const_mul,integral_const_mul]
  change (1-v)^2*Expect (sq V)+2*v*(1-v)*Expect (timesZ V)+v^2*Expect z2 = _
  rw [variance,mul_one,hs,← he]
  rfl

theorem bare_bound (ok : Shape h b) (s : Site F D) :
    Integrable (bare h b F) unitMeasure ∧
    avg (bare h b F) ≤ b^3*m h*Expect (sq F)+t h-2*avg (fun p => ∫ z, cross h b F p z) := by
  obtain ⟨hi,he⟩ := normal_joint ok (F := sq F)
    (by have hc := deriv_cont s.diff;unfold sq;fun_prop) (fun _ => sq_nonneg _) s.cost
  have hc := cross_joint ok s
  have hi1 : Integrable (fun p => b^2*(∫ z, normal h b (sq F) p z)+(-2)*(∫ z, cross h b F p z)) unitMeasure := (hi.integral_prod_left.const_mul (b^2)).add (hc.integral_prod_left.const_mul (-2))
  have hi2 : Integrable (fun p => (tau h p)^2) unitMeasure :=
    (show Continuous (fun p => (tau h p)^2) by unfold tau;fun_prop).integrableOn_Icc.mono_set Set.Ioc_subset_Icc_self
  have H (f g : ℝ → ℝ) (hf : Integrable f unitMeasure) (hg : Integrable g unitMeasure) :
      avg (fun p => f p+g p) = avg f+avg g := by simpa using avg_lin hf hg 1 1 0
  refine ⟨hi1.add hi2,?_⟩
  unfold bare
  rw [H _ _ hi1 hi2]
  have hh := avg_lin hi.integral_prod_left hc.integral_prod_left (b^2) (-2) 0
  simp only [add_zero,Function.uncurry] at hh
  rw [hh,Four.Average.moment]
  have hx := mul_le_mul_of_nonneg_left he (sq_nonneg b)
  unfold t
  norm_num
  linarith only [hx]

theorem projected (ok : Shape h b) {g : ℝ → ℝ} {a : ℝ} (s : Site (err g a) D)
    {v : ℝ} (hv : 0 ≤ v) (hw : v ≤ 1) :
    Integrable (main b h a (risk (receiver b v g))) unitMeasure ∧
    avg (main b h a (risk (receiver b v g))) ≤
      (1-v)^2*avg (bare h b (err g a))+2*v*(1-v)*(b*m h*Expect D)+v^2 := by
  have hi := (normal_joint ok (F := sq (err g a))
    (by have hc := deriv_cont s.diff;unfold sq;fun_prop) (fun _ => sq_nonneg _) s.cost).1
  have hc := cross_joint ok s
  obtain ⟨hj,he⟩ := normal_joint ok s.cont s.nn s.slope
  have eq : main b h a (risk (receiver b v g)) =ᵐ[unitMeasure] mix h b v (err g a) D := by
    filter_upwards [hi.prod_right_ae,hc.prod_right_ae,hj.prod_right_ae] with p h1 h2 h3
    exact mix_eq ok s v p h1 h2 h3
  have hb := (bare_bound ok s).1
  have hm : Integrable (mix h b v (err g a) D) unitMeasure :=
    ((hb.const_mul _).add (hj.integral_prod_left.const_mul _)).add (integrable_const _)
  refine ⟨hm.congr eq.symm,?_⟩
  have ho : avg (main b h a (risk (receiver b v g))) = avg (mix h b v (err g a) D) := by
    unfold avg;rw [intervalIntegral.integral_of_le zero_le_one,intervalIntegral.integral_of_le zero_le_one]
    exact integral_congr_ae eq
  rw [ho]
  unfold mix
  rw [avg_lin hb (show Integrable (fun p => ∫ z,normal h b D p z) unitMeasure from hj.integral_prod_left)]
  have := sub_nonneg.mpr hw
  exact add_le_add_right (add_le_add_left (mul_le_mul_of_nonneg_left he (show 0 ≤ 2*v*(1-v) by positivity)) _) _
end
end ContactsV3.Upper
