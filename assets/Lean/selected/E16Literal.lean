import W61Arcs
/-! E.16 in the printed form, for the optimal signal itself. `E16_closed` bounds the analytic inverse
branch, and on the negative ray it bounds the reflected representative. Here both are transferred to
the actual signal `T`, with arcs described by the jumps of `T`. -/
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Adjacent.OneSided.Literal
open Parameters Transfer Central Local Local.Low Trace Reference
open Outer Outer.Debit Outer.Debit.Late
set_option maxHeartbeats 1000000
set_option maxRecDepth 20000
set_option Elab.async false
variable {p : Parameters} {T U G : ℝ → ℝ} {a ℓ r x z v : ℝ}

/-! ### Traces of the signal and ties -/

theorem signal_last (ht : T ∈ p.canonical) (hk : p.k^2=0.04) (x : ℝ) :
    Last 0.04 (R (p.fit T)) x (T x) := by
  obtain ⟨s,hs,rfl⟩ := p.canonical_stream ht
  rw [(p.in_canonical hs).2,←hk]
  exact p.signal_last s x

theorem signal_least (ht : T ∈ p.canonical) (hk : p.k^2=0.04) (x : ℝ) :
    Opt 0.04 (R (p.fit T)) x (leftSignal T x) ∧
      ∀ w, Opt 0.04 (R (p.fit T)) x w → leftSignal T x ≤ w :=
  least_trace (by norm_num) (actual ht).diff.continuous (fun z => (signal_last ht hk z).1) x

/-- The ties of the two optimal choices are the jumps of the signal. -/
theorem tie_iff_jump (ht : T ∈ p.canonical) (hk : p.k^2=0.04) :
    Tie (R (p.fit T)) z ↔ leftSignal T z < T z := by
  constructor
  · rintro ⟨u,w,huw,hu,hw⟩
    exact ((signal_least ht hk z).2 u hu).trans_lt (huw.trans_le ((signal_last ht hk z).2 w hw))
  exact fun h => ⟨_,_,h,(signal_least ht hk z).1,(signal_last ht hk z).1⟩

theorem trace_le (ht : T ∈ p.canonical) (hk : p.k^2=0.04) (z : ℝ) : leftSignal T z ≤ T z :=
  (signal_least ht hk z).2 _ (signal_last ht hk z).1

/-- A full arc of the signal around `a`: it jumps at both ends and at no point between them. -/
structure FullArc (T : ℝ → ℝ) (a ℓ r : ℝ) : Prop where
  inside : a ∈ Ioo ℓ r
  startJump : leftSignal T ℓ < T ℓ
  endJump : leftSignal T r < T r
  gap : ∀ z ∈ Ioo ℓ r, leftSignal T z = T z

theorem fullArc_iff (ht : T ∈ p.canonical) (hk : p.k^2=0.04) :
    FullArc T a ℓ r ↔ TiedArc (R (p.fit T)) a ℓ r := by
  constructor
  · intro h
    exact ⟨h.inside,(tie_iff_jump ht hk).mpr h.startJump,(tie_iff_jump ht hk).mpr h.endJump,
      fun z hz hh => ((tie_iff_jump ht hk).mp hh).ne (h.gap z hz)⟩
  intro h
  exact ⟨h.inside,(tie_iff_jump ht hk).mp h.startTie,(tie_iff_jump ht hk).mp h.endTie,
    fun z hz => (trace_le ht hk z).eq_of_not_lt
      (fun hh => h.gap z hz ((tie_iff_jump ht hk).mpr hh))⟩

/-! ### Conditional variances -/

theorem atomless (p : Parameters) : NoAtoms p.source :=
  ⟨fun x => gaussianReal_absolutelyContinuous 0 p.Vpos (by simp)⟩

theorem cond_eq (p : Parameters) (ℓ r : ℝ) :
    ProbabilityTheory.cond p.source (Ioo ℓ r) =
      (p.source (Ioc ℓ r))⁻¹ • p.source.restrict (Ioc ℓ r) := by
  haveI := atomless p
  rw [ProbabilityTheory.cond,measure_congr Ioo_ae_eq_Ioc,Measure.restrict_congr_set Ioo_ae_eq_Ioc]

