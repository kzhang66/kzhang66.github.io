/- AI-assisted. Convex-envelope, projection, and transfer algebra.
The inequalities passed to transfer must be proved from the Gaussian model. -/
import GaussianGrid

namespace PhaseLift
noncomputable section
set_option maxHeartbeats 3000000
def t (h : ℝ) := h^2/12
def m (h : ℝ) := 1 - t h/2 + h^4/640
def r (h : ℝ) := 1 - 3*t h/10
def eta (h b q : ℝ) := b*m h - (2*t h/b)*r h*(1 - (b^2-1)/2*(1+q/2))
def rho : ℝ := 401/1000
def residual (q : ℝ) := 3*rho^2 / (q+2-2*rho)
def A (h b q c : ℝ) := (1+c)*t h + t h*b*(b^2-1)*residual q*r h
def m0 (D : ℝ) :=
  (1 - 7/15*(D^2/200) + 11/35*(D^2/200)^2/2 - 5/21*(D^2/200)^3/6)/2
def m1 (D : ℝ) :=
  (1 - 1/5*(D^2/200) + 3/35*(D^2/200)^2/2 - 1/21*(D^2/200)^3/6)/2
def err (h : ℝ) :=
  2*(1+1/13)*87675733669120006410*((h/3)/(628/100))^14
def value (K D h b q W₀ W₁ B₀ B₁ : ℝ) :=
  let c := K * eta h b q
  (m0 D * (B₀ - W₀*err h) + m1 D * (B₁ - W₁*err h)
    - c*h^2/96 - A h b q c) / (b^2*eta h b q)

theorem contact_order {c x y a b u v : ℝ} (hc : 0 < c) (hxy : x < y)
    (hx : c*(a-x)^2+u ≤ c*(b-x)^2+v)
    (hy : c*(b-y)^2+v ≤ c*(a-y)^2+u) : a ≤ b := by
  by_contra! ht
  linarith only [hx, hy, mul_pos hc (mul_pos (sub_pos.mpr ht) (sub_pos.mpr hxy))]

theorem phase_chord {c h z u d e t B C : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1)
    (hd : B ≤ c*(z+h*d)^2+u) (he : C ≤ c*(z+h*e)^2+u) :
    (1-t)*B+t*C-c*h^2*(e-d)^2*t*(1-t) ≤ c*(z+h*((1-t)*d+t*e))^2+u := by
  have h1 := mul_le_mul_of_nonneg_left hd (sub_nonneg.mpr ht')
  have h2 := mul_le_mul_of_nonneg_left he ht
  linarith only [h1, h2]

theorem cubic_weight (u p : ℝ) :
    let f := fun z : ℝ => 1+z+z^2/2+z^3/6
    let g := fun z : ℝ => 1+z/3-z^2/6-z^3/6
    f (u*(1-2*p)) = (1-p)^3*f u+3*p*(1-p)^2*g u+
        3*p^2*(1-p)*g (-u)+p^3*f (-u) := by
  dsimp
  ring

theorem young_error (q z u : ℝ) (hq : 0 < q) :
    (z^3-2*z)*u ≤ z*u+q/2*u^2+(z^3-3*z)^2/(2*q) := by
  rw [← sub_le_iff_le_add', le_div_iff₀ (by positivity)]
  nlinarith only [sq_nonneg (q*u-(z^3-3*z))]

theorem refine_young {q S R : ℝ} (hq : 0 < q)
    (hs : S ≤ (1+((q+2-2*rho)/rho)/2)*R+3/((q+2-2*rho)/rho)) :
    rho*S ≤ (1+q/2)*R+residual q := by
  have h : 0 < rho := by norm_num [rho]
  have hp : 0 < q+2-2*rho := by unfold rho; linarith
  refine (mul_le_mul_of_nonneg_left hs h.le).trans ?_
  apply le_of_eq
  unfold residual
  field_simp
  ring

theorem kernel_product (x : ℝ) :
    (1-rho*x)*(1+x+x^2/2)+rho*x^3/2 =
        1+(1-rho)*x+(1/2-rho)*x^2 := by ring

theorem transfer {K h b q P R S C B : ℝ} (hb : 0 < b) (ht : 1 ≤ b^2)
    (hr : 0 ≤ r h) (he : 0 < eta h b q)
    (hS : S ≤ (1+q/2)*R+residual q)
    (hC : t h*b*r h*(R-(b^2-1)/2*S) ≤ C)
    (hB : B ≤ K*eta h b q*b^2*P+b^3*m h*R + (1+K*eta h b q)*t h - 2*C) :
    (B - A h b q (K*eta h b q))/(b^2*eta h b q) ≤ K*P+R := by
  have hk : 0 ≤ b^2-1 := sub_nonneg.mpr ht
  have hT : 0 ≤ t h := by unfold t; positivity
  have h0 := (mul_le_mul_of_nonneg_left
      (sub_le_sub_left (mul_le_mul_of_nonneg_left hS (show 0 ≤ (b^2-1)/2 by positivity)) R)
      (show 0 ≤ t h*b*r h by positivity)).trans hC
  have hid : b^3*m h*R - 2*(t h*b*r h*(R-(b^2-1)/2*((1+q/2)*R+residual q))) =
      b^2*eta h b q*R + t h*b*(b^2-1)*residual q*r h := by
    unfold eta
    field_simp
    ring
  rw [div_le_iff₀ (by positivity), A]
  linarith only [hid,h0,hB]

theorem assemble {K D h b q P R S C W₀ W₁ B₀ B₁ : ℝ}
    (hb : 0 < b) (ht : 1 ≤ b^2) (hr : 0 ≤ r h) (he : 0 < eta h b q)
    (hS : S ≤ (1+q/2)*R+residual q) (hC : t h*b*r h*(R-(b^2-1)/2*S) ≤ C)
    (hB : m0 D*(B₀-W₀*err h)+m1 D*(B₁-W₁*err h)-K*eta h b q*h^2/96 ≤
      K*eta h b q*b^2*P+b^3*m h*R+(1+K*eta h b q)*t h-2*C) :
    value K D h b q W₀ W₁ B₀ B₁ ≤ K*P+R :=
  transfer hb ht hr he hS hC hB

end
end PhaseLift
