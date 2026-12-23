import V14InnerDone
import E24Literal
import E24LiteralOrder
/- Proposition E.24 and Corollary E.25. Run from the directory Witsenhausen-v14, after
   building the labels E.24 and E.25. The import needs about 42 GB of memory:
       lake env python3 ../Witsenhausen-v14-24-decimals/build.py inspect ../Witsenhausen-v14-24-decimals/InspectLedger.lean -/
set_option autoImplicit false
#check Wits.Gaussian.V14.FiveNodes.pending_closed
#print axioms Wits.Gaussian.V14.FiveNodes.pending_closed
#check @Wits.Gaussian.V14.FiveNodes.E24_closed
#print axioms Wits.Gaussian.V14.FiveNodes.E24_closed
#check @Wits.Gaussian.V14.FiveNodes.E25_closed
#print axioms Wits.Gaussian.V14.FiveNodes.E25_closed
-- The same two statements with J_D as an integral over D and the essential diameter as in
-- the paper, and the definitions they use.
#check @Wits.Gaussian.V14.FiveNodes.Literal.E24_literal
#print axioms Wits.Gaussian.V14.FiveNodes.Literal.E24_literal
#check @Wits.Gaussian.V14.FiveNodes.Literal.E25_literal
#print axioms Wits.Gaussian.V14.FiveNodes.Literal.E25_literal
#print Wits.Gaussian.V14.FiveNodes.Literal.EssDiam
#print Wits.Gaussian.V14.FiveNodes.Literal.Admissible
#print Wits.Gaussian.V14.FiveNodes.Literal.onD
#print Wits.Gaussian.V14.FiveNodes.Literal.receiverD
#print Wits.Gaussian.V14.FiveNodes.Literal.JD
#print Wits.Gaussian.V14.FiveNodes.Literal.phaseSignal
#print Wits.Gaussian.V14.FiveNodes.Literal.movedSignal
#print Wits.Gaussian.V14.FiveNodes.Literal.coreCost
#print Wits.Gaussian.V14.FiveNodes.Literal.V
#print Wits.Gaussian.V14.FiveNodes.Literal.W
-- J_D is the least cost over all measurable receivers.
#check @Wits.Gaussian.V14.FiveNodes.Literal.admissible_minimum
#print axioms Wits.Gaussian.V14.FiveNodes.Literal.admissible_minimum
#print Wits.Gaussian.V14.FiveNodes.Literal.PrintedMinimum
#print Wits.Gaussian.V14.FiveNodes.Literal.printedCost
