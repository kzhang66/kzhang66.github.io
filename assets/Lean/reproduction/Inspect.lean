import V14Theorem31
import BoxConclusions
import GainSelection
import I94
import V14RefPrice
import V11Rigidity
import V11Wasserstein
import ObserveTheorem
import SharpTheorem
import StageSplit
import StageNoise
import WideCorollary
/- Declarations inspected in the reproduction of 2026-12-18 that the logs in
   all-pairs/ do not cover. Run from the extracted Witsenhausen-v14 directory,
   after building the labels of Sections 2-5 with +V14RefPrice and +V11Wasserstein:
       lake env python3 pbuild.py . inspect Inspect.lean
   The source keeps earlier theorem numbers in some names. -/
set_option autoImplicit false
-- Classical parameters k = 1/5 and sigma = 5: enclosure of the cost of the
-- reference signal, and the upper bound on the optimal cost.
#check Wits.Gaussian.Reference.Rule.Block.Half.eq_6_3
#print axioms Wits.Gaussian.Reference.Rule.Block.Half.eq_6_3
#check Wits.Gaussian.Reference.eq_6_4_left
#print axioms Wits.Gaussian.Reference.eq_6_4_left
#check Wits.Gaussian.Reference.Rule.Block.Half.eq_6_6_right
#print axioms Wits.Gaussian.Reference.Rule.Block.Half.eq_6_6_right
#check Wits.Gaussian.Reference.Rule.Block.Half.upper_strict
#print axioms Wits.Gaussian.Reference.Rule.Block.Half.upper_strict
#check Wits.Gaussian.Reference.Rule.Block.Half.full_scaled
#print axioms Wits.Gaussian.Reference.Rule.Block.Half.full_scaled
-- Further declarations in the modules of Sections 2-5.
#print axioms Wits.Gaussian.V14.all_positive_parameters
#print axioms Wits.Gaussian.V14.optimal_controls
#print axioms Wits.Gaussian.BitCost.lemma_4_3_bits
#print axioms Wits.Gaussian.Parameters.canonical_stream
#print axioms Wits.Gaussian.TableBound.uniform_upper
#print axioms Wits.Gaussian.Gain.weight_int
#print axioms Wits.Gaussian.Wide.point_iff
-- Declarations for results stated in the appendices.
#print axioms Wits.Gaussian.V11.theorem_S19_1_algebraic
#print axioms Wits.Gaussian.Observe.theorem_4_7
#print axioms Wits.Gaussian.Sharp.theorem_4_8
#print axioms Wits.Gaussian.Wide.corollary_3_4
#print axioms Wits.Gaussian.Stage.theorem_3_5
#print axioms Wits.Gaussian.Stage.corollary_3_6
#print axioms Wits.Gaussian.V11.Swap.eq_modulus
