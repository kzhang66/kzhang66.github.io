import CJGeometry
/-! Section 6.3 of the manuscript: the table before Eq. (eq:reference), the exceptional set B and the paragraph "Jump heights".
`mirror s x` is `x` on the right side (`s = true`) and `-x` on the left side, so `r s i` is a distance to the origin.
`Gain.jumps U` is the set where the left limit `leftSignal U` is smaller than the value of the right-continuous version `U`. -/
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Inward.Jumps.Printed
open Wits.Gaussian.V14.Inward
open Parameters Reference ClassicalBounds ClassicalBounds.Strips Trace Arc.Ledger
open Reach Remote MatrixProof Joint Outer.Debit
set_option maxHeartbeats 9000000
set_option maxRecDepth 26000
set_option Elab.async false
variable {d e : Fin 12 → ℝ} {S T U V h : ℝ → ℝ} {x : ℝ} {r : Bool → Fin 6 → ℝ}

/-- The height of the jump of `U` at distance `x` from the origin on side `s`. -/
def jumpHeight (U : ℝ → ℝ) (s : Bool) (x : ℝ) := U (mirror s x) - leftSignal U (mirror s x)

/-- `B`: the union of the twelve closed intervals between a switch of the benchmark and the corresponding switch. -/
def exceptional (r : Bool → Fin 6 → ℝ) : Set ℝ :=
  ⋃ s : Bool, ⋃ i : Fin 6, uIcc (mirror s (cut i)) (mirror s (r s i))

/-- The table before Eq. (eq:reference), for a nondecreasing right-continuous version `U`. -/
structure Table (U : ℝ → ℝ) (r : Bool → Fin 6 → ℝ) : Prop where
  outwards : ∀ s, StrictMono (r s)
  all_jumps : ∀ s x, (mirror s x ∈ Gain.jumps U ∧ x ∈ Ioc (0:ℝ) 49.4) ↔ x ∈ range (r s)
  exactly_six : ∀ s, Set.ncard {x : ℝ | mirror s x ∈ Gain.jumps U ∧ x ∈ Ioc (0:ℝ) 49.4} = 6
  none_at_zero : (0:ℝ) ∉ Gain.jumps U
  distances : ∀ s i, |r s i - ![3.294624624,9.963610305,16.872317121,24.168841239,31.97209689,40.371663] i| <
    ![2e-9,2e-9,2e-9,5e-9,3e-7,0.00012] i
  heights : ∀ s i, |jumpHeight U s (r s i) - ![6.3347,6.5099,6.8376,7.2878,7.833,8.45] i| <
    ![0.0005,0.0005,0.0005,0.0005,0.006,0.40] i
  increasing : ∀ s, StrictMono fun i => jumpHeight U s (r s i)

/-- The comparison with the benchmark `I94` used for the table. `S` is the given optimal signal, `U` its version. -/
structure Comparison (S U : ℝ → ℝ) (r : Bool → Fin 6 → ℝ) : Prop where
  displacements : ∀ s i, |r s i - cut i| ≤ ![1.04e-9,1.08e-9,1.27e-9,4.56e-9,2.73e-7,1.19e-4] i
  probability : classical.source.real (exceptional r) < 1.57e-10
  distance : rms classical.source
    ((Icc (-49.4) 49.4 \ exceptional r).indicator (fun x => I94 x - S x)) < 1.47e-9
  /-- `|t'| ≤ .042` between the sixth switches of the two sides. -/
  inner_slope : ∀ x ∈ Ioo (-(r false 5)) (r true 5), (∀ s i, x ≠ mirror s (r s i)) →
    DifferentiableAt ℝ U x ∧ |deriv U x| ≤ 0.042
  /-- `|t'| < .074`, also beyond the sixth switches. -/
  slope : ∀ x ∈ Ioo (-44.49 : ℝ) 44.49, (∀ s i, x ≠ mirror s (r s i)) →
    DifferentiableAt ℝ U x ∧ |deriv U x| < 0.074
  /-- On either side of the interval between the switches, at distance less than `ell`, the signals differ
      somewhere by less than `epsilon / sqrt (ell f(a_i+w_i+ell))`, and both switches are within `ell+w_i`. -/
  agreement : ∀ s i ℓ, 0 < ℓ → ℓ ≤ 0.2 →
    (∃ x ∈ Ioo (min (cut i) (r s i) - ℓ) (min (cut i) (r s i)),
      |outward I94 s x - outward U s x| < separation i ℓ ∧ |x-cut i| ≤ ℓ+width i ∧ |x-r s i| ≤ ℓ+width i) ∧
    (∃ x ∈ Ioo (max (cut i) (r s i)) (max (cut i) (r s i) + ℓ),
      |outward I94 s x - outward U s x| < separation i ℓ ∧ |x-cut i| ≤ ℓ+width i ∧ |x-r s i| ≤ ℓ+width i)
  /-- Both one-sided limits of the benchmark at `a_i` and of the optimum at `r_i`, their differences and the heights. -/
  limits : ∀ s i, ∃ u v u' v' : ℝ,
    Tendsto (outward I94 s) (𝓝[<] (cut i)) (𝓝 u) ∧ Tendsto (outward I94 s) (𝓝[>] (cut i)) (𝓝 v) ∧
    Tendsto (outward U s) (𝓝[<] (r s i)) (𝓝 u') ∧ Tendsto (outward U s) (𝓝[>] (r s i)) (𝓝 v') ∧
    v'-u' = jumpHeight U s (r s i) ∧
    |(v-u) - ![6.3347,6.5099,6.8376,7.2878,7.833,8.45] i| ≤ rounding i ∧
    ∀ ℓ, 0 < ℓ → ℓ ≤ 0.2 → |u'-u| < tolerance i ℓ ∧ |v'-v| < tolerance i ℓ

