/- AI-assisted. Algebra of the projected receiver and two costs of a single pair. -/
import PhaseLift

namespace Projected
open PhaseLift
noncomputable section
set_option maxHeartbeats 4000000

def a (l y : ℝ) := rho*(1+y*(1-2*l)/2)
def d0 (l y : ℝ) := rho*(y*l^2/2+3/y)
def T (h b : ℝ) := t h*b*(b^2-1)*r h
def slope (h b l y : ℝ) := b^3*m h-2*t h*b*r h+T h b*a l y
def delta (h b q l y v : ℝ) :=
  b^2*eta h b q-(1-v)^2*slope h b l y-2*v*(1-v)*b*m h
def debit (K h b q l y v : ℝ) :=
  K*eta h b q*t h+(1-v)^2*(t h+T h b*d0 l y)+v^2

theorem centered_young (z V l y : ℝ) (hy : 0 < y) :
    (z^3-3*z)*(V-l*z) ≤ (y/2)*(V-l*z)^2+(z^3-3*z)^2/(2*y) := by
  rw [← sub_le_iff_le_add', le_div_iff₀ (by positivity)]
  linarith only [sq_nonneg (y*(V-l*z)-(z^3-3*z))]

theorem centered_moment (R S l y : ℝ)
    (hs : S ≤ R + y/2*((1-2*l)*R+l^2)+3/y) :
    rho*S ≤ a l y*R+d0 l y := by
  have hp : 0 ≤ rho := by norm_num [rho]
  refine (mul_le_mul_of_nonneg_left hs hp).trans ?_
  apply le_of_eq
  unfold a d0
  ring

theorem projected_square (V Z v : ℝ) :
    ((1-v)*V+v*Z)^2=(1-v)^2*V^2+2*v*(1-v)*(Z*V)+v^2*Z^2 := by ring

theorem integrated (h b R S l y v C U D M : ℝ)
    (hb : 0 < b) (hb' : 1 ≤ b^2) (hr : 0 ≤ r h)
    (hv : 0 ≤ v) (hw : v ≤ 1)
    (hS : S ≤ a l y*R+d0 l y)
    (hC : t h*b*r h*(R-(b^2-1)/2*S) ≤ C)
    (hU : U ≤ b^3*m h*R+t h-2*C)
    (hD : D ≤ b*m h*R)
    (hM : M ≤ (1-v)^2*U+2*v*(1-v)*D+v^2) :
    M ≤ (1-v)^2*(slope h b l y*R+t h+T h b*d0 l y) +
      2*v*(1-v)*b*m h*R+v^2 := by
  have ht : 0 ≤ t h := by unfold t; positivity
  have hk := sub_nonneg.mpr hb'
  have hd := mul_le_mul_of_nonneg_left hS (show 0 ≤ T h b by unfold T; positivity)
  have he : U ≤ slope h b l y*R+t h+T h b*d0 l y := by
    unfold slope T at *
    linarith only [hU,hC,hd]
  have hh := sub_nonneg.mpr hw
  have h1 := mul_le_mul_of_nonneg_left he (sq_nonneg (1-v))
  have h2 := mul_le_mul_of_nonneg_left hD (show 0 ≤ 2*v*(1-v) by positivity)
  linarith only [hM,h1,h2]

theorem regroup (K h b q l y v P R M B : ℝ)
    (hM : M ≤ (1-v)^2*(slope h b l y*R+t h+T h b*d0 l y) +
      2*v*(1-v)*b*m h*R+v^2)
    (hB : B ≤ K*eta h b q*(b^2*P+t h)+M) :
    B ≤ b^2*eta h b q*(K*P+R)-delta h b q l y v*R+debit K h b q l y v := by
  unfold delta debit
  linarith only [hM,hB]

theorem other_weight (K P R u : ℝ) :
    (u*K)*P+R = u*(K*P+R)+(1-u)*R := by ring

theorem eliminate {z J R u L H B E A : ℝ} (hu : 0 ≤ u) (hw : u < 1)
    (hp : 0 < A) (hH : 0 ≤ H)
    (hL : L ≤ u*J+(1-u)*R)
    (hB : B ≤ A*J-H*R+E)
    (hc : ((1-u)*A+u*H)*z < (1-u)*(B-E)+H*L) :
    z < J := by
  have hf : 0 < 1-u := by linarith
  have ha := mul_le_mul_of_nonneg_left hL hH
  have hb := mul_le_mul_of_nonneg_left hB hf.le
  apply lt_of_mul_lt_mul_left _ (show 0 ≤ (1-u)*A+u*H by positivity)
  linarith only [hc,ha,hb]

end
end Projected
