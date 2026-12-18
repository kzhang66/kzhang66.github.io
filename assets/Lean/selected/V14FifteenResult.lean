import V14FifteenRows
import V14AnchoredFastAllCounts
import V14AnchoredFastPaid12
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Inward.Reach.Joint.Window
open Remote Reference V13.FixedPath Outer Outer.Debit Outer.Rows.Thirteen
open Link Parameters Trace Gain MatrixProof WithPhaseRows Rule.Block.Half RayProof.Midpoint
open Phase.Hessian.LedgerGrid.Chord.Rational.Totals.Integer.Anchored
set_option maxHeartbeats 15000000
set_option maxRecDepth 65000
set_option Elab.async false

def Pending12 : Prop := Pending Fast.Paid12.ledger

theorem paid12_iff : Pending12 ↔ ResidualLedger :=
  Fast.Paid12.cost_iff.trans Central.cost_iff.symm

theorem ReducedFive.with_mesh (e : ReducedFive) (hl : Pending12)
    (hp : Compact.Integer.Fast.Paid) (he : ∀ T ∈ classical.canonical, ¬MeshFailure T) :
    Statement ∧ AllMovements ∧ (∃! x, Stationary x ∧ Positioned x) ∧ AllClosed := by
  obtain ⟨h₀,h₁,h₂⟩ := e.minimum_all (paid9_iff.mpr (paid12_iff.mp hl)) hp
  exact ⟨h₀,h₁,h₂,e.data.no_mesh.mpr he⟩
end Wits.Gaussian.V14.Inward.Reach.Joint.Window
