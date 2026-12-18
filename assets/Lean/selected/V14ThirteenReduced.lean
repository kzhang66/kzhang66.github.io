import V14ThirteenRadius
import V14PhaseFivePanel
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Inward.Reach.Joint.Window
open Remote Reference V13.FixedPath Outer Outer.Debit Outer.Rows.Thirteen
open Link Parameters Trace Gain MatrixProof WithPhaseRows Rule.Block.Half RayProof.Midpoint
set_option maxHeartbeats 14000000
set_option maxRecDepth 80000
set_option Elab.async false

structure ReducedFive : Prop where
  phase : FiveNodes.TwoRemaining
  anchor : AnchorInteriorFloors
  front : WithPhaseRows.FrontCoverage
  panel : Pan14.Reduced

theorem ReducedFive.data (e : ReducedFive) : BranchData :=
  ⟨e.anchor,e.front,PanelFive.panel (FiveNodes.five_iff.mpr e.phase) e.panel⟩

theorem ReducedFive.joint (e : ReducedFive) (hl : ResidualLedger)
    (hn : Compact.Integer.LocalTests) : Statement ∧ AllRadii :=
  e.data.radii e.phase hl hn

theorem ReducedFive.cached (e : ReducedFive) (hl : ResidualLedger)
    (hr : Compact.Integer.Fast.Ready) (hp : Compact.Integer.Fast.Paid) : Statement ∧ AllRadii :=
  e.joint hl (Compact.Integer.Fast.local_of_fast hr hp)

end Wits.Gaussian.V14.Inward.Reach.Joint.Window
