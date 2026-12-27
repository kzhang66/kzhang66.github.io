/- AI-assisted. The common dither has uniform rounding error at each individual site. -/
import LBRound
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
namespace Four.Post
open MeasureTheory Set
noncomputable section
theorem epsilon_eq {h : ℝ} (hh : 0 < h) (b p a : ℝ) :
    epsilon h b p a = tau h (1-Int.fract (b*a/h+p)) := by
  unfold epsilon tau label Int.fract
  field_simp
  ring
theorem epsilon_abs {h : ℝ} (hh : 0 < h) (b p a : ℝ) : |epsilon h b p a| ≤ h/2 := by
  rw [epsilon_eq hh,tau,abs_le]
  have h0 := Int.fract_nonneg (b*a/h+p)
  have h1 := Int.fract_lt_one (b*a/h+p)
  constructor <;> nlinarith
theorem dither_eq {h : ℝ} (hh : 0 < h) (b a : ℝ) (F : ℝ → ℝ) :
    (∫ p in (0:ℝ)..1, F (epsilon h b p a)) = ∫ p in (0:ℝ)..1, F (tau h p) := by
  let f := fun t => F (tau h (1-Int.fract t))
  have hp : Function.Periodic f 1 := fun x => by simp [f,Int.fract_add_one]
  have he : (fun p => F (epsilon h b p a)) = fun p => f (b*a/h+p) :=
    funext fun p => congrArg F (epsilon_eq hh b p a)
  rw [he, intervalIntegral.integral_comp_add_left, add_zero,
      hp.intervalIntegral_add_eq (b*a/h) 0, zero_add]
  calc
    _ = ∫ p in (0:ℝ)..1, F (tau h (1-p)) := by
      rw [intervalIntegral.integral_of_le zero_le_one,intervalIntegral.integral_of_le zero_le_one,
        Measure.restrict_congr_set Ioc_ae_eq_Icc, ← Measure.restrict_congr_set Ico_ae_eq_Icc]
      apply integral_congr_ae
      filter_upwards [ae_restrict_mem measurableSet_Ico] with p hp'
      simp only [f, Int.fract_eq_self.mpr hp']
    _ = _ := by
      simpa only [sub_self, sub_zero] using (intervalIntegral.integral_comp_sub_left
        (f := fun t => F (tau h t)) (a := (0:ℝ)) (b := 1) 1)
theorem epsilon_integral {h : ℝ} (hh : 0 < h) (b a : ℝ) (F : ℝ → ℝ) (_hf : Continuous F) :
    (∫ p in (0:ℝ)..1, F (epsilon h b p a)) = ∫ p in (0:ℝ)..1, F (tau h p) :=
  dither_eq hh b a F
end
end Four.Post
