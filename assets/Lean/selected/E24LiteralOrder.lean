import E24LiteralPath
/-! The order of integration and the minimum in the printed definition
`J_D(s) = min_h ∫_D C_x^h(s(x)) f(x) dx`, with `C_x^h(v) = K(v-x)² + R_h(v)` and `R_h(v) = E_Z[(v-h(v+Z))²]`, `K = .04`.
* `estRisk`, `rowCost`: `R_h(v)` and `C_x^h(v)` as real integrals over the standard normal density.
* `rowCostE`, `printedCost`: the same with values in `[0,∞]`, so that nothing is hidden when `R_h(v)` is infinite.
* `Pieces.order`: `JD S = ∫_D C_x^{receiverD S}(S x) f(x) dx`.
* `Pieces.isLeast`: `JD S` is the least printed cost over all measurable receivers, attained at `receiverD S`. -/
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped ENNReal
noncomputable section
namespace Wits.Gaussian.V14.FiveNodes.Literal
open V13 V13.FixedPath V13.Flow
set_option maxHeartbeats 1000000
set_option autoImplicit false

/-- `R_h(v) = E_Z[(v-h(v+Z))²]`, as an integral over the standard normal density. -/
def estRisk (h : ℝ → ℝ) (v : ℝ) : ℝ := ∫ z, (v-h (v+z))^2*gaussianPDFReal 0 1 z

/-- `C_x^h(v) = .04 (v-x)² + R_h(v)`. -/
def rowCost (h : ℝ → ℝ) (x v : ℝ) : ℝ := 0.04*(v-x)^2+estRisk h v

