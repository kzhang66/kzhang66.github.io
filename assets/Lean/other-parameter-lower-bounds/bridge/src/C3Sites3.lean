/- AI-assisted. Full finite proofs for k = 3/10. -/
import C3LinkRoots3
import C3RowK3G0P0Root
import C3RowK3G0P14Root
import C3RowK3G0P12Root
import C3RowK3G0PM14Root
import C3RowK3G1P0Root
import C3RowK3G1P14Root
import C3RowK3G1P12Root
import C3RowK3G1PM14Root
namespace ContactsV3
theorem sites3 : Link.K3.Roots where
  g0p0 := Row.C3RowK3G0P0.root
  g0p14 := Row.C3RowK3G0P14.root
  g0p12 := Row.C3RowK3G0P12.root
  g0pm14 := Row.C3RowK3G0PM14.root
  g1p0 := Row.C3RowK3G1P0.root
  g1p14 := Row.C3RowK3G1P14.root
  g1p12 := Row.C3RowK3G1P12.root
  g1pm14 := Row.C3RowK3G1PM14.root
#print axioms sites3
end ContactsV3
