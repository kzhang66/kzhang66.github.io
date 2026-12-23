import E24LiteralPath
/-! E.24 and E.25 in the printed form: `J_D`, the signals p_θ and u_a on D, V, W and the essential-diameter hypothesis. -/
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.FiveNodes.Literal
open V13 V13.FixedPath V13.Flow
set_option maxHeartbeats 2400000
set_option maxRecDepth 12000
set_option autoImplicit false
variable {θ a : ℝ} {v c : Fin 14 → ℝ} {T : ℝ → ℝ} {L : Fin 13 → ℝ} {s : Fin 13 → ℝ → ℝ}

/-! ### The two norms -/

/-- `V`, with `V² = ∑ f(c_k) v_k²` over the free cuts `k ≠ 0,7,13`. -/
def V (θ : ℝ) (v : Fin 14 → ℝ) : ℝ :=
  Real.sqrt (∑ k ∈ Finset.univ.filter (fun k : Fin 14 => k ≠ 0 ∧ k ≠ 7 ∧ k ≠ 13),
    gaussianPDFReal 0 25 (phaseCut θ k)*v k^2)

/-- `W`, with `W² = ∫_D (t-u_1)² f`. -/
def W (θ : ℝ) (v : Fin 14 → ℝ) (T : ℝ → ℝ) : ℝ :=
  Real.sqrt (onD (fun x => (T x-movedSignal θ v 1 x)^2))

theorem V_sq (θ : ℝ) (v : Fin 14 → ℝ) :
    V θ v^2 = ∑ k ∈ Finset.univ.filter (fun k : Fin 14 => k ≠ 0 ∧ k ≠ 7 ∧ k ≠ 13),
      gaussianPDFReal 0 25 (phaseCut θ k)*v k^2 :=
  Real.sq_sqrt (Finset.sum_nonneg fun _ _ => mul_nonneg (gaussianPDFReal_nonneg _ _ _) (sq_nonneg _))

theorem W_sq (θ : ℝ) (v : Fin 14 → ℝ) (T : ℝ → ℝ) :
    W θ v T^2 = onD (fun x => (T x-movedSignal θ v 1 x)^2) :=
  Real.sq_sqrt (intervalIntegral.integral_nonneg (by norm_num) fun _ _ =>
    mul_nonneg (gaussianPDFReal_nonneg _ _ _) (sq_nonneg _))

theorem actualV_eq (h₀ : v 0 = 0) (h₇ : v 7 = 0) (h₁ : v 13 = 0) : actualV θ v = V θ v := by
  have hs : (∑ k ∈ Finset.univ.filter (fun k : Fin 14 => k ≠ 0 ∧ k ≠ 7 ∧ k ≠ 13),
      gaussianPDFReal 0 25 (phaseCut θ k)*v k^2) = ∑ k : Fin 14, gaussianPDFReal 0 25 (phaseCut θ k)*v k^2 := by
    refine Finset.sum_subset (Finset.filter_subset _ _) fun k _ hk => ?_
    have hz : v k = 0 := by
      by_contra hn
      exact hk (Finset.mem_filter.mpr ⟨Finset.mem_univ k,fun h => hn (h ▸ h₀),fun h => hn (h ▸ h₇),fun h => hn (h ▸ h₁)⟩)
    rw [hz];ring
  unfold actualV V
  rw [hs,Fin.sum_univ_castSucc,Fin.sum_univ_succ]
  congr 1
  rw [show v (Fin.last 13) = 0 from h₁,show v (Fin.castSucc (0:Fin 13)) = 0 from h₀]
  simp only [velSq,switchWeight,left,cut,trialCells,zero_mul,add_zero,sourcePdf_eq,ne_eq,
    OfNat.ofNat_ne_zero,not_false_eq_true,zero_pow,mul_zero,zero_add]

