/- AI-assisted. Rounding comparison, with the hypotheses on risk visible. -/
import GaussianGrid
namespace Four
open Real
noncomputable section
set_option maxHeartbeats 2000000
def t (h : ℝ) := h^2/12
def m (h : ℝ) := 1-t h/2+h^4/640
def a0 (c : ℝ) := 1-c+c*(1-1/8)/2
def a2 (h b c : ℝ) := (1-c)*(b^2-1)/2+c/2*((b^2-1)/2+(b*h)^2/(16*(1/8)))
def eta (h b c q : ℝ) :=
  m h - 2*t h*(1-h^2/8)/b^2*(a0 c - a2 h b c*(1+q/2))
def A (h b c q : ℝ) :=
  (1+c)^2*t h + 2*t h*b*(1-h^2/8)*a2 h b c*3/q

structure Valid (K h b c q : ℝ) : Prop where
  hpos : 0 < h
  hsmall : h ≤ 1/4
  bpos : 0 < b
  tilt : 1 ≤ b^2*(1-t h)
  cpos : 0 < c
  csmall : c < 1
  qpos : 0 < q
  slope : 0 < eta h b c q
  link : c = b*K*eta h b c q

def V (h b c q W B : ℝ) := (B-W*A h b c q)/(b^3*eta h b c q)

theorem charge_identity (c e u : ℝ) :
    c*(e+u)^2+(e-c*u)^2 = (1+c)*(e^2+c*u^2) := by ring

theorem covariance (r : ℝ) : -1/12+r*(1-r)/2 ≤ 1/24 := by
  nlinarith only [sq_nonneg (r-1/2)]

theorem shift_control (b h w x : ℝ) (hx : |x| ≤ h/2) :
    |b*w*x| ≤ 1/8+(b*h)^2*w^2/(16*(1/8)) := by
  have hp := (abs_nonneg x).trans hx
  rw [abs_mul]
  apply (mul_le_mul_of_nonneg_left hx (abs_nonneg _)).trans
  have q := sq_nonneg (|b*w| * h-1/2)
  nlinarith only [q, congrArg (fun y => y*h^2) (sq_abs (b*w))]

theorem young_error (q z u : ℝ) (hq : 0 < q) :
    (z^3-2*z)*u ≤ z*u+q/2*u^2+(z^3-3*z)^2/(2*q) := by
  rw [← sub_le_iff_le_add', le_div_iff₀ (by positivity)]
  nlinarith only [sq_nonneg (q*u-(z^3-3*z))]

theorem row_transfer {K h b c q W B P R S C : ℝ} (ok : Valid K h b c q)
    (hS : S ≤ (1+q/2)*R+3*W/q)
    (hC : t h*b*(1-h^2/8)*(a0 c*R-a2 h b c*S) ≤ C)
    (hB : B ≤ c*b^2*P+b^3*m h*R + W*(1+c)^2*t h - 2*C) :
    V h b c q W B ≤ K*P+R := by
  have hp := ok.hpos
  have hb := ok.bpos
  have ht : 1 ≤ b^2 := by
    apply ok.tilt.trans
    unfold t
    nlinarith only [sq_nonneg (b*h)]
  have hc := ok.cpos
  have hc' := ok.csmall
  have ha : 0 ≤ a2 h b c := by
    have h1 : 0 ≤ 1-c := by linarith
    have h2 : 0 ≤ b^2-1 := by linarith
    unfold a2
    positivity
  have he := ok.slope
  have hz : 0 ≤ 1-h^2/8 := by nlinarith [ok.hsmall]
  have ht' : 0 < t h := by unfold t; positivity
  have lower : t h*b*(1-h^2/8)*(a0 c*R-a2 h b c*((1+q/2)*R+3*W/q)) ≤ C := by
    refine le_trans ?_ hC
    exact mul_le_mul_of_nonneg_left
      (sub_le_sub_left (mul_le_mul_of_nonneg_left hS ha) _) (by positivity)
  rw [V, div_le_iff₀ (by positivity)]
  have hid : (K*P+R)*(b^3*eta h b c q) + W*A h b c q =
      c*b^2*P+b^3*m h*R + W*(1+c)^2*t h -
      2*(t h*b*(1-h^2/8)*(a0 c*R-a2 h b c*((1+q/2)*R+3*W/q))) := by
    rw [show (K*P+R)*(b^3*eta h b c q) = b*K*eta h b c q*b^2*P + b^3*eta h b c q*R by ring, ← ok.link]
    have hq := ok.qpos
    unfold eta A
    field_simp
    ring
  linarith only [hid, lower, hB]

def m0 (D : ℝ) :=
  (1 - 7/15*(D^2/200) + 11/35*(D^2/200)^2/2 - 5/21*(D^2/200)^3/6)/2
def m1 (D : ℝ) :=
  (1 - 1/5*(D^2/200) + 3/35*(D^2/200)^2/2 - 1/21*(D^2/200)^3/6)/2
def core (D h b c q W₀ W₁ B₀ B₁ : ℝ) :=
  m0 D * V h b c q W₀ B₀ + m1 D * V h b c q W₁ B₁

end
end Four