theorem table_of_closed (h : ClosedSix U d) : Table U (location d) := by
  refine ⟨fun s => (h.1.1 s).1,h.2,exact_count h,h.1.2.1,fun s i => ((h.1.1 s).2.2 i).2.2.2.2.1,
    fun s i => ((h.1.1 s).2.2 i).2.2.2.2.2,fun s => (h.1.1 s).2.1⟩

theorem center_key (s : Bool) (i : Fin 6) : center (key s i) = mirror s (cut i) := by
  cases s <;> simp [Strips.center,side_key,level_key,mirror]

theorem center_moved (d : Fin 12 → ℝ) (s : Bool) (i : Fin 6) :
    center (key s i)+d (key s i) = mirror s (location d s i) := by
  rw [center_key]
  cases s <;> simp only [location,mirror,Bool.false_eq_true,if_false,if_true] <;> ring

/-- The closed intervals and the open bands of the certificates differ by a null set. -/
theorem exceptional_ae (d : Fin 12 → ℝ) :
    exceptional (location d) =ᵐ[classical.source] ⋃ k, band d k := by
  letI : NoAtoms classical.source := ⟨fun z => gaussianReal_absolutelyContinuous 0
    classical.Vpos (measure_singleton z)⟩
  have he : (⋃ k, band d k) = ⋃ s : Bool, ⋃ i : Fin 6, band d (key s i) := by
    ext x
    simp only [mem_iUnion]
    constructor
    · rintro ⟨k,hk⟩
      exact ⟨side k,level k,by rwa [key_round]⟩
    rintro ⟨s,i,h⟩
    exact ⟨_,h⟩
  rw [he]
  refine EventuallyEq.countable_iUnion fun s => EventuallyEq.countable_iUnion fun i => ?_
  rw [band,center_moved,center_key]
  exact Ioo_ae_eq_Icc.symm

theorem mid_eq : mid = Icc (-49.4 : ℝ) 49.4 := by
  ext x
  rw [mem_Icc,← abs_le]
  exact (not_lt : ¬ (49.4:ℝ) < |x| ↔ |x| ≤ 49.4)

