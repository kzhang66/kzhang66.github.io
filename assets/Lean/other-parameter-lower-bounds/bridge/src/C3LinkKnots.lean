/- AI-assisted. Four exactly equally spaced phases and the full
   interpolation debit. The knot at -1/4 is used modulo one. -/
import C3LinkChord
namespace ContactsV3.Link
open Four MeasureTheory
noncomputable section
set_option maxHeartbeats 1600000

theorem chord_integral (A B T : ℝ) :
    (∫ v in (0:ℝ)..1, (1-v)*A+v*B-T*v*(1-v)) = (A+B)/2-T/6 := by
  let f := fun v => A*v+(B-A-T)*v^2/2+T*v^3/3
  have hd (v : ℝ) : HasDerivAt f ((1-v)*A+v*B-T*v*(1-v)) v := by
    have h := hasDerivAt_id' v
    convert ((h.const_mul A).add (((h.pow 2).const_mul (B-A-T)).div_const 2)).add
      (((h.pow 3).const_mul T).div_const 3) using 1
    norm_num; ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun v _ => hd v)
    (Continuous.intervalIntegrable (by fun_prop) _ _)]
  unfold f; ring

theorem segment {c : ℝ} (hc : 0 < c) {b h : ℝ}
    {R : ℝ → ℝ} (hr : Regular R) {d A B : ℝ}
    (ha : lower c b h R d A) (hb : lower c b h R (d+1/4) B) :
    (A+B)/2-c*h^2/96 ≤ 4*∫ δ in d..d+1/4, phase c b h δ R := by
  let f := fun δ => phase c b h δ R
  have hi : IntervalIntegrable (fun v => f (d+1/4*v)) volume 0 1 := by
    have ht := ((phase_int hc hr b h d (d+1/4)).comp_add_left d).comp_mul_left (1/4)
    rw [sub_self,add_sub_cancel_left,zero_div,div_self (by norm_num : (1:ℝ)/4 ≠ 0)] at ht
    exact ht
  let T := c*h^2*(d+1/4-d)^2
  have he (v : ℝ) (hv : v ∈ Set.Icc (0:ℝ) 1) :
      (1-v)*A+v*B-T*v*(1-v) ≤ f (d+1/4*v) := by
    rw [show d+1/4*v=(1-v)*d+v*(d+1/4) by ring]
    exact chord hc hr ha hb hv.1 hv.2
  have hm := intervalIntegral.integral_mono_on zero_le_one
    (Continuous.intervalIntegrable (by fun_prop) _ _) hi he
  rw [chord_integral,intervalIntegral.integral_comp_add_mul f (by norm_num : (1:ℝ)/4 ≠ 0),
    mul_zero,mul_one,add_zero,smul_eq_mul,show ((1:ℝ)/4)⁻¹=4 by norm_num] at hm
  apply le_trans _ hm
  unfold T
  exact le_of_eq (by ring)

theorem lower_periodic {c b h d A : ℝ} {R : ℝ → ℝ} (ha : lower c b h R d A) :
    lower c b h R (d+1) A := by
  intro t
  exact (ha t).trans_eq (periodic_phase c b h (fun y => R (y+t)) d).symm

theorem four_knots {c : ℝ} (hc : 0 < c) {b h : ℝ} (hh : 0 < h)
    {R : ℝ → ℝ} (hr : Regular R) {A B C E : ℝ}
    (ha : lower c b h R 0 A) (hb : lower c b h R (1/4) B)
    (hg : lower c b h R (1/2) C) (he : lower c b h R (-1/4) E) :
    (A+B+C+E)/4-c*h^2/96 ≤ average c b h R := by
  let F := fun δ => phase c b h δ R
  have hi (a b' : ℝ) : IntervalIntegrable F volume a b' := phase_int hc hr b h _ _
  have ht (d e A B : ℝ) (hd : lower c b h R d A) (he : lower c b h R e B)
      (heq : d+1/4=e) : (A+B)/2-c*h^2/96 ≤ 4*∫ v in d..e, F v := by
    subst e; exact segment hc hr hd he
  have h1 := ht _ _ _ _ ha hb (by norm_num)
  have h2 := ht _ _ _ _ hb hg (by norm_num)
  have h3 := ht _ _ _ _ hg (lower_periodic he) (by norm_num)
  have h4 := ht _ _ _ _ (lower_periodic he) (lower_periodic ha) (by norm_num)
  have m := add_le_add (add_le_add (add_le_add h1 h2) h3) h4
  simp only [← mul_add,intervalIntegral.integral_add_adjacent_intervals (hi _ _) (hi _ _),
    zero_add] at m
  rw [average_eq hc hh hr]
  change _ ≤ ∫ v in (0:ℝ)..1, F v
  linarith only [m]
end
end ContactsV3.Link
