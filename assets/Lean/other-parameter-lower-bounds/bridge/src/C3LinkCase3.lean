/- AI-assisted. Both Bernstein weight vectors, totals and integer-price
   reflections, including outside the ordinary letter range. -/
import C3RowData3
import C3LinkCheck
namespace ContactsV3.Link.K3
open Four Finset ContactK3 ContactsV3.Row.D3
noncomputable section
set_option maxHeartbeats 12000000
set_option maxRecDepth 16384

theorem certificates (i : ℕ) (hi : i ∈ range (2*28+1)) :
    Four.Source.Weights spacing (Four.Source.X 28 spacing i) (w i) (v i) ∧
      0 < w i ∧ 0 < v i := by
  have ok : Four.Source.verify 200000000000000000 250267094093270477 28 wN vN (2*28+1) = true := by decide +kernel
  exact Four.Source.covers (D := spacing) (by decide) (by norm_num [spacing]) ok i hi

theorem weights : ContactsV3.Link.Weights 28 spacing w v :=
  fun i hi => (certificates i hi).1

theorem sums : (∑ i ∈ range (2*28+1), w i) = mass0 ∧
    (∑ i ∈ range (2*28+1), v i) = mass1 := by
  have h0 : sumN wN (2*28+1) = 4737419901785083522934 := by decide +kernel
  have h1 : sumN vN (2*28+1) = 4717316463333659722779 := by decide +kernel
  simpa only [Nat.cast_ofNat, w, v, mass0, mass1] using
    And.intro (Four.Source.mass_sum h0) (Four.Source.mass_sum h1)

theorem flip0 (j : ℤ) : p0 (-j) = p0 j := by
  have he := symmetry (r:=27) (k:=0) (f:=p0N) (g:=p0N) (by decide) (by decide +kernel) j
  rw [sub_zero] at he
  exact he

theorem flip14 (j : ℤ) : pm14 (-j) = p14 j := by
  have he := symmetry (r:=27) (k:=0) (f:=p14N) (g:=pm14N) (by decide) (by decide +kernel) j
  rw [sub_zero] at he
  exact he

theorem flip12 (j : ℤ) : p12 (-j-1) = p12 j :=
  symmetry (r:=27) (k:=1) (f:=p12N) (g:=p12N) (by decide) (by decide +kernel) j
end
end ContactsV3.Link.K3
