import V14ThirteenNarrow
import V14PhaseSixActions
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Inward.Reach.Joint.WithPhaseRows
open Remote Reference V13.FixedPath Outer Outer.Debit Outer.Rows.Thirteen
open Link Parameters
set_option maxRecDepth 21000
set_option maxHeartbeats 8800000
variable {T h : ℝ → ℝ} {θ x y : ℝ} {v : Fin 14 → ℝ} {c : Fin 14 → ℝ} {u : Bool → ℝ}
variable {a b : ℝ}
open Trace Gain MatrixProof
open Allocation RayProof
variable {S : ℝ → ℝ}


namespace Four

open Weighted
theorem price_and_actions (hrows : PhaseFourBounds.FourBounds) (hj : benchmark - Rule.centralOpt < 4.32112013e-23)
    (hg : FrontCoverage) (hm : EnergyTests) (hw : PanelPrice) (he : TailEstimate)
    (ht : T ∈ classical.canonical) (hr : oriented T θ) :
    4.32e-55 ≤ benchmark-classical.optimum ∧ benchmark-classical.optimum < 9.8006734e-26 ∧
    |θ-Arc.pinned| < 9.685e-10 ∧ radius T θ (moves θ (grid ht θ)) ≤ 2.344e-12 ∧
    conclusion T := by
  have hf := hg T ht θ hr
  have ha := enter ((of_front ht hf).geometry ht hj hw) ht
  have hc := central_from_bounds hrows ht ha
    (pay_on_front ht hf hj hw hm)
  exact combined ht hj hc (he T ht θ hr hf (ha.cells ht).1)

theorem simultaneous (hrows : PhaseFourBounds.FourBounds) (hj : benchmark - Rule.centralOpt < 4.32112013e-23)
    (hg : FrontCoverage) (hm : EnergyTests) (hw : PanelPrice) (he : TailEstimate)
    (hs : Admissible classical.source S h) (hp : classical.cost S h = classical.optimum) :
    (4.32e-55 ≤ benchmark-classical.optimum ∧ benchmark-classical.optimum < 9.8006734e-26) ∧
    conclusion S := by
  obtain ⟨r,hr,_⟩ := classical.exact_optimal_rep hs hp
  obtain ⟨T,ht,_,θ,ho⟩ := choose_side (classical.in_canonical hr).1
  obtain ⟨hl,hu,_⟩ := price_and_actions hrows hj hg hm hw he ht ho
  refine ⟨⟨hl,hu⟩,Orient.lift_optimal ?_ hs hp⟩
  intro U hU
  obtain ⟨V,hV,hf,x,hx⟩ := choose_side hU
  exact ⟨V,hV,hf,(price_and_actions hrows hj hg hm hw he hV hx).2.2.2.2⟩

theorem classical_limits (hrows : PhaseFourBounds.FourBounds) (hi : ReferenceInterval benchmark)
    (hj : benchmark - Rule.centralOpt < 4.32112013e-23)
    (hg : FrontCoverage) (hm : EnergyTests) (hw : PanelPrice) (he : TailEstimate)
    (hs : Admissible classical.source S h) (hp : classical.cost S h = classical.optimum) :
    Accuracy S := by
  obtain ⟨⟨_,h₂⟩,h₄,h₅,h₆,_⟩ := simultaneous hrows hj hg hm hw he hs hp
  have h₃ := fine_cost hi eq_6_4_left (by linarith only [h₂])
  refine ⟨eq_6_4_left,h₂.trans (by norm_num),h₄.trans (by norm_num),?_,?_,h₃⟩
  · unfold rms secondError at h₅
    simp only [rms,executed,recv,Parameters.fit] at h₅ ⊢
    apply lt_trans _ (by norm_num : (1.32e-4:ℝ) < 1.7e-4)
    simpa only [sub_sq_comm] using h₅
  · unfold rms obsDiff at h₆
    simp only [rms,executed,recv,Parameters.fit] at h₆ ⊢
    simpa only [sub_sq_comm] using h₆

end Four
end Wits.Gaussian.V14.Inward.Reach.Joint.WithPhaseRows
