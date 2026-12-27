/- AI-assisted. Gaussian integration by parts at one source atom, then
   centered Young against the cubic Hermite polynomial. -/
import C3UpperConv
import LBMeanSlope
namespace ContactsV3.Upper
open MeasureTheory ProbabilityTheory Four.Average Four.Post PhaseLift
noncomputable section
set_option maxHeartbeats 3400000

def sq (F : ℝ → ℝ) (z : ℝ) := F z ^ 2
def z2 (z : ℝ) := z^2
def timesZ (F : ℝ → ℝ) (z : ℝ) := z*F z
def timesZ2 (F : ℝ → ℝ) (z : ℝ) := z^2*F z

theorem z2_good : Good z2 := by
  simpa [Good,z2,mul_comm] using monomial 2
theorem one_good : Good (fun _ => 1) := by simpa [Good] using noise_int
theorem product {F G : ℝ → ℝ} (hf : Continuous F) (hg : Continuous G)
    (h1 : Good (sq F)) (h2 : Good (sq G)) : Good (fun z => F z*G z) := by
  apply (h1.add h2).mono'
  · apply Continuous.aestronglyMeasurable;unfold Four.noise;fun_prop
  filter_upwards with z
  rw [Pi.add_apply,Real.norm_eq_abs,abs_mul,abs_of_pos (noise_pos _),← mul_add]
  apply mul_le_mul_of_nonneg_left _ (noise_pos _).le
  unfold sq
  rw [abs_le]
  constructor <;> nlinarith only [sq_nonneg (F z-G z),sq_nonneg (F z+G z),sq_nonneg (F z),sq_nonneg (G z)]

theorem plain {F : ℝ → ℝ} (hf : Continuous F) (h : Good (sq F)) : Good F := by
  have h2 : Good (sq (fun _ => 1)) := by unfold sq;simpa using one_good
  simpa only [mul_one] using product hf continuous_const h h2

variable {F D : ℝ → ℝ}
theorem gauss (hd : ∀ z, HasDerivAt F (D z) z) (hf : Good F)
    (hi : Good D) (hz : Good (timesZ F)) : Expect (timesZ F) = Expect D := by
  have hp (z : ℝ) : HasDerivAt (fun z => Four.noise z * F z)
      (Four.noise z * D z - Four.noise z * timesZ F z) z := by
    convert (noise_deriv z).mul (hd z) using 1;unfold timesZ; ring
  have he := integral_eq_zero_of_hasDerivAt_of_integrable hp (hi.sub hz) hf
  rw [integral_sub hi hz] at he
  exact (sub_eq_zero.mp he).symm

theorem deriv_cont (hd : ∀ z, HasDerivAt F (D z) z) : Continuous F :=
  continuous_iff_continuousAt.mpr fun z => (hd z).continuousAt

