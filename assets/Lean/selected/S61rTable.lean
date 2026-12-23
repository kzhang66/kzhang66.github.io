import S61rLocal
/-! The table of the three passes, read at an optimal signal. For each row `b`, `[l,u]`, `h₁`, `h₂`, `e₆`, on each side:
the radius `R_b` of Eq. (bootradius), the mean square distance between the signal and the reference polynomial on cell 6
(Eq. (packeterror)), the mean of cell 6 and its posterior means at 47 and 53, and the bounds on the posterior mean `H` of
the central receiver on `[38,47]` and `[38,53]`. The exterior cost is added in W61ProofSentences. -/
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Proof61
open Inward Inward.Jumps Inward.Jumps.Claims
open Parameters Reference ClassicalBounds ClassicalBounds.Strips Trace
open Reach Remote MatrixProof Joint Outer.Debit ClosedGrid Outer.Rows.Thirteen
open V13.FixedPath SplitTotals Allocation
open InlineTransfer InlineTransfer.Envelope
set_option maxHeartbeats 6000000
set_option maxRecDepth 26000
set_option autoImplicit false
set_option Elab.async false
variable {S h T t : ℝ → ℝ} {θ : ℝ} {c : Fin 14 → ℝ} {u : Bool → ℝ} {b e l r h₁ h₂ : ℝ}

/-- Cell 6 of side `s`: from the last switch to `49.4`. -/
def lastCell (c : Fin 14 → ℝ) (s : Bool) : Set ℝ := if s then Ioc (c 12) 49.4 else Ioc (-49.4) (c 1)

/-- `ν₆`, the source law conditional on cell 6 of side `s`. -/
def lastLaw (c : Fin 14 → ℝ) (s : Bool) : Measure ℝ := cond classical.source (lastCell c s)

/-- `ι₆` in outward coordinates: the last polynomial of the reference signal, continued to the actual start. -/
def lastRef (s : Bool) (x : ℝ) : ℝ := Rebase.continued94 (Rebase.ref 6) (if s then x else -x)

/-- `R_b` of Eq. (bootradius). -/
def Rb (b : ℝ) : ℝ := 5.1e-13+Real.sqrt ((4.32162-2*b)*1e-23/0.019)

/-- A receiver in the outward coordinate of side `s`: `H y` on the right, `-H (-y)` on the left. -/
def outH (s : Bool) (H : ℝ → ℝ) (y : ℝ) : ℝ := if s then H y else -H (-y)

/-- One row of the table, without its last column, for the signal `t` and the side `s`.
`RayProof.signed s t` is `t` on the right and `-t` on the left. -/
structure Row (t : ℝ → ℝ) (θ : ℝ) (c : Fin 14 → ℝ) (s : Bool) (b e l r h₁ h₂ : ℝ) : Prop where
  radius : Real.sqrt ((switchSize θ c)^2+(signalSize t θ c)^2) ≤ Rb b
  /-- Eq. (packeterror) on cell 6 -/
  packet : Real.sqrt (∫ x, (RayProof.signed s t x-lastRef s x)^2 ∂lastLaw c s) ≤
    1.2e-7+Rb b*Real.sqrt (0.16/5.55e-16+1/3.378e-16)
  /-- the column `e₆` -/
  error : 1.2e-7+Rb b*Real.sqrt (0.16/5.55e-16+1/3.378e-16) ≤ e
  /-- the column `[l,u]` -/
  mean : ∫ x, RayProof.signed s t x ∂lastLaw c s ∈ Icc l r
  /-- the columns `h₁`, `h₂`: posterior means of cell 6 at 47 and 53 -/
  at47 : post ((lastLaw c s).map (RayProof.signed s t)) 47 ≤ h₁
  at53 : post ((lastLaw c s).map (RayProof.signed s t)) 53 ≤ h₂
  /-- the same numbers bound the posterior mean `H` of the receiver fitted on `D` -/
  center47 : ∀ y ≤ 47, outH s (innerFit classical (Icc (-49.4) 49.4) t) y ≤ h₁
  center53 : ∀ y ≤ 53, outH s (innerFit classical (Icc (-49.4) 49.4) t) y ≤ h₂

theorem Row.transfer {s : Bool} (h : Row T θ c s b e l r h₁ h₂) (he : t =ᵐ[classical.source] T) :
    Row t θ c s b e l r h₁ h₂ := by
  have hl : lastLaw c s ≪ classical.source := cond_absolutelyContinuous
  have hs : RayProof.signed s t =ᵐ[lastLaw c s] RayProof.signed s T := by
    filter_upwards [hl.ae_le he] with x hx
    simp only [RayProof.signed,hx]
  have hf : innerFit classical (Icc (-49.4) 49.4) t = innerFit classical (Icc (-49.4) 49.4) T := by
    unfold innerFit
    rw [Measure.map_congr (cond_absolutelyContinuous.ae_le he)]
  obtain ⟨a₁,a₂,a₃,a₄,a₅,a₆,a₇,a₈⟩ := h
  refine ⟨?_,?_,a₃,?_,?_,?_,?_,?_⟩
  · rwa [signal_ae he]
  · refine le_trans (le_of_eq ?_) a₂
    congr 1
    refine integral_congr_ae ?_
    filter_upwards [hs] with x hx
    rw [hx]
  · rwa [integral_congr_ae hs]
  · rwa [Measure.map_congr hs]
  · rwa [Measure.map_congr hs]
  · rwa [hf]
  rwa [hf]

