/- AI-assisted. A single Euler–Maclaurin cell, through order fourteen.
The correction term accounts for both endpoints of every cell. -/
import C3LinkFourierPoly
open MeasureTheory Finset Filter
open scoped Topology

noncomputable section
namespace ContactsV3.Link
set_option maxHeartbeats 1200000

def primitive14 (f : ℕ → ℝ → ℝ) (e s x : ℝ) (n : ℕ) : ℝ :=
  ∑ i ∈ range n, e^(i+1) * Q (i+1) s * f i x

def endpoint14 (f : ℕ → ℝ → ℝ) (e x : ℝ) := primitive14 f e 1 x 14

def major14 (f : ℕ → ℝ → ℝ) (e x : ℝ) := f 0 x + e^14 * cap14 * |f 14 x|

variable {f : ℕ → ℝ → ℝ} {e : ℝ}
  (hf : ∀ i < 14, ∀ x, HasDerivAt (f i) (f (i+1) x) x)
  (hi : ∀ i ≤ 14, Integrable (f i))

theorem primitive14_succ (e s x : ℝ) (n : ℕ) :
    primitive14 f e s x (n+1) = primitive14 f e s x n + e^(n+1) * Q (n+1) s * f n x := by
  simp only [primitive14, sum_range_succ]

include hf in
theorem primitive14_deriv (he : 0 < e) (a x : ℝ) (n : ℕ) (hn : n ≤ 14) :
    HasDerivAt (fun y => primitive14 f e ((y-a)/e) y n)
      (f 0 x + e^n * Q n ((x-a)/e) * f n x) x := by
  induction n with
  | zero =>
    simpa [primitive14, Q] using hasDerivAt_const x (0 : ℝ)
  | succ k ih =>
    have hk : k < 14 := hn
    have dq := (Qstep k hk ((x-a)/e)).comp x (((hasDerivAt_id' x).sub_const a).div_const e)
    have du := (dq.const_mul (e^(k+1))).mul (hf k hk x)
    simp only [primitive14_succ]
    convert (ih hk.le).add du using 1
    simp only [Function.comp_apply, pow_succ]
    field_simp
    ring

theorem primitive14_boundary (e x : ℝ) (n : ℕ) (hn : n < 14) :
    primitive14 f e 0 x (n+1) = primitive14 f e 1 x (n+1) - e * f 0 x := by
  induction n with
  | zero =>
    simp [primitive14, Q]
    ring
  | succ k ih =>
    rw [primitive14_succ e 0 x (k+1), primitive14_succ e 1 x (k+1), Qeq (k+1) (by omega) hn, ih (by omega)]
    ring

include hi in
theorem major14_integrable (e : ℝ) : Integrable (major14 f e) :=
  (hi 0 (by decide)).add ((hi 14 le_rfl).abs.const_mul (e^14 * cap14))

include hf hi in
theorem cell14 (he : 0 < e) (a : ℝ) :
    endpoint14 f e (a+e) - endpoint14 f e a + e * f 0 a ≤
      ∫ x in a..a+e, major14 f e x := by
  let D := fun x => f 0 x + e^14 * Q 14 ((x-a)/e) * f 14 x
  have hcont : Continuous (fun x => e^14 * Q 14 ((x-a)/e)) :=
    continuous_const.mul (Qcont.comp (by fun_prop : Continuous (fun x => (x-a)/e)))
  have hd : IntervalIntegrable D volume a (a+e) :=
    (hi 0 (by decide)).intervalIntegrable.add
      ((hi 14 le_rfl).intervalIntegrable.continuousOn_mul hcont.continuousOn)
  have hdint := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun x _ => primitive14_deriv hf he a x 14 le_rfl) hd
  rw [add_sub_cancel_left, div_self he.ne', sub_self, zero_div,
    show primitive14 f e 0 a 14 = _ from primitive14_boundary e a 13 (by decide)] at hdint
  calc
    _ = ∫ x in a..a+e, D x := by rw [hdint]; unfold endpoint14; ring
    _ ≤ _ := by
      apply intervalIntegral.integral_mono_on (by linarith) hd (major14_integrable hi e).intervalIntegrable
      intro x hx
      have hq := Qbound (div_nonneg (sub_nonneg.mpr hx.1) he.le)
        ((div_le_one he).mpr (by linarith [hx.2]))
      apply add_le_add le_rfl
      rw [mul_assoc, mul_assoc]
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      exact (le_abs_self _).trans (by rw [abs_mul]; exact mul_le_mul_of_nonneg_right hq (abs_nonneg _))

include hf hi in
theorem endpoint14_tendsto (e : ℝ) {l : Filter ℝ} (hl : l = atTop ∨ l = atBot) :
    Tendsto (endpoint14 f e) l (𝓝 0) := by
  have ht : ∀ i ∈ range 14, Tendsto (f i) l (𝓝 0) := by
    intro i hi'
    have h := mem_range.mp hi'
    rcases hl with rfl | rfl
    · exact tendsto_zero_of_hasDerivAt_of_integrableOn_Ioi (a := 0) (fun x _ => hf i h x)
        (hi (i+1) h).integrableOn (hi i h.le).integrableOn
    · exact tendsto_zero_of_hasDerivAt_of_integrableOn_Iic (a := 0) (fun x _ => hf i h x)
        (hi (i+1) h).integrableOn (hi i h.le).integrableOn
  simpa only [endpoint14, primitive14, mul_zero, sum_const_zero] using
    tendsto_finset_sum (range 14) (fun i h => (ht i h).const_mul (e^(i+1) * Q (i+1) 1))

end ContactsV3.Link
