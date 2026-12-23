import E19Close
import ClmClose
import CJValues
import TblLocate
import V14FitTransferGamma
/-! Everything printed in Section 6.3 around Theorem 6.1, with E.22, E.21 at the optimum and E.30, in one module.
`Core S h` needs only `PriorGeometryAndRows` (conclusion of `geometry_from_tables`), `Closing S h` needs `AllComparisons`,
and `closing_from_tables` has exactly the premises of `sharp_from_tables`. Nothing is assumed besides these premises. -/
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Inward.Jumps.Joined
open Wits.Gaussian.V14.Inward
open Parameters Reference ClassicalBounds ClassicalBounds.Strips Trace
open Reach Remote MatrixProof Joint Outer.Debit
open Claims
set_option maxHeartbeats 9000000
set_option maxRecDepth 30000
set_option autoImplicit false
set_option Elab.async false
variable {S h S' h' U V : ℝ → ℝ} {x : ℝ} {r : Bool → Fin 6 → ℝ}

/-- An optimal pair. `h` is any optimal receiver, not only the conditional mean `classical.fit S`. -/
def Optimal (S h : ℝ → ℝ) : Prop := Admissible classical.source S h ∧ classical.cost S h = classical.optimum

/-- `U` is the nondecreasing right-continuous version of `S` (an element of the set T of Section 2.2). -/
structure Version (S U : ℝ → ℝ) : Prop where
  mem : U ∈ classical.canonical
  same : S =ᵐ[classical.source] U
  increasing : StrictMono U
  right : ∀ x, Tendsto U (𝓝[>] x) (𝓝 (U x))
  left : ∀ x, Tendsto U (𝓝[<] x) (𝓝 (leftSignal U x))
  /-- the set `Gain.jumps U` is the set of all discontinuities of `U` -/
  jumps : ∀ x, x ∈ Gain.jumps U ↔ ¬ ContinuousAt U x
  unique : ∀ V ∈ classical.canonical, S =ᵐ[classical.source] V → V = U

theorem jump_iff (hu : U ∈ classical.canonical) (x : ℝ) : x ∈ Gain.jumps U ↔ ¬ ContinuousAt U x := by
  have hm : Monotone U := (Gain.target hu).inc.monotone
  have hl : Tendsto U (𝓝[<] x) (𝓝 (leftSignal U x)) := hm.tendsto_nhdsLT x
  constructor
  · intro hj hc
    exact (show leftSignal U x < U x from hj).ne
      (tendsto_nhds_unique hl (hc.tendsto.mono_left nhdsWithin_le_nhds))
  intro hc
  by_contra hn
  have he : leftSignal U x = U x := by
    refine le_antisymm (csSup_le (nonempty_Iio.image _) ?_) (not_lt.mp hn)
    rintro _ ⟨y,hy,rfl⟩
    exact hm hy.le
  rw [he] at hl
  exact hc (continuousAt_iff_continuous_left'_right'.mpr ⟨hl,hu.2.2 x⟩)

theorem version (hu : U ∈ classical.canonical) (he : S =ᵐ[classical.source] U) : Version S U :=
  ⟨hu,he,(Gain.target hu).inc,hu.2.2,fun x => (Gain.target hu).inc.monotone.tendsto_nhdsLT x,jump_iff hu,
    fun _ hv he' => canonical_identical hv hu (he'.symm.trans he)⟩