theorem neg_group (a d : ℝ) (f : ℝ → ℝ) :
    ∫ x, f (-x) ∂group (Ioc a d) = ∫ x, f x ∂group (Ioc (-d) (-a)) := by
  have h := reverse_measure (-d) (-a)
  rw [neg_neg,neg_neg] at h
  rw [← h]
  exact ((MeasurableEquiv.neg ℝ).measurableEmbedding.integral_map f).symm

theorem row6_neg {a d : ℝ} (h : Row6 (group (Ioc (-d) (-a))) arc6) :
    Row6 (group (Ioc a d)) (fun x => arc6 (-x)) := by
  have k (g : ℝ → ℝ) : ∫ x, g (arc6 (-x)) ∂group (Ioc a d) = ∫ x, g (arc6 x) ∂group (Ioc (-d) (-a)) :=
    neg_group a d fun x => g (arc6 x)
  constructor
  · rw [k fun y => y]; exact h.mean
  · rw [k fun y => y^2]; exact h.variance
  · rw [k (N (47-44.609))]; exact h.n₁
  · rw [k (N (53-44.609))]; exact h.n₂
  · rw [k fun y => N₁ (47-44.609) y^2]; exact h.d₁
  rw [k fun y => N₁ (53-44.609) y^2]; exact h.d₂

/-- The four statements about cell 6 from its packet. -/
theorem cell_row {A : Set ℝ} (hA : classical.source A ≠ 0) {f g : ℝ → ℝ}
    (hd : PacketData (group A) (fun x => f x-44.609) g (-0.119) 0.591 (packetError b 5.55e-16 3.378e-16))
    (hw : Row6 (group A) g) (hr : row6Checks b e l r h₁ h₂) :
    Real.sqrt (∫ x, (f x-(44.609+g x))^2 ∂group A) ≤ packetError b 5.55e-16 3.378e-16 ∧
    ∫ x, f x ∂group A ∈ Icc l r ∧
    post ((group A).map f) 47 ≤ h₁ ∧ post ((group A).map f) 53 ≤ h₂ := by
  haveI : IsProbabilityMeasure (group A) := cond_isProbabilityMeasure hA
  obtain ⟨k₁,_,k₃,k₄⟩ := row_6 hd hw hr
  have he : (fun x => 44.609+(f x-44.609)) = f := by funext x; ring
  rw [posterior_eq hd.v,he] at k₃ k₄
  refine ⟨?_,?_,k₃,k₄⟩
  · refine le_trans (le_of_eq ?_) hd.err
    congr 1
    refine integral_congr_ae (.of_forall fun x => ?_)
    dsimp only
    ring
  have hi : Integrable f (group A) := by
    have := (integrable_const (44.609:ℝ)).add (hd.moments.1.integrable (by norm_num))
    refine this.congr (.of_forall fun x => ?_)
    simp only [Pi.add_apply]
    ring
  rw [integral_sub hi (integrable_const _)] at k₁
  simpa using k₁

