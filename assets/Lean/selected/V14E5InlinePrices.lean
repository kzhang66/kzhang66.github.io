import V14E5Location
import V14ChainEndsResults
import V14Levels16000Cost

/-! The numerical implications of the marked-label argument.
    All assertions about complete paths are lower bounds. No equality
    with the minimum of an external program is assumed. -/
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.E5
open Parameters Local Local.Low Location Marked Chain Route FitPath.Affine
set_option maxHeartbeats 3600000
set_option maxRecDepth 12000
set_option Elab.async false
variable {T : ℝ → ℝ} {p : Parameters} {v u : Vertex} {c : ℤ}

/-- Obtain the bound used at line 3104 from the specified 16,000-level
    policy itself, independently of the alternative affine policy. -/
theorem from_16000 (hk : p.k = 0.2) (hp : p.σ = 5) :
    p.optimum < 0.16692231046570863 := by
  have he : p.optimum = Reference.classical.optimum := by
    have h₁ : p.σ = Reference.classical.σ := hp
    have h₂ : p.k = Reference.classical.k := hk.trans (by norm_num [Reference.classical])
    have hs : p.source = Reference.classical.source :=
      congrArg (fun x : ℝ => gaussianReal 0 ⟨x^2,sq_nonneg x⟩) h₁
    rw [optimum,optimum,h₂,hs]
  rw [he]
  exact lt_of_le_of_lt (cost_lower Reference.classical.Kpos
    (V11.fit_ok (V13.Discrete.signal16000 Reference.classical))) Levels.price16000.2

theorem from_printed_budget (ht : T ∈ p.canonical) (hk : p.k = 0.2) (hp : p.σ = 5) :
    Located (R (p.fit T)) ∧ Geo.Count (R (p.fit T)) ∧ Geo.Locations (R (p.fit T)) := by
  have hu : p.optimum ≤ 0.166922311 := (from_16000 hk hp).le.trans (by norm_num)
  obtain ⟨hl,_,_,hs,hn,_,hr⟩ := clustered_checked ht hp
    (by rw [hk]; norm_num) integer_checks hu
  exact ⟨hl,Geo.count hs hn,Geo.location hl hs hr⟩

/-- Use the complete integer bound without first weakening it. -/
theorem sharpened (hk : p.k = 0.2) (hp : p.σ = 5) :
    0.165771925745309 < p.optimum ∧
    10567979848072196587/63750118125000000000 ≤ p.optimum ∧
    ∃ c : ℤ, costs.program.Complete c ∧ 16579826864 ≤ c ∧ c ≤ 16694865549 := by
  obtain ⟨T,ht⟩ := Gain.canonical_exists p
  obtain ⟨S,hS⟩ := center_set_exists ht
  have hh : FitPath.Refine.Allow costs (fun _ => 0) 0 :=
    ⟨fun _ => by simp,fun _ _ _ => by simp,fun _ => by simp,by simp⟩
  obtain ⟨c,hc,hb⟩ := FitPath.Refine.exists_small ht hp (by rw [hk];norm_num) hS hh
  have hl := integer_bound.1.any_path hc
  have hx : (16579826864:ℝ) ≤ (c:ℝ) := by exact_mod_cast hl
  unfold FitPath.Refine.allowanceBound FitPath.Refine.rate FitPath.Refine.scale
    FitPath.Refine.fixedCost at hb
  push_cast at hb
  have hu : (c:ℝ) < 16694865550 := by linarith only [hb,from_16000 hk hp]
  have hi : c < 16694865550 := by exact_mod_cast hu
  exact ⟨by linarith only [hb,hx],by linarith only [hb,hx],c,hc,hl,by omega⟩

/-- Every complete path visiting a marked vertex obeys these bounds. -/
theorem vertices (h : visit costs.program v c) :
    (|coord v| ≤ 285 → bandD v 16 → 16696364328 ≤ c) ∧
    (|coord v| ≤ 295 → bandD v 17 → 16695139711 ≤ c) ∧
    (|coord v| ≤ 323 → bandD v 22 → 16695573463 ≤ c) := by
  have ht := integer_bound.2
  have hv := lower_vertex ht.ref integer_bound.1 h
  exact ⟨fun hx hj => (ht.through285 v hx hj).trans hv,
    fun hx hj => (ht.through295 v hx hj).trans hv,
    fun hx hj => (ht.through323 v hx hj).trans hv⟩

