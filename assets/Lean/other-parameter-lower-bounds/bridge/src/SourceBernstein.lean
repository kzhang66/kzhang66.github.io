/- AI-assisted. Cubic lower envelope, reflection and exact integrated weights. -/
import LBModel
import RowCost
import Mathlib.Analysis.SpecialFunctions.Integrals
import Mathlib.Analysis.Calculus.Deriv.MeanValue
namespace Four.Source
open Set Real
noncomputable section
set_option maxHeartbeats 3000000
set_option maxRecDepth 6000

def T (y : ℝ) := 1+y+y^2/2+y^3/6
def Q (y : ℝ) := 1+y/3-y^2/6-y^3/6
def b0 (D p : ℝ) := T (-(D^2*(2*p-1)^2)/200)*(1-p)^3
def b1 (D p : ℝ) := T (-(D^2*(2*p-1)^2)/200)*(3*p*(1-p)^2)
def Weights (D X w v : ℝ) : Prop :=
  w ≤ D*density X*T (X*D/50) ∧ v ≤ D*density X*Q (X*D/50)

theorem cubic (x : ℝ) : T x ≤ Real.exp x := by
  let f := fun y => Real.exp (-y) * T y
  let fp := fun y => Real.exp (-y) * (-y)^3/6
  have hd (y : ℝ) : HasDerivAt f (fp y) y := by
    have he := hasDerivAt_id' y
    have ha := ((he.const_add 1).add ((he.pow 2).div_const 2)).add ((he.pow 3).div_const 6)
    unfold f T fp
    convert he.neg.exp.mul ha using 1
    norm_num
    ring
  have hc : Continuous f := continuous_iff_continuousAt.mpr fun y => (hd y).continuousAt
  have hm : f x ≤ f 0 := by
    rcases le_total x 0 with h|h
    · have hmono : MonotoneOn f (Iic 0) := by
        apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Iic _) hc.continuousOn
          (fun y _ => (hd y).hasDerivWithinAt)
        intro y hy
        have hy' : y ≤ 0 := Set.mem_Iic.mp (interior_subset hy)
        have hn : 0 ≤ -y := by linarith
        unfold fp
        positivity
      exact hmono (Set.mem_Iic.mpr h) (Set.mem_Iic.mpr le_rfl) h
    · have hmono : AntitoneOn f (Ici 0) := by
        apply antitoneOn_of_hasDerivWithinAt_nonpos (convex_Ici _) hc.continuousOn
          (fun y _ => (hd y).hasDerivWithinAt)
        intro y hy
        have hy' : 0 ≤ y := Set.mem_Ici.mp (interior_subset hy)
        unfold fp
        rw [show (-y)^3 = -y^3 by ring, mul_neg, neg_div]
        exact neg_nonpos.mpr (by positivity)
      exact hmono (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr h) h
  have ha : (Real.exp x)⁻¹ * T x ≤ 1 := by
    simpa [f, T, Real.exp_neg] using hm
  exact (inv_mul_le_iff₀ (Real.exp_pos _)).mp ha |>.trans (by simp)

theorem T_nn {y : ℝ} (hy : -1 ≤ y) : 0 ≤ T y := by
  unfold T
  nlinarith only [hy, sq_nonneg y, mul_nonneg (sq_nonneg y) (show 0 ≤ y+1 by linarith)]

