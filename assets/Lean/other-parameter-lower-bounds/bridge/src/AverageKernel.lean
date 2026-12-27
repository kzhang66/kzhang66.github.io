/- AI-assisted. Uniformly dithered noise has the required Gaussian upper envelope. -/
import AverageSinh
import LBRound
namespace Four.Average
open Real Set Post
noncomputable section
set_option maxHeartbeats 3000000

def avg (f : ℝ → ℝ) := ∫ p in (0:ℝ)..1, f p

theorem linear {f g : ℝ → ℝ} (hf : Continuous f) (hg : Continuous g)
    (a b c : ℝ) : avg (fun p => a*f p+b*g p+c) = a*avg f + b*avg g + c := by
  unfold avg
  rw [intervalIntegral.integral_add (((continuous_const (y := a)).mul hf).add
    ((continuous_const (y := b)).mul hg) |>.intervalIntegrable _ _) intervalIntegrable_const,
    intervalIntegral.integral_const, intervalIntegral.integral_add
      (((continuous_const (y := a)).mul hf).intervalIntegrable _ _) (((continuous_const (y := b)).mul hg).intervalIntegrable _ _),
    intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul]
  simp

theorem mono {f g : ℝ → ℝ} (hf : Continuous f) (hg : Continuous g)
    (h : ∀ p, f p ≤ g p) : avg f ≤ avg g :=
  intervalIntegral.integral_mono_on zero_le_one (hf.intervalIntegrable _ _)
    (hg.intervalIntegrable _ _) (fun p _ => h p)

theorem opposite {f g : ℝ → ℝ} (hf : Continuous f) (hg : Continuous g)
    (h : ∀ p q, (f p-f q)*(g p-g q) ≤ 0) :
    avg (fun p => f p*g p) ≤ avg f * avg g := by
  let r := fun p => f p*g p
  have hr : Continuous r := hf.mul hg
  have hp (p : ℝ) : 1*r p+0*r p+avg r ≤ avg g*f p+avg f*g p+0 := by
    have h0 : avg (fun q => 1*r q+0*r q+r p) ≤ avg (fun q => g p*f q+f p*g q+0) :=
      mono (by fun_prop) (by fun_prop) (fun q => by unfold r; linarith only [h p q])
    rw [linear hr hr,linear hf hg] at h0
    linarith
  have h1 := mono (f := fun p => 1*r p+0*r p+avg r)
    (g := fun p => avg g*f p+avg f*g p+0) (by fun_prop) (by fun_prop) hp
  rw [linear hr hr,linear hf hg] at h1
  change avg r ≤ _
  linarith

def decay (h p : ℝ) := exp (-(tau h p)^2/2)
def boost (h z p : ℝ) := cosh (z*tau h p)

theorem anticorr (h z : ℝ) :
    avg (fun p => decay h p*boost h z p) ≤ avg (decay h)*avg (boost h z) := by
  apply opposite (by unfold decay tau; fun_prop) (by unfold boost tau; fun_prop)
  have hle (p q : ℝ) (ha : |tau h p| ≤ |tau h q|) :
      decay h q ≤ decay h p ∧ boost h z p ≤ boost h z q := by
    constructor
    · have hs := pow_le_pow_left₀ (abs_nonneg _) ha 2
      rw [sq_abs,sq_abs] at hs
      unfold decay
      rw [exp_le_exp]; linarith
    · unfold boost
      rw [cosh_le_cosh,abs_mul,abs_mul]
      exact mul_le_mul_of_nonneg_left ha (abs_nonneg _)
  intro p q
  rcases le_total |tau h p| |tau h q| with hs|hs
  · exact mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr (hle p q hs).1)
      (sub_nonpos.mpr (hle p q hs).2)
  · exact mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (hle q p hs).1)
      (sub_nonneg.mpr (hle q p hs).2)

theorem moment (h : ℝ) (n : ℕ) :
    avg (fun p => (tau h p)^n) = h^n*((1/2)^(n+1)-(-(1/2))^(n+1))/((n:ℝ)+1) := by
  unfold avg tau
  simp only [mul_pow]
  rw [intervalIntegral.integral_const_mul,
    intervalIntegral.integral_comp_sub_right (fun x : ℝ => x^n),integral_pow]
  rw [show (1:ℝ)-1/2=1/2 by ring,zero_sub]
  ring

