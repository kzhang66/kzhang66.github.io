import E24Literal
/-! Appendix E, lines 7337-7346: the lower bound for the cost on `D` in the proof of Corollary E.25, with the phase term and both
norms kept. `V`, `W`, `J_D` and the class of signals are those of the printed proposition. -/
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Reading.Debit
open V13.FixedPath V14.Phase PhasePair PhaseFourBounds FiveNodes FiveNodes.Literal
open Phase.Ellipse Phase.Hessian.LedgerGrid.Chord Phase.Hessian.LedgerGrid
open Inward.Reach.Joint.Window
set_option maxHeartbeats 22000000
set_option maxRecDepth 65000
set_option Elab.async false
set_option autoImplicit false
variable {θ : ℝ} {v : Fin 14 → ℝ} {T : ℝ → ℝ} {L : Fin 13 → ℝ}

theorem inclusions (ht : |θ-pinned| ≤ 0.000000035) (hv : ∀ i, |v i| ≤ 0.002) (h₇ : v 7 = 0) : allInclusions θ v := by
  have hp := (Rational.Totals.Integer.check_iff.mp (ints_of_pending pending_closed)).active.replay.passes
  have hd : Domain θ v := fun _ hy => Rational.profile_of_passes hp ht (along_small hv hy)
  exact hd.inclusions ht hv h₇

/-- `j(θ)-j(d) ≥ 1.045e-7 (θ-d)²-2e-21 |θ-d|`. -/
theorem phase_part (ht : |θ-pinned| ≤ 0.000000035) :
    phaseCost pinned+1.045e-7*|θ-pinned|^2-2e-21*|θ-pinned| ≤ phaseCost θ := by
  obtain ⟨hc,hn,_⟩ := PhaseFourBounds.phase (FiveNodes.four_bounds audited34) ht
  have h := Variation.phase (j:=phaseCost) (d:=pinned) (s:=θ) (c:=2.09e-7) (e:=2e-21)
    (fun t hh => hc _ (inside_phase (ht.trans (by norm_num)) t hh)) (hn.trans (by norm_num))
  linarith only [h]

/-- The estimate before the change of the weights from the center `d` to the phase `θ`. -/
theorem raw (ht : |θ-pinned| ≤ 0.000000035) (hv : ∀ i, |v i| ≤ 0.002)
    (h₀ : v 0 = 0) (h₇ : v 7 = 0) (h₁ : v 13 = 0) (hm : Measurable T) (ha : permitted θ v T L) :
    phaseCost θ+0.0535*speedZero v^2-16.9184e-15*speedZero v+0.04*actualW θ v T^2-
      (6.7e-15+0.041473*speedZero v)*actualW θ v T ≤ finalCost θ v T := by
  obtain ⟨_,_,hr⟩ := PhaseFourBounds.phase (FiveNodes.four_bounds audited34) ht
  have hi := inclusions ht hv h₇
  have hx : 0 ≤ speedZero v := Real.sqrt_nonneg _
  have hw : 0 ≤ actualW θ v T := Real.sqrt_nonneg _
  have hq : 5*sharpQ v ≤ 12.49*speedZero v := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [mul_pow,sharpQ,Real.sq_sqrt (by positivity)]
    linarith only [sq_nonneg (speedZero v)]
  have hg : 2*sharpG v ≤ 0.041473*speedZero v := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [mul_pow,sharpG,Real.sq_sqrt (by positivity)]
    linarith only [sq_nonneg (speedZero v)]
  have hL := sharp_switch ht hv h₀ h₇ h₁ hr hi
  have hF := sharp_direction ht hv h₀ h₇ h₁ hm ha hr hi
  have hd := Variation.segment (actual_curvature ht hv hm ha)
  rw [phase_zero,rowLimit,seamLimit] at hL
  rw [rowLimit] at hF
  rw [join_cost,final_identity] at hd
  linarith only [hL,hF,hd,hq,mul_le_mul_of_nonneg_right hg hw]

/-- `A = 12.56η+1.02ζ` with `η = 1.34e-15`, `ζ = .18e-15`. -/
def A : ℝ := 12.56*1.34e-15+1.02*0.18e-15
/-- `B = 5η`. -/
def B : ℝ := 5*1.34e-15

