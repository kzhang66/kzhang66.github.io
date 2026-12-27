/- AI-assisted. Pointwise bound in the signed decoder correction. -/
import PhaseLift

namespace KernelBound
open PhaseLift Real
noncomputable section
set_option maxHeartbeats 1800000

theorem compensation (u : ℝ) (hu : 0 ≤ u) :
    1 - rho*u ≤ exp (-u) * (1+(1-rho)*u+(1/2-rho)*u^2) := by
  let f := fun x : ℝ => exp (-x)*(1+(1-rho)*x+(1/2-rho)*x^2)+rho*x
  let d := fun x : ℝ => rho - exp (-x)*(rho+rho*x+(1/2-rho)*x^2)
  have hd (x : ℝ) : HasDerivAt f (d x) x := by
    have i : HasDerivAt (fun t : ℝ => t) 1 x := hasDerivAt_id' x
    have a := (i.neg.exp).mul (((i.const_mul (1-rho)).const_add 1).add
        ((i.pow 2).const_mul (1/2-rho)))
    unfold f d
    convert a.add (i.const_mul rho) using 1
    ring
  have hnd (x : ℝ) (hx : x ∈ interior (Set.Ici (0:ℝ))) : 0 ≤ d x := by
    have hx' : 0 ≤ x := interior_subset hx
    unfold d
    rw [sub_nonneg, exp_neg, inv_mul_le_iff₀ (exp_pos x)]
    have h := Real.quadratic_le_exp_of_nonneg hx'
    unfold rho
    linarith only [sq_nonneg x,h]
  have hm : MonotoneOn f (Set.Ici (0:ℝ)) :=
    monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici _)
      (fun x _ => (hd x).continuousAt.continuousWithinAt)
      (fun x _ => (hd x).hasDerivWithinAt) hnd
  have v := hm (Set.left_mem_Ici) (Set.mem_Ici.mpr hu) hu
  have z : f 0 = 1 := by simp [f]
  rw [z] at v
  exact sub_le_iff_le_add.mpr v

theorem signed_kernel (u r l : ℝ) (hu : 0 ≤ u) (hr : 0 ≤ r)
    (hl : r*(1+(1-rho)*u+(1/2-rho)*u^2) ≤ l) :
    r*(1-rho*u) ≤ exp (-u)*l := by
  have h := mul_le_mul_of_nonneg_left (compensation u hu) hr
  have h' := mul_le_mul_of_nonneg_left hl (Real.exp_pos (-u)).le
  linarith only [h,h']
end
end KernelBound
