import W61Final
import W61ProofNearest
/-! The sentences of the printed proof of Theorem 6.1 for every optimal pair, WITHOUT premises: `Final.prior` and
`Final.comparisons` (module W61Final) discharge the hypotheses of W61ProofSentences and W61ProofNearest. -/
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Final
open Wits.Gaussian.V14.Inward Wits.Gaussian.V14.Inward.Jumps
open Parameters Reference Remote MatrixProof Allocation
set_option maxHeartbeats 6000000
set_option maxRecDepth 30000
set_option autoImplicit false
set_option Elab.async false
variable {S h : ℝ → ℝ}

/-- The third paragraph of the printed proof for every optimal pair: refitting on [-49.4,49.4], the shares of the two tails,
`2.15590e-23` for each tail, `J(ι)-J* < 9.82e-26` as printed, strict positivity and Eq. (finecost). -/
theorem tail_sentences (hs : Admissible classical.source S h) (hp : classical.cost S h = classical.optimum) :
    Proof61.Tails S :=
  Proof61.tail_sentences prior hs hp

/-- The localized sentences: `θ` is a nearest switch, `θ ≥ 0`, every clause of E.22, and `Proof61.Local`: the localization
list, the display with `j(θ)`, Eqs. (centraldebit) and (bootradius) and the table of the three passes. -/
theorem local_sentences (hs : Admissible classical.source S h) (hp : classical.cost S h = classical.optimum) :
    ∃ t, (t = S ∨ t = flipLaw S) ∧
      Allocation.inside classical (Icc (-49.4) 49.4) t = Allocation.inside classical (Icc (-49.4) 49.4) S ∧
      ∃ T ∈ classical.canonical, t =ᵐ[classical.source] T ∧
      ∃ θ c, nearest T θ ∧ 0 ≤ θ ∧ Claims.Reached T θ c ∧ Proof61.Local t θ c :=
  Proof61.nearest_sentences comparisons hs hp

#print axioms Final.tail_sentences
#print axioms Final.local_sentences
end Wits.Gaussian.V14.Final
end
