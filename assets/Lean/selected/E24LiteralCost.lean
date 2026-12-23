import V14InnerDone
/-! Literal form of Proposition `prop:innerproved` (E.24) and Corollary `cor:innerdebit` (E.25).
* `EssDiam`: essential diameter, for almost every pair under the product measure; it is equivalent to the existence of a centre.
* `JD`: the cost restricted to D = [-49.4,49.4] with the original N(0,25) density and the receiver fitted on D only.
* `phaseSignal`, `movedSignal`: the piecewise polynomial signals p_θ and u_a as single functions on D.
All bounds are transferred from `E24_closed` and `E25_closed`; there is no new numerical computation. -/
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.FiveNodes.Literal
open V13 V13.FixedPath V13.Flow
set_option maxHeartbeats 2400000
set_option maxRecDepth 12000
set_option autoImplicit false

/-! ### Essential diameter and centres -/

/-- Essential diameter at most `d` for `μ`: the bound holds for almost every pair under the product measure. -/
def EssDiam (μ : Measure ℝ) (T : ℝ → ℝ) (d : ℝ) : Prop := ∀ᵐ p ∂μ.prod μ, |T p.1-T p.2| ≤ d

theorem EssDiam.centre {μ : Measure ℝ} [SFinite μ] {T : ℝ → ℝ} {d : ℝ} (h : EssDiam μ T d) :
    ∃ L, ∀ᵐ x ∂μ, |T x-L| ≤ d/2 := by
  have h' : ∀ᵐ x ∂μ, ∀ᵐ y ∂μ, |T x-T y| ≤ d := Measure.ae_ae_of_ae_prod h
  rcases eq_or_neBot (ae μ) with hz|hn
  · exact ⟨0,by rw [Filter.Eventually,hz];exact mem_bot⟩
  obtain ⟨x₀,h₀⟩ := h'.exists
  let E : Set ℝ := {t | ∀ᵐ x ∂μ, t ≤ T x}
  have hl : T x₀-d ∈ E := h₀.mono fun y hy => by linarith only [(abs_le.mp hy).2]
  have hb : BddAbove E := by
    refine ⟨T x₀+d,fun t ht => ?_⟩
    obtain ⟨y,hy,hy'⟩ := (Eventually.and (show ∀ᵐ x ∂μ, t ≤ T x from ht) h₀).exists
    linarith only [hy,(abs_le.mp hy').1]
  have hlow : ∀ᵐ x ∂μ, sSup E ≤ T x := by
    have hall (n : ℕ) : ∀ᵐ x ∂μ, sSup E-1/((n:ℝ)+1) ≤ T x := by
      obtain ⟨t,ht,hh⟩ := exists_lt_of_lt_csSup ⟨_,hl⟩
        (show sSup E-1/((n:ℝ)+1) < sSup E from sub_lt_self _ Nat.one_div_pos_of_nat)
      exact Eventually.mono ht fun x hx => hh.le.trans hx
    filter_upwards [ae_all_iff.mpr hall] with x hx
    have ht : Tendsto (fun n : ℕ => sSup E-1/((n:ℝ)+1)) atTop (𝓝 (sSup E)) := by
      simpa using (tendsto_const_nhds (x:=sSup E)).sub tendsto_one_div_add_atTop_nhds_zero_nat
    exact le_of_tendsto' ht hx
  refine ⟨sSup E+d/2,?_⟩
  filter_upwards [hlow,h'] with x hx hy
  have hu : T x-d ≤ sSup E :=
    le_csSup hb (show ∀ᵐ y ∂μ, T x-d ≤ T y from hy.mono fun y hh => by linarith only [(abs_le.mp hh).2])
  rw [abs_le]
  constructor <;> linarith only [hx,hu]

theorem essDiam_iff {μ : Measure ℝ} [SFinite μ] {T : ℝ → ℝ} {d : ℝ} :
    EssDiam μ T d ↔ ∃ L, ∀ᵐ x ∂μ, |T x-L| ≤ d/2 := by
  refine ⟨EssDiam.centre,fun ⟨L,h⟩ => ?_⟩
  have h₁ : ∀ᵐ p ∂μ.prod μ, |T p.1-L| ≤ d/2 := Measure.quasiMeasurePreserving_fst.ae h
  have h₂ : ∀ᵐ p ∂μ.prod μ, |T p.2-L| ≤ d/2 := Measure.quasiMeasurePreserving_snd.ae h
  filter_upwards [h₁,h₂] with p hp hq
  rw [abs_le] at hp hq ⊢
  constructor <;> linarith only [hp.1,hp.2,hq.1,hq.2]

/-! ### The literal hypothesis on the signal -/

/-- Lebesgue measure on the displaced cell `I_i(1) = [c_i+v_i, c_{i+1}+v_{i+1}]`. -/
def cellVol (θ : ℝ) (v : Fin 14 → ℝ) (i : Fin 13) : Measure ℝ :=
  volume.restrict (Icc (phaseCut θ i.castSucc+v i.castSucc) (phaseCut θ i.succ+v i.succ))

/-- The hypotheses on `t` in the proposition: measurable, essential diameter at most `.66` on every displaced cell, and
`|t-A_i| ≤ .45` almost everywhere, where on the two terminal cells only the inward inequality is required. -/
structure Admissible (θ : ℝ) (v : Fin 14 → ℝ) (T : ℝ → ℝ) : Prop where
  measurable : Measurable T
  diameter : ∀ i, EssDiam (cellVol θ v i) T 0.66
  interior : ∀ i, i ≠ 0 → i ≠ 12 → ∀ᵐ x ∂cellVol θ v i, |T x-phaseCenter θ i| ≤ 0.45
  first : ∀ᵐ x ∂cellVol θ v 0, T x ≤ phaseCenter θ 0+0.45
  last : ∀ᵐ x ∂cellVol θ v 12, phaseCenter θ 12-0.45 ≤ T x

theorem cellVol_eq (θ : ℝ) (v : Fin 14 → ℝ) (i : Fin 13) :
    cellVol θ v i = volume.restrict (switchSet θ v i) := Measure.restrict_congr_set Ioc_ae_eq_Icc.symm

theorem Admissible.permitted {θ : ℝ} {v : Fin 14 → ℝ} {T : ℝ → ℝ} (h : Admissible θ v T) :
    ∃ L, permitted θ v T L := by
  have hc (i : Fin 13) : ∃ L, ∀ᵐ x ∂cellVol θ v i, |T x-L| ≤ 0.33 := by
    haveI : SFinite (cellVol θ v i) := by unfold cellVol;infer_instance
    obtain ⟨L,hL⟩ := (h.diameter i).centre
    exact ⟨L,hL.mono fun x hx => hx.trans (by norm_num)⟩
  choose L hL using hc
  refine ⟨L,fun i => ?_⟩
  rw [←cellVol_eq]
  have hal : ∀ᵐ x ∂cellVol θ v i, allowed (phaseCenter θ) i (T x) := by
    by_cases h₀ : i = 0
    · subst h₀
      exact h.first.mono fun x hx => ⟨fun hh => absurd rfl hh,fun _ => hx⟩
    by_cases h₁ : i = 12
    · subst h₁
      exact h.last.mono fun x hx => ⟨fun _ => hx,fun hh => absurd rfl hh⟩
    exact (h.interior i h₀ h₁).mono fun x hx =>
      ⟨fun _ => by linarith only [(abs_le.mp hx).1],fun _ => by linarith only [(abs_le.mp hx).2]⟩
  filter_upwards [hL i,hal] with x hx hy
  exact ⟨hx,hy⟩

/-- The literal hypothesis is equivalent to the one of the compiled theorems. -/
theorem admissible_iff {θ : ℝ} {v : Fin 14 → ℝ} {T : ℝ → ℝ} :
    Admissible θ v T ↔ Measurable T ∧ ∃ L, FixedPath.permitted θ v T L := by
  refine ⟨fun h => ⟨h.measurable,h.permitted⟩,fun ⟨hm,L,h⟩ => ?_⟩
  have h' (i : Fin 13) : ∀ᵐ x ∂cellVol θ v i, |T x-L i| ≤ 0.33 ∧ allowed (phaseCenter θ) i (T x) := by
    rw [cellVol_eq];exact h i
  refine ⟨hm,fun i => ?_,fun i h₀ h₁ => ?_,?_,?_⟩
  · haveI : SFinite (cellVol θ v i) := by unfold cellVol;infer_instance
    exact essDiam_iff.mpr ⟨L i,(h' i).mono fun x hx => hx.1.trans (by norm_num)⟩
  · refine (h' i).mono fun x hx => ?_
    have h₂ := hx.2.1 h₀
    have h₃ := hx.2.2 h₁
    rw [abs_le]
    constructor <;> linarith only [h₂,h₃]
  · exact (h' 0).mono fun x hx => hx.2.2 (by decide)
  · exact (h' 12).mono fun x hx => hx.2.1 (by decide)

/-! ### The restricted cost -/

/-- Integral over `D = [-49.4,49.4]` against the original `N(0,25)` density (no renormalization). -/
def onD (g : ℝ → ℝ) : ℝ := ∫ x in (-49.4:ℝ)..49.4, gaussianPDFReal 0 25 x*g x

/-- The receiver fitted using only `D`. -/
def receiverD (T : ℝ → ℝ) (y : ℝ) : ℝ :=
  onD (fun x => T x*gaussianPDFReal (T x) 1 y)/onD (fun x => gaussianPDFReal (T x) 1 y)

/-- `J_D(T)`: control effort plus squared error of the receiver fitted on `D`. -/
def JD (T : ℝ → ℝ) : ℝ :=
  onD (fun x => 0.04*(T x-x)^2)+∫ y, onD (fun x => (T x-receiverD T y)^2*gaussianPDFReal (T x) 1 y)

theorem sourcePdf_eq (x : ℝ) : sourcePdf x = gaussianPDFReal 0 25 x := by
  have hs : Real.sqrt (2*Real.pi*((25:NNReal):ℝ)) = Real.sqrt (2*Real.pi)*5 := by
    rw [Real.sqrt_mul (by positivity)]
    congr 1
    rw [show ((25:NNReal):ℝ) = 5^2 by norm_num]
    exact Real.sqrt_sq (by norm_num)
  have he : -(x-0)^2/(2*((25:NNReal):ℝ)) = -(x^2/50) := by
    rw [show ((25:NNReal):ℝ) = 25 by norm_num]
    ring
  rw [gaussianPDFReal,hs,he,sourcePdf,sourceShape,unitFactor,mul_inv,div_eq_mul_inv]

/-- Sum of the integrals over the cells of a partition. -/
def cells (c : Fin 14 → ℝ) (g : Fin 13 → ℝ → ℝ) : ℝ :=
  ∑ i, ∫ x in c i.castSucc..c i.succ, sourcePdf x*g i x
def cellReceiver (c : Fin 14 → ℝ) (s : Fin 13 → ℝ → ℝ) (y : ℝ) : ℝ :=
  cells c (fun i x => s i x*gauss (y-s i x))/cells c (fun i x => gauss (y-s i x))
def cellCost (c : Fin 14 → ℝ) (s : Fin 13 → ℝ → ℝ) : ℝ :=
  cells c (fun i x => 0.04*(s i x-x)^2)+
    ∫ y, cells c (fun i x => (s i x-cellReceiver c s y)^2*gauss (y-s i x))

/-- The function `S` on `D` is given by the bounded measurable branches `s i` on the cells of the increasing partition `c`. -/
structure Pieces (c : Fin 14 → ℝ) (s : Fin 13 → ℝ → ℝ) (S : ℝ → ℝ) : Prop where
  start : c 0 = -49.4
  stop : c 13 = 49.4
  step : ∀ i : Fin 13, c i.castSucc ≤ c i.succ
  eq : ∀ i : Fin 13, ∀ x ∈ Ioc (c i.castSucc) (c i.succ), S x = s i x
  meas : ∀ i : Fin 13, AEStronglyMeasurable (s i) (volume.restrict (Ioc (c i.castSucc) (c i.succ)))
  bound : ∀ i : Fin 13, ∃ M, ∀ᵐ x ∂volume.restrict (Ioc (c i.castSucc) (c i.succ)), |s i x| ≤ M

theorem split_cells {c : Fin 14 → ℝ} (h₀ : c 0 = -49.4) (h₁ : c 13 = 49.4) {F : ℝ → ℝ}
    (hF : ∀ i : Fin 13, IntervalIntegrable F volume (c i.castSucc) (c i.succ)) :
    (∫ x in (-49.4:ℝ)..49.4, F x) = ∑ i : Fin 13, ∫ x in c i.castSucc..c i.succ, F x := by
  let a : ℕ → ℝ := fun n => if h : n < 14 then c ⟨n,h⟩ else 0
  have hl (i : Fin 13) : a i.val = c i.castSucc := dif_pos (show i.val < 14 by omega)
  have hr (i : Fin 13) : a (i.val+1) = c i.succ := dif_pos (show i.val+1 < 14 by omega)
  have hi : ∀ k < 13, IntervalIntegrable F volume (a k) (a (k+1)) := by
    intro k hk
    have hh := hF ⟨k,hk⟩
    rwa [←hl,←hr] at hh
  have hs := intervalIntegral.sum_integral_adjacent_intervals hi
  rw [show a 0 = -49.4 from h₀,show a 13 = 49.4 from h₁,Finset.sum_range] at hs
  rw [←hs]
  exact Finset.sum_congr rfl fun i _ => by rw [hl,hr]

variable {c : Fin 14 → ℝ} {s : Fin 13 → ℝ → ℝ} {S : ℝ → ℝ}

theorem Pieces.cell_integrable (h : Pieces c s S) {G : ℝ × ℝ → ℝ} (hG : Continuous G) (i : Fin 13) :
    IntegrableOn (fun x => sourcePdf x*G (s i x,x)) (Ioc (c i.castSucc) (c i.succ)) := by
  obtain ⟨M,hM⟩ := h.bound i
  have hk : Continuous (fun p : ℝ × ℝ => sourcePdf p.2*G p) := (sourcePdf_cont.comp continuous_snd).mul hG
  obtain ⟨B,hB⟩ := (isCompact_Icc.prod isCompact_Icc :
    IsCompact (Icc (-M) M ×ˢ Icc (c i.castSucc) (c i.succ))).exists_bound_of_continuousOn hk.continuousOn
  have hp : AEStronglyMeasurable (fun x => (s i x,x)) (volume.restrict (Ioc (c i.castSucc) (c i.succ))) :=
    (h.meas i).prodMk aestronglyMeasurable_id
  have hq : AEStronglyMeasurable (fun x => sourcePdf x*G (s i x,x))
      (volume.restrict (Ioc (c i.castSucc) (c i.succ))) := by
    simpa only [Function.comp_def] using hk.comp_aestronglyMeasurable hp
  have hc : Integrable (fun _ : ℝ => B) (volume.restrict (Ioc (c i.castSucc) (c i.succ))) := integrable_const B
  refine Integrable.mono' hc hq ?_
  filter_upwards [hM,ae_restrict_mem (measurableSet_Ioc (a:=c i.castSucc) (b:=c i.succ))] with x hx hx'
  exact hB (s i x,x) (mk_mem_prod (abs_le.mp hx) (Ioc_subset_Icc_self hx'))

theorem Pieces.integral (h : Pieces c s S) {G : ℝ × ℝ → ℝ} (hG : Continuous G) :
    onD (fun x => G (S x,x)) = cells c (fun i x => G (s i x,x)) := by
  have he (i : Fin 13) : ∀ x ∈ Ioc (c i.castSucc) (c i.succ),
      sourcePdf x*G (s i x,x) = gaussianPDFReal 0 25 x*G (S x,x) := fun x hx => by
    rw [sourcePdf_eq,h.eq i x hx]
  unfold onD cells
  rw [split_cells h.start h.stop]
  · refine Finset.sum_congr rfl fun i _ => ?_
    rw [intervalIntegral.integral_of_le (h.step i),intervalIntegral.integral_of_le (h.step i)]
    exact setIntegral_congr_fun measurableSet_Ioc fun x hx => (he i x hx).symm
  · intro i
    rw [intervalIntegrable_iff_integrableOn_Ioc_of_le (h.step i)]
    exact (h.cell_integrable hG i).congr_fun (he i) measurableSet_Ioc

theorem gauss_cont : Continuous gauss := by unfold gauss;fun_prop

theorem Pieces.receiver (h : Pieces c s S) (y : ℝ) : receiverD S y = cellReceiver c s y := by
  have hg := gauss_cont
  have h₁ := h.integral (G:=fun p => p.1*gauss (y-p.1)) (by fun_prop)
  have h₂ := h.integral (G:=fun p => gauss (y-p.1)) (by fun_prop)
  simp only [receiverD,cellReceiver,←gauss_eq]
  exact congrArg₂ (·/·) h₁ h₂

theorem Pieces.cost (h : Pieces c s S) : JD S = cellCost c s := by
  have hg := gauss_cont
  unfold JD cellCost
  congr 1
  · exact h.integral (G:=fun p => 0.04*(p.1-p.2)^2) (by fun_prop)
  · refine integral_congr_ae (.of_forall fun y => ?_)
    simp only [h.receiver y,←gauss_eq]
    exact h.integral (G:=fun p => (p.1-cellReceiver c s y)^2*gauss (y-p.1)) (by fun_prop)

/-- The fitted receiver minimizes the squared error at every observation, over all real estimates. -/
theorem Pieces.receiver_optimal (h : Pieces c s S) (y r : ℝ) :
    onD (fun x => (S x-receiverD S y)^2*gaussianPDFReal (S x) 1 y) ≤
      onD (fun x => (S x-r)^2*gaussianPDFReal (S x) 1 y) := by
  have hg := gauss_cont
  have hi {G : ℝ × ℝ → ℝ} (hG : Continuous G) :
      IntervalIntegrable (fun x => gaussianPDFReal 0 25 x*G (S x,x)) volume (-49.4) 49.4 := by
    let a : ℕ → ℝ := fun n => if h : n < 14 then c ⟨n,h⟩ else 0
    have hh := IntervalIntegrable.trans_iterate (f:=fun x => gaussianPDFReal 0 25 x*G (S x,x))
      (μ:=volume) (a:=a) (n:=13) (fun k hk => by
        have hl : a k = c (⟨k,hk⟩ : Fin 13).castSucc := dif_pos (show k < 14 by omega)
        have hr : a (k+1) = c (⟨k,hk⟩ : Fin 13).succ := dif_pos (show k+1 < 14 by omega)
        rw [hl,hr,intervalIntegrable_iff_integrableOn_Ioc_of_le (h.step _)]
        exact (h.cell_integrable hG _).congr_fun (fun x hx => by
          simp only [sourcePdf_eq,h.eq _ x hx]) measurableSet_Ioc)
    rwa [show a 0 = -49.4 from h.start,show a 13 = 49.4 from h.stop] at hh
  have h₀ := hi (G:=fun p => gauss (y-p.1)) (by fun_prop)
  have h₁ := hi (G:=fun p => p.1*gauss (y-p.1)) (by fun_prop)
  have h₂ := hi (G:=fun p => p.1^2*gauss (y-p.1)) (by fun_prop)
  have hq (q : ℝ) : onD (fun x => (S x-q)^2*gauss (y-S x)) =
      onD (fun x => S x^2*gauss (y-S x))-2*q*onD (fun x => S x*gauss (y-S x))+
        q^2*onD (fun x => gauss (y-S x)) := by
    unfold onD
    rw [←intervalIntegral.integral_const_mul,←intervalIntegral.integral_const_mul,
      ←intervalIntegral.integral_sub h₂ (h₁.const_mul _),
      ←intervalIntegral.integral_add (h₂.sub (h₁.const_mul _)) (h₀.const_mul _)]
    exact intervalIntegral.integral_congr fun x _ => by ring
  have hp : 0 < onD (fun x => gauss (y-S x)) := by
    refine intervalIntegral.intervalIntegral_pos_of_pos h₀ (fun x => ?_) (by norm_num)
    rw [←sourcePdf_eq]
    exact mul_pos (sourcePdf_pos x) (mul_pos norm_pos (Real.exp_pos _))
  simp only [receiverD,←gauss_eq]
  rw [hq,hq]
  set m₁ := onD (fun x => S x*gauss (y-S x))
  set m₀ := onD (fun x => gauss (y-S x))
  have hm : m₁ = m₁/m₀*m₀ := (div_mul_cancel₀ _ hp.ne').symm
  set q := m₁/m₀
  rw [hm]
  linarith only [mul_nonneg (sq_nonneg (r-q)) hp.le,
    show (r-q)^2*m₀ = r^2*m₀-2*r*(q*m₀)+q^2*m₀ by ring]

/-- `J_D(S)` is at most the cost with any receiver `h` of integrable squared error. -/
theorem Pieces.le_receiver (h : Pieces c s S) (g : ℝ → ℝ)
    (hg : Integrable (fun y => onD (fun x => (S x-g y)^2*gaussianPDFReal (S x) 1 y))) :
    JD S ≤ onD (fun x => 0.04*(S x-x)^2)+
      ∫ y, onD (fun x => (S x-g y)^2*gaussianPDFReal (S x) 1 y) := by
  refine add_le_add_left (integral_mono_of_nonneg (.of_forall fun y => ?_) hg
    (.of_forall fun y => h.receiver_optimal y (g y))) _
  exact intervalIntegral.integral_nonneg (by norm_num) fun x _ =>
    mul_nonneg (gaussianPDFReal_nonneg _ _ _) (mul_nonneg (sq_nonneg _) (gaussianPDFReal_nonneg _ _ _))
end Wits.Gaussian.V14.FiveNodes.Literal