/-- The two intervals of length at most `.2` next to the `i`-th exceptional interval lie in `D` minus `B`. -/
theorem clear (hd : ∀ s i, |r s i - cut i| ≤ width i) (s : Bool) (i : Fin 6) (hx : |x-cut i| ≤ 0.21)
    (hr : x < min (cut i) (r s i) ∨ max (cut i) (r s i) < x) :
    mirror s x ∈ Icc (-49.4 : ℝ) 49.4 \ Printed.exceptional r := by
  have hi := cut_range i
  obtain ⟨h₁,h₂⟩ := abs_le.mp hx
  have hp : 0 < x := by linarith only [h₁,hi.1]
  refine ⟨?_,?_⟩
  · cases s <;> simp only [mirror,if_true,Bool.false_eq_true,if_false] <;>
      constructor <;> linarith only [hp,h₂,hi.2.1]
  intro hm
  simp only [Printed.exceptional,mem_iUnion] at hm
  obtain ⟨t,j,hm⟩ := hm
  have hj := cut_range j
  obtain ⟨h₃,h₄⟩ := abs_le.mp (hd t j)
  have key (hy : x ∈ uIcc (cut j) (r t j)) (hts : t = s) : False := by
    subst t
    rcases cut_dist i j with h|h|h
    · subst j
      rcases hr with hr|hr
      · exact not_le_of_gt hr hy.1
      exact not_le_of_gt hr hy.2
    · have : cut j - 0.001 ≤ x := (le_min (by linarith only) (by linarith only [h₃,hj.2.2])).trans hy.1
      linarith only [this,h,h₂]
    have : x ≤ cut j + 0.001 := hy.2.trans (max_le (by linarith only) (by linarith only [h₄,hj.2.2]))
    linarith only [this,h,h₁]
  have hr₀ : 0 < r t j := by linarith only [h₃,hj.1,hj.2.2]
  cases t <;> cases s <;> simp only [mirror,if_true,Bool.false_eq_true,if_false] at hm
  · refine key ?_ rfl
    rcases mem_uIcc.mp hm with h|h
    · exact mem_uIcc.mpr (.inr ⟨by linarith only [h.2],by linarith only [h.1]⟩)
    exact mem_uIcc.mpr (.inl ⟨by linarith only [h.2],by linarith only [h.1]⟩)
  · rcases mem_uIcc.mp hm with h|h <;> linarith only [h.1,h.2,hp,hr₀,hj.1]
  · rcases mem_uIcc.mp hm with h|h <;> linarith only [h.1,h.2,hp,hr₀,hj.1]
  exact key hm rfl

/-- Section 6.3 for one optimal signal `S`: its version `U` and the distances `r true i` (right) and `r false i` (left). -/
structure Located (S U : ℝ → ℝ) (r : Bool → Fin 6 → ℝ) : Prop where
  version : Version S U
  /-- the table before Eq. (eq:reference) -/
  table : Printed.Table U r
  /-- the statement on `B` and `epsilon` and the paragraph "Jump heights" -/
  comparison : Printed.Comparison S U r
  /-- the two intervals of that paragraph lie in `D` minus `B` -/
  outside : ∀ s i ℓ, 0 < ℓ → ℓ ≤ 0.2 →
    (∀ x ∈ Ioo (min (cut i) (r s i) - ℓ) (min (cut i) (r s i)),
      mirror s x ∈ Icc (-49.4 : ℝ) 49.4 \ Printed.exceptional r) ∧
    (∀ x ∈ Ioo (max (cut i) (r s i)) (max (cut i) (r s i) + ℓ),
      mirror s x ∈ Icc (-49.4 : ℝ) 49.4 \ Printed.exceptional r)
  /-- exactly six jumps on each closed side of `D = [-49.4,49.4]`, twelve in all -/
  six_right : Set.ncard {x | x ∈ Gain.jumps U ∧ x ∈ Icc (0:ℝ) 49.4} = 6
  six_left : Set.ncard {x | x ∈ Gain.jumps U ∧ x ∈ Icc (-49.4:ℝ) 0} = 6
  twelve : Set.ncard {x | x ∈ Gain.jumps U ∧ x ∈ Icc (-49.4:ℝ) 49.4} = 12