/-- Intervening costs and endpoints are charged once. -/
theorem marked_edges (h : travel costs.program u v c) :
    (coord u ≤ 100 → -100 ≤ coord v →
      (green u ∧ green v → central.floor (coord v-coord u) ≤ (c:ℝ)) ∧
      (¬(green u ∧ green v) → 16800307992 ≤ c)) ∧
    (coord u ≤ 130 → -130 ≤ coord v →
      (green u ∧ green v → extended.floor (coord v-coord u) ≤ (c:ℝ)) ∧
      (¬(green u ∧ green v) → 16698930006 ≤ c)) ∧
    (green u → 130 ≤ coord u → coord u ≤ 163 → coord v-coord u ≤ 145 → 16722773451 ≤ c) ∧
    (green u → 163 ≤ coord u → coord u ≤ 200 → coord v-coord u ≤ 140 → 16715569584 ≤ c) := by
  have ht := integer_bound.2
  have hv := lower_edge ht.ref integer_bound.1 h
  have hx := Int.cast_le (R:=ℝ) |>.mpr hv
  refine ⟨fun hu hw => ?_,fun hu hw => ?_,
    fun hg hi hj hd => (ht.short145 u v h.1 hg hi hj hd).trans hv,
    fun hg hi hj hd => (ht.short140 u v h.1 hg hi hj hd).trans hv⟩
  · obtain ⟨hl,hr⟩ := ht.inner u v h.1 hu hw
    refine ⟨fun hg => (hl hg).trans hx,fun hn => ?_⟩
    have hh := (hr hn).trans hx
    apply (Int.cast_le (R:=ℝ)).mp
    simpa only [central,Int.cast_ofNat,Nat.cast_ofNat] using hh
  obtain ⟨hl,hr⟩ := ht.wide u v h.1 hu hw
  refine ⟨fun hg => (hl hg).trans hx,fun hn => ?_⟩
  have hh := (hr hn).trans hx
  apply (Int.cast_le (R:=ℝ)).mp
  simpa only [extended,Int.cast_ofNat,Nat.cast_ofNat] using hh

def OpenAt (s c : ℤ) : Prop :=
  c = costs.program.empty ∨
  (∃ v d, costs.program.Path v d ∧ c=d+costs.program.finish v ∧ coord v ≤ s) ∨
  (∃ v d, Tail costs.program v d ∧ c=costs.program.start v+d ∧ -s ≤ coord v)

theorem open_prices :
    (∀ c, OpenAt 100 c → 16800307992 ≤ c) ∧
    (∀ c, OpenAt 130 c → 16698930006 ≤ c) := by
  have main (s b : ℤ) (hb : b ≤ 34997819917)
      (hu : ∀ v, coord v ≤ s → b ≤ potential v + costs.program.finish v)
      (c : ℤ) (h : OpenAt s c) : b ≤ c := by
    rcases h with he | ⟨v,d,hd,rfl,hv⟩ | ⟨v,d,hd,rfl,hv⟩
    · rw [he,empty_price]
      exact hb
    · exact (hu v hv).trans (add_le_add (integer_bound.1.any_prefix hd) le_rfl)
    have hm : coord (mirror v) ≤ s := by rw [mirror_at];omega
    have h₁ := hu _ hm
    have h₂ := integer_bound.1.any_prefix (to_prefix integer_bound.2.ref hd)
    have h₃ := integer_bound.2.ref.ends (mirror v)
    rw [mirror_twice] at h₃
    omega
  exact ⟨main 100 16800307992 (by decide) (fun _ => Ends.open100),
    main 130 16698930006 (by decide) (fun _ => Ends.open130)⟩

end Wits.Gaussian.V14.E5