theorem common_nn {D p : ℝ} (hd : 0 ≤ D) (hd' : D ≤ 2) (hp : p ∈ Icc (0:ℝ) 1) :
    0 ≤ T (-(D^2*(2*p-1)^2)/200) := by
  apply T_nn
  have h1 : (2*p-1)^2 ≤ 1 := by nlinarith [hp.1,hp.2]
  have h2 : D^2 ≤ 4 := by nlinarith
  nlinarith only [mul_le_mul_of_nonneg_left h1 (sq_nonneg D), h2]

theorem b0_nn {D p : ℝ} (hd : 0 ≤ D) (hd' : D ≤ 2) (hp : p ∈ Icc (0:ℝ) 1) :
    0 ≤ b0 D p := by
  exact mul_nonneg (common_nn hd hd' hp) (pow_nonneg (sub_nonneg.mpr hp.2) _)

theorem b1_nn {D p : ℝ} (hd : 0 ≤ D) (hd' : D ≤ 2) (hp : p ∈ Icc (0:ℝ) 1) :
    0 ≤ b1 D p := by
  have h := hp.1
  exact mul_nonneg (common_nn hd hd' hp) (by positivity)

theorem blend (D X p : ℝ) :
    b0 D p*(D*density X*T (X*D/50)) + b1 D p*(D*density X*Q (X*D/50)) +
    b0 D (1-p)*(D*density (-X)*T (-X*D/50)) +
    b1 D (1-p)*(D*density (-X)*Q (-X*D/50)) =
    D*density X*(T (-(D^2*(2*p-1)^2)/200)*T (X*D/50*(1-2*p))) := by
  rw [show density (-X) = density X by simp [density_eq,density5]]
  unfold b0 b1
  rw [show (2*(1-p)-1)^2 = (2*p-1)^2 by ring]
  generalize T (-(D^2*(2*p-1)^2)/200) = c
  unfold T Q
  ring

theorem envelope {D X p w v u t : ℝ} (hd : 0 ≤ D) (hd' : D ≤ 2)
    (hp : p ∈ Icc (0:ℝ) 1) (h : Weights D X w v) (hr : Weights D (-X) u t) :
    b0 D p*w + b1 D p*v + b0 D (1-p)*u + b1 D (1-p)*t ≤ D*density (X+D*(p-1/2)) := by
  have hp' : 1-p ∈ Icc (0:ℝ) 1 := ⟨by linarith [hp.2], by linarith [hp.1]⟩
  apply le_trans (add_le_add (add_le_add (add_le_add
    (mul_le_mul_of_nonneg_left h.1 (b0_nn hd hd' hp))
    (mul_le_mul_of_nonneg_left h.2 (b1_nn hd hd' hp)))
    (mul_le_mul_of_nonneg_left hr.1 (b0_nn hd hd' hp')))
    (mul_le_mul_of_nonneg_left hr.2 (b1_nn hd hd' hp')))
  rw [blend]
  have hdn : 0 ≤ D*density X := by unfold density noise phi0; positivity
  apply le_trans (mul_le_mul_of_nonneg_left ((mul_le_mul_of_nonneg_left
    (cubic (X*D/50*(1-2*p))) (common_nn hd hd' hp)).trans
      (mul_le_mul_of_nonneg_right (cubic (-(D^2*(2*p-1)^2)/200))
        (Real.exp_pos _).le)) hdn)
  rw [density_eq, density_eq]
  unfold density5
  rw [← Real.exp_add, show -((X+D*(p-1/2))^2)/50 =
    -(X^2)/50 + (-(D^2*(2*p-1)^2)/200 + X*D/50*(1-2*p)) by ring]
  simp only [Real.exp_add]
  exact le_of_eq (by ring)

def primitive (a b d p : ℝ) :=
  a/2*(2*p-1) + ((b-a*d)/6)*(2*p-1)^3 +
  ((a*d^2/2-b*d)/10)*(2*p-1)^5 + ((b*d^2/2-a*d^3/6)/14)*(2*p-1)^7 +
  ((-b*d^3/6)/18)*(2*p-1)^9

theorem deriv_primitive (a b d p : ℝ) :
    HasDerivAt (primitive a b d) ((a+b*(2*p-1)^2)*T (-d*(2*p-1)^2)) p := by
  have hp := ((hasDerivAt_id' p).const_mul 2).sub_const 1
  have h1 := (hp.const_mul (a/2)).add ((hp.pow 3).const_mul ((b-a*d)/6))
  have h2 := h1.add ((hp.pow 5).const_mul ((a*d^2/2-b*d)/10))
  have h3 := h2.add ((hp.pow 7).const_mul ((b*d^2/2-a*d^3/6)/14))
  have h4 := h3.add ((hp.pow 9).const_mul ((-b*d^3/6)/18))
  unfold primitive T
  convert h4 using 1
  norm_num
  ring

theorem integrate (D V W : ℝ) :
    (∫ p in (0:ℝ)..1, b0 D p*V + b1 D p*W + b0 D (1-p)*V + b1 D (1-p)*W) =
    m0 D * V + m1 D * W := by
  let a := (V+3*W)/4
  let b := (3*V-3*W)/4
  let d := D^2/200
  have hd (p : ℝ) : HasDerivAt (primitive a b d)
      (b0 D p*V + b1 D p*W + b0 D (1-p)*V + b1 D (1-p)*W) p := by
    convert deriv_primitive a b d p using 1
    unfold b0 b1 a b d
    rw [show (2*(1-p)-1)^2 = (2*p-1)^2 by ring,
      show -(D^2/200)*(2*p-1)^2 = -(D^2*(2*p-1)^2)/200 by ring]
    ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun p _ => hd p) (by
    apply Continuous.intervalIntegrable
    unfold b0 b1 T
    fun_prop)]
  unfold primitive a b d m0 m1
  ring
end
end Four.Source
