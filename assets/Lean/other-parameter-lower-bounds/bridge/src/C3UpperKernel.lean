/- AI-assisted. Two one-sided Gaussian density comparisons on the same
   uniform error interval, with polynomial kernel in the second one. -/
import C3Upper
namespace ContactsV3.Upper
open MeasureTheory ProbabilityTheory Four.Average Four.Post PhaseLift Real
noncomputable section
set_option maxHeartbeats 4000000

structure Shape (h b : ℝ) : Prop where
  hpos : 0 < h
  hsmall : h ≤ 1/4
  bpos : 0 < b
  bbig : 1 ≤ b^2
  tilt : 1 ≤ b^2*(1-t h)
  rpos : 0 ≤ r h
  first : (b^2-1)*r h*(1-rho) ≤ b^2*(h^2/20-3*h^4/1120)
  second : (b^2-1)^2*r h*(1/2-rho) ≤ b^4*h^4*(1-h^2/8)/1120

variable {h b : ℝ}
theorem upper (ok : Shape h b) (z : ℝ) :
    avg (fun p => Four.noise (b*z-tau h p)) ≤ m h*Four.noise z := by
  have hm : 0 ≤ Four.m h := by
    have hh := ok.hpos
    unfold Four.m Four.t
    nlinarith [ok.hsmall,sq_nonneg (h^2)]
  have hg : 0 ≤ avg (boost h (b*z)) :=
    intervalIntegral.integral_nonneg zero_le_one fun p _ => (cosh_pos _).le
  have ha := (anticorr h (b*z)).trans (mul_le_mul (decay_bound h) (boost_bound h (b*z)) hg hm)
  rw [convolution]
  apply le_trans (mul_le_mul_of_nonneg_left ha (noise_pos _).le)
  change _ ≤ Four.m h * _
  unfold Four.noise
  rw [show Four.phi0 * exp (-((b*z)^2)/2) * (Four.m h * exp (Four.t h*(b*z)^2/2)) =
    Four.m h * (Four.phi0 * exp (-((b*z)^2)/2 + Four.t h*(b*z)^2/2)) by rw [exp_add]; ring]
  apply mul_le_mul_of_nonneg_left _ hm
  apply mul_le_mul_of_nonneg_left _ (by unfold Four.phi0; positivity)
  rw [exp_le_exp]
  have ht : 1 ≤ b^2*(1-Four.t h) := ok.tilt
  linarith only [mul_le_mul_of_nonneg_right ht (sq_nonneg z)]

