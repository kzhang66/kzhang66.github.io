import V14ThirteenPrice
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Inward.Reach.Joint.Window
open Remote Reference V13.FixedPath Outer Outer.Debit Outer.Rows.Thirteen
open Link Parameters Trace Gain MatrixProof WithPhaseRows Rule.Block.Half RayProof.Midpoint
set_option maxHeartbeats 18000000
set_option maxRecDepth 80000
set_option Elab.async false

def Statement : Prop :=
    Pinned ∧ BothCuts ∧ ShortPrice

theorem two_with_check (h : FiveNodes.TwoRemaining)
    (ha : AnchorInteriorFloors) (hg : WithPhaseRows.FrontCoverage) (hw : Pan14.Check14)
    (hl : ResidualLedger) (hn : Compact.Integer.LocalTests) : Statement := by
  have hc := PhasePair.force h.1
  rw [show Phase.τ7 3 = V13.FixedPath.pinned by
    norm_num [Phase.τ7,V13.FixedPath.sweep,V13.FixedPath.sample7,show (3:Fin 7).val=3 by rfl]] at hc
  exact BranchData.all_three ⟨ha,hg,Pan14.price14_from_one hc hw⟩ h hl hn

theorem two_with_fast (h : FiveNodes.TwoRemaining)
    (ha : AnchorInteriorFloors) (hg : WithPhaseRows.FrontCoverage) (hw : Pan14.Check14)
    (hl : ResidualLedger) (hr : Compact.Integer.Fast.Ready) (hp : Compact.Integer.Fast.Paid) :
    Statement :=
  two_with_check h ha hg hw hl (Compact.Integer.Fast.local_of_fast hr hp)

theorem Statement.price (s : Statement) :
    0.16692231009554064768261817015904756 < classical.optimum ∧
    classical.optimum < 0.166922310095540647682618268095960 ∧
    0.166922310095540647682618268095960 - (0.16692231009554064768261817015904756:ℝ)
      < 9.7937e-26 := by
  obtain ⟨_,h₁,h₂⟩ := s.2.2
  exact ⟨by linarith only [h₁],by linarith only [h₂],by norm_num⟩

end Wits.Gaussian.V14.Inward.Reach.Joint.Window
