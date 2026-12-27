/- AI-assisted. Combine the eight row lower bounds at a given coefficient
   into the lower side of PhaseLift.assemble. -/
import C3LinkKnots
namespace ContactsV3.Link
open Four
noncomputable section
set_option maxHeartbeats 1500000

theorem shift_test {N d : ℕ} {c h δ : ℝ} {w : ℕ → ℝ} {p : ℤ → ℝ}
    {R : ℝ → ℝ} {B : ℝ} (ht : Test N d c h δ w p R B) (t : ℝ) :
    Test N d c h δ w p (fun y => R (y+t)) B := by
  intro z a ha
  simpa only [add_assoc] using ht (z+t) a ha

theorem shift_reflect_test {N d : ℕ} {c h δ : ℝ} {w : ℕ → ℝ} {p : ℤ → ℝ}
    {R : ℝ → ℝ} {B : ℝ} (ht : Test N d c h δ w p (fun y => R (-y)) B) (t : ℝ) :
    Test N d c h δ w p (fun y => R (-y+t)) B := by
  have he : (fun y => R (-(y+ -t))) = fun y => R (-y+t) := by funext y; congr 1; ring
  rw [← he]
  exact shift_test ht (-t)

structure Knot (N d : ℕ) (c h δ : ℝ) (w q : ℕ → ℝ)
    (p : ℤ → ℝ) (R : ℝ → ℝ) (A B : ℝ) : Prop where
  nonneg : ∀ j, 0 ≤ p j
  bound : ∀ j : ℤ, p j ≤ c*h^2*((j:ℝ)+δ)^2
  first : Test N d c h δ w p R A
  second : Test N d c h δ q p R B
  firstFlip : Test N d c h δ w p (fun y => R (-y)) A
  secondFlip : Test N d c h δ q p (fun y => R (-y)) B

theorem paired_lower {N d : ℕ} {D c b h δ : ℝ}
    (hc : 0 < c) (hb : 0 < b) (hh : 0 < h) (hd : 2 ≤ d)
    (hD : 0 < D) (hu : D ≤ 2) (he : D = d*(h/b))
    {R : ℝ → ℝ} (hr : Regular R)
    {w q : ℕ → ℝ} (hw : Weights N D w q)
    {δ' : ℝ} {k : ℤ} (hk : δ+δ' = k)
    {p p' : ℤ → ℝ} (hp : ∀ j, p' (-j-k)=p j)
    {A B C E : ℝ} (ha : Knot N d c h δ w q p R A B)
    (hb' : Knot N d c h δ' w q p' R C E) :
    lower c b h R δ (PhaseLift.m0 D*((A+C)/2)+PhaseLift.m1 D*((B+E)/2)) := by
  intro t
  have ht := hr.shift t
  exact phase_link hc hb hh hd hD hu he ht.nn ht.meas (zero_int hc ht b h δ)
    ha.nonneg ha.bound hw hk hp (shift_test ha.first t) (shift_test ha.second t)
    (shift_reflect_test hb'.firstFlip t) (shift_reflect_test hb'.secondFlip t)

theorem rows {N d : ℕ} {D c b h : ℝ}
    (hc : 0 < c) (hb : 0 < b) (hh : 0 < h) (hd : 2 ≤ d)
    (hD : 0 < D) (hu : D ≤ 2) (he : D = d*(h/b))
    {R : ℝ → ℝ} (hr : Regular R)
    {w q : ℕ → ℝ} (hw : Weights N D w q)
    {p₀ p₁ p₂ p₃ : ℤ → ℝ}
    (hf₀ : ∀ j, p₀ (-j)=p₀ j) (hf₁ : ∀ j, p₃ (-j)=p₁ j)
    (hf₂ : ∀ j, p₂ (-j-1)=p₂ j)
    {A₀ A₁ A₂ A₃ B₀ B₁ B₂ B₃ W₀ W₁ : ℝ}
    (h₀ : Knot N d c h 0 w q p₀ R (A₀-W₀*PhaseLift.err h) (B₀-W₁*PhaseLift.err h))
    (h₁ : Knot N d c h (1/4) w q p₁ R (A₁-W₀*PhaseLift.err h) (B₁-W₁*PhaseLift.err h))
    (h₂ : Knot N d c h (1/2) w q p₂ R (A₂-W₀*PhaseLift.err h) (B₂-W₁*PhaseLift.err h))
    (h₃ : Knot N d c h (-1/4) w q p₃ R (A₃-W₀*PhaseLift.err h) (B₃-W₁*PhaseLift.err h)) :
    PhaseLift.m0 D*((A₀+A₁+A₂+A₃)/4-W₀*PhaseLift.err h) +
      PhaseLift.m1 D*((B₀+B₁+B₂+B₃)/4-W₁*PhaseLift.err h)-c*h^2/96 ≤
      average c b h R := by
  have hf₃ (j : ℤ) : p₁ (-j) = p₃ j := by simpa using (hf₁ (-j)).symm
  have l₀ := paired_lower hc hb hh hd hD hu he hr hw (k:=0) (by norm_num)
    (by simpa only [sub_zero] using hf₀) h₀ h₀
  have l₁ := paired_lower hc hb hh hd hD hu he hr hw (k:=0) (by norm_num)
    (by simpa only [sub_zero] using hf₁) h₁ h₃
  have l₂ := paired_lower hc hb hh hd hD hu he hr hw (k:=1) (by norm_num) hf₂ h₂ h₂
  have l₃ := paired_lower hc hb hh hd hD hu he hr hw (k:=0) (by norm_num)
    (by simpa only [sub_zero] using hf₃) h₃ h₁
  apply le_trans _ (four_knots hc hh hr l₀ l₁ l₂ l₃)
  exact le_of_eq (by ring)
end
end ContactsV3.Link
