/- AI-assisted. Full finite proofs for k = 5/10. -/
import C3LinkRoots5
import C3RowK5G0P0Root
import C3RowK5G0P14Root
import C3RowK5G0P12Root
import C3RowK5G0PM14Root
import C3RowK5G1P0Root
import C3RowK5G1P14Root
import C3RowK5G1P12Root
import C3RowK5G1PM14Root
namespace ContactsV3
theorem sites5 : Link.K5.Roots where
  g0p0 := Row.C3RowK5G0P0.root
  g0p14 := Row.C3RowK5G0P14.root
  g0p12 := Row.C3RowK5G0P12.root
  g0pm14 := Row.C3RowK5G0PM14.root
  g1p0 := Row.C3RowK5G1P0.root
  g1p14 := Row.C3RowK5G1P14.root
  g1p12 := Row.C3RowK5G1P12.root
  g1pm14 := Row.C3RowK5G1PM14.root
#print axioms sites5
end ContactsV3
