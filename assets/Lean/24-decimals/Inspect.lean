import W61Third
import W61ProofDone
import W61FinalInline
import W61Paragraph
import W61Arcs
import E16Literal
import W61TailGap
import W61FoldFinal
import PracInFinal
import E17Printed
import E17PropositionDone
import E1819Done
import E23Printed
/- Theorem 6.1, the statements of Appendix E that its proof uses, and the numbers
   in the paper that quote it. Run from the directory Witsenhausen-v14, after
   building the labels 6.1, 6.1-proof, numbers, E.10, E.13, E.16 to E.23 and E.30:
       lake env python3 ../Witsenhausen-v14-24-decimals/build.py inspect ../Witsenhausen-v14-24-decimals/Inspect.lean
   Proposition E.24 and Corollary E.25 are in InspectLedger.lean. -/
set_option autoImplicit false
-- Theorem 6.1 for every optimal pair, and the 24 decimals of the optimal cost.
#check @Wits.Gaussian.V14.Final.theorem61
#print axioms Wits.Gaussian.V14.Final.theorem61
#check Wits.Gaussian.V14.Final.optimum_digits
#print axioms Wits.Gaussian.V14.Final.optimum_digits
-- Twelve jumps on [-49.4, 49.4], their locations and heights, the table of cost
-- and action bounds and the diameter: the fields of these structures.
#check @Wits.Gaussian.V14.Final.closing
#print axioms Wits.Gaussian.V14.Final.closing
#print Wits.Gaussian.V14.Inward.Jumps.Joined.Core
#print Wits.Gaussian.V14.Inward.Jumps.Joined.Closing
#check @Wits.Gaussian.V14.Final.jumps
#print axioms Wits.Gaussian.V14.Final.jumps
#print Wits.Gaussian.V14.Inward.Jumps.Printed.Table
-- The numbers inside the printed proof of Theorem 6.1.
#check @Wits.Gaussian.V14.Final.central_gain
#print axioms Wits.Gaussian.V14.Final.central_gain
#check @Wits.Gaussian.V14.Final.central_debit
#print axioms Wits.Gaussian.V14.Final.central_debit
#check @Wits.Gaussian.V14.Final.third_pass
#print axioms Wits.Gaussian.V14.Final.third_pass
#check @Wits.Gaussian.V14.Final.printed_subtraction
#print axioms Wits.Gaussian.V14.Final.printed_subtraction
-- The sentences of the printed proof and the table of its three passes: the fields of
-- these structures.
#check @Wits.Gaussian.V14.Final.tail_sentences
#print axioms Wits.Gaussian.V14.Final.tail_sentences
#print Wits.Gaussian.V14.Proof61.Tails
#check @Wits.Gaussian.V14.Final.local_sentences
#print axioms Wits.Gaussian.V14.Final.local_sentences
#print Wits.Gaussian.V14.Proof61.Local
#print Wits.Gaussian.V14.Proof61.PassTable
#print Wits.Gaussian.V14.Proof61.Row
#print Wits.Gaussian.V14.Proof61.CellBounds
-- Numbers elsewhere in the paper that use the theorem.
#check Wits.Gaussian.V14.Final.locating
#print axioms Wits.Gaussian.V14.Final.locating
#check Wits.Gaussian.V14.Final.reduction
#print axioms Wits.Gaussian.V14.Final.reduction
#check @Wits.Gaussian.V14.Final.selected
#print axioms Wits.Gaussian.V14.Final.selected
#check Wits.Gaussian.V14.Final.numbers
#print axioms Wits.Gaussian.V14.Final.numbers
#check Wits.Gaussian.V14.Final.excess
#print axioms Wits.Gaussian.V14.Final.excess
#check Wits.Gaussian.V14.AffinePiece.losses
#print axioms Wits.Gaussian.V14.AffinePiece.losses
#check Wits.Gaussian.V14.MapTable.budget_change4
#print axioms Wits.Gaussian.V14.MapTable.budget_change4
-- Appendix E.
#check @Wits.Gaussian.V14.Adjacent.OneSided.E10_closed
#print axioms Wits.Gaussian.V14.Adjacent.OneSided.E10_closed
#check @Wits.Gaussian.Local.Low.Incoming.lemma_S4_4
#print axioms Wits.Gaussian.Local.Low.Incoming.lemma_S4_4
#check @Wits.Gaussian.V14.Adjacent.OneSided.E16_closed
#print axioms Wits.Gaussian.V14.Adjacent.OneSided.E16_closed
#check @Wits.Gaussian.V14.Adjacent.OneSided.Literal.E16_literal
#print axioms Wits.Gaussian.V14.Adjacent.OneSided.Literal.E16_literal
#print Wits.Gaussian.V14.Adjacent.OneSided.Literal.FullArc
#print Wits.Gaussian.V14.Adjacent.OneSided.Literal.Estimates
#check @Wits.Gaussian.V14.Adjacent.OneSided.Literal.E16_branch
#print axioms Wits.Gaussian.V14.Adjacent.OneSided.Literal.E16_branch
#check @Wits.Gaussian.V14.Final.E17_printed
#print axioms Wits.Gaussian.V14.Final.E17_printed
#check @Wits.Gaussian.V14.Final.prop_press6
#print axioms Wits.Gaussian.V14.Final.prop_press6
#check @Wits.Gaussian.V14.Printed.Joined.E18_as_printed
#print axioms Wits.Gaussian.V14.Printed.Joined.E18_as_printed
#check @Wits.Gaussian.V14.Printed.Joined.E19_as_printed
#print axioms Wits.Gaussian.V14.Printed.Joined.E19_as_printed
#check @Wits.Gaussian.V14.Adjacent.OneSided.E20_closed
#print axioms Wits.Gaussian.V14.Adjacent.OneSided.E20_closed
#check @Wits.Gaussian.V14.Final.E21_printed
#print axioms Wits.Gaussian.V14.Final.E21_printed
#check @Wits.Gaussian.V14.E23.E23_printed
#print axioms Wits.Gaussian.V14.E23.E23_printed
