/- AI-assisted. Chord on a fixed absolute grid with receiver shifts
   independent of the source variable. -/
import C3LinkAverage
namespace ContactsV3.Link
open Four MeasureTheory ProbabilityTheory
noncomputable section
set_option maxHeartbeats 1400000

def lower (c b h : ℝ) (R : ℝ → ℝ) (d B : ℝ) : Prop :=
  ∀ t : ℝ, B ≤ phase c b h d (fun y => R (y+t))

theorem chord_point {c : ℝ} (hc : 0 < c) (b h : ℝ)
    {R : ℝ → ℝ} (hr : Regular R) (x d e : ℝ) {v : ℝ} (hv : 0 ≤ v) (hv' : v ≤ 1) :
    let δ := (1-v)*d+v*e
    (1-v)*best c b h d (fun y => R (y+h*(δ-d))) x +
      v*best c b h e (fun y => R (y+h*(δ-e))) x -
      c*h^2*(e-d)^2*v*(1-v) ≤ best c b h δ R x := by
  intro δ
  apply le_ciInf
  intro j
  have ha (w : ℝ) :
      best c b h w (fun y => R (y+h*(δ-w))) x ≤
        c*(h*j+h*w)^2 + R (b*x+h*(j+δ)) := by
    apply le_trans (best_le hc (hr.shift (h*(δ-w))) b h w x j)
    unfold offer
    dsimp only
    rw [show b*x+h*((j:ℝ)+w)+h*(δ-w)=b*x+h*(j+δ) by ring]
    exact le_of_eq (by ring)
  apply le_trans (PhaseLift.phase_chord hv hv' (ha d) (ha e))
  unfold offer
  change c*(h*j+h*δ)^2+R (b*x+h*(j+δ)) ≤ _
  exact le_of_eq (by ring)

theorem chord {c : ℝ} (hc : 0 < c) {b h : ℝ}
    {R : ℝ → ℝ} (hr : Regular R) {d e A B : ℝ}
    (ha : lower c b h R d A) (hb : lower c b h R e B)
    {v : ℝ} (hv : 0 ≤ v) (hv' : v ≤ 1) :
    (1-v)*A+v*B-c*h^2*(e-d)^2*v*(1-v) ≤ phase c b h ((1-v)*d+v*e) R := by
  let δ := (1-v)*d+v*e
  let r := fun w y => R (y+h*(δ-w))
  let G := fun w x => density x*best c b h w (r w) x
  let T := c*h^2*(e-d)^2*v*(1-v)
  have hG (w : ℝ) : Integrable (G w) :=
    value_int hc (hr.shift (h*(δ-w))) b h w
  have hp (x : ℝ) : ((1-v)*G d x+v*G e x)-density x*T ≤ density x*best c b h δ R x := by
    apply le_trans _ (mul_le_mul_of_nonneg_left (chord_point hc b h hr x d e hv hv') (density_nn _))
    unfold G r T δ
    exact le_of_eq (by ring)
  have hl := (hG d).const_mul (1-v)
  have hu := (hG e).const_mul v
  have hw := density_int.mul_const T
  have hi := integral_mono (f := fun x => ((1-v)*G d x+v*G e x)-density x*T)
    ((hl.add hu).sub hw) (value_int hc hr b h δ) hp
  have h1 : (∫ x, density x) = 1 := by
    simp_rw [source_eq]; exact integral_gaussianPDFReal_eq_one _ (by norm_num)
  rw [integral_sub (f := fun x => (1-v)*G d x+v*G e x) (hl.add hu) hw,
    integral_add hl hu,integral_const_mul,integral_const_mul,integral_mul_const,h1,one_mul] at hi
  apply le_trans _ hi
  exact sub_le_sub (add_le_add
    (mul_le_mul_of_nonneg_left (ha (h*(δ-d))) (sub_nonneg.mpr hv'))
    (mul_le_mul_of_nonneg_left (hb (h*(δ-e))) hv)) le_rfl
end
end ContactsV3.Link