/-- Lines 7343-7346: the quadratic form dominates `.024(V²+W²)`, and its minimum together with that of the phase term is at
least `-2.782e-27`. -/
theorem quadratic (x y : ℝ) :
    0.024*(x^2+y^2) ≤ 0.0529*x^2-0.0417*(x*y)+0.04*y^2 ∧
    -((0.04*A^2+0.0417*(A*B)+0.0529*B^2)/(4*(0.0529*0.04-0.02085^2))) ≤
      0.0529*x^2-0.0417*(x*y)+0.04*y^2-A*x-B*y ∧
    (2e-21)^2/4.18e-7+(0.04*A^2+0.0417*(A*B)+0.0529*B^2)/(4*(0.0529*0.04-0.02085^2)) < 2.782e-27 := by
  refine ⟨?_,?_,?_⟩
  · linarith only [sq_nonneg (x-0.72*y),sq_nonneg y,sq_nonneg x,sq_nonneg (0.0289*x-0.02085*y)]
  · generalize A = a
    generalize B = b
    rw [neg_le,le_div_iff₀ (by norm_num)]
    linarith only [sq_nonneg (2*0.04*y-0.0417*x-b),
      sq_nonneg (4*(0.0529*0.04-0.02085^2)*x-(2*0.04*a+0.0417*b))]
  · unfold A B; norm_num

/-- **Lines 7337-7346.** For every phase within `3.5e-8` of `d`, switch displacements at most `.002` and signal `T` admissible in the
printed proposition, with `δ = θ-d`,
`J_D(T)-j(d) ≥ 1.045e-7 δ²-2e-21|δ|+.0529V²-.0417VW+.04W²-AV-BW`, and the right side is at least `-2.782e-27`. -/
theorem core_debit (ht : |θ-pinned| ≤ 0.000000035) (hv : ∀ i, |v i| ≤ 0.002)
    (h₀ : v 0 = 0) (h₇ : v 7 = 0) (h₁ : v 13 = 0) (h : Literal.Admissible θ v T) :
    1.045e-7*|θ-pinned|^2-2e-21*|θ-pinned|+0.0529*Literal.V θ v^2-0.0417*(Literal.V θ v*Literal.W θ v T)+0.04*Literal.W θ v T^2-
      A*Literal.V θ v-B*Literal.W θ v T ≤ JD T-JD (phaseSignal pinned) ∧
    -2.782e-27 < 1.045e-7*|θ-pinned|^2-2e-21*|θ-pinned|+0.0529*Literal.V θ v^2-0.0417*(Literal.V θ v*Literal.W θ v T)+0.04*Literal.W θ v T^2-
      A*Literal.V θ v-B*Literal.W θ v T := by
  obtain ⟨L,hp⟩ := h.permitted
  constructor
  · have he := raw ht hv h₀ h₇ h₁ h.measurable hp
    have hj := phase_part ht
    rw [phaseCost_eq (θ:=pinned) (by norm_num),show coreCost pinned = JD (phaseSignal pinned) from rfl] at hj
    rw [finalCost_eq_JD h₀ h₁ (fun i => (proper_interval ht hv i).le) h.measurable
      (signal_pieces ht hv h₀ h₁ h.measurable hp).bound,actualW_eq ht hv h₀ h₁ h.measurable hp] at he
    obtain ⟨hl,hu⟩ := speed_bounds ht hv h₇
    rw [actualV_eq h₀ h₇ h₁] at hl hu
    have hV : 0 ≤ Literal.V θ v := Real.sqrt_nonneg _
    have hW : 0 ≤ Literal.W θ v T := Real.sqrt_nonneg _
    have hs : speedZero v ≤ 1.00504*Literal.V θ v := by
      apply le_of_sq_le_sq _ (by positivity)
      linarith only [hl,sq_nonneg (speedZero v),sq_nonneg (Literal.V θ v)]
    have hc := mul_le_mul_of_nonneg_right hs hW
    have hn := mul_nonneg hV hW
    unfold A B
    linarith only [he,hj,hu,hs,hc,hn,hV,sq_nonneg (Literal.V θ v)]
  · obtain ⟨_,hq,hn⟩ := quadratic (Literal.V θ v) (Literal.W θ v T)
    generalize A = a at hq hn ⊢
    generalize B = b at hq hn ⊢
    generalize Literal.V θ v = x at hq ⊢
    generalize Literal.W θ v T = y at hq ⊢
    generalize |θ-pinned| = z
    linarith only [hq,hn,sq_nonneg (z-2e-21/2.09e-7)]

#print axioms core_debit
#print axioms quadratic
end Wits.Gaussian.V14.Reading.Debit