theorem row_of_entry (ht : T ∈ classical.canonical) (a : Earlier T θ c u) (m : Middle T c)
    (hb : 0 ≤ b) (hs : Real.sqrt ((switchSize θ c)^2+(signalSize T θ c)^2) ≤ Rb b)
    (hv : Valid b e l r h₁ h₂) (s : Bool) : Row T θ c s b e l r h₁ h₂ := by
  have d := exits_checked ht a m
  have w : Joint.Comparisons T θ c u :=
    ⟨d,Phase.Hessian.Tight.AllRows.complete_numeric.earlier ht a,(listed_at_entry ht d).1,(listed_at_entry ht d).2⟩
  obtain ⟨_,_,_,hrad,_⟩ := single_v14 sharp_rows sharp_anchor.2 ht (Joint.witness w ht)
  have hR : radius T θ (moves θ c) = Real.sqrt ((switchSize θ c)^2+(signalSize T θ c)^2) := by
    rw [← switch_agree a.layout,← signal_agree T a.layout]
    rfl
  have hc : Control θ c T b := Match.control ht a.layout (Joint.enter d ht) hb (hR.trans_le hs)
  have hsmall : Fine.size (V classical θ c) (Transport.W θ c T) ≤ Match.rad true := by
    rw [← Match.norm_id a.layout (hc.phase_near.trans (by norm_num))]
    exact hrad.trans (by norm_num [Match.rad])
  obtain ⟨⟨p₁,p₂⟩,p₃,p₄⟩ := Match.ranges a.layout hc.phase_near hsmall
  have mR := WithPhaseRows.MomentProof.measured WithPhaseRows.moments_verified p₁ p₂
  have mL := WithPhaseRows.MomentProof.measured WithPhaseRows.moments_verified p₃ p₄
  have hp : 0 < Match.p true := by norm_num [Match.p]
  have hm := mono_choice classical.Kpos (Remote.canonical_policy ht).opt
  have hD : (cond classical.source TwoPass.D).map T = (cond classical.source TwoPass.D).map T := rfl
  haveI := cond_isProbabilityMeasure TwoPass.mass_D
  haveI := isProbabilityMeasure_map (μ:=cond classical.source TwoPass.D) ht.1.sig.aemeasurable
  have hH : Monotone (innerFit classical TwoPass.D T) := post_mono _
  have e₀ : c 0 = -49.4 := a.layout.1
  have e₁ : c 13 = 49.4 := a.layout.2.1
  have up {q y : ℝ} (h : ¬ y < 44.59) (h' : y ≤ 47) : Envelope.upper q e l h₁ h₂ y = h₁ := by
    rw [Envelope.upper,if_neg h,if_pos h']
  have up' {q y : ℝ} (h : ¬ y < 44.59) (h' : ¬ y ≤ 47) : Envelope.upper q e l h₁ h₂ y = h₂ := by
    rw [Envelope.upper,if_neg h,if_neg h']
  cases s
  · have hA : classical.source (Ioc (-49.4) (c 1)) ≠ 0 := by
      intro h0
      have h2 := gaussianReal_absolutelyContinuous' 0 classical.Vpos h0
      have h3 : c 1 + 49.4 ≤ 0 := by simpa [Real.volume_Ioc] using h2
      linarith only [h3,p₄.2,show Match.hi6 true = 40.371804 by norm_num [Match.hi6]]
    have hd := raw0 hc
    rw [e₀] at hd
    have hx := row6_neg (a:=-49.4) (d:=c 1) (by rw [neg_neg]; exact mL.sixth)
    obtain ⟨k₁,k₂,k₃,k₄⟩ := cell_row (f:=fun x => -T x) hA hd hx hv.check
    have g₁ := (Envelope.left hm (control_left hc mL) hv hp (a:=47) (y:=47) (z:=47)
      (by norm_num) ⟨le_rfl,le_rfl⟩ (by norm_num)).2
    have g₂ := (Envelope.left hm (control_left hc mL) hv hp (a:=53) (y:=53) (z:=53)
      (by norm_num) ⟨le_rfl,le_rfl⟩ (by norm_num)).2
    rw [up (by norm_num) (by norm_num)] at g₁
    rw [up' (by norm_num) (by norm_num)] at g₂
    refine ⟨hs,?_,hv.check.1,k₂,k₃,k₄,fun y hy => ?_,fun y hy => ?_⟩
    · refine le_trans (le_of_eq ?_) k₁
      change _ = Real.sqrt (∫ x, (-T x-(44.609+arc6 (-x)))^2 ∂group (Ioc (-49.4) (c 1)))
      simp only [arc6,add_sub_cancel]
      rfl
    · exact (neg_le_neg (hH (neg_le_neg hy))).trans g₁
    exact (neg_le_neg (hH (neg_le_neg hy))).trans g₂
  have hA : classical.source (Ioc (c 12) 49.4) ≠ 0 := by
    intro h0
    have h2 := gaussianReal_absolutelyContinuous' 0 classical.Vpos h0
    have h3 : 49.4 ≤ c 12 := by simpa [Real.volume_Ioc] using h2
    linarith only [h3,p₂.2,show Match.hi6 true = 40.371804 by norm_num [Match.hi6]]
  have hd := raw3 hc
  rw [e₁] at hd
  obtain ⟨k₁,k₂,k₃,k₄⟩ := cell_row hA hd mR.sixth hv.check
  have g₁ := (Envelope.right hm (control_right hc mR) hv hp (a:=47) (y:=47) (z:=47)
    (by norm_num) ⟨le_rfl,le_rfl⟩ (by norm_num)).2
  have g₂ := (Envelope.right hm (control_right hc mR) hv hp (a:=53) (y:=53) (z:=53)
    (by norm_num) ⟨le_rfl,le_rfl⟩ (by norm_num)).2
  rw [up (by norm_num) (by norm_num)] at g₁
  rw [up' (by norm_num) (by norm_num)] at g₂
  refine ⟨hs,?_,hv.check.1,k₂,k₃,k₄,fun y hy => (hH hy).trans g₁,fun y hy => (hH hy).trans g₂⟩
  refine le_trans (le_of_eq ?_) k₁
  change _ = Real.sqrt (∫ x, (T x-(44.609+arc6 x))^2 ∂group (Ioc (c 12) 49.4))
  simp only [arc6,add_sub_cancel]
  rfl

#print axioms row_of_entry
#print axioms Row.transfer
end Wits.Gaussian.V14.Proof61
end
