import Conversion
import C3Closed

namespace WitsBounds

theorem k3 : above (3/10) 0.3127834805198 :=
  transfer (by norm_num) ContactsV3.lower3

theorem k4 : above (4/10) 0.4739682537791 :=
  transfer (by norm_num) ContactsV3.lower4

theorem k5 : above (5/10) 0.6353741076769 :=
  transfer (by norm_num) ContactsV3.lower5

end WitsBounds
