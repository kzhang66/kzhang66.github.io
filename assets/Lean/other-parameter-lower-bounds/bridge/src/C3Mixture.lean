/- AI-assisted. Tilt at the observation and factor out a single Gaussian. -/
import C3GJet
namespace ContactsV3.Quad
open Four Four.Post Real Finset
open scoped ContDiff
noncomputable section
set_option maxHeartbeats 4000000
variable {ι : Type} [Fintype ι] [Nonempty ι] (w u : ι → ℝ)
def loss (x : ℝ) := err w u x (mean w u x)
def shift (u : ι → ℝ) (x : ℝ) := fun i => u i-x
def mix := mg w u 2 - quotient w u
def coeff (n i : ℕ) := n.choose i * gauss i * (1+factor (n-i))

variable {w}
omit [Nonempty ι] in
theorem tilt (x t : ℝ) (n : ℕ) :
    (∑ i, mass w u (x+t) i * (u i-x)^n) =
    bell t * mg (mass w u x) (shift u x) n t := by
  rw [mg,mul_sum]
  apply sum_congr rfl
  intro i _
  have he : -(x+t-u i)^2/2 = -(t^2)/2+ (-(x-u i)^2/2) + (u i-x)*t := by ring
  simp only [mass,noise,shift,bell,he,Real.exp_add]
  ring

theorem identity (hw : ∀ i, 0 < w i) (x : ℝ) :
    (fun t => loss w u (x+t)) = fun t => bell t * mix (mass w u x) (shift u x) t := by
  funext t
  have h0 := tilt (w := w) u x t 0
  have h1 := tilt (w := w) u x t 1
  have h2 := tilt (w := w) u x t 2
  simp only [pow_zero,mul_one] at h0
  simp only [pow_one,mul_sub,sum_sub_distrib,← sum_mul] at h1
  have hp := total_pos hw u (x+t)
  have hb : 0 < bell t := exp_pos _
  have hm := pos (shift u x) (mass_pos hw u x) t
  have hsq : err w u (x+t) x = bell t*mg (mass w u x) (shift u x) 2 t := by
    rw [← h2,err]
    exact sum_congr rfl fun i _ => by rw [sub_sq_comm]
  rw [pythagoras hw u] at hsq
  rw [loss,eq_sub_of_add_eq hsq]
  simp only [mix,Pi.sub_apply,quotient,mean]
  rw [sub_eq_iff_eq_add.mp h1,h0]
  field_simp
  ring

theorem smoothMix (hw : ∀ i, 0 < w i) : Smooth (mix w u) :=
  (mgSmooth w u 2).sub (smoothQuot u hw)

theorem smoothLoss (hw : ∀ i, 0 < w i) : Smooth (loss w u) := by
  have h := identity u hw 0
  simp only [zero_add] at h
  change loss w u = _ at h
  rw [h]
  exact bellSmooth.mul (smoothMix _ (mass_pos hw u 0))

theorem mixBound (hw : ∀ i, 0 < w i) (n : ℕ) (hn : n ≤ 14) :
    |iteratedDeriv n (mix w u) 0| ≤ ((1+factor n : ℕ):ℝ)*mom w u (n+2) := by
  have le : (n:WithTop ℕ∞) ≤ ∞ := by exact_mod_cast (ENat.coe_lt_top n).le
  rw [mix, iteratedDeriv_sub ((mgSmooth w u 2).contDiffAt.of_le le)
    ((smoothQuot u hw).contDiffAt.of_le le)]
  apply (abs_sub _ _).trans
  rw [Nat.cast_add,Nat.cast_one,add_mul,one_mul]
  exact add_le_add (by rw [Nat.add_comm n 2]; exact mgBound u (fun i => (hw i).le) 2 n)
    (quotBound u hw n hn)

theorem majorant (hw : ∀ i, 0 < w i) (n : ℕ) (hn : n ≤ 14) (x : ℝ) :
    |iteratedDeriv n (loss w u) x| ≤
      ∑ i ∈ range (n+1), (coeff n i:ℝ)*mom (mass w u x) (shift u x) (n-i+2) := by
  have e := congrFun (congrArg (iteratedDeriv n) (identity u hw x)) 0
  rw [iteratedDeriv_comp_const_add] at e
  simp only [add_zero] at e
  rw [e,leibniz bellSmooth (smoothMix _ (mass_pos hw u x))]
  apply (abs_sum_le_sum_abs _ _).trans
  apply sum_le_sum
  intro i _
  rw [abs_mul,abs_of_nonneg (Nat.cast_nonneg _),abs_mul,gaussEq,coeff,Nat.cast_mul,Nat.cast_mul,
    mul_assoc, mul_assoc]
  exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
    (mixBound _ (mass_pos hw u x) (n-i) (by omega)) (Nat.cast_nonneg _)) (Nat.cast_nonneg _)
end
end ContactsV3.Quad