theorem cond_integral (p : Parameters) (ℓ r : ℝ) (f : ℝ → ℝ) :
    (∫ x, f x ∂ProbabilityTheory.cond p.source (Ioo ℓ r)) =
      (∫ x in Ioc ℓ r, f x ∂p.source) / p.source.real (Ioc ℓ r) := by
  rw [cond_eq,integral_smul_measure,ENNReal.toReal_inv,smul_eq_mul,div_eq_inv_mul]
  rfl

theorem cond_variance {f : ℝ → ℝ}
    (hf : AEMeasurable f (ProbabilityTheory.cond p.source (Ioo ℓ r))) :
    ProbabilityTheory.variance f (ProbabilityTheory.cond p.source (Ioo ℓ r)) =
      signalVar p f ℓ r := by
  rw [ProbabilityTheory.variance_eq_integral hf,cond_integral,cond_integral]
  rfl

theorem source_variance (hab : ℓ < r) :
    ProbabilityTheory.variance (fun x => x) (ProbabilityTheory.cond p.source (Ioo ℓ r)) =
      Source.variance p ℓ r := by
  rw [cond_variance measurable_id'.aemeasurable]
  have hm : p.source.real (Ioc ℓ r) ≠ 0 := (interval_mass_pos p hab).ne'
  have hi : IntegrableOn (fun x : ℝ => x) (Ioc ℓ r) p.source :=
    continuous_id.integrableOn_Icc.mono_set Ioc_subset_Icc_self
  have he : intervalMean p (fun x => x) ℓ r = ℓ+Source.mean p ℓ r := by
    unfold intervalMean Source.mean Source.mass
    rw [integral_sub hi (integrable_const _),setIntegral_const,smul_eq_mul]
    field_simp
    ring
  unfold signalVar fluctuation Source.variance
  rw [he]
  simp only [sub_sub]

theorem variance_congr' {μ : Measure ℝ} {f g : ℝ → ℝ} (hf : AEMeasurable f μ) (h : f =ᵐ[μ] g) :
    ProbabilityTheory.variance f μ = ProbabilityTheory.variance g μ := by
  rw [ProbabilityTheory.variance_eq_integral hf,ProbabilityTheory.variance_eq_integral (hf.congr h),
    integral_congr_ae h]
  apply integral_congr_ae
  filter_upwards [h] with x hx
  rw [hx]

theorem cond_reflect (p : Parameters) (ℓ r : ℝ) :
    (ProbabilityTheory.cond p.source (Ioo (-r) (-ℓ))).map (fun x => -x) =
      ProbabilityTheory.cond p.source (Ioo ℓ r) := by
  have hs : p.source.map (fun x => -x) = p.source := Remote.reflect_map _
  have hp : (fun x : ℝ => -x) ⁻¹' Ioo ℓ r = Ioo (-r) (-ℓ) := by
    ext x
    simp only [mem_preimage,mem_Ioo]
    constructor <;> rintro ⟨h,h'⟩ <;> constructor <;> linarith
  have hm : p.source (Ioo ℓ r) = p.source (Ioo (-r) (-ℓ)) := by
    conv_lhs => rw [←hs]
    rw [Measure.map_apply measurable_neg measurableSet_Ioo,hp]
  have hr : p.source.restrict (Ioo ℓ r) =
      (p.source.restrict (Ioo (-r) (-ℓ))).map (fun x => -x) := by
    conv_lhs => rw [←hs]
    rw [Measure.restrict_map measurable_neg measurableSet_Ioo,hp]
  rw [ProbabilityTheory.cond,ProbabilityTheory.cond,Measure.map_smul,hm,hr]

theorem variance_reflect (p : Parameters) (ℓ r : ℝ) {f : ℝ → ℝ} (hf : Measurable f) :
    ProbabilityTheory.variance f (ProbabilityTheory.cond p.source (Ioo ℓ r)) =
      ProbabilityTheory.variance (fun x => -f (-x))
        (ProbabilityTheory.cond p.source (Ioo (-r) (-ℓ))) := by
  have hg : Measurable (fun x => -f (-x)) := (hf.comp measurable_neg).neg
  rw [←cond_reflect,ProbabilityTheory.variance_eq_integral hf.aemeasurable,
    ProbabilityTheory.variance_eq_integral hg.aemeasurable,
    integral_map measurable_neg.aemeasurable hf.aestronglyMeasurable,
    integral_map measurable_neg.aemeasurable
      ((hf.sub_const _).pow_const 2).aestronglyMeasurable,integral_neg]
  congr 1
  funext x
  ring

/-! ### The estimates on one arc -/

/-- The transferable part. `G` is the analytic continuation of the branch to its two traces. -/
structure Core (p : Parameters) (T : ℝ → ℝ) (ℓ r : ℝ) : Prop where
  complete : ∃ G : ℝ → ℝ, (∀ x ∈ Icc ℓ r, AnalyticAt ℝ G x ∧ deriv G x ∈ Ioo (0.021:ℝ) 0.04164) ∧
    EqOn T G (Ico ℓ r) ∧ leftSignal T r = G r
  width : leftSignal T r-T ℓ < 0.498
  risk : ∀ x ∈ Ico ℓ r, R (p.fit T) (T x) < 0.283
  traceRisk : R (p.fit T) (leftSignal T r) < 0.283
  source : ProbabilityTheory.variance (fun x => x)
    (ProbabilityTheory.cond p.source (Ioo ℓ r)) < 5.75
  signal : ProbabilityTheory.variance T (ProbabilityTheory.cond p.source (Ioo ℓ r)) < 0.0102

/-- On the open arc the signal is the inverse branch, and both traces are its end values. -/
theorem eq_branch (ht : T ∈ p.canonical) (hk : p.k^2=0.04)
    (s : FullArc T a ℓ r) (h : CompleteArc p T a ℓ r) :
    (∀ x ∈ Ioo ℓ r, T x = inverseBranch (R (p.fit T)) a x) ∧
    T ℓ = inverseBranch (R (p.fit T)) a ℓ ∧
    leftSignal T r = inverseBranch (R (p.fit T)) a r := by
  set F := inverseBranch (R (p.fit T)) a
  have hd := s.inside.1.trans s.inside.2
  have ha (x : ℝ) (hx : x ∈ Icc ℓ r) : Opt 0.04 (R (p.fit T)) x (F x) := (h x hx).1
  have hc (x : ℝ) (hx : x ∈ Icc ℓ r) : ContinuousAt F x :=
    (physical_branch ht (h x hx).2 (h x hx).1).2.1.continuousAt
  have he (x : ℝ) (hx : x ∈ Ioo ℓ r) : T x = F x := by
    have hh := ha x (Ioo_subset_Icc_self hx)
    apply le_antisymm _ ((signal_last ht hk x).2 _ hh)
    rw [←s.gap x hx]
    exact (signal_least ht hk x).2 _ hh
  have hm := mono_choice (by norm_num : (0:ℝ) < 0.04) (fun x => (signal_last ht hk x).1)
  refine ⟨he,?_,?_⟩
  · apply tendsto_nhds_unique (ht.2.2 ℓ)
    apply ((hc ℓ (left_mem_Icc.mpr hd.le)).tendsto.mono_left nhdsWithin_le_nhds).congr'
    filter_upwards [Ioo_mem_nhdsGT hd] with x hx using (he x hx).symm
  apply tendsto_nhds_unique (hm.tendsto_nhdsLT r)
  apply ((hc r (right_mem_Icc.mpr hd.le)).tendsto.mono_left nhdsWithin_le_nhds).congr'
  filter_upwards [Ioo_mem_nhdsLT hd] with x hx using (he x hx).symm

theorem core_of_full (ht : T ∈ p.canonical) (hk : p.k^2=0.04)
    (s : FullArc T a ℓ r) (h : OnFullArc p T a ℓ r) : Core p T ℓ r := by
  obtain ⟨hA,hB,_⟩ := h
  obtain ⟨he,hl,hr⟩ := eq_branch ht hk s hA
  have hd := s.inside.1.trans s.inside.2
  have hE : EqOn T (inverseBranch (R (p.fit T)) a) (Ico ℓ r) := by
    intro x hx
    rcases hx.1.eq_or_lt with h|h
    · subst x
      exact hl
    exact he x ⟨h,hx.2⟩
  have hm : Measurable T := ht.1.sig
  refine ⟨⟨_,fun x hx => ⟨(physical_branch ht (hA x hx).2 (hA x hx).1).2.1,hB.slope x hx⟩,hE,hr⟩,
    ?_,fun x hx => ?_,?_,?_,?_⟩
  · rw [hl,hr]
    exact hB.width
  · rw [hE hx]
    exact hB.risk x (Ico_subset_Icc_self hx)
  · rw [hr]
    exact hB.risk r (right_mem_Icc.mpr hd.le)
  · rw [source_variance hd]
    exact hB.variance
  have hq : T =ᵐ[ProbabilityTheory.cond p.source (Ioo ℓ r)] inverseBranch (R (p.fit T)) a := by
    apply Measure.ae_smul_measure
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with x hx using he x hx
  rw [variance_congr' hm.aemeasurable hq,cond_variance (hm.aemeasurable.congr hq)]
  exact hB.translated

/-! ### Reflection -/

theorem opt_reflect {f g : ℝ → ℝ} (h : ∀ x, g x = f (-x)) :
    Opt 0.04 g x v ↔ Opt 0.04 f (-x) (-v) := by
  have he (w : ℝ) : row 0.04 g x w = row 0.04 f (-x) (-w) := by
    unfold row
    rw [h]
    ring
  constructor
  · intro hh w
    have := hh (-w)
    rwa [he,he,neg_neg] at this
  intro hh w
  rw [he,he]
  exact hh (-w)

/-- Reflection exchanges the two traces at every point. -/
theorem traces_reflect (ht : T ∈ p.canonical) (hu : U ∈ p.canonical) (hk : p.k^2=0.04)
    (h : ∀ x, R (p.fit U) x = R (p.fit T) (-x)) (x : ℝ) :
    leftSignal T x = -U (-x) ∧ T x = -leftSignal U (-x) := by
  have back (v : ℝ) (hv : Opt 0.04 (R (p.fit U)) (-x) v) : Opt 0.04 (R (p.fit T)) x (-v) := by
    have := (opt_reflect h).mp hv
    rwa [neg_neg] at this
  have forth (v : ℝ) (hv : Opt 0.04 (R (p.fit T)) x v) : Opt 0.04 (R (p.fit U)) (-x) (-v) := by
    apply (opt_reflect h).mpr
    rwa [neg_neg,neg_neg]
  have h₁ := (signal_least ht hk x).2 _ (back _ (signal_last hu hk (-x)).1)
  have h₂ := (signal_last hu hk (-x)).2 _ (forth _ (signal_least ht hk x).1)
  have h₃ := (signal_last ht hk x).2 _ (back _ (signal_least hu hk (-x)).1)
  have h₄ := (signal_least hu hk (-x)).2 _ (forth _ (signal_last ht hk x).1)
  constructor <;> linarith

theorem arc_reflect (ht : T ∈ p.canonical) (hu : U ∈ p.canonical) (hk : p.k^2=0.04)
    (h : ∀ x, R (p.fit U) x = R (p.fit T) (-x)) (s : FullArc T a ℓ r) :
    FullArc U (-a) (-r) (-ℓ) := by
  have ht' := traces_reflect ht hu hk h
  refine ⟨⟨neg_lt_neg s.inside.2,neg_lt_neg s.inside.1⟩,?_,?_,fun z hz => ?_⟩
  · linarith only [s.endJump,(ht' r).1,(ht' r).2]
  · linarith only [s.startJump,(ht' ℓ).1,(ht' ℓ).2]
  have hh := s.gap (-z) ⟨by linarith only [hz.2],by linarith only [hz.1]⟩
  obtain ⟨h₁,h₂⟩ := ht' (-z)
  rw [neg_neg] at h₁ h₂
  linarith only [hh,h₁,h₂]

theorem core_reflect (ht : T ∈ p.canonical) (hu : U ∈ p.canonical) (hk : p.k^2=0.04)
    (h : ∀ x, R (p.fit U) x = R (p.fit T) (-x)) (s : FullArc T a ℓ r)
    (c : Core p U (-r) (-ℓ)) : Core p T ℓ r := by
  have ht' := traces_reflect ht hu hk h
  have hd := s.inside.1.trans s.inside.2
  have hr (v : ℝ) : R (p.fit T) v = R (p.fit U) (-v) := by rw [h,neg_neg]
  have he (x : ℝ) (hx : x ∈ Ioo ℓ r) : T x = -U (-x) := (s.gap x hx).symm.trans (ht' x).1
  obtain ⟨G,hG,hE,hl⟩ := c.complete
  have hm : Measurable T := ht.1.sig
  refine ⟨⟨fun x => -G (-x),fun x hx => ?_,fun x hx => ?_,?_⟩,?_,fun x hx => ?_,?_,?_,?_⟩
  · obtain ⟨h₁,h₂⟩ := hG (-x) ⟨neg_le_neg hx.2,neg_le_neg hx.1⟩
    refine ⟨(h₁.comp' (f := fun y : ℝ => -y) analyticAt_id.neg).neg,?_⟩
    have hh : HasDerivAt (fun y => -G (-y)) (deriv G (-x)) x := by
      have := ((h₁.differentiableAt.hasDerivAt).comp x (hasDerivAt_id' x).neg).neg
      simpa only [mul_neg_one,neg_neg,Function.comp_def] using this
    rw [hh.deriv]
    exact h₂
  · rcases hx.1.eq_or_lt with hh|hh
    · subst x
      exact (ht' ℓ).2.trans (congrArg Neg.neg hl)
    exact (he x ⟨hh,hx.2⟩).trans
      (congrArg Neg.neg (hE ⟨neg_le_neg hx.2.le,neg_lt_neg hh⟩))
  · exact (ht' r).1.trans (congrArg Neg.neg (hE ⟨le_rfl,neg_lt_neg hd⟩))
  · linarith only [c.width,(ht' r).1,(ht' ℓ).2]
  · rw [hr]
    rcases hx.1.eq_or_lt with hh|hh
    · subst x
      rw [(ht' ℓ).2,neg_neg]
      exact c.traceRisk
    rw [he x ⟨hh,hx.2⟩,neg_neg]
    exact c.risk _ ⟨neg_le_neg hx.2.le,neg_lt_neg hh⟩
  · rw [hr,(ht' r).1,neg_neg]
    exact c.risk _ ⟨le_rfl,neg_lt_neg hd⟩
  · rw [variance_reflect p ℓ r measurable_id']
    simpa only [neg_neg] using c.source
  rw [variance_reflect p ℓ r hm]
  have hq : (fun x => -T (-x)) =ᵐ[ProbabilityTheory.cond p.source (Ioo (-r) (-ℓ))] U := by
    apply Measure.ae_smul_measure
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with x hx
    rw [he (-x) ⟨by linarith only [hx.2],by linarith only [hx.1]⟩,neg_neg,neg_neg]
  have hn : Measurable (fun x => -T (-x)) := (hm.comp measurable_neg).neg
  rw [variance_congr' hn.aemeasurable hq]
  exact c.signal

/-! ### The printed proposition -/

/-- The printed conclusions on the full arc `(ℓ,r)` around `a`, for the signal itself.
The complete branch consists of `T` on `[ℓ,r)` and of the left trace at `r`. -/
structure Estimates (T : ℝ → ℝ) (a ℓ r : ℝ) : Prop where
  fixed : T a = a
  slope : ∀ x ∈ Ioo ℓ r, DifferentiableAt ℝ T x ∧ 0.021 < deriv T x ∧ deriv T x < 0.042
  fineSlope : ∀ x ∈ Ioo ℓ r, deriv T x < 0.04164
  complete : ∃ G : ℝ → ℝ, (∀ x ∈ Icc ℓ r, AnalyticAt ℝ G x ∧ deriv G x ∈ Ioo (0.021:ℝ) 0.04164) ∧
    EqOn T G (Ico ℓ r) ∧ leftSignal T r = G r
  variation : leftSignal T r-T ℓ < 0.498
  diameter : Metric.diam (T '' Ioo ℓ r) < 0.498
  completeDiameter : Metric.diam (insert (leftSignal T r) (T '' Ico ℓ r)) < 0.498
  risk : ∀ x ∈ Ico ℓ r, R (classical.fit T) (T x) < 0.283
  traceRisk : R (classical.fit T) (leftSignal T r) < 0.283
  signalVariance : ProbabilityTheory.variance T
    (ProbabilityTheory.cond classical.source (Ioo ℓ r)) < 0.0102
  sourceVariance : ProbabilityTheory.variance (fun x => x)
    (ProbabilityTheory.cond classical.source (Ioo ℓ r)) < 5.75
  rightJump : 4 < a → 4.6 < T r-leftSignal T r
  leftJump : a < -4 → 4.6 < T ℓ-leftSignal T ℓ

theorem estimates_of_core (ht : T ∈ classical.canonical) (hk : classical.k^2=0.04)
    (hc : Center (R (classical.fit T)) a) (s : FullArc T a ℓ r) (c : Core classical T ℓ r)
    (hr : 4 < a → 4.6 < T r-leftSignal T r) (hl : a < -4 → 4.6 < T ℓ-leftSignal T ℓ) :
    Estimates T a ℓ r := by
  have hd := s.inside.1.trans s.inside.2
  have hm := mono_choice (by norm_num : (0:ℝ) < 0.04) (fun x => (signal_last ht hk x).1)
  have hw (x : ℝ) (hx : x < r) : T x ≤ leftSignal T r :=
    le_csSup ⟨T r,by rintro _ ⟨y,hy,rfl⟩;exact hm (le_of_lt hy)⟩ (mem_image_of_mem T hx)
  have hs (x : ℝ) (hx : x ∈ Ioo ℓ r) :
      DifferentiableAt ℝ T x ∧ deriv T x ∈ Ioo (0.021:ℝ) 0.04164 := by
    obtain ⟨G,hG,hE,_⟩ := c.complete
    obtain ⟨h₁,h₂⟩ := hG x (Ioo_subset_Icc_self hx)
    have hh : T =ᶠ[𝓝 x] G := by
      filter_upwards [isOpen_Ioo.mem_nhds hx] with y hy using hE (Ioo_subset_Ico_self hy)
    exact ⟨h₁.differentiableAt.congr_of_eventuallyEq hh,by rw [hh.deriv_eq];exact h₂⟩
  have hsub : insert (leftSignal T r) (T '' Ico ℓ r) ⊆ Icc (T ℓ) (leftSignal T r) := by
    rintro _ (rfl|⟨x,hx,rfl⟩)
    · exact ⟨hw ℓ hd,le_rfl⟩
    exact ⟨hm hx.1,hw x hx.2⟩
  have hD : Metric.diam (Icc (T ℓ) (leftSignal T r)) < 0.498 := by
    rw [Real.diam_Icc (hw ℓ hd)]
    exact c.width
  refine ⟨(Geo.own ht hk hc).1,fun x hx => ⟨(hs x hx).1,(hs x hx).2.1,(hs x hx).2.2.trans (by norm_num)⟩,
    fun x hx => (hs x hx).2.2,c.complete,c.width,?_,?_,c.risk,c.traceRisk,c.signal,c.source,hr,hl⟩
  · exact (Metric.diam_mono (((image_subset T Ioo_subset_Ico_self).trans
      (subset_insert _ _)).trans hsub) (Metric.isBounded_Icc _ _)).trans_lt hD
  exact (Metric.diam_mono hsub (Metric.isBounded_Icc _ _)).trans_lt hD

/-- E.16: around every center in [-41,41] the optimal signal has exactly one full arc, and all the
printed estimates hold there for the signal itself, on both rays. -/
theorem E16_literal (ht : T ∈ classical.canonical) :
    ∀ a ∈ Icc (-41:ℝ) 41, Center (R (classical.fit T)) a →
      (∃! e : ℝ × ℝ, FullArc T a e.1 e.2) ∧
      ∀ ℓ r, FullArc T a ℓ r → Estimates T a ℓ r := by
  intro a ha hc
  have hk : classical.k^2=0.04 := by norm_num [classical]
  -- the risk of the reflected representative is the reflected risk
  obtain ⟨V,hv,_,hV⟩ := Geo.reflected ht
  have ray : ∀ S ∈ classical.canonical, ∀ b ∈ Icc (0:ℝ) 41,
      Center (R (classical.fit S)) b → FullAt classical S b := by
    intro S hS b hb hh
    obtain ⟨_,_,_,h⟩ := E16_closed hS
    have := h b ⟨by linarith only [hb.1],hb.2⟩ hh
    rwa [if_neg (not_lt.mpr hb.1)] at this
  have unique (h : ∃ ℓ r, FullArc T a ℓ r) : ∃! e : ℝ × ℝ, FullArc T a e.1 e.2 := by
    obtain ⟨ℓ,r,h⟩ := h
    refine ⟨(ℓ,r),h,fun e he => ?_⟩
    obtain ⟨h₁,h₂⟩ := ((fullArc_iff ht hk).mp he).endpoints ((fullArc_iff ht hk).mp h)
    exact Prod.ext h₁ h₂
  rcases le_or_gt 0 a with hs|hs
  · obtain ⟨⟨ℓ,r,h⟩,hall⟩ := ray T ht a ⟨hs,ha.2⟩ hc
    refine ⟨unique ⟨ℓ,r,(fullArc_iff ht hk).mpr h⟩,fun ℓ r s => ?_⟩
    have hh := hall ℓ r ((fullArc_iff ht hk).mp s)
    exact estimates_of_core ht hk hc s (core_of_full ht hk s hh) hh.2.2
      (fun h => (not_lt_of_ge hs (h.trans (by norm_num))).elim)
  have hc' : Center (R (classical.fit V)) (-a) := by
    rw [show R (classical.fit V) = fun y => R (classical.fit T) (-y) from funext hV,
      PacketEstimate.center_reflected,neg_neg]
    exact hc
  have hV' (x : ℝ) : R (classical.fit T) x = R (classical.fit V) (-x) := by rw [hV,neg_neg]
  obtain ⟨⟨ℓ,r,h⟩,hall⟩ := ray V hv (-a) ⟨by linarith only [hs],by linarith only [ha.1]⟩ hc'
  refine ⟨unique ⟨-r,-ℓ,?_⟩,fun ℓ r s => ?_⟩
  · have := arc_reflect hv ht hk hV' ((fullArc_iff hv hk).mpr h)
    rwa [neg_neg] at this
  have s' := arc_reflect ht hv hk hV s
  have hh := hall _ _ ((fullArc_iff hv hk).mp s')
  refine estimates_of_core ht hk hc s
    (core_reflect ht hv hk hV s (core_of_full hv hk s' hh))
    (fun h => (not_lt_of_ge hs.le (lt_trans (by norm_num) h)).elim) (fun h => ?_)
  have hj := hh.2.2 (by linarith only [h])
  obtain ⟨h₁,h₂⟩ := traces_reflect ht hv hk hV ℓ
  linarith only [hj,h₁,h₂]

/-! ### The signal is the inverse branch of its own risk, on both rays -/

theorem basin_reflect {f g : ℝ → ℝ} (h : ∀ x, g x = f (-x)) (ha : f a < 0.35)
    (hv : v ∈ basin g (-a)) : -v ∈ basin f a := by
  have hs : (fun x : ℝ => -x) '' basin g (-a) ⊆ basin f a := by
    apply (isPreconnected_connectedComponentIn.image _ continuous_neg.continuousOn).subset_connectedComponentIn
    · refine ⟨-a,mem_connectedComponentIn ?_,neg_neg a⟩
      show g (-a) < 0.35
      rwa [h,neg_neg]
    rintro _ ⟨x,hx,rfl⟩
    have hh : x ∈ low g := connectedComponentIn_subset _ _ hx
    change g x < 0.35 at hh
    show f (-x) < 0.35
    rwa [←h]
  exact hs ⟨v,hv,rfl⟩

theorem complete_reflect (ht : T ∈ p.canonical)
    (h : ∀ x, R (p.fit U) x = R (p.fit T) (-x)) (hc : R (p.fit T) a < 0.35)
    (H : CompleteArc p U (-a) (-r) (-ℓ)) : CompleteArc p T a ℓ r := by
  intro x hx
  obtain ⟨h₁,h₂⟩ := H (-x) ⟨neg_le_neg hx.2,neg_le_neg hx.1⟩
  have ho := (opt_reflect h).mp h₁
  rw [neg_neg] at ho
  have hb := basin_reflect h hc h₂
  have he : inverseBranch (R (p.fit T)) a x = _ := (physical_branch ht hb ho).1
  rw [he]
  exact ⟨ho,hb⟩

/-- On every full arc around a center in [-41,41] the optimal signal equals the inverse branch of its
own risk on the open arc, and the branch takes the two traces at the ends. -/
theorem E16_branch (ht : T ∈ classical.canonical) (ha : a ∈ Icc (-41:ℝ) 41)
    (hc : Center (R (classical.fit T)) a) (s : FullArc T a ℓ r) :
    CompleteArc classical T a ℓ r ∧
    EqOn T (inverseBranch (R (classical.fit T)) a) (Ioo ℓ r) ∧
    T ℓ = inverseBranch (R (classical.fit T)) a ℓ ∧
    leftSignal T r = inverseBranch (R (classical.fit T)) a r := by
  have hk : classical.k^2=0.04 := by norm_num [classical]
  have H : CompleteArc classical T a ℓ r := by
    obtain ⟨_,_,_,h⟩ := E16_closed ht
    rcases le_or_gt 0 a with hs|hs
    · have hh := h a ha hc
      rw [if_neg (not_lt.mpr hs)] at hh
      exact (hh.2 ℓ r ((fullArc_iff ht hk).mp s)).1
    obtain ⟨V,hv,_,hV⟩ := Geo.reflected ht
    have hc' : Center (R (classical.fit V)) (-a) := by
      rw [show R (classical.fit V) = fun y => R (classical.fit T) (-y) from funext hV,
        PacketEstimate.center_reflected,neg_neg]
      exact hc
    obtain ⟨_,_,_,h'⟩ := E16_closed hv
    have hh := h' (-a) ⟨by linarith only [hs],by linarith only [ha.1]⟩ hc'
    rw [if_neg (by linarith only [hs])] at hh
    exact complete_reflect ht hV hc.1
      (hh.2 _ _ ((fullArc_iff hv hk).mp (arc_reflect ht hv hk hV s))).1
  exact ⟨H,eq_branch ht hk s H⟩

end Wits.Gaussian.V14.Adjacent.OneSided.Literal
set_option pp.fullNames true
#check @Wits.Gaussian.V14.Adjacent.OneSided.Literal.E16_literal
#print axioms Wits.Gaussian.V14.Adjacent.OneSided.Literal.E16_literal
#check @Wits.Gaussian.V14.Adjacent.OneSided.Literal.E16_branch
#print axioms Wits.Gaussian.V14.Adjacent.OneSided.Literal.E16_branch
#print axioms Wits.Gaussian.V14.Adjacent.OneSided.Literal.fullArc_iff
