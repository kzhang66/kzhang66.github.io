/- AI-assisted. Absolute derivatives of the Gaussian factor at the origin. -/
import C3Quot
namespace ContactsV3.Quad
open Real Finset
open scoped ContDiff
noncomputable section
set_option maxHeartbeats 2000000

def bell (x : ℝ) := exp (-(x^2)/2)
theorem bellSmooth : Smooth bell :=
  Real.contDiff_exp.comp (((contDiff_id.pow 2).neg).div_const 2)

theorem bellD : deriv bell = fun x => -(x*bell x) := by
  funext x
  apply HasDerivAt.deriv
  unfold bell
  convert (((hasDerivAt_id' x).pow 2).neg.div_const 2).exp using 1
  ring

theorem prodId (f : ℝ → ℝ) (hf : Smooth f) (n : ℕ) :
    iteratedDeriv (n+1) (fun x => x*f x) =
      fun x => x*iteratedDeriv (n+1) f x + (n+1:ℝ)*iteratedDeriv n f x := by
  induction n with
  | zero =>
    funext x
    simp only [iteratedDeriv_one,iteratedDeriv_zero]
    convert ((hasDerivAt_id' x).mul (jet hf 0 x)).deriv using 1
    all_goals simp [add_comm]
  | succ n ih =>
    rw [iteratedDeriv_succ,ih]
    funext x
    apply HasDerivAt.deriv
    convert ((hasDerivAt_id' x).mul (jet hf (n+1) x)).add
      ((jet hf n x).const_mul (n+1:ℝ)) using 1
    push_cast
    ring

def gauss : ℕ → ℕ
  | 0 => 1
  | 1 => 0
  | n+2 => (n+1)*gauss n

theorem gaussEq (n : ℕ) : |iteratedDeriv n bell 0| = (gauss n : ℝ) := by
  induction n using Nat.twoStepInduction with
  | zero => simp [bell,gauss]
  | one => simp [bellD,gauss]
  | more n ih _ =>
    rw [iteratedDeriv_succ',bellD]
    have hs : ContDiffAt ℝ (n+1:ℕ) (fun x => x*bell x) 0 :=
      (contDiff_id.mul bellSmooth).contDiffAt.of_le (by exact_mod_cast (ENat.coe_lt_top (n+1)).le)
    rw [show (fun x => -(x*bell x)) = fun x => (-1:ℝ)*(x*bell x) by ext; ring,
      iteratedDeriv_const_mul hs,prodId bell bellSmooth,gauss]
    simp only [zero_mul,zero_add,neg_one_mul,abs_neg,abs_mul,abs_of_nonneg
      (show (0:ℝ) ≤ n+1 by positivity),ih,Nat.cast_mul,Nat.cast_add,Nat.cast_one]

end
end ContactsV3.Quad
