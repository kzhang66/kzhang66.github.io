import V14Theorem31
/- Second derivation of the core of v14, Theorem 3.1.
   Pass to the limit on the joint probability space. This file does not
   invoke optimality of a decoded minimizer, a selected solution, a theorem
   on limits of output tables, or the common Gaussian envelope for MSE. -/
open MeasureTheory ProbabilityTheory Filter Topology Set
noncomputable section
namespace Wits.Gaussian.V14.Direct
open Parameters Search Actions
set_option maxHeartbeats 2600000
set_option maxRecDepth 3500

/-- Truncating by the limiting energy makes dominated convergence available
    even if there is no common integrable upper bound for the sequence. -/
theorem energy_floor {Ω : Type} [MeasurableSpace Ω] {μ : Measure Ω}
    {e : ℕ → Ω → ℝ} {g : Ω → ℝ} (he : ∀ n, Integrable (e n) μ)
    (hn : ∀ n w, 0 ≤ e n w) (hg : Integrable g μ) (hp : ∀ w, 0 ≤ g w)
    (hl : ∀ᵐ w ∂μ, Tendsto (fun n => e n w) atTop (𝓝 (g w))) :
    ∃ a : ℕ → ℝ, Tendsto a atTop (𝓝 (∫ w, g w ∂μ)) ∧
      ∀ n, a n ≤ ∫ w, e n w ∂μ := by
  let f := fun n w => min (e n w) (g w)
  have hm (n) : AEStronglyMeasurable (f n) μ :=
    ((he n).aemeasurable.min hg.aemeasurable).aestronglyMeasurable
  have hb (n) : ∀ᵐ w ∂μ, ‖f n w‖ ≤ g w := .of_forall fun w => by
    rw [Real.norm_eq_abs,abs_of_nonneg (show 0 ≤ f n w from le_min (hn n w) (hp w))]
    exact min_le_right _ _
  refine ⟨fun n => ∫ w, f n w ∂μ, tendsto_integral_of_dominated_convergence g hm hg hb ?_,
    fun n => integral_mono (hg.mono' (hm n) (hb n)) (he n) (fun _ => min_le_left _ _)⟩
  filter_upwards [hl] with w hw
  simpa only [min_self] using hw.min (tendsto_const_nhds (x := g w))

variable {p : Parameters} {S d : ℕ → ℝ → ℝ} {T h : ℝ → ℝ}
variable {δ : ℕ → ℝ}

/-- No assumptions here about optimality of the limit, convergence of
    expectations, uniqueness, minimization of a functional on codes or
    domination of the sequence. Both controls see their own observations. -/
theorem squeeze (hs : ∀ n, Admissible p.source (S n) (d n))
    (ht : Admissible p.source T h)
    (hz : Tendsto δ atTop (𝓝 0))
    (bound : ∀ n A b, Admissible p.source A b →
      p.cost (S n) (d n) ≤ p.cost A b + δ n)
    (ha : ∀ᵐ w ∂p.source.prod noise,
      Tendsto (fun n => S n w.1) atTop (𝓝 (T w.1)) ∧
      Tendsto (fun n => executed (S n) (d n) w) atTop (𝓝 (executed T h w))) :
    (∀ A b, Admissible p.source A b → p.cost T h ≤ p.cost A b) ∧
    Tendsto (fun n => p.cost (S n) (d n)) atTop (𝓝 (p.cost T h)) ∧
    ActionLimits p S d T h := by
  let μ := p.source.prod noise
  let e := fun n => p.energy (S n) (d n)
  let g := p.energy T h
  have he (n) : Integrable (e n) μ := (p.energy_integral (hs n)).1
  have hg : Integrable g μ := (p.energy_integral ht).1
  have hlim : ∀ᵐ w ∂μ, Tendsto (fun n => e n w) atTop (𝓝 (g w)) := by
    filter_upwards [ha] with w hw
    exact (((hw.1.sub_const w.1).pow 2).const_mul (p.k^2)).add ((hw.1.sub hw.2).pow 2)
  obtain ⟨a,hl,hh⟩ := energy_floor he (fun n => p.energy_nn _ _) hg (p.energy_nn _ _) hlim
  have eJ (n) : (∫ w, e n w ∂μ) = p.cost (S n) (d n) := (p.energy_integral (hs n)).2
  have gJ : (∫ w, g w ∂μ) = p.cost T h := (p.energy_integral ht).2
  rw [gJ] at hl
  have hlow (n) := (hh n).trans_eq (eJ n)
  have hup (j : ℝ) : Tendsto (fun n => j + δ n) atTop (𝓝 j) := by simpa using hz.const_add j
  have cost : Tendsto (fun n => p.cost (S n) (d n)) atTop (𝓝 (p.cost T h)) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le hl (hup _) hlow (fun n => bound n _ _ ht)
  refine ⟨fun A b hb => le_of_tendsto_of_tendsto hl (hup _)
    (.of_forall fun n => (hlow n).trans (bound n _ _ hb)),cost,action_limits hs ht ?_⟩
  let C := 6/p.k^2+4
  have hc : 0 ≤ C := by unfold C; positivity
  let f := fun n => loss2 (S n) (d n) T h
  have hmeas (n) : Measurable (f n) := by
    have h1 := (hs n).sig
    have h2 := (hs n).recv
    have h3 := ht.sig
    have h4 := ht.recv
    unfold f loss2 executed; fun_prop
  have hzero : ∀ᵐ w ∂μ, Tendsto (fun n => f n w) atTop (𝓝 0) := by
    filter_upwards [ha] with w hw
    simpa only [sub_self,zero_pow (by decide : 2 ≠ 0),add_zero] using
      ((hw.1.sub_const (T w.1)).pow 2).add ((hw.2.sub_const (executed T h w)).pow 2)
  have hsum : Tendsto (fun n => ∫ w, C*(e n w + g w) ∂μ) atTop (𝓝 (∫ w, C*(g w+g w) ∂μ)) := by
    simp only [integral_const_mul,integral_add (he _) hg,integral_add hg hg,eJ,gJ]
    exact (cost.add_const _).const_mul _
  exact moving_majorant (g := fun n w => C*(e n w+g w)) (b := fun w => C*(g w+g w))
    hmeas (fun _ _ => add_nonneg (sq_nonneg _) (sq_nonneg _))
    ((hg.add hg).const_mul _) (fun w => mul_nonneg hc (add_nonneg (p.energy_nn _ _ _) (p.energy_nn _ _ _)))
    (fun n => ((he n).add hg).const_mul _)
    (fun _ _ => mul_nonneg hc (add_nonneg (p.energy_nn _ _ _) (p.energy_nn _ _ _)))
    (fun n => p.energy_comparison _ _ _ _) hzero
    (hlim.mono fun w hw => (hw.add_const _).const_mul C) hsum

/-- No compact subsequence is used. Each finite rank takes its maximum
    at a finite index. The proof does not give a stopping rule for it. -/
theorem finite_ranks (a : ℕ → Bits) (h : ∀ n, Before (a n) (a (n+1))) :
    ∃ r, Tendsto a atTop (𝓝 r) ∧ ∀ j, ∀ᶠ n in atTop, trunc j (a n) = trunc j r := by
  classical
  have hj (j : ℕ) : ∃ i, ∀ n ≥ i, a n j = a i j := by
    let F := (Finset.range (2^(j+1))).filter (fun b => ∃ n, rank (a n) (j+1) = b)
    have mem (n) : rank (a n) (j+1) ∈ F :=
      Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (rank_bound _ _),n,rfl⟩
    have hn : F.Nonempty := ⟨_,mem 0⟩
    obtain ⟨i,hi⟩ := (Finset.mem_filter.mp (F.max'_mem hn)).2
    have hm : Monotone (fun n => rank (a n) (j+1)) :=
      monotone_nat_of_le_succ (fun n => h n _)
    refine ⟨i,fun n hni => rank_agree (le_antisymm ?_ (hm hni)) _ (Nat.lt_succ_self j)⟩
    rw [hi]
    exact F.le_max' _ (mem n)
  choose i hi using hj
  let r := fun j => a (i j) j
  have hr : Tendsto a atTop (𝓝 r) := tendsto_pi_nhds.mpr fun j =>
    tendsto_nhds_of_eventually_eq (eventually_atTop.2 ⟨i j,hi j⟩)
  exact ⟨r,hr,eventual_trunc hr⟩

variable {b : p.Plan}
/-- Derive both bounds *before* invoking an optimum. The lower bound is
    compared to every feasible competitor, not the survivor list. -/
theorem endpoints (w : b.Output) (n : ℕ) :
    let L := (Machine.lower n (w.scores n):ℝ)
    let U := (Machine.upper n (w.scores n):ℝ)
    (∀ A d, Admissible p.source A d → L ≤ p.cost A d) ∧
    p.cost (w.U n) (w.d n) ≤ U ∧ p.F (w.e.seq (n+1)) ≤ U ∧ U-L ≤ (1/2:ℝ)^(n+1) := by
  dsimp only
  rw [(w.rational_endpoints n).1,(w.rational_endpoints n).2]
  have pass := (w.e.rule n).1.2.1
  obtain ⟨lo,up,wd⟩ := w.e.enclosure n _ pass _ (w.along.cost n)
  refine ⟨?_,up,?_,wd⟩
  · intro A d ha
    obtain ⟨r,hr⟩ := p.every_competitor ha
    rw [← w.obj] at hr
    exact (lo r).trans hr
  · rw [← w.obj]
    have er : |w.e.scoreAt n (w.e.seq (n+1)) - w.e.F (w.e.seq (n+1))| ≤ η n/2 := w.e.err _ _
    unfold Data.pass at pass
    linarith [(abs_le.mp er).1]

def budget (n : ℕ) := (1/2:ℝ)^(n+1)
theorem budget_zero : Tendsto budget atTop (𝓝 0) :=
  (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0:ℝ) ≤ 1/2)
    (by norm_num : (1:ℝ)/2 < 1)).comp (tendsto_add_atTop_nat 1)

theorem compare (w : b.Output) (n : ℕ) (A d : ℝ → ℝ) (ha : Admissible p.source A d) :
    p.cost (w.U n) (w.d n) ≤ p.cost A d + budget n ∧
    p.F (w.e.seq (n+1)) ≤ p.cost A d + budget n := by
  obtain ⟨lo,up,hf,wd⟩ := endpoints w n
  have h := lo A d ha
  unfold budget
  constructor <;> linarith

/-- The second route to optimality and convergence. It reaches the result
    without identifying a minimizing stream or an optimal policy first. -/
theorem via_tables (w : b.Output) :
    ∃ r, Tendsto w.e.seq atTop (𝓝 r) ∧
      (∀ n, Before (w.e.seq n) (w.e.seq (n+1))) ∧
      (∀ j, ∀ᶠ n in atTop, trunc j (w.e.seq n) = trunc j r) ∧
      Admissible p.source (p.T r) (p.d r) ∧
      (∀ A d, Admissible p.source A d → p.cost (p.T r) (p.d r) ≤ p.cost A d) ∧
      Tendsto (fun n => p.cost (w.U n) (w.d n)) atTop (𝓝 (p.cost (p.T r) (p.d r))) ∧
      ActionLimits p w.U w.d (p.T r) (p.d r) := by
  have hm (n) := (w.e.rule n).1.2.2
  obtain ⟨r,hr,hj⟩ := finite_ranks _ hm
  have hs : Tendsto (fun n => w.e.seq (n+1)) atTop (𝓝 r) := hr.comp (tendsto_add_atTop_nat 1)
  have hd := p.receiver_limit hs w.along.localH
  have hx := p.signal_limit_ae hs w.along.signal w.along.localS p.source
  have ht : Admissible p.source (p.T r) (p.d r) := p.admissible_profile (profile r)
  refine ⟨r,hr,hm,hj,ht,squeeze w.along.adm ht budget_zero
    (fun n A d ha => (compare w n A d ha).1) ?_⟩
  have hxx : ∀ᵐ z ∂p.source.prod noise,
      Tendsto (fun n => w.U n z.1) atTop (𝓝 (p.T r z.1)) :=
    Measure.quasiMeasurePreserving_fst.tendsto_ae.eventually hx
  filter_upwards [hxx] with z hz
  exact ⟨hz,receiver_at_moving_input (trial_cont p.σ (profile r)) (hz.add_const z.2) hd⟩

/-- Identify the code only after proving optimality of the executed actions.
    Each selected *padded* prefix, including the penalty term, is compared
    to the already proved feasible limit pair. -/
theorem code {r : Bits} (w : b.Output) (hr : Tendsto w.e.seq atTop (𝓝 r))
    (ht : Admissible p.source (p.T r) (p.d r)) (ho : p.cost (p.T r) (p.d r) = p.optimum) :
    p.F r = p.optimum ∧ (∀ s, p.F s = p.optimum → Before r s) ∧
    (∀ j, p.family.tests.V r j = p.T r (p.x j)) := by
  have hs : Tendsto (fun n => w.e.seq (n+1)) atTop (𝓝 r) := hr.comp (tendsto_add_atTop_nat 1)
  have hc : Continuous p.F := by rw [← w.obj]; exact w.e.F_cont
  have hu : Tendsto (fun n => p.cost (p.T r) (p.d r) + budget n) atTop (𝓝 p.optimum) := by
    simpa only [add_zero,ho] using budget_zero.const_add (p.cost (p.T r) (p.d r))
  have he := le_of_tendsto_of_tendsto ((hc.tendsto r).comp hs) hu
    (.of_forall fun n => (compare w n _ _ ht).2)
  have heq : p.F r = p.optimum := le_antisymm he ((p.decoded r).2.2.trans (p.decoded r).2.1)
  have least (s) (hs : p.F s = p.optimum) : Before r s := by
    have hb : w.e.best s := by rw [Data.best,w.obj]; exact (p.best_iff s).mpr hs
    intro j
    obtain ⟨n,hn⟩ := (eventual_trunc hr j).exists
    rw [← rank_trunc r j,← hn,rank_trunc]
    exact (w.e.run n).property.2 s hb j
  exact ⟨heq,least,p.family.tests.lex_largest ((p.best_iff r).mpr heq)
    (fun s h => least s ((p.best_iff s).mp h))⟩

/-- All clauses of Conclusion, including right averages at every real
    input, prescribed rational inputs, and locally uniform receivers. -/
theorem certified (hp : p.enumerates) (w : b.Output) :
    ∃ r, Tendsto (Machine.run w.scores) atTop (𝓝 r) ∧
      Selection p (Machine.run w.scores) r ∧ (∀ s, p.F s = p.optimum → Before r s) ∧
      Conclusion p w.U w.d (fun n => Machine.lower n (w.scores n))
        (fun n => Machine.upper n (w.scores n)) (p.T r) (p.d r) := by
  obtain ⟨r,hr,hm,hj,ht,hg,hcost,hact⟩ := via_tables w
  have ho : p.cost (p.T r) (p.d r) = p.optimum :=
    le_antisymm (p.below_optimum hg) (cost_lower p.Kpos ht)
  obtain ⟨he,hl,hv⟩ := code w hr ht ho
  have hs : Tendsto (fun n => w.e.seq (n+1)) atTop (𝓝 r) := hr.comp (tendsto_add_atTop_nat 1)
  have hd := p.receiver_limit hs w.along.localH
  rw [show Machine.run w.scores = w.e.seq from funext (Machine.identical_selection w.rational_input)]
  rw [ho] at hcost
  refine ⟨r,hr,⟨hm,hj,he⟩,hl,?_,?_,?_,?_,ht,ho,hg,hact,?_,hd,hcost⟩
  · intro n
    obtain ⟨lo,up,_,wd⟩ := endpoints w n
    exact ⟨(w.finite n _).1,(w.finite n _).2,w.along.adm n,p.below_optimum lo,
      cost_lower p.Kpos (w.along.adm n),up,wd⟩
  · intro ε hε hb n
    obtain ⟨hn,hb'⟩ := stage_tolerance hε hb
    have en : n+1 = stageFor ε := Nat.sub_add_cancel hn
    have hu := (compare w n _ _ ht).1
    rw [ho,budget,en] at hu
    linarith
  · intro x
    have hrc := right_continuous p.Kpos (p.family.cont (profile r)) (p.signal_last r)
    refine Data.pointwise_formula (b := fun z => 3*|z|+p.growthCap)
      (p.strict_decoded r).monotone hrc (fun n => (w.along.adm n).sig)
      (p.signal_limit_ae hs w.along.signal w.along.localS volume) (by fun_prop) ?_ x
    intro n z
    rw [sub_eq_add_neg]
    have h := abs_add_le (w.U n z) (-z)
    rw [abs_neg] at h
    exact h.trans ((add_le_add (w.along.signal n z) le_rfl).trans_eq (by ring))
  · intro y
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    filter_upwards [hd |y| ε hε] with n hn
    rw [Real.dist_eq];exact hn _ le_rfl
  · intro x hx
    by_cases hmem : x ∈ range p.x
    · obtain ⟨j,rfl⟩ := hmem
      exact p.prescribed_limit hs j (hv j) (w.along.points j)
    have hcont : ContinuousAt (p.T r) x := by
      apply hx.resolve_right
      rintro ⟨v,rfl⟩
      rw [hp.2] at hmem
      exact hmem (mem_range_self v)
    exact p.limit_of_gap hs (fun n => w.along.signal n x) (w.along.localS x hmem)
      (p.unique_at_continuity hcont)

theorem direct_output {a : Oracle.Plant} (m : Oracle.Matches a p.orderedModel) : RealOutput p.orderedModel a m := by
  have h := certified p.exact_enumeration (Oracle.output m)
  rw [Oracle.program_scores] at h
  refine ⟨Oracle.laws m,?_,?_,h⟩
  · intro n
    have lo := (endpoints (Oracle.output m) n).1
    rw [Oracle.program_scores] at lo
    exact lo
  intro n
  have hn := ((Oracle.output m).selected_prefix n).1
  rw [Oracle.program_scores] at hn
  exact hn

/-- Same mathematical type as Wits.Gaussian.V14.theorem_3_1. -/
theorem theorem_3_1 (k σ : ℝ) (hk : 0 < k) (hs : 0 < σ)
    (f g : ℕ → ℚ) (hf : NameOf f k) (hg : NameOf g σ) :
    let p : Parameters := ⟨k,σ,hk,hs,RationalOrder.states⟩
    let m := Oracle.entered p (fun n => f (n+1)) (fun n => g (n+1)) (shift_name hf) (shift_name hg)
    RealOutput p _ m := by
  intro p m
  exact direct_output (p := p) m

open BitCost
/-- Same mathematical type as the first rational entry point. -/
theorem theorem_3_1_rational (k σ : ℚ) (hk : 0 < k) (hs : 0 < σ) :
    let p : Parameters := ⟨k,σ,by exact_mod_cast hk,by exact_mod_cast hs,RationalOrder.states⟩
    let w := Quad.outputQ p (k := k) (σ := σ) rfl rfl hs
    (∀ n x y, (Quad.firstLaw k hs n x:ℝ) = w.U n x ∧ (Quad.secondLaw k hs n y:ℝ) = w.d n y) ∧
    (∃ r, Tendsto (Quad.selectQ k hs) atTop (𝓝 r) ∧
      Selection p.orderedModel (Quad.selectQ k hs) r ∧
      (∀ t, p.orderedModel.F t = p.optimum → Before r t) ∧
      Conclusion p w.U w.d (Quad.lowerQ k hs) (Quad.upperQ k hs)
        (p.orderedModel.T r) (p.orderedModel.d r)) ∧
    StrictMono (Quad.sizeQ k hs) ∧ (∃ D, ∀ n, Quad.sizeQ k hs n ≤ D*(n+1)) ∧
    (∃ H T S C : ℕ, BitCost.Rates k hs H T S ∧ CountedScan k hs H T S ∧
      ∀ n, BitCost.through k hs H T S n ≤ 2^(C*(n+1)^2)) := by
  intro p w
  have h := certified p.exact_enumeration w
  have he : w.scores = Quad.inputs k hs := Quad.inputs_exact p (k := k) (σ := σ) rfl rfl hs
  rw [he] at h
  obtain ⟨H,T,S,rates'⟩ := BitCost.rates k hs
  obtain ⟨C,hC⟩ := BitCost.through_bound p (k := k) (σ := σ) rfl rfl hs H T S
  have hc := Quad.schedule_correct p (k := k) (σ := σ) rfl rfl hs
  exact ⟨Quad.read_laws p (k := k) (σ := σ) rfl rfl hs,h,hc.1,hc.2.2,
    H,T,S,C,rates',check_scan rates',hC⟩

end Wits.Gaussian.V14.Direct