theorem cosh_four (x : ℝ) : 1+x^2/2+x^4/24 ≤ cosh x := by
  have q (y : ℝ) (hy : 0 ≤ y) : 1+y^2/2 ≤ cosh y := by
    have H := rise (fun z => (Real.hasDerivAt_cosh z).sub
      (((hasDerivAt_id' z).pow 2).div_const 2)) (fun z hz => by
        norm_num;linarith only [hz,self_le_sinh_iff.mpr hz]) hy
    norm_num at H
    linarith
  have r (y : ℝ) (hy : 0 ≤ y) : y+y^3/6 ≤ sinh y := by
    have H := rise (fun z => (Real.hasDerivAt_sinh z).sub
      ((hasDerivAt_id' z).add (((hasDerivAt_id' z).pow 3).div_const 6)))
      (fun z hz => by norm_num;linarith only [q z hz]) hy
    norm_num at H
    linarith
  have H := rise (fun z => (Real.hasDerivAt_cosh z).sub
    ((((hasDerivAt_id' z).pow 2).div_const 2).add (((hasDerivAt_id' z).pow 4).div_const 24)))
    (fun z hz => by norm_num;linarith only [r z hz]) (abs_nonneg x)
  rw [cosh_abs,sq_abs,show |x|^4=x^4 by rw [show (4:ℕ)=2*2 by decide,pow_mul,pow_mul,sq_abs]] at H
  norm_num at H
  linarith

def J (h p : ℝ) := h^2/8-(tau h p)^2/2

theorem support (ok : Shape h b) {p : ℝ} (hp : p ∈ Set.Icc (0:ℝ) 1) :
    0 ≤ J h p := by
  have hh := ok.hpos
  have hs : |tau h p| ≤ h/2 := by
    unfold tau
    rw [abs_le]
    constructor <;> nlinarith [hp.1,hp.2]
  have he := pow_le_pow_left₀ (abs_nonneg _) hs 2
  rw [sq_abs] at he
  unfold J;linarith

theorem weighted (h : ℝ) (n : ℕ) :
    avg (fun p => J h p * (tau h p)^n) =
      (h^2/8)*avg (fun p => (tau h p)^n) + (-1/2)*avg (fun p => (tau h p)^(n+2)) := by
  have hi := linear (f := fun p => (tau h p)^n) (g := fun p => (tau h p)^(n+2))
    (by unfold tau;fun_prop) (by unfold tau;fun_prop) (h^2/8) (-1/2) 0
  rw [add_zero] at hi
  rw [← hi]
  congr 1
  funext p;unfold J;rw [pow_add];ring

theorem poly (h A B : ℝ) :
    avg (fun p => J h p * (1+A*(tau h p)^2+B*(tau h p)^4)) =
      t h * (1+A*h^2/20+B*3*h^4/560) := by
  have hi := linear (f := fun p => J h p*(tau h p)^2) (g := fun p => J h p*(tau h p)^4)
    (by unfold J tau;fun_prop) (by unfold J tau;fun_prop) A B 0
  have hj := linear (f := fun p => J h p*(tau h p)^0)
    (g := fun p => A*(J h p*(tau h p)^2)+B*(J h p*(tau h p)^4)+0)
    (by unfold J tau;fun_prop) (by unfold J tau;fun_prop) 1 1 0
  rw [hi,weighted,weighted,weighted] at hj
  simp only [Four.Average.moment] at hj
  apply Eq.trans _ (hj.trans ?_)
  · congr 1;funext p;ring
  unfold t;norm_num;ring

def u (b z : ℝ) := (b^2-1)*z^2/2
def inner (h z : ℝ) := avg (fun p => J h p * (decay h p*boost h z p))

theorem inner_bound (ok : Shape h b) (z : ℝ) :
    t h * (r h * (1+(1-rho)*u b z+(1/2-rho)*u b z^2)) ≤ inner h (b*z) := by
  let A := ((b*z)^2-1)/2
  let B := (b*z)^4/24*(1-h^2/8)-(b*z)^2/4
  apply le_trans _ (le_trans (poly h A B).ge ?_)
  · apply mul_le_mul_of_nonneg_left _ (by unfold t;positivity)
    have h1 := mul_le_mul_of_nonneg_right ok.first (sq_nonneg z)
    have h2 := mul_le_mul_of_nonneg_right ok.second (show 0 ≤ z^4 by positivity)
    have hr : r h = 1-h^2/40 := by unfold r t;ring
    unfold A B u
    simp only [hr] at h1 h2 ⊢
    linarith only [h1,h2]
  unfold inner avg
  apply intervalIntegral.integral_mono_on zero_le_one
    ((show Continuous (fun p => J h p*(1+A*tau h p^2+B*tau h p^4)) by unfold J tau;fun_prop).intervalIntegrable _ _)
    ((show Continuous (fun p => J h p*(decay h p*boost h (b*z) p)) by unfold J decay boost tau;fun_prop).intervalIntegrable _ _)
  intro p hp
  have hj := support ok hp
  apply mul_le_mul_of_nonneg_left _ hj
  have hl : 1-(tau h p)^2/2 ≤ decay h p := by unfold decay;linarith only [Real.add_one_le_exp (-tau h p^2/2)]
  have he : 1-h^2/8 ≤ decay h p := by unfold J at hj;linarith
  unfold boost
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (cosh_four _) (by unfold decay;positivity))
  have h1 := mul_le_mul_of_nonneg_right hl (sq_nonneg (b*z*tau h p))
  have h2 := mul_le_mul_of_nonneg_right he (show 0 ≤ (b*z*tau h p)^4 by positivity)
  unfold A B
  linarith only [hl,h1,h2]

theorem pair (h z : ℝ) :
    avg (fun p => J h p * Four.noise (z-tau h p)) = Four.noise z * inner h z := by
  let f := fun p => J h p * Four.noise (z-tau h p)
  have hc : Continuous f := by unfold f J Four.noise tau; fun_prop
  have hm (p : ℝ) : f p + f (1-p) = 2*Four.noise z*(J h p*(decay h p*boost h z p)) := by
    unfold f J Four.noise decay boost
    rw [show tau h (1-p) = -tau h p by unfold tau; ring, cosh_eq,
      show -((z-tau h p)^2)/2 = -(z^2)/2 + (-(tau h p)^2/2 + z*tau h p) by ring,
      show -((z- -tau h p)^2)/2 = -(z^2)/2 + (-(tau h p)^2/2 + -(z*tau h p)) by ring]
    simp only [Real.exp_add]
    ring
  have he := congrArg (fun g => avg g) (funext hm)
  change avg f = _
  unfold inner avg at *
  dsimp only at he
  rw [intervalIntegral.integral_add (hc.intervalIntegrable _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_comp_sub_left, sub_self,sub_zero,
    intervalIntegral.integral_const_mul] at he
  linarith only [he]

theorem lower (ok : Shape h b) (z : ℝ) :
    t h*r h*(1-rho*u b z)*Four.noise z ≤
      avg (fun p => J h p*Four.noise (b*z-tau h p)) := by
  have hu : 0 ≤ u b z := by have := sub_nonneg.mpr ok.bbig;unfold u;positivity
  have ht : 0 < t h := by have := ok.hpos;unfold t;positivity
  have he := KernelBound.signed_kernel (u b z) (r h) (inner h (b*z)/t h) hu ok.rpos
    ((le_div_iff₀ ht).mpr (by rw [mul_comm];exact inner_bound ok z))
  rw [← mul_div_assoc,le_div_iff₀ ht] at he
  rw [pair,show Four.noise (b*z) = Four.noise z*exp (-u b z) by
    unfold Four.noise u;rw [mul_assoc,← Real.exp_add];ring_nf]
  linarith only [mul_le_mul_of_nonneg_right he (noise_pos z).le]
end
end ContactsV3.Upper
