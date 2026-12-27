/- AI-assisted. The four price arrays fit the exact movement profiles. -/
import C3RowData5
import C3RowPrice
namespace ContactsV3.Row.D5
noncomputable section
set_option maxHeartbeats 4000000
set_option maxRecDepth 8192

theorem coefficient : (A:ℝ)/B = ((25/100)*PhaseLift.eta ContactK5.stepSize ContactK5.dilation 5)*ContactK5.stepSize^2/16 ∧ 0 ≤ ((25/100)*PhaseLift.eta ContactK5.stepSize ContactK5.dilation 5) := by
  norm_num [A,B,ContactK5.stepSize,ContactK5.dilation,PhaseLift.eta,PhaseLift.t,PhaseLift.m,PhaseLift.r]

theorem valid0 : PriceOK 21 1 A B p0N ((25/100)*PhaseLift.eta ContactK5.stepSize ContactK5.dilation 5) ContactK5.stepSize (0) :=
  ⟨by decide,by norm_num,by decide,coefficient.1,coefficient.2,by decide +kernel⟩

theorem bounds0 (j : ℤ) :
    0 ≤ p0 j ∧ p0 j ≤ ((25/100)*PhaseLift.eta ContactK5.stepSize ContactK5.dilation 5)*ContactK5.stepSize^2*((j:ℝ)+(0))^2 := by
  simpa only [price,p0,Nat.cast_ofNat] using valid0.bounds j

theorem valid14 : PriceOK 21 2 A B p14N ((25/100)*PhaseLift.eta ContactK5.stepSize ContactK5.dilation 5) ContactK5.stepSize (1/4) :=
  ⟨by decide,by norm_num,by decide,coefficient.1,coefficient.2,by decide +kernel⟩

theorem bounds14 (j : ℤ) :
    0 ≤ p14 j ∧ p14 j ≤ ((25/100)*PhaseLift.eta ContactK5.stepSize ContactK5.dilation 5)*ContactK5.stepSize^2*((j:ℝ)+(1/4))^2 := by
  simpa only [price,p14,Nat.cast_ofNat] using valid14.bounds j

theorem valid12 : PriceOK 21 3 A B p12N ((25/100)*PhaseLift.eta ContactK5.stepSize ContactK5.dilation 5) ContactK5.stepSize (1/2) :=
  ⟨by decide,by norm_num,by decide,coefficient.1,coefficient.2,by decide +kernel⟩

theorem bounds12 (j : ℤ) :
    0 ≤ p12 j ∧ p12 j ≤ ((25/100)*PhaseLift.eta ContactK5.stepSize ContactK5.dilation 5)*ContactK5.stepSize^2*((j:ℝ)+(1/2))^2 := by
  simpa only [price,p12,Nat.cast_ofNat] using valid12.bounds j

theorem validm14 : PriceOK 21 0 A B pm14N ((25/100)*PhaseLift.eta ContactK5.stepSize ContactK5.dilation 5) ContactK5.stepSize (-1/4) :=
  ⟨by decide,by norm_num,by decide,coefficient.1,coefficient.2,by decide +kernel⟩

theorem boundsm14 (j : ℤ) :
    0 ≤ pm14 j ∧ pm14 j ≤ ((25/100)*PhaseLift.eta ContactK5.stepSize ContactK5.dilation 5)*ContactK5.stepSize^2*((j:ℝ)+(-1/4))^2 := by
  simpa only [price,pm14,Nat.cast_ofNat] using validm14.bounds j
end
end ContactsV3.Row.D5