theorem located (g : PriorGeometryAndRows) (hu : U ∈ classical.canonical) (he : S =ᵐ[classical.source] U) :
    ∃ r, Located S U r := by
  obtain ⟨d,G⟩ := Printed.geometry_of_prior g hu
  have hc := Printed.comparison hu he G
  have hj := twelve_of_closed G.closed
  have hd (s : Bool) (i : Fin 6) : |location d s i - cut i| ≤ width i := hc.displacements s i
  refine ⟨location d,version hu he,Printed.table_of_closed G.closed,hc,?_,hj.six_right,hj.six_left,hj.twelve⟩
  intro s i ℓ hl hl'
  have hw := abs_le.mp (hd s i)
  have hi := (cut_range i).2.2
  constructor <;> intro x hx <;> refine clear hd s i (abs_le.mpr ?_) ?_
  · have h₁ : cut i - width i ≤ min (cut i) (location d s i) :=
      le_min (by linarith only [abs_nonneg (location d s i - cut i),hd s i]) (by linarith only [hw.1])
    constructor
    · linarith only [h₁,hx.1,hi,hl']
    linarith only [hx.2,min_le_left (cut i) (location d s i)]
  · exact .inl hx.2
  · have h₁ : max (cut i) (location d s i) ≤ cut i + width i :=
      max_le (by linarith only [abs_nonneg (location d s i - cut i),hd s i]) (by linarith only [hw.2])
    constructor
    · linarith only [hx.1,le_max_left (cut i) (location d s i)]
    linarith only [h₁,hx.2,hi,hl']
  · exact .inr hx.1

/-- The policy `(U,h)` has finite cost, and the differences of the executed actions of `(U, h_U)` and `(S,h)` are square
integrable. In Lean the integral of a function that is not integrable is `0`; these facts exclude that reading. -/
structure Finite (U S h : ℝ → ℝ) : Prop where
  fitted : Admissible classical.source U (classical.fit U)
  cross : Admissible classical.source U h
  mean : Admissible classical.source U (classical.fit S)
  first : MemLp (fun x => U x - S x) 2 classical.source
  second : MemLp (fun w : ℝ × ℝ => classical.fit U (U w.1+w.2) - h (S w.1+w.2)) 2 Reference.law
  second_mean : MemLp (fun w : ℝ × ℝ => classical.fit U (U w.1+w.2) - classical.fit S (S w.1+w.2)) 2 Reference.law
  same : MemLp (fun w : ℝ × ℝ => classical.fit U (U w.1+w.2) - h (U w.1+w.2)) 2 Reference.law
  same_mean : MemLp (fun w : ℝ × ℝ => classical.fit U (U w.1+w.2) - classical.fit S (U w.1+w.2)) 2 Reference.law

theorem finite_of (hs : Admissible classical.source S h) (hu : V11.Signal classical U)
    (hc : Admissible classical.source U h) : Finite U S h := by
  have hf := V11.fit_ok hu
  have hg := fitted_admissible classical.source_moment.1 hs
  have hm := V11.fitted_cross hu (V11.signal_sq hs)
  exact ⟨hf,hc,hm,(V13.Tail.error_pair hf hs).1,(V13.Tail.error_pair hf hs).2,(V13.Tail.error_pair hf hg).2,
    (V13.Tail.error_pair hf hc).2,(V13.Tail.error_pair hf hm).2⟩

/-- All printed statements for one optimal pair that follow from `PriorGeometryAndRows`. -/
structure Core (S h : ℝ → ℝ) : Prop where
  /-- Eq. (eq:reference), unconditional -/
  reference : 0.16692231009554064768261826809 < benchmark ∧ benchmark < 0.16692231009554064768261826810
  /-- Theorem 6.1, the conclusion of `sharp_from_tables` word by word -/
  theorem61 : Body S h
  /-- the table of the switches, the set `B`, the jump heights and the number of jumps -/
  switches : ∃ U r, Located S U r
  /-- the two displays of the paragraph on the diameter, for `S` and every other optimal pair -/
  pairs : ∀ S' h', Optimal S' h' → rms classical.source (fun x => S x-S' x) < 2.6e-4 ∧
    rms Reference.law (fun w => classical.fit S (S w.1+w.2)-classical.fit S' (S' w.1+w.2)) < 3.4e-4
  /-- the diameter of the set of optimal pairs in the action distance is attained and below `3.4e-4` -/
  diameter : ∃ d, IsGreatest (Latest.distances classical) d ∧ d < 3.4e-4
  /-- Table new:map, all twelve entries; the last column is E.30 for the receiver `h` -/
  map : MapTable.TableMap S h
  /-- E.30 for the conditional mean receiver `h_S` and for the receiver `h` -/
  receivers : (classical.cost I94 (classical.fit S) - classical.optimum < 1.80e-14 ∧
     classical.cost FitTransfer.curve (classical.fit S) - classical.optimum < 4.34e-10 ∧
     classical.cost (Affine.signal Affine.S2) (classical.fit S) - classical.optimum < 5.07e-6) ∧
    classical.cost I94 h - classical.optimum < 1.80e-14 ∧
    classical.cost FitTransfer.curve h - classical.optimum < 4.34e-10 ∧
    classical.cost (Affine.signal Affine.S2) h - classical.optimum < 5.07e-6
  /-- all costs and norms above are those of admissible policies -/
  finite : ∀ i, Finite (MapTable.design i) S h
  /-- the first two rows of the table "Locating the actual classical fit" -/
  excess_reference : classical.cost I94 (classical.fit I94) - classical.optimum ∈ Ioo 0 9.82e-26
  excess_curve : classical.cost FitTransfer.curve (classical.fit FitTransfer.curve) - classical.optimum ∈
    Ioo 1.3731e-23 1.5831e-23
  /-- E.22 and E.21 at the optimum, without the clause that the pinned switch is a nearest one -/
  geometry : ∃ T ∈ classical.canonical, (S =ᵐ[classical.source] T ∨ S =ᵐ[classical.source] flipLaw T) ∧
    ∃ θ c, Reached T θ c ∧ Outer.Rows.Thirteen.Curvature classical (anchorSignal θ c) T ∧
      ∀ z P, Stopped T P c z → Outer.Rows.Thirteen.Curvature classical (anchorSignal θ c) P

theorem core_of_prior (g : PriorGeometryAndRows)
    (hs : Admissible classical.source S h) (hp : classical.cost S h = classical.optimum) : Core S h := by
  have hb := sharp_of_prior g S h hs hp
  have ht := MapTable.table_of_sharp hb hs hp
  obtain ⟨⟨U,hu,he,_⟩,_⟩ := id hb
  refine ⟨sharp_anchor.1,hb,?_,?_,diameter_from_prior g,ht,E30_from_prior g hs hp,?_,
    MapTable.reference_interval hb,MapTable.curve_interval hb,?_⟩
  · obtain ⟨r,hr⟩ := located g hu he
    exact ⟨U,r,hr⟩
  · intro S' h' hh
    obtain ⟨h₁,_,h₃⟩ := pair_from_sharp (sharp_of_prior g) hs hp hh.1 hh.2
    exact ⟨h₁,h₃⟩
  · intro i
    refine finite_of hs ?_ (ht i).feasible
    fin_cases i
    · exact V11.signal_sq (reference_feasible classical)
    · exact FitTransfer.curve_signal classical
    exact FitTransfer.table_signal
  obtain ⟨T,ht',hf,θ,c,hR,h₁,h₂,_⟩ := E21_optimum g hu
  exact ⟨T,ht',hf.imp he.trans he.trans,θ,c,hR,h₁,h₂⟩

/-- The complete package. `nearest` is E.22 with the normalization of the manuscript: `θ` is a nearest switch, `θ ≥ 0`. -/
structure Closing (S h : ℝ → ℝ) : Prop extends Core S h where
  nearest : ∃ T ∈ classical.canonical, (S =ᵐ[classical.source] T ∨ S =ᵐ[classical.source] flipLaw T) ∧
    ∃ θ, MatrixProof.nearest T θ ∧ 0 ≤ θ ∧ ∃ c, Reached T θ c ∧
      Outer.Rows.Thirteen.Curvature classical (anchorSignal θ c) T ∧
      ∀ z P, Stopped T P c z → Outer.Rows.Thirteen.Curvature classical (anchorSignal θ c) P

theorem closing_of_all (d : AllComparisons)
    (hs : Admissible classical.source S h) (hp : classical.cost S h = classical.optimum) : Closing S h :=
  ⟨core_of_prior (geometry_of_all d) hs hp,(all_claims d hs hp).e22⟩

open InnerPaper.Near in
/-- The final statement with exactly the premises of `sharp_from_tables`. -/
theorem closing_from_tables
    (hr : actualRetained)
    (hArc : InnerPaper.Near.TrialGrid.ArcData) (hWide : InnerPaper.Near.TrialGrid.WideData)
    (h12 : ∀ k : Fin 32, ∃ rows, InnerPaper.Near.TrialGrid.ArcWindow k rows)
    (h13 : ∀ k : Fin 4, ∃ rows, InnerPaper.Near.TrialGrid.WideWindow k rows)
    (hn : Common.Shell.Tight.PureSamples)
    (hz : ∃ rows, Common.Shell.MotionWindow rows)
    (hs : Admissible classical.source S h) (hp : classical.cost S h = classical.optimum) : Closing S h :=
  closing_of_all (comparisons_from_tables hr hArc hWide h12 h13 hn hz) hs hp

/-- The premises are literally those of `sharp_from_tables`, and its conclusion is the field `theorem61`: the statement below
is the type of `sharp_from_tables` itself. -/
theorem same_premises : type_of% @sharp_from_tables := fun hr hArc hWide h12 h13 hn hz hs hp =>
  (closing_from_tables hr hArc hWide h12 h13 hn hz hs hp).theorem61

/-! ### E.21 in general form -/

open InnerPaper.Near InnerPaper.Near.TrialGrid in
/-- Theorem E.21 for every canonical optimum `V` whose branches are used on the two outer cells of each side: the three
families of the manuscript, and the two trials of the location argument that the proof really uses. -/
structure Fold : Prop where
  twelve : ∀ (V S : ℝ → ℝ) (θ : ℝ) (c : Fin 13 → ℝ) (ql zl qr zr : ℝ), V ∈ classical.canonical → 0 ≤ θ → θ ≤ 3.356 →
    Outer.Rows.Twelve.Moved c (Outer.Arc.argument θ) → Twelve V S c (Outer.Arc.argument θ) ql zl qr zr →
    (∀ n, Outer.Rows.Twelve.Curvature classical (Outer.Rows.Twelve.piecewise n c (Outer.Arc.argument θ)) S) ∧
    (∀ i : Fin 12, ∀ y ∈ Ioc (c i.castSucc) (c i.succ),
      |Outer.Rows.Twelve.localPoly (Outer.Arc.argument θ) i y-Outer.Arc.value i (Outer.Arc.argument θ)| <
        if i = 0 then 0.196 else 0.155) ∧
    (3.738 < |Outer.Arc.value 1 (Outer.Arc.argument θ)|-|Outer.Arc.location 2 (Outer.Arc.argument θ)| ∧
      |Outer.Arc.value 1 (Outer.Arc.argument θ)|-|Outer.Arc.location 2 (Outer.Arc.argument θ)| < 4.046) ∧
    (3.738 < |Outer.Arc.value 10 (Outer.Arc.argument θ)|-|Outer.Arc.location 10 (Outer.Arc.argument θ)| ∧
      |Outer.Arc.value 10 (Outer.Arc.argument θ)|-|Outer.Arc.location 10 (Outer.Arc.argument θ)| < 4.046)
  wide : ∀ (V S : ℝ → ℝ) (θ : ℝ) (c : Fin 14 → ℝ) (ql zl qr zr : ℝ), V ∈ classical.canonical →
    |θ-3.29462462351828166| ≤ 0.12 →
    Outer.Rows.Thirteen.Moved c (fun i => Outer.Wide13.location i (Outer.Wide13.argument θ)) →
    Thirteen V S c (Outer.Rows.Thirteen.centers Outer.Wide13.cells (Outer.Wide13.argument θ)) ql zl qr zr →
    Outer.Rows.Thirteen.Curvature classical (Outer.Rows.Thirteen.piecewise Outer.Wide13.cells (Outer.Wide13.argument θ)
      (fun i => Outer.Wide13.location i (Outer.Wide13.argument θ)) c) S ∧
    ∀ i : Fin 13, ∀ y ∈ Ioc (c i.castSucc) (c i.succ),
      |Outer.Rows.Thirteen.localPoly Outer.Wide13.cells (Outer.Wide13.argument θ)
        (fun i => Outer.Wide13.location i (Outer.Wide13.argument θ)) i y-
        Outer.Rows.Thirteen.centers Outer.Wide13.cells (Outer.Wide13.argument θ) i| < 0.17
  narrow : ∀ (V S : ℝ → ℝ) (θ : ℝ) (c : Fin 14 → ℝ) (ql zl qr zr : ℝ), V ∈ classical.canonical →
    |θ-3.29462462351828166| ≤ 0.003 → Outer.Rows.Thirteen.Moved c (refcut θ) →
    Thirteen V S c (fixedCenter θ) ql zl qr zr →
    Outer.Rows.Thirteen.Curvature classical (anchorSignal θ c) S ∧
    ∀ i : Fin 13, ∀ y ∈ Ioc (c i.castSucc) (c i.succ), |nominalPoly θ i y-fixedCenter θ i| < 0.17
  first : ∀ (T : ℝ → ℝ) (θ : ℝ) (ht : T ∈ classical.canonical), oriented T θ →
    θ ≤ 3.348 ∧ Outer.Rows.Twelve.Moved (initialCuts θ (grid ht θ)) (Outer.Arc.argument θ) ∧
    ∃ u l, Travel.EastReady T (grid ht θ) θ u ∧ Travel.WestReady T (grid ht θ) θ l ∧
      Outer.Rows.Twelve.Eligible classical (initialCuts θ (grid ht θ)) (Outer.Arc.argument θ)
        (Travel.firstTrial T θ u l) ∧
      ∀ n, Outer.Rows.Twelve.Curvature classical
        (Outer.Rows.Twelve.piecewise n (initialCuts θ (grid ht θ)) (Outer.Arc.argument θ)) (Travel.firstTrial T θ u l)
  setup : ∀ (T : ℝ → ℝ) (θ : ℝ) (ht : T ∈ classical.canonical), oriented T θ →
    |θ-Outer.Debit.phase| < 0.021 ∧
    ∃ S, Outer.Rows.Thirteen.Eligible classical (template θ (grid ht θ))
        (Outer.Rows.Thirteen.centers Outer.Wide13.cells (Outer.Wide13.argument θ)) S ∧
      (∀ k, EqOn (orient k S) (orient k T)
        (Ioo (fourth k (template θ (grid ht θ))) (previous k (template θ (grid ht θ))))) ∧
      Outer.Rows.Thirteen.Curvature classical (Outer.Rows.Thirteen.piecewise Outer.Wide13.cells (Outer.Wide13.argument θ)
        (fun i => Outer.Wide13.location i (Outer.Wide13.argument θ)) (template θ (grid ht θ))) S

open InnerPaper.Near InnerPaper.Near.TrialGrid in
theorem fold_from_tables
    (hr : actualRetained)
    (hArc : InnerPaper.Near.TrialGrid.ArcData) (hWide : InnerPaper.Near.TrialGrid.WideData)
    (h12 : ∀ k : Fin 32, ∃ rows, InnerPaper.Near.TrialGrid.ArcWindow k rows)
    (h13 : ∀ k : Fin 4, ∃ rows, InnerPaper.Near.TrialGrid.WideWindow k rows)
    (hn : Common.Shell.Tight.PureSamples)
    (hz : ∃ rows, Common.Shell.MotionWindow rows) : Fold := by
  have g := geometry_from_tables hr hArc hWide h12 h13 hn hz
  have ho := outer_rows hr
  refine ⟨?_,?_,?_,fun T θ ht hθ => E21_first hr ht hθ,?_⟩
  · intro V S θ c ql zl qr zr hv h₀ h₁ hc h
    have H := E21_twelve g ho hv h₀ h₁ hc h
    exact ⟨fun n => (H n).1,(H (Classical.arbitrary _)).2⟩
  · intro V S θ c ql zl qr zr hv hθ hc h
    exact E21_wide ho hv hθ hc h
  · intro V S θ c ql zl qr zr hv hθ hc h
    exact E21_local ho hv hθ hc h
  intro T θ ht hθ
  refine E21_setup hr ht hθ ?_
  have hs := Travel.short ht hθ hr
  obtain ⟨k,hl,hu,_⟩ := Moving.cover_twelve (p:=classical) rfl hθ.2.1
    ((nearest_phase ht hθ hr).trans (by norm_num [Outer.Debit.phase]))
  obtain ⟨rows,hk⟩ := h12 k
  exact ⟨k,hk.credit hArc (initialMoved ht hs) hs hl hu⟩

/-- The remark after E.30. For parameters with `k = 1/5`, `σ = 5` and any enumeration of the test points, the pair selected
by Eq. (eq:laws) is optimal, `Γ_q(w)` converges at each of the three designs, and the limits obey the bounds of E.30. -/
theorem selected_receiver (g : PriorGeometryAndRows) {p : Parameters} (hk : p.k = 1/5) (hσ : p.σ = 5)
    {plan : p.Plan} (w : plan.Output) :
    ∃ q, Tendsto w.e.seq atTop (𝓝 q) ∧ (∀ t, p.F t = p.optimum → Search.Before q t) ∧
      Admissible p.source (p.T q) (p.d q) ∧ p.cost (p.T q) (p.d q) = p.optimum ∧
      (∃ L, Tendsto (fun n => V11.Gamma w n I94) atTop (𝓝 L) ∧ L < 1.80e-14) ∧
      (∃ L, Tendsto (fun n => V11.Gamma w n FitTransfer.curve) atTop (𝓝 L) ∧ L < 4.34e-10) ∧
      ∃ L, Tendsto (fun n => V11.Gamma w n (Affine.signal Affine.S2)) atTop (𝓝 L) ∧ L < 5.07e-6 := by
  obtain ⟨k,σ,h₁,h₂,xs⟩ := p
  obtain rfl : k = 1/5 := hk
  obtain rfl : σ = 5 := hσ
  obtain ⟨q,ht,hb,ha,ho,hl⟩ := FitTransfer.selected_limit w
  obtain ⟨⟨e₁,e₂,e₃⟩,_⟩ := E30_from_prior g ha ho
  exact ⟨q,ht,hb,ha,ho,⟨_,hl _ (V11.signal_sq (reference_feasible classical)),e₁⟩,
    ⟨_,hl _ (FitTransfer.curve_signal classical),e₂⟩,⟨_,hl _ FitTransfer.table_signal,e₃⟩⟩

#print axioms located
#print axioms core_of_prior
#print axioms closing_of_all
#print axioms closing_from_tables
#print axioms same_premises
#print axioms fold_from_tables
#print axioms selected_receiver
end Wits.Gaussian.V14.Inward.Jumps.Joined
end
