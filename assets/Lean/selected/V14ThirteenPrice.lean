import V14ThirteenShared
import V14PhaseFiveDebit
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Inward.Reach.Joint.Window
open Remote Reference V13.FixedPath Outer Outer.Debit Outer.Rows.Thirteen
open Link Parameters Trace Gain MatrixProof WithPhaseRows Rule.Block.Half RayProof.Midpoint
open Phase.Ellipse Phase.Hessian.LedgerGrid.Chord Phase.Hessian.LedgerGrid
open Rational.Totals.Integer.Anchored RayProof Allocation
set_option maxHeartbeats 16000000
set_option maxRecDepth 80000
set_option Elab.async false

theorem BranchData.inside_strict (e : BranchData) (h : FiveNodes.TwoRemaining)
    (hl : ResidualLedger) {T : ℝ → ℝ} (ht : T ∈ classical.canonical) {θ : ℝ} (hr : oriented T θ) :
    Rule.centralOpt - 2.71228544e-27 < Allocation.inside classical TwoPass.D T := by
  have hf := e.front _ ht _ hr
  have hj := delta_of_floors (floors_of_interior e.interior)
  have ent := enter ((of_front ht hf).geometry ht hj e.panel) ht
  have b := (ent.cells ht).1
  have hx := FiveNodes.E25_better_two_nodes b.small b.smallV b.first b.pin b.last ht.1.sig
    (ent.permits ht) (Central.cost_iff.mp hl) h
  rw [central_identity,cost_agree ht b] at hx
  exact hx

def ShortPrice : Prop :=
    benchmark - classical.optimum < 9.793701944e-26 ∧
    16692231009554064768261817015904756 < classical.optimum * 10^35 ∧
    classical.optimum * 10^33 < 166922310095540647682618268095960

theorem BranchData.short_price (e : BranchData) (h : FiveNodes.TwoRemaining)
    (hl : ResidualLedger) (hn : Compact.Integer.LocalTests) : ShortPrice := by
  have hj := delta_of_floors (floors_of_interior e.interior)
  have hb := posterior_from_price hj e.panel
  have he := tail_from_windows (windows_of_bounds hb
    (grid_to_tables (grid_from_areas Estimate.mass_caps (Compact.Integer.exterior_of_local hn))))
  obtain ⟨_,_,hs,hp⟩ := classical.optimum_attained
  obtain ⟨r,hr,_⟩ := classical.exact_optimal_rep hs hp
  obtain ⟨T,ht,_,θ,ho⟩ := choose_side (classical.in_canonical hr).1
  have hf := e.front _ ht _ ho
  have bg := (enter ((of_front ht hf).geometry ht hj e.panel) ht).cells ht
  have h₀ := (Four.price_and_actions (FiveNodes.four_bounds h) hj e.front
    (cut_energy (ledger_checks hl)) e.panel he ht ho).2.2.2.1
  have h₁ := (both_stages ht (he _ ht _ ho hf bg.1)).2 (h₀.trans (by norm_num))
  have h₂ := e.inside_strict h hl ht ho
  refine ⟨?_,?_,?_⟩
  · linarith only [h₁,h₂,hj]
  · linarith only [h₁,h₂,floor_of_floors (floors_of_interior e.interior)]
  linarith only [upper_strict.1,full_scaled.2]

theorem BranchData.all_three (e : BranchData) (h : FiveNodes.TwoRemaining)
    (hl : ResidualLedger) (hn : Compact.Integer.LocalTests) : Pinned ∧ BothCuts ∧ ShortPrice :=
  ⟨(e.ledger_joint h hl hn).1,e.cut_result,e.short_price h hl hn⟩
end Wits.Gaussian.V14.Inward.Reach.Joint.Window