theorem comparison (hu : U ∈ classical.canonical) (he : S =ᵐ[classical.source] U) (g : Geometry U d) :
    Comparison S U (location d) := by
  have hd := g.strip.1.narrower
  obtain ⟨hp,hq⟩ := g.strip.transfer he
  have hb := g.strip.2.2
  have hs := g.outer.le
  have ha := exceptional_ae d
  refine ⟨fun s i => location_close hd s i,?_,?_,g.inner,g.outer,
    fun s i ℓ hl hl' => both_points hu hd hb s i hl hl',?_⟩
  · rwa [measureReal_congr ha]
  · refine Eq.trans_lt ?_ hq
    unfold rms
    congr 1
    apply integral_congr_ae
    filter_upwards [ha] with x hx
    have hx' : x ∈ exceptional (location d) ↔ x ∈ ⋃ k, band d k := Iff.of_eq hx
    have hm : x ∈ Icc (-49.4 : ℝ) 49.4 \ exceptional (location d) ↔ x ∈ mid \ ⋃ k, band d k := by
      rw [mem_diff,mem_diff,mid_eq,hx']
    by_cases h : x ∈ mid \ ⋃ k, band d k
    · rw [indicator_of_mem h,indicator_of_mem (hm.mpr h)]
    rw [indicator_of_not_mem h,indicator_of_not_mem (mt hm.mp h)]
  intro s i
  obtain ⟨u,v,hl,hr,hh⟩ := traces_actual hu s (location d s i)
  exact ⟨_,_,u,v,(reference_limits s i).1,(reference_limits s i).2,hl,hr,hh,refHeight_error i,
    fun ℓ h₁ h₂ => one_sided hu hd hb hs (by norm_num) s i h₁ h₂ hl hr⟩

/-- `|iota'| < .04` in `D`, except at the twelve switches and at the origin. -/
theorem benchmark_slope (hx : |x| ≤ 49.4) (h₀ : x ≠ 0) (hn : ∀ s i, x ≠ mirror s (cut i)) :
    DifferentiableAt ℝ I94 x ∧ |deriv I94 x| < 0.04 := reference_slope hx h₀ hn

/-- The last sentence of the paragraph: with `ell = .0001` (`i ≤ 4`), `.01` (`i = 5`), `.2` (`i = 6`)
    twice the error of a one-sided limit, plus the rounding of the benchmark height, is below the printed radius. -/
theorem paragraph_evaluation (i : Fin 6) :
    2*(1.47e-9/Real.sqrt (![0.0001,0.0001,0.0001,0.0001,0.01,0.2] i *
        Central.dens classical (cut i+width i+![0.0001,0.0001,0.0001,0.0001,0.01,0.2] i)) +
      0.12*(![0.0001,0.0001,0.0001,0.0001,0.01,0.2] i+width i)) + rounding i <
    ![0.0005,0.0005,0.0005,0.0005,0.006,0.40] i := tolerance_heights i

/-- For every canonical optimum. The only premise is `PriorGeometryAndRows`. -/
theorem jumps_of_canonical (hg : PriorGeometryAndRows) (hu : U ∈ classical.canonical) :
    ∃ r, Table U r ∧ Comparison U U r := by
  obtain ⟨d,g⟩ := geometry_of_prior hg hu
  exact ⟨_,table_of_closed g.closed,comparison hu .rfl g⟩

/-- The table, the exceptional set and the one-sided limits for every optimal pair `(S,h)`. -/
theorem jumps_of_optimal (hg : PriorGeometryAndRows)
    (hs : Admissible classical.source S h) (hp : classical.cost S h = classical.optimum) :
    ∃ U ∈ classical.canonical, S =ᵐ[classical.source] U ∧ ∃ r, Table U r ∧ Comparison S U r := by
  obtain ⟨q,hq,he⟩ := classical.exact_optimal_rep hs hp
  have hu := (classical.in_canonical hq).1
  obtain ⟨d,g⟩ := geometry_of_prior hg hu
  exact ⟨_,hu,he.1,_,table_of_closed g.closed,comparison hu he.1 g⟩

/-- The table alone follows from the first conclusion of `sharp_from_tables`. -/
theorem table_of_sharp {Q : Prop}
    (hc : (∃ U ∈ classical.canonical, S =ᵐ[classical.source] U ∧ (∃ d, ClosedSix U d) ∧
      ∀ s, Set.ncard {x : ℝ | mirror s x ∈ Gain.jumps U ∧ x ∈ Ioc (0:ℝ) 49.4} = 6) ∧ Q) :
    ∃ U ∈ classical.canonical, S =ᵐ[classical.source] U ∧ ∃ r, Table U r := by
  obtain ⟨⟨U,hu,he,⟨d,hd⟩,_⟩,_⟩ := hc
  exact ⟨U,hu,he,_,table_of_closed hd⟩

#print axioms table_of_sharp
#print axioms jumps_of_canonical
#print axioms jumps_of_optimal
#print axioms benchmark_slope
#print axioms paragraph_evaluation
end Wits.Gaussian.V14.Inward.Jumps.Printed
