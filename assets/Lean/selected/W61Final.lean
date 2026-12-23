import W61OnlyReads
import E17CertEnds
import RcvNumbers
import E21Join
import CJPrinted
/-! Witsenhausen v14 at k = 1/5, sigma = 5: Theorem 6.1 and the joined statements of section 6 and appendix E WITHOUT premises.
E.17 enters as `reads` (kernel run of the light certificate), E.18 as `E18_arc`, `E18_wide_data`, E.19 as `E19_closed`,
the displacement test of E.22 as `motion_closed`, the pure samples as `nominal_verified`. -/
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Final
open Wits.Gaussian.V14.Inward Wits.Gaussian.V14.Inward.Jumps
open Parameters Reference
set_option maxHeartbeats 9000000
set_option maxRecDepth 30000
set_option autoImplicit false
set_option Elab.async false
variable {S h : ℝ → ℝ}

/-- E.17 in the form used by the paper's later sections. -/
theorem E17_reads : InnerPaper.Near.actualReads := Reach.Joint.CutData.Sweep.Light.certified_reads
theorem comparisons : Claims.AllComparisons := Joined.comparisons_only_reads E17_reads
theorem prior : PriorGeometryAndRows := Claims.geometry_of_all comparisons

/-- Theorem 6.1 for every optimal pair. -/
theorem theorem61 (hs : Admissible classical.source S h) (hp : classical.cost S h = classical.optimum) :
    (∃ U ∈ classical.canonical, S =ᵐ[classical.source] U ∧ (∃ d, ClosedSix U d) ∧
      ∀ s, Set.ncard {x : ℝ | mirror s x ∈ Gain.jumps U ∧ x ∈ Ioc (0:ℝ) 49.4} = 6) ∧
    0 < benchmark - classical.optimum ∧ benchmark - classical.optimum < 9.82e-26 ∧
    rms classical.source (fun x => (I94 x-x)-(S x-x)) < 1.3e-4 ∧
    rms Reference.law (fun w => classical.fit I94 (I94 w.1+w.2) -
        classical.fit S (S w.1+w.2)) < 1.7e-4 ∧
    rms Reference.law (fun w => classical.fit I94 (I94 w.1+w.2) -
        classical.fit S (I94 w.1+w.2)) < 1.34e-7 ∧
    Admissible classical.source I94 h ∧
    rms Reference.law (fun w => classical.fit I94 (I94 w.1+w.2) - h (S w.1+w.2)) < 1.32e-4 ∧
    rms Reference.law (fun w => classical.fit I94 (I94 w.1+w.2) - h (I94 w.1+w.2)) < 1.34e-7 ∧
    classical.act I94 (classical.fit I94) S h < 1.32e-4 ∧
    0.166922310095540647682618169 < classical.optimum ∧
    classical.optimum < 0.166922310095540647682618269 ∧
    ⌊classical.optimum*10^24+1/2⌋ = 166922310095540647682618 ∧
    |classical.optimum-0.166922310095540647682618| < 5e-25 :=
  Claims.sharp_of_prior prior S h hs hp

/-- The 24-digit value of the optimal cost, without reference to a pair. -/
theorem optimum_digits : 0.166922310095540647682618169 < classical.optimum ∧
    classical.optimum < 0.166922310095540647682618269 ∧
    ⌊classical.optimum*10^24+1/2⌋ = 166922310095540647682618 := by
  obtain ⟨S,h,hs,hp,b⟩ := Receivers.some_body (Claims.sharp_of_prior prior)
  exact ⟨b.2.2.2.2.2.2.2.2.2.2.1,b.2.2.2.2.2.2.2.2.2.2.2.1,b.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/-- E.22, E.30, the table of the jumps, Table new:map and the diameter for every optimal pair. -/
theorem closing (hs : Admissible classical.source S h) (hp : classical.cost S h = classical.optimum) : Joined.Closing S h :=
  Joined.closing_only_reads E17_reads hs hp
/-- E.21. -/
theorem fold : Joined.Fold := Joined.fold_only_reads E17_reads
/-- E.21 with the printed hypotheses: any start of the preceding cell, essential bounds. -/
theorem fold_printed : Claims.FoldAny :=
  Claims.fold_any_from_reads E17_reads Interpolation.NodeEval.Final.E18_arc Interpolation.NodeEval.Final.E18_wide_data
    E19_closed.1 E19_closed.2 Outer.Debit.Common.Shell.Tight.nominal_verified motion_closed
/-- The table of the jumps with locations, heights and the comparison with the reference, for every optimal pair. -/
theorem jumps (hs : Admissible classical.source S h) (hp : classical.cost S h = classical.optimum) :
    ∃ U ∈ classical.canonical, S =ᵐ[classical.source] U ∧ ∃ r, Printed.Table U r ∧ Printed.Comparison S U r :=
  Printed.jumps_of_optimal prior hs hp

#print axioms E17_reads
#print axioms prior
#print axioms theorem61
#print axioms optimum_digits
#print axioms closing
#print axioms fold
#print axioms fold_printed
#print axioms jumps
end Wits.Gaussian.V14.Final
end