theorem stein (hd : ∀ z, HasDerivAt F (D z) z) (hf : Good (sq F)) (hi : Good D) :
    Expect (timesZ F) = Expect D :=
  gauss hd (plain (deriv_cont hd) hf) hi (product continuous_id' (deriv_cont hd) z2_good hf)

theorem variance : Expect z2 = 1 := by
  have h := stein (F := fun z => z) (D := fun _ => 1) hasDerivAt_id' z2_good one_good
  simpa [Expect,timesZ,z2,sq,← pow_two,noise_mass] using h

theorem cubic (hd : ∀ z, HasDerivAt F (D z) z) (hf : Good (sq F)) (hi : Good D)
    (h2 : Good (timesZ2 D)) :
    Expect (timesZ2 D) = Expect D + Expect (fun z => (z^3-3*z)*F z) := by
  have hc := deriv_cont hd
  have h4 : Good (sq z2) := by
    unfold Good sq z2
    simpa only [← pow_mul,show 2*2=(4:ℕ) by decide,mul_comm] using monomial 4
  have h6 : Good (sq (fun z => z^3)) := by
    unfold Good sq
    simpa only [← pow_mul,show 3*2=(6:ℕ) by decide,mul_comm] using monomial 6
  have hz : Good (timesZ F) := product continuous_id' hc z2_good hf
  have hz3 := product (F := fun z => z^3) (by fun_prop) hc h6 hf
  have hp (z : ℝ) : HasDerivAt (timesZ2 F) (2*timesZ F z+timesZ2 D z) z := by
    unfold timesZ timesZ2
    convert ((hasDerivAt_id' z).pow 2).mul (hd z) using 1;ring
  have hg : Good (fun z => 2*timesZ F z+timesZ2 D z) := by
    unfold Good
    simp_rw [mul_add,mul_left_comm (Four.noise _) 2]
    exact (hz.const_mul 2).add h2
  have he (z) : timesZ (timesZ2 F) z = z^3*F z := by unfold timesZ timesZ2;ring
  have hj : Good (timesZ (timesZ2 F)) := by unfold Good;simp_rw [he];exact hz3
  have hu := gauss hp (product (F:=z2) (by unfold z2;fun_prop) hc h4 hf) hg hj
  have hv := stein hd hf hi
  have hw (z) : Four.noise z*((z^3-3*z)*F z) =
      Four.noise z*(z^3*F z)-3*(Four.noise z*timesZ F z) := by unfold timesZ;ring
  unfold Expect at *
  simp_rw [he,mul_add,mul_left_comm (Four.noise _) 2] at hu
  rw [integral_add (hz.const_mul 2) h2,integral_const_mul] at hu
  simp_rw [hw]
  rw [integral_sub hz3 (hz.const_mul 3),integral_const_mul]
  linarith

theorem centered {l y : ℝ} (hy : 0 < y)
    (hd : ∀ z, HasDerivAt F (D z) z) (hf : Good (sq F)) (hi : Good D)
    (h2 : Good (timesZ2 D)) :
    rho*Expect (timesZ2 D) ≤ rho*(Expect D+y/2*(Expect (sq F)-2*l*Expect D+l^2)+3/y) := by
  have hz : Good (timesZ F) := product continuous_id' (deriv_cont hd) z2_good hf
  let j := fun z : ℝ => (z^3-3*z)*F z
  let g := fun z : ℝ => y/2*(sq F z-2*l*timesZ F z+l^2*z2 z)+(z^3-3*z)^2/(2*y)
  let k := fun z : ℝ => l*(z^4-3*z^2)
  have h0 (z) : j z ≤ g z+k z := by
    unfold j g k sq timesZ z2
    linarith only [Projected.centered_young z (F z) l y hy]
  have h1 : Good j := product (F:=fun z => z^3-3*z) (by fun_prop) (deriv_cont hd)
    (by unfold Good sq; have H := rem_int;unfold rem at H;simpa only [mul_comm] using H) hf
  have hw : Good (fun z => z^4) := by simpa only [Good,mul_comm] using monomial 4
  have h4 := cubic (F:=fun z => z) (D:=fun _ => 1) hasDerivAt_id' z2_good one_good
    (by unfold timesZ2;simpa using z2_good)
  have h5 (z : ℝ) : (z^3-3*z)*z=z^4-3*z^2 := by ring
  have h6 : Expect (fun z => z^4-3*z^2) = 0 := by
    simp_rw [h5] at h4
    have he : Expect (timesZ2 (fun _ => 1)) = 1 := by unfold timesZ2;simpa using variance
    have ho : Expect (fun _ => 1) = 1 := by simp [Expect,noise_mass]
    linarith
  have hk : Good k := by
    unfold Good k
    simp_rw [mul_left_comm (Four.noise _) l,mul_sub (Four.noise _),mul_left_comm (Four.noise _) 3]
    exact (hw.sub (z2_good.const_mul 3)).const_mul _
  have ek : Expect k = 0 := by
    unfold Expect k
    simp_rw [mul_left_comm (Four.noise _) l]
    rw [integral_const_mul]
    exact (congrArg (l*·) h6).trans (mul_zero _)
  have eg (z) : Four.noise z*g z =
      (y/2)*((Four.noise z*sq F z-2*l*(Four.noise z*timesZ F z))+l^2*(Four.noise z*z2 z))
        +(1/(2*y))*rem z := by unfold g rem;ring
  have ha : Integrable (fun z => Four.noise z*sq F z-2*l*(Four.noise z*timesZ F z)+l^2*(Four.noise z*z2 z)) := (hf.sub (hz.const_mul (2*l))).add (z2_good.const_mul (l^2))
  have hg : Good g := by unfold Good;simp_rw [eg]; exact (ha.const_mul _).add (rem_int.const_mul _)
  have hh : Expect j ≤ Expect g + Expect k := by
    unfold Expect; rw [← integral_add hg hk]
    apply integral_mono h1 (hg.add hk)
    intro z
    simp only [Pi.add_apply];rw [← mul_add]
    exact mul_le_mul_of_nonneg_left (h0 _) (noise_pos _).le
  rw [ek,add_zero] at hh
  have hf' : Expect g = y/2*(Expect (sq F)-2*l*Expect D+l^2)+3/y := by
    rw [← stein hd hf hi]
    unfold Expect
    simp_rw [eg]
    erw [integral_add (ha.const_mul _) (rem_int.const_mul _), integral_const_mul,
      integral_const_mul,rem_mass,integral_add (hf.sub (hz.const_mul _)) (z2_good.const_mul _),
      integral_sub hf (hz.const_mul _),integral_const_mul,integral_const_mul]
    have hv := variance;unfold Expect at hv;rw [hv];ring
  rw [hf'] at hh
  rw [cubic hd hf hi h2]
  apply mul_le_mul_of_nonneg_left _ (by norm_num [rho])
  unfold j at hh;linarith only [hh]
end
end ContactsV3.Upper
