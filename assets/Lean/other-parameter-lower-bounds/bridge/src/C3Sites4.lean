/- AI-assisted. Full finite proofs for k = 4/10. -/
import C3LinkRoots4
import C3RowK4G0P0Root
import C3RowK4G0P14Root
import C3RowK4G0P12Root
import C3RowK4G0PM14Root
import C3RowK4G1P0Root
import C3RowK4G1P14Root
import C3RowK4G1P12Root
import C3RowK4G1PM14Root
namespace ContactsV3
theorem sites4 : Link.K4.Roots where
  g0p0 := Row.C3RowK4G0P0.root
  g0p14 := Row.C3RowK4G0P14.root
  g0p12 := Row.C3RowK4G0P12.root
  g0pm14 := Row.C3RowK4G0PM14.root
  g1p0 := Row.C3RowK4G1P0.root
  g1p14 := Row.C3RowK4G1P14.root
  g1p12 := Row.C3RowK4G1P12.root
  g1pm14 := Row.C3RowK4G1PM14.root
#print axioms sites4
end ContactsV3
