/- AI-assisted. The order-fourteen quadrature estimate for every finite
lattice subset. We use the Euler–Maclaurin correction in place of Fourier
summation and pass to the whole line by integrable derivative decay. -/
import C3LinkFourierCell
open MeasureTheory Finset Filter
open scoped Topology

noncomputable section
namespace ContactsV3.Link
set_option maxHeartbeats 1500000

variable {f : ℕ → ℝ → ℝ} {e : ℝ}
  (hf : ∀ i < 14, ∀ x, HasDerivAt (f i) (f (i+1) x) x)
  (hi : ∀ i ≤ 14, Integrable (f i)) (h0 : ∀ x, 0 ≤ f 0 x)

def pt14 (t e : ℝ) (n i : ℕ) : ℝ := t + ((i : ℝ) - n) * e

include h0 in
theorem subset14 (S : Finset ℤ) (t e : ℝ) (n : ℕ) (hn : ∑ i ∈ S, i.natAbs < n) :
    ∑ i ∈ S, f 0 (t + i*e) ≤ ∑ i ∈ range (2*n), f 0 (pt14 t e n i) := by
  let j := fun i : ℤ => (i+n).toNat
  have hs : ∀ i ∈ S, i.natAbs < n := fun i h =>
    lt_of_le_of_lt (single_le_sum (f := Int.natAbs) (fun _ _ => Nat.zero_le _) h) hn
  have hj : S.image j ⊆ range (2*n) := by
    intro i h
    obtain ⟨k,hk,rfl⟩ := mem_image.mp h
    rw [mem_range]
    have := hs k hk
    unfold j
    omega
  refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg (f := fun i => f 0 (pt14 t e n i)) hj
    (fun _ _ _ => h0 _))
  rw [sum_image]
  · apply le_of_eq
    apply sum_congr rfl
    intro i h
    have h' := hs i h
    have hj' : (j i : ℝ) = (i : ℝ) + n := by
      unfold j
      rw [← Int.cast_natCast, Int.toNat_of_nonneg (by omega)]
      push_cast
      rfl
    simp [pt14, hj']
  · intro i h k hk h'
    have := hs i h
    have := hs k hk
    unfold j at h'
    omega

include hf hi h0 in
theorem finite14 (he : 0 < e) (t : ℝ) (n : ℕ) :
    e * (∑ i ∈ range (2*n), f 0 (pt14 t e n i)) ≤
      (∫ x, major14 f e x) + endpoint14 f e (t + -(n*e)) - endpoint14 f e (t+n*e) := by
  let a := pt14 t e n
  have hstep : ∀ i, a (i+1) = a i + e := by intro i; unfold a pt14; push_cast; ring
  have hfirst : a 0 = t + -(n*e) := by unfold a pt14; push_cast; ring
  have hlast : a (2*n) = t + n*e := by unfold a pt14; push_cast; ring
  have hsum := sum_le_sum (s := range (2*n)) (f := fun i =>
    (endpoint14 f e (a (i+1)) - endpoint14 f e (a i)) + e * f 0 (a i))
    (g := fun i => ∫ x in a i..a (i+1), major14 f e x)
    (fun i _ => by simp only [hstep]; exact cell14 hf hi he (a i))
  have hm := major14_integrable hi e
  have hent : a 0 ≤ a (2*n) := by rw [hfirst, hlast]; exact add_le_add le_rfl (neg_le_self (by positivity))
  rw [sum_add_distrib, sum_range_sub (fun i => endpoint14 f e (a i)), ← mul_sum,
    intervalIntegral.sum_integral_adjacent_intervals (a := a) (fun _ _ => hm.intervalIntegrable),
    intervalIntegral.integral_of_le hent] at hsum
  have hnn : 0 ≤ᶠ[ae volume] major14 f e := by
    refine Eventually.of_forall (fun x => add_nonneg (h0 x) ?_)
    unfold cap14
    positivity
  have h := hsum.trans (setIntegral_le_integral hm hnn)
  rw [hfirst, hlast] at h
  change e * (∑ i ∈ range (2*n), f 0 (a i)) ≤ _
  linarith only [h]

include hf hi h0 in
theorem full14 (he : 0 < e) (S : Finset ℤ) (t : ℝ) :
    e * (∑ i ∈ S, f 0 (t+i*e)) ≤ ∫ x, major14 f e x := by
  have ht := (tendsto_natCast_atTop_atTop (R := ℝ)).atTop_mul_const he
  have ha := (endpoint14_tendsto hf hi e (.inr rfl)).comp
    (tendsto_atBot_add_const_left atTop t (tendsto_neg_atTop_atBot.comp ht))
  have hb := (endpoint14_tendsto hf hi e (.inl rfl)).comp
    (tendsto_atTop_add_const_left atTop t ht)
  have hl := (ha.const_add (∫ x, major14 f e x)).sub hb
  rw [add_zero, sub_zero] at hl
  apply ge_of_tendsto hl
  filter_upwards [eventually_gt_atTop (∑ i ∈ S, i.natAbs)] with n hn
  exact (mul_le_mul_of_nonneg_left (subset14 h0 S t e n hn) he.le).trans (finite14 hf hi h0 he t n)

include hf hi h0 in
theorem quadrature {h W : ℝ} (hh : 0 < h)
    (hb : (∫ x, |f 14 x|) ≤ W*87675733669120006410) (S : Finset ℤ) (t : ℝ) :
    (h/3) * (∑ i ∈ S, f 0 (t+i*(h/3))) ≤ (∫ x, f 0 x) + PhaseLift.err h * W := by
  refine (full14 hf hi h0 (show 0 < h/3 by positivity) S t).trans ?_
  unfold major14
  rw [integral_add (hi 0 (by decide)) ((hi 14 le_rfl).abs.const_mul _), integral_const_mul]
  apply add_le_add le_rfl
  have hn : 0 ≤ ∫ x, |f 14 x| := integral_nonneg (fun _ => abs_nonneg _)
  calc
    _ ≤ (h/3)^14 * (2*(1+1/13)/(628/100)^14) * (∫ x, |f 14 x|) :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left cap14_le (by positivity)) hn
    _ ≤ (h/3)^14 * (2*(1+1/13)/(628/100)^14) * (W*87675733669120006410) :=
      mul_le_mul_of_nonneg_left hb (by positivity)
    _ = _ := by unfold PhaseLift.err; ring

end ContactsV3.Link