theorem decay_bound (h : ℝ) : avg (decay h) ≤ m h := by
  have he := mono (f := decay h) (g := fun p => (-1/2)*(tau h p)^2+(1/8)*(tau h p)^4+1)
    (by unfold decay tau; fun_prop) (by unfold tau; fun_prop) (fun p => by
      unfold decay
      rw [neg_div]
      exact (negative_exp (by positivity : 0 ≤ (tau h p)^2/2)).trans_eq (by ring))
  rw [linear (by unfold tau; fun_prop) (by unfold tau; fun_prop),moment,moment] at he
  apply he.trans_eq
  unfold m t
  norm_num
  ring

theorem boost_bound (h z : ℝ) : avg (boost h z) ≤ exp (t h*z^2/2) := by
  by_cases hz : z*h=0
  · have he (p : ℝ) : boost h z p = 1 := by
      unfold boost tau; rw [← mul_assoc,hz,zero_mul,cosh_zero]
    unfold avg
    simp_rw [he]
    rw [intervalIntegral.integral_const]
    simp only [sub_zero,one_smul]
    exact Real.one_le_exp_iff.mpr (by unfold t; positivity)
  let H := fun p => sinh (z*tau h p)/(z*h)
  have hd (p : ℝ) : HasDerivAt H (boost h z p) p := by
    unfold H boost tau
    convert ((((hasDerivAt_id' p).sub_const (1/2)).const_mul h).const_mul z).sinh.div_const (z*h) using 1
    field_simp
  unfold avg
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun p _ => hd p)
    (Continuous.intervalIntegrable (by unfold boost tau; fun_prop) _ _)]
  unfold H tau
  rw [show z*(h*(1-1/2))=z*h/2 by ring,show z*(h*(0-1/2))=-(z*h/2) by ring,sinh_neg]
  apply le_trans _ ((sinh_quot (z*h/2)).trans_eq (show exp ((z*h/2)^2/6) = _ by unfold t; ring_nf))
  exact le_of_eq (by ring)

theorem convolution (h z : ℝ) :
    avg (fun p => noise (z-tau h p)) = noise z * avg (fun p => decay h p * boost h z p) := by
  let f := fun p => noise (z-tau h p)
  have hc : Continuous f := by unfold f noise tau; fun_prop
  have hm (p : ℝ) : f p + f (1-p) = 2*noise z*(decay h p*boost h z p) := by
    unfold f noise decay boost
    rw [show tau h (1-p) = -tau h p by unfold tau; ring, cosh_eq,
      show -((z-tau h p)^2)/2 = -(z^2)/2 + (-(tau h p)^2/2 + z*tau h p) by ring,
      show -((z- -tau h p)^2)/2 = -(z^2)/2 + (-(tau h p)^2/2 + -(z*tau h p)) by ring]
    simp only [Real.exp_add]
    ring
  have he := congrArg (fun g => avg g) (funext hm)
  change avg f = _
  unfold avg at *
  dsimp only at he
  rw [intervalIntegral.integral_add (hc.intervalIntegrable _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_comp_sub_left, sub_self,sub_zero,
    intervalIntegral.integral_const_mul] at he
  linarith only [he]

theorem kernel {K h b c q : ℝ} (ok : Valid K h b c q) (z : ℝ) :
    avg (fun p => noise (b*z-tau h p)) ≤ m h*noise z := by
  have hb := ok.bpos
  have hm : 0 ≤ m h := by
    have hh := ok.hpos
    unfold m t
    nlinarith [ok.hsmall,sq_nonneg (h^2)]
  have hg : 0 ≤ avg (boost h (b*z)) :=
    intervalIntegral.integral_nonneg zero_le_one fun p _ => (cosh_pos _).le
  have ha := (anticorr h (b*z)).trans (mul_le_mul (decay_bound h) (boost_bound h (b*z)) hg hm)
  rw [convolution]
  apply le_trans (mul_le_mul_of_nonneg_left ha (noise_pos _).le)
  unfold noise
  rw [show phi0 * exp (-((b*z)^2)/2) * (m h * exp (t h*(b*z)^2/2)) =
    m h * (phi0 * exp (-((b*z)^2)/2 + t h*(b*z)^2/2)) by rw [exp_add]; ring]
  apply mul_le_mul_of_nonneg_left _ hm
  apply mul_le_mul_of_nonneg_left _ (by unfold phi0; positivity)
  rw [exp_le_exp]
  linarith only [mul_le_mul_of_nonneg_right ok.tilt (sq_nonneg z)]
end
end Four.Average