/-- `C_x^h(v)` with values in `[0,∞]`. -/
def rowCostE (h : ℝ → ℝ) (x v : ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal (0.04*(v-x)^2)+∫⁻ z, ENNReal.ofReal ((v-h (v+z))^2*gaussianPDFReal 0 1 z)

/-- `∫_D C_x^h(S(x)) f(x) dx` with values in `[0,∞]`, for an arbitrary receiver `h`. -/
def printedCost (S h : ℝ → ℝ) : ℝ≥0∞ :=
  ∫⁻ x in Icc (-49.4:ℝ) 49.4, rowCostE h x (S x)*ENNReal.ofReal (gaussianPDFReal 0 25 x)

theorem onD_eq (g : ℝ → ℝ) : onD g = ∫ x in Ioc (-49.4:ℝ) 49.4, gaussianPDFReal 0 25 x*g x :=
  intervalIntegral.integral_of_le (by norm_num)

theorem printedCost_eq (S h : ℝ → ℝ) : printedCost S h =
    ∫⁻ x in Ioc (-49.4:ℝ) 49.4, rowCostE h x (S x)*ENNReal.ofReal (gaussianPDFReal 0 25 x) := by
  unfold printedCost
  rw [Measure.restrict_congr_set Ioc_ae_eq_Icc]

theorem pdf_shift (v z : ℝ) : gaussianPDFReal v 1 (v+z) = gaussianPDFReal 0 1 z := by
  simp only [gaussianPDFReal,add_sub_cancel_left,sub_zero]

variable {c : Fin 14 → ℝ} {s : Fin 13 → ℝ → ℝ} {S h : ℝ → ℝ}

theorem Pieces.integrableD (hS : Pieces c s S) {G : ℝ × ℝ → ℝ} (hG : Continuous G) :
    IntegrableOn (fun x => gaussianPDFReal 0 25 x*G (S x,x)) (Ioc (-49.4) 49.4) := by
  let a : ℕ → ℝ := fun n => if h : n < 14 then c ⟨n,h⟩ else 0
  have hh := IntervalIntegrable.trans_iterate (f:=fun x => gaussianPDFReal 0 25 x*G (S x,x))
    (μ:=volume) (a:=a) (n:=13) (fun k hk => by
      have hl : a k = c (⟨k,hk⟩ : Fin 13).castSucc := dif_pos (show k < 14 by omega)
      have hr : a (k+1) = c (⟨k,hk⟩ : Fin 13).succ := dif_pos (show k+1 < 14 by omega)
      rw [hl,hr,intervalIntegrable_iff_integrableOn_Ioc_of_le (hS.step _)]
      exact (hS.cell_integrable hG _).congr_fun (fun x hx => by
        simp only [sourcePdf_eq,hS.eq _ x hx]) measurableSet_Ioc)
  rw [show a 0 = -49.4 from hS.start,show a 13 = 49.4 from hS.stop] at hh
  exact (intervalIntegrable_iff_integrableOn_Ioc_of_le (by norm_num)).mp hh

/-- For a nonnegative continuous integrand the integral over `D` is the same in `[0,∞]`. -/
theorem Pieces.ofReal_onD (hS : Pieces c s S) {G : ℝ × ℝ → ℝ} (hG : Continuous G) (h₀ : ∀ p, 0 ≤ G p) :
    ENNReal.ofReal (onD (fun x => G (S x,x))) =
      ∫⁻ x in Ioc (-49.4:ℝ) 49.4, ENNReal.ofReal (gaussianPDFReal 0 25 x*G (S x,x)) := by
  rw [onD_eq]
  exact ofReal_integral_eq_lintegral_ofReal (hS.integrableD hG)
    (.of_forall fun x => mul_nonneg (gaussianPDFReal_nonneg _ _ _) (h₀ _))

theorem kernel_measurable (hm : Measurable S) :
    Measurable (fun p : ℝ × ℝ => gaussianPDFReal (S p.2) 1 p.1) := by
  simp only [←gauss_eq]
  exact gauss_cont.measurable.comp (measurable_fst.sub (hm.comp measurable_snd))

theorem receiverD_measurable (hm : Measurable S) : Measurable (receiverD S) := by
  have hf : Measurable (fun p : ℝ × ℝ => gaussianPDFReal 0 25 p.2) :=
    (measurable_gaussianPDFReal 0 25).comp measurable_snd
  have hk := kernel_measurable hm
  have h₁ : StronglyMeasurable (fun y => ∫ x in Ioc (-49.4:ℝ) 49.4,
      gaussianPDFReal 0 25 x*(S x*gaussianPDFReal (S x) 1 y)) :=
    StronglyMeasurable.integral_prod_right
      (f:=fun y x => gaussianPDFReal 0 25 x*(S x*gaussianPDFReal (S x) 1 y))
      (hf.mul ((hm.comp measurable_snd).mul hk)).stronglyMeasurable
  have h₂ : StronglyMeasurable (fun y => ∫ x in Ioc (-49.4:ℝ) 49.4,
      gaussianPDFReal 0 25 x*gaussianPDFReal (S x) 1 y) :=
    StronglyMeasurable.integral_prod_right
      (f:=fun y x => gaussianPDFReal 0 25 x*gaussianPDFReal (S x) 1 y) (hf.mul hk).stronglyMeasurable
  have he : receiverD S = fun y => (∫ x in Ioc (-49.4:ℝ) 49.4,
      gaussianPDFReal 0 25 x*(S x*gaussianPDFReal (S x) 1 y))/
        ∫ x in Ioc (-49.4:ℝ) 49.4, gaussianPDFReal 0 25 x*gaussianPDFReal (S x) 1 y :=
    funext fun y => by rw [receiverD,onD_eq,onD_eq]
  rw [he]
  exact h₁.measurable.div h₂.measurable

theorem error_measurable (hm : Measurable S) (hh : Measurable h) :
    Measurable (fun p : ℝ × ℝ => gaussianPDFReal 0 25 p.2*((S p.2-h p.1)^2*gaussianPDFReal (S p.2) 1 p.1)) :=
  ((measurable_gaussianPDFReal 0 25).comp measurable_snd).mul
    ((((hm.comp measurable_snd).sub (hh.comp measurable_fst)).pow_const 2).mul (kernel_measurable hm))

/-- Squared error at the observation `y` when the estimate is `h y`. -/
def errorAt (S h : ℝ → ℝ) (y : ℝ) : ℝ := onD (fun x => (S x-h y)^2*gaussianPDFReal (S x) 1 y)

theorem errorAt_nonneg (S h : ℝ → ℝ) (y : ℝ) : 0 ≤ errorAt S h y :=
  intervalIntegral.integral_nonneg (by norm_num) fun _ _ =>
    mul_nonneg (gaussianPDFReal_nonneg _ _ _) (mul_nonneg (sq_nonneg _) (gaussianPDFReal_nonneg _ _ _))

theorem errorAt_measurable (hm : Measurable S) (hh : Measurable h) : StronglyMeasurable (errorAt S h) := by
  have he : errorAt S h = fun y => ∫ x in Ioc (-49.4:ℝ) 49.4,
      gaussianPDFReal 0 25 x*((S x-h y)^2*gaussianPDFReal (S x) 1 y) := funext fun y => by rw [errorAt,onD_eq]
  rw [he]
  exact StronglyMeasurable.integral_prod_right
    (f:=fun y x => gaussianPDFReal 0 25 x*((S x-h y)^2*gaussianPDFReal (S x) 1 y))
    (error_measurable hm hh).stronglyMeasurable

/-- Tonelli and the translation `y = S x+z`. -/
theorem Pieces.exchange (hS : Pieces c s S) (hm : Measurable S) (hh : Measurable h) :
    ∫⁻ y, ENNReal.ofReal (errorAt S h y) = ∫⁻ x in Ioc (-49.4:ℝ) 49.4,
      (∫⁻ z, ENNReal.ofReal ((S x-h (S x+z))^2*gaussianPDFReal 0 1 z))*
        ENNReal.ofReal (gaussianPDFReal 0 25 x) := by
  have hg := gauss_cont
  have h₁ (y : ℝ) : ENNReal.ofReal (errorAt S h y) = ∫⁻ x in Ioc (-49.4:ℝ) 49.4,
      ENNReal.ofReal (gaussianPDFReal 0 25 x*((S x-h y)^2*gaussianPDFReal (S x) 1 y)) := by
    have hi := hS.ofReal_onD (G:=fun p => (p.1-h y)^2*gauss (y-p.1)) (by fun_prop) (fun p => by
      dsimp only
      rw [gauss_eq]
      exact mul_nonneg (sq_nonneg _) (gaussianPDFReal_nonneg _ _ _))
    simp only [gauss_eq] at hi
    exact hi
  rw [lintegral_congr h₁,lintegral_lintegral_swap (error_measurable hm hh).ennreal_ofReal.aemeasurable]
  refine lintegral_congr fun x => ?_
  rw [←lintegral_add_left_eq_self _ (S x),←lintegral_mul_const' _ _ ENNReal.ofReal_ne_top]
  refine lintegral_congr fun z => ?_
  rw [pdf_shift,mul_comm,ENNReal.ofReal_mul (mul_nonneg (sq_nonneg _) (gaussianPDFReal_nonneg _ _ _))]

/-- The printed cost of any measurable receiver, with the observation integrated last. -/
theorem Pieces.printed (hS : Pieces c s S) (hm : Measurable S) (hh : Measurable h) :
    printedCost S h = ENNReal.ofReal (onD (fun x => 0.04*(S x-x)^2))+
      ∫⁻ y, ENNReal.ofReal (errorAt S h y) := by
  have hf := (measurable_gaussianPDFReal 0 25).ennreal_ofReal
  rw [printedCost_eq,hS.exchange hm hh,
    hS.ofReal_onD (G:=fun p => 0.04*(p.1-p.2)^2) (by fun_prop) (fun p => by positivity)]
  simp only [rowCostE,add_mul]
  rw [lintegral_add_left]
  · congr 1
    refine lintegral_congr fun x => ?_
    rw [mul_comm (gaussianPDFReal 0 25 x),ENNReal.ofReal_mul (p:=0.04*(S x-x)^2) (by positivity)]
  · exact (((hm.sub measurable_id).pow_const 2).const_mul 0.04).ennreal_ofReal.mul hf

theorem Pieces.error_le (hS : Pieces c s S) (h : ℝ → ℝ) :
    ∫⁻ y, ENNReal.ofReal (errorAt S (receiverD S) y) ≤ ∫⁻ y, ENNReal.ofReal (errorAt S h y) :=
  lintegral_mono fun y => ENNReal.ofReal_le_ofReal (hS.receiver_optimal y (h y))

theorem Pieces.error_finite (hS : Pieces c s S) (hm : Measurable S) :
    ∫⁻ y, ENNReal.ofReal (errorAt S (receiverD S) y) ≠ ∞ := by
  refine ne_top_of_le_ne_top ?_ (hS.error_le (fun _ => 0))
  rw [hS.exchange hm measurable_const]
  have he (x : ℝ) : (∫⁻ z, ENNReal.ofReal ((S x-0)^2*gaussianPDFReal 0 1 z))*
      ENNReal.ofReal (gaussianPDFReal 0 25 x) = ENNReal.ofReal (gaussianPDFReal 0 25 x*S x^2) := by
    have h₁ (z : ℝ) : ENNReal.ofReal ((S x-0)^2*gaussianPDFReal 0 1 z) =
        ENNReal.ofReal (S x^2)*ENNReal.ofReal (gaussianPDFReal 0 1 z) := by
      rw [sub_zero,ENNReal.ofReal_mul (sq_nonneg _)]
    rw [lintegral_congr h₁,lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
      lintegral_gaussianPDFReal_eq_one 0 one_ne_zero,mul_one,←ENNReal.ofReal_mul (sq_nonneg _),mul_comm]
  rw [lintegral_congr he,←hS.ofReal_onD (G:=fun p => p.1^2) (by fun_prop) (fun p => sq_nonneg _)]
  exact ENNReal.ofReal_ne_top

/-- `J_D(S)` is the printed cost at the fitted receiver. -/
theorem Pieces.attained (hS : Pieces c s S) (hm : Measurable S) :
    printedCost S (receiverD S) = ENNReal.ofReal (JD S) := by
  have hr := receiverD_measurable hm
  have he : ENNReal.ofReal (∫ y, errorAt S (receiverD S) y) =
      ∫⁻ y, ENNReal.ofReal (errorAt S (receiverD S) y) := by
    rw [integral_eq_lintegral_of_nonneg_ae (.of_forall (errorAt_nonneg S _))
      (errorAt_measurable hm hr).aestronglyMeasurable,ENNReal.ofReal_toReal (hS.error_finite hm)]
  rw [hS.printed hm hr,←he,←ENNReal.ofReal_add]
  · rfl
  · exact intervalIntegral.integral_nonneg (by norm_num) fun _ _ =>
      mul_nonneg (gaussianPDFReal_nonneg _ _ _) (by positivity)
  · exact integral_nonneg (errorAt_nonneg S _)

theorem JD_nonneg (S : ℝ → ℝ) : 0 ≤ JD S :=
  add_nonneg (intervalIntegral.integral_nonneg (by norm_num) fun _ _ =>
    mul_nonneg (gaussianPDFReal_nonneg _ _ _) (by positivity)) (integral_nonneg (errorAt_nonneg S _))

/-- `J_D(S)` is the least element of the printed costs of all measurable receivers, in `[0,∞]`. -/
theorem Pieces.isLeast (hS : Pieces c s S) (hm : Measurable S) :
    IsLeast {q : ℝ≥0∞ | ∃ h : ℝ → ℝ, Measurable h ∧ q = printedCost S h} (ENNReal.ofReal (JD S)) := by
  refine ⟨⟨receiverD S,receiverD_measurable hm,(hS.attained hm).symm⟩,?_⟩
  rintro q ⟨h,hh,rfl⟩
  rw [←hS.attained hm,hS.printed hm (receiverD_measurable hm),hS.printed hm hh]
  exact add_le_add_left (hS.error_le h) _

theorem rowCost_toReal (hh : Measurable h) {x v : ℝ} (hf : rowCostE h x v ≠ ∞) :
    (rowCostE h x v).toReal = rowCost h x v := by
  have hm : Measurable (fun z => (v-h (v+z))^2*gaussianPDFReal 0 1 z) :=
    ((measurable_const.sub (hh.comp (measurable_const.add measurable_id))).pow_const 2).mul
      (measurable_gaussianPDFReal 0 1)
  have hp : 0 ≤ᵐ[volume] fun z => (v-h (v+z))^2*gaussianPDFReal 0 1 z :=
    .of_forall fun z => mul_nonneg (sq_nonneg _) (gaussianPDFReal_nonneg _ _ _)
  unfold rowCostE at hf ⊢
  rw [ENNReal.toReal_add (ENNReal.add_ne_top.mp hf).1 (ENNReal.add_ne_top.mp hf).2,
    ENNReal.toReal_ofReal (by positivity),rowCost,estRisk,
    integral_eq_lintegral_of_nonneg_ae hp hm.aestronglyMeasurable]

theorem rowCostE_measurable (hm : Measurable S) (hh : Measurable h) :
    Measurable (fun x => rowCostE h x (S x)) := by
  have h₁ : Measurable (fun p : ℝ × ℝ => ENNReal.ofReal ((S p.1-h (S p.1+p.2))^2*gaussianPDFReal 0 1 p.2)) :=
    ((((hm.comp measurable_fst).sub (hh.comp ((hm.comp measurable_fst).add measurable_snd))).pow_const 2).mul
      ((measurable_gaussianPDFReal 0 1).comp measurable_snd)).ennreal_ofReal
  exact (((hm.sub measurable_id).pow_const 2).const_mul 0.04).ennreal_ofReal.add h₁.lintegral_prod_right'

/-- When the printed cost is finite it is the real iterated integral `∫_D C_x^h(S x) f(x) dx`: the inner integral converges
for almost every `x` in `D` and the outer integrand is integrable. -/
theorem printedCost_real (hm : Measurable S) (hh : Measurable h) (hf : printedCost S h ≠ ∞) :
    (∀ᵐ x ∂volume.restrict (Icc (-49.4:ℝ) 49.4),
      Integrable (fun z => (S x-h (S x+z))^2*gaussianPDFReal 0 1 z)) ∧
    IntegrableOn (fun x => rowCost h x (S x)*gaussianPDFReal 0 25 x) (Icc (-49.4) 49.4) ∧
    (printedCost S h).toReal = ∫ x in (-49.4:ℝ)..49.4, rowCost h x (S x)*gaussianPDFReal 0 25 x := by
  have hG : Measurable (fun x => rowCostE h x (S x)*ENNReal.ofReal (gaussianPDFReal 0 25 x)) :=
    (rowCostE_measurable hm hh).mul (measurable_gaussianPDFReal 0 25).ennreal_ofReal
  have ha := ae_lt_top hG hf
  have hn (x : ℝ) (hx : rowCostE h x (S x)*ENNReal.ofReal (gaussianPDFReal 0 25 x) < ∞) :
      rowCostE h x (S x) ≠ ∞ := by
    intro ht
    have hp : ENNReal.ofReal (gaussianPDFReal 0 25 x) ≠ 0 :=
      (ENNReal.ofReal_pos.mpr (by rw [←sourcePdf_eq];exact sourcePdf_pos x)).ne'
    rw [ht,ENNReal.top_mul hp] at hx
    exact lt_irrefl _ hx
  have he : (fun x => (rowCostE h x (S x)*ENNReal.ofReal (gaussianPDFReal 0 25 x)).toReal) =ᵐ[
      volume.restrict (Icc (-49.4:ℝ) 49.4)] fun x => rowCost h x (S x)*gaussianPDFReal 0 25 x := by
    filter_upwards [ha] with x hx
    rw [ENNReal.toReal_mul,rowCost_toReal hh (hn x hx),ENNReal.toReal_ofReal (gaussianPDFReal_nonneg _ _ _)]
  refine ⟨?_,(integrable_toReal_of_lintegral_ne_top hG.aemeasurable hf).congr he,?_⟩
  · filter_upwards [ha] with x hx
    have hz := (ENNReal.add_ne_top.mp (hn x hx)).2
    have hq : Measurable (fun z => (S x-h (S x+z))^2*gaussianPDFReal 0 1 z) :=
      ((measurable_const.sub (hh.comp (measurable_const.add measurable_id))).pow_const 2).mul
        (measurable_gaussianPDFReal 0 1)
    refine ⟨hq.aestronglyMeasurable,?_⟩
    rw [hasFiniteIntegral_iff_ofReal (.of_forall fun z =>
      mul_nonneg (sq_nonneg _) (gaussianPDFReal_nonneg _ _ _))]
    exact hz.lt_top
  · rw [intervalIntegral.integral_of_le (by norm_num),←integral_Icc_eq_integral_Ioc,←integral_congr_ae he,
      integral_toReal hG.aemeasurable ha]
    rfl

/-- The exchanged form: the observation is integrated first, then the source. -/
theorem Pieces.order (hS : Pieces c s S) (hm : Measurable S) :
    JD S = ∫ x in (-49.4:ℝ)..49.4, rowCost (receiverD S) x (S x)*gaussianPDFReal 0 25 x := by
  have h := hS.attained hm
  rw [←(printedCost_real hm (receiverD_measurable hm) (h ▸ ENNReal.ofReal_ne_top)).2.2,h,
    ENNReal.toReal_ofReal (JD_nonneg S)]

/-- What is proved about a signal: `J_D(S) = min_h ∫_D C_x^h(S(x)) f(x) dx`. -/
structure PrintedMinimum (S : ℝ → ℝ) : Prop where
  /-- the fitted receiver is an admissible competitor -/
  receiver_measurable : Measurable (receiverD S)
  /-- value at the fitted receiver, source integrated last -/
  order : JD S = ∫ x in (-49.4:ℝ)..49.4,
    (0.04*(S x-x)^2+∫ z, (S x-receiverD S (S x+z))^2*gaussianPDFReal 0 1 z)*gaussianPDFReal 0 25 x
  /-- the same value in `[0,∞]`; the integrals in `order` therefore converge -/
  attained : printedCost S (receiverD S) = ENNReal.ofReal (JD S)
  /-- every measurable receiver, with no integrability assumption -/
  lower : ∀ h : ℝ → ℝ, Measurable h → ENNReal.ofReal (JD S) ≤ printedCost S h
  /-- every measurable receiver of finite cost, with real integrals -/
  lower_real : ∀ h : ℝ → ℝ, Measurable h → printedCost S h ≠ ∞ →
    (printedCost S h).toReal = (∫ x in (-49.4:ℝ)..49.4, rowCost h x (S x)*gaussianPDFReal 0 25 x) ∧
    JD S ≤ ∫ x in (-49.4:ℝ)..49.4, rowCost h x (S x)*gaussianPDFReal 0 25 x
  /-- the minimum over all measurable receivers -/
  least : IsLeast {q : ℝ≥0∞ | ∃ h : ℝ → ℝ, Measurable h ∧ q = printedCost S h} (ENNReal.ofReal (JD S))
  /-- the minimum as a real number, over the measurable receivers of finite cost -/
  least_real : IsLeast {r : ℝ | ∃ h : ℝ → ℝ, Measurable h ∧ printedCost S h ≠ ∞ ∧
    r = ∫ x in (-49.4:ℝ)..49.4, rowCost h x (S x)*gaussianPDFReal 0 25 x} (JD S)

theorem Pieces.minimum (hS : Pieces c s S) (hm : Measurable S) : PrintedMinimum S where
  receiver_measurable := receiverD_measurable hm
  order := hS.order hm
  attained := hS.attained hm
  lower h hh := (hS.isLeast hm).2 ⟨h,hh,rfl⟩
  lower_real h hh hf := by
    have he := (printedCost_real hm hh hf).2.2
    exact ⟨he,he ▸ (ENNReal.ofReal_le_iff_le_toReal hf).mp ((hS.isLeast hm).2 ⟨h,hh,rfl⟩)⟩
  least := hS.isLeast hm
  least_real := by
    refine ⟨⟨receiverD S,receiverD_measurable hm,hS.attained hm ▸ ENNReal.ofReal_ne_top,hS.order hm⟩,?_⟩
    rintro r ⟨h,hh,hf,rfl⟩
    rw [←(printedCost_real hm hh hf).2.2]
    exact (ENNReal.ofReal_le_iff_le_toReal hf).mp ((hS.isLeast hm).2 ⟨h,hh,rfl⟩)

theorem joined_measurable (hs : ∀ i, Measurable (s i)) : Measurable (joined c s) :=
  Finset.measurable_sum _ fun i _ => (hs i).indicator measurableSet_Ioc

variable {θ a : ℝ} {v : Fin 14 → ℝ} {T : ℝ → ℝ}

/-- Every admissible signal of Proposition `prop:innerproved`. -/
theorem admissible_minimum (ht : |θ-pinned| ≤ 0.000000035) (hv : ∀ i, |v i| ≤ 0.002)
    (h₀ : v 0 = 0) (h₁ : v 13 = 0) (h : Admissible θ v T) : PrintedMinimum T := by
  obtain ⟨L,hp⟩ := h.permitted
  exact (signal_pieces ht hv h₀ h₁ h.measurable hp).minimum h.measurable

/-- The signal `p_θ`. -/
theorem phase_minimum (ht : |θ-pinned| ≤ 0.004) : PrintedMinimum (phaseSignal θ) :=
  (phase_pieces ht).minimum (joined_measurable fun i => (profile_smooth θ i).continuous.measurable)

theorem moved_measurable (θ : ℝ) (v : Fin 14 → ℝ) (a : ℝ) : Measurable (movedSignal θ v a) :=
  joined_measurable fun i => ((profile_smooth θ i).continuous.add continuous_const).measurable

/-- The signals `u_a`, `0 ≤ a ≤ 1`. -/
theorem moved_minimum (ht : |θ-pinned| ≤ 0.000000035) (hv : ∀ i, |v i| ≤ 0.002)
    (h₀ : v 0 = 0) (h₁ : v 13 = 0) (ha : a ∈ Icc (0:ℝ) 1) : PrintedMinimum (movedSignal θ v a) :=
  (moved_pieces ht hv h₀ h₁ ha).minimum (moved_measurable θ v a)

/-- The signals `u_1+a(t-u_1)` on the comparison path. -/
theorem path_minimum (ht : |θ-pinned| ≤ 0.000000035) (hv : ∀ i, |v i| ≤ 0.002)
    (h₀ : v 0 = 0) (h₁ : v 13 = 0) (h : Admissible θ v T) (a : ℝ) :
    PrintedMinimum (fun x => movedSignal θ v 1 x+a*(T x-movedSignal θ v 1 x)) := by
  obtain ⟨L,hp⟩ := h.permitted
  have hu := moved_measurable θ v 1
  exact (path_pieces ht hv h₀ h₁ h.measurable hp a).minimum (hu.add ((h.measurable.sub hu).const_mul a))
end Wits.Gaussian.V14.FiveNodes.Literal
open Wits.Gaussian.V14.FiveNodes.Literal
#print PrintedMinimum
#check @admissible_minimum
#check @phase_minimum
#check @moved_minimum
#check @path_minimum
#print axioms Pieces.order
#print axioms Pieces.isLeast
#print axioms printedCost_real
#print axioms admissible_minimum
#print axioms phase_minimum
#print axioms moved_minimum
#print axioms path_minimum