theorem actualW_eq (ht : |θ-pinned| ≤ 0.000000035) (hv : ∀ i, |v i| ≤ 0.002)
    (h₀ : v 0 = 0) (h₁ : v 13 = 0) (hm : Measurable T) (hp : permitted θ v T L) :
    actualW θ v T = W θ v T := by
  have hi := test_labels ht hv (path_data ht hv hm hp).1 (F:=fun p => p.2^2) (by fun_prop)
  change travelSq θ v T = whole θ v (fun i x => (T x-raised θ v i x)^2) at hi
  have hd := (path_pieces ht hv h₀ h₁ hm hp 1)
  have hu := moved_pieces ht hv h₀ h₁ (right_mem_Icc.mpr zero_le_one)
  -- the difference `t-u_1` is itself bounded on every cell
  have hq : Pieces (displaced θ v) (fun i x => T x-raised θ v i x) (fun x => T x-movedSignal θ v 1 x) :=
    { start := hd.start
      stop := hd.stop
      step := hd.step
      eq := fun i x hx => by
        have h := hu.eq i x (by simpa only [one_mul] using hx)
        rw [h,raised,one_mul]
      meas := fun i => (hm.sub (real_continuous θ v i).measurable).aestronglyMeasurable
      bound := fun i => by
        obtain ⟨M,hM⟩ := (signal_pieces ht hv h₀ h₁ hm hp).bound i
        obtain ⟨N,hN⟩ := (isCompact_Icc (a:=displaced θ v i.castSucc)
          (b:=displaced θ v i.succ)).exists_bound_of_continuousOn (real_continuous θ v i).continuousOn
        refine ⟨M+N,?_⟩
        filter_upwards [hM,ae_restrict_mem measurableSet_Ioc] with x hx hx'
        exact (abs_sub _ _).trans (add_le_add hx (hN x (Ioc_subset_Icc_self hx'))) }
  have hh := hq.integral (G:=fun p => p.1^2) (by fun_prop)
  unfold actualW W
  rw [hi]
  exact congrArg Real.sqrt hh.symm

/-! ### The printed statements -/

/-- Proposition `prop:innerproved` with `η = 1.34e-15`, `ζ = .18e-15`, `j(θ) = J_D(p_θ)`, `L(a) = J_D(u_a)` and
`F(a) = J_D(u_1+a(t-u_1))`. -/
theorem E24_literal (ht : |θ-pinned| ≤ 0.000000035) (hv : ∀ i, |v i| ≤ 0.002)
    (h₀ : v 0 = 0) (h₇ : v 7 = 0) (h₁ : v 13 = 0) (h : Admissible θ v T) :
    (DifferentiableAt ℝ coreCost pinned ∧ |deriv coreCost pinned| ≤ 5/10^18) ∧
    (DifferentiableAt ℝ coreCost θ ∧ DifferentiableAt ℝ (deriv coreCost) θ ∧
      2/10^7 ≤ deriv (deriv coreCost) θ) ∧
    0.042*V θ v^2-(13.3*(1.34/10^15)+1.04*(0.18/10^15))*V θ v ≤
      JD (movedSignal θ v 1)-JD (movedSignal θ v 0) ∧
    -(5*(1.34/10^15)+0.043*V θ v)*W θ v T ≤
      deriv (fun a => JD (fun x => movedSignal θ v 1 x+a*(T x-movedSignal θ v 1 x))) 0 ∧
    ∀ a ∈ Icc (0:ℝ) 1,
      DifferentiableAt ℝ (fun a => JD (fun x => movedSignal θ v 1 x+a*(T x-movedSignal θ v 1 x))) a ∧
      DifferentiableAt ℝ (deriv (fun a => JD (fun x => movedSignal θ v 1 x+a*(T x-movedSignal θ v 1 x)))) a ∧
      0.08*W θ v T^2 ≤
        deriv (deriv (fun a => JD (fun x => movedSignal θ v 1 x+a*(T x-movedSignal θ v 1 x)))) a := by
  obtain ⟨L,hp⟩ := h.permitted
  obtain ⟨e₁,e₂,e₃,e₄,e₅⟩ := E24_closed ht hv h₀ h₇ h₁ h.measurable hp
  rw [physicalF_eq ht hv h₀ h₁ h.measurable hp,actualW_eq ht hv h₀ h₁ h.measurable hp] at e₄ e₅
  rw [actualV_eq h₀ h₇ h₁] at e₃ e₄
  rw [actualL_eq ht hv h₀ h₁ (right_mem_Icc.mpr zero_le_one),
    actualL_eq ht hv h₀ h₁ (left_mem_Icc.mpr zero_le_one)] at e₃
  obtain ⟨p₁,_,p₃,_⟩ := coreCost_smooth (θ:=pinned) (by norm_num)
  obtain ⟨q₁,q₂,_,q₄⟩ := coreCost_smooth (ht.trans_lt (by norm_num))
  exact ⟨⟨p₁,p₃.symm ▸ e₁⟩,⟨q₁,q₂,q₄.symm ▸ e₂⟩,e₃,e₄,e₅⟩

/-- `L(0) = j(θ)` and `F(0) = L(1)`, `F(1) = J_D(t)`: the comparison path of the proposition joins `p_θ` to `t`. -/
theorem path_ends (θ : ℝ) (v : Fin 14 → ℝ) (T : ℝ → ℝ) :
    JD (movedSignal θ v 0) = coreCost θ ∧
    JD (fun x => movedSignal θ v 1 x+0*(T x-movedSignal θ v 1 x)) = JD (movedSignal θ v 1) ∧
    JD (fun x => movedSignal θ v 1 x+1*(T x-movedSignal θ v 1 x)) = JD T := by
  refine ⟨?_,?_,?_⟩
  · simp only [coreCost,movedSignal,phaseSignal,zero_mul,add_zero]
  · simp only [zero_mul,add_zero]
  · simp only [one_mul,add_sub_cancel]

/-- Corollary `cor:innerdebit`: `J_D(t) ≥ j(d)-2.782e-27`, and the sharper compiled bound. -/
theorem E25_literal (ht : |θ-pinned| ≤ 0.000000035) (hv : ∀ i, |v i| ≤ 0.002)
    (h₀ : v 0 = 0) (h₇ : v 7 = 0) (h₁ : v 13 = 0) (h : Admissible θ v T) :
    JD (phaseSignal pinned)-2.782e-27 ≤ JD T ∧ JD (phaseSignal pinned)-2.71228544e-27 < JD T := by
  obtain ⟨L,hp⟩ := h.permitted
  have he := E25_closed ht hv h₀ h₇ h₁ h.measurable hp
  rwa [phaseCost_eq (by norm_num),finalCost_eq_JD h₀ h₁ (fun i => (proper_interval ht hv i).le) h.measurable
    (signal_pieces ht hv h₀ h₁ h.measurable hp).bound] at he

/-- `J_D(t)` is a minimum over receivers: its value uses `receiverD t`, and no receiver `g` with integrable squared error does better. -/
theorem JD_minimal (ht : |θ-pinned| ≤ 0.000000035) (hv : ∀ i, |v i| ≤ 0.002)
    (h₀ : v 0 = 0) (h₁ : v 13 = 0) (h : Admissible θ v T) (g : ℝ → ℝ)
    (hg : Integrable (fun y => onD (fun x => (T x-g y)^2*gaussianPDFReal (T x) 1 y))) :
    JD T ≤ onD (fun x => 0.04*(T x-x)^2)+∫ y, onD (fun x => (T x-g y)^2*gaussianPDFReal (T x) 1 y) := by
  obtain ⟨L,hp⟩ := h.permitted
  exact (signal_pieces ht hv h₀ h₁ h.measurable hp).le_receiver g hg

/-- `E24_closed` in its compiled vocabulary under the literal hypothesis, with the differentiability of `phaseCost`. -/
theorem E24_phaseCost (ht : |θ-pinned| ≤ 0.000000035) (hv : ∀ i, |v i| ≤ 0.002)
    (h₀ : v 0 = 0) (h₇ : v 7 = 0) (h₁ : v 13 = 0) (h : Admissible θ v T) :
    (DifferentiableAt ℝ phaseCost pinned ∧ |deriv phaseCost pinned| ≤ 5/10^18) ∧
    (DifferentiableAt ℝ phaseCost θ ∧ DifferentiableAt ℝ (deriv phaseCost) θ ∧
      2/10^7 ≤ deriv (deriv phaseCost) θ) ∧
    0.042*actualV θ v^2-(13.3*rowLimit+1.04*seamLimit)*actualV θ v ≤ actualL θ v 1-actualL θ v 0 ∧
    -(5*rowLimit+0.043*actualV θ v)*actualW θ v T ≤ deriv (physicalF θ v T) 0 ∧
    Variation.Curvature (physicalF θ v T) (0.08*actualW θ v T^2) := by
  obtain ⟨L,hp⟩ := h.permitted
  obtain ⟨e₁,e₂,e₃⟩ := E24_closed ht hv h₀ h₇ h₁ h.measurable hp
  have hh := ht.trans_lt (by norm_num : (0.000000035:ℝ) < 0.004)
  exact ⟨⟨(phase_first_variation (by norm_num)).differentiableAt,e₁⟩,
    ⟨(phase_first_variation hh).differentiableAt,(phase_second_variation hh).differentiableAt,e₂⟩,e₃⟩
end Wits.Gaussian.V14.FiveNodes.Literal
set_option pp.fullNames true
#check @Wits.Gaussian.V14.FiveNodes.Literal.E24_literal
#check @Wits.Gaussian.V14.FiveNodes.Literal.E25_literal
#print axioms Wits.Gaussian.V14.FiveNodes.Literal.essDiam_iff
#print axioms Wits.Gaussian.V14.FiveNodes.Literal.admissible_iff
#print axioms Wits.Gaussian.V14.FiveNodes.Literal.finalCost_eq_JD
#print axioms Wits.Gaussian.V14.FiveNodes.Literal.Pieces.le_receiver
#print axioms Wits.Gaussian.V14.FiveNodes.Literal.JD_minimal
#print axioms Wits.Gaussian.V14.FiveNodes.Literal.V_sq
#print axioms Wits.Gaussian.V14.FiveNodes.Literal.W_sq
#print axioms Wits.Gaussian.V14.FiveNodes.Literal.phaseCut_pin
#print axioms Wits.Gaussian.V14.FiveNodes.Literal.path_ends
#print axioms Wits.Gaussian.V14.FiveNodes.Literal.coreCost_smooth
#print axioms Wits.Gaussian.V14.FiveNodes.Literal.E24_literal
#print axioms Wits.Gaussian.V14.FiveNodes.Literal.E25_literal
#print axioms Wits.Gaussian.V14.FiveNodes.Literal.E24_phaseCost
