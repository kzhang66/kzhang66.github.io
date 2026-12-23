import S61rTable
import S61ThirdCost
/-! The sentences of the printed proof of Theorem 6.1 between the localization and Eq. (finecost), in one module, for every
optimal pair at `k = 1/5`, `σ = 5`. The only hypothesis about the optimum is `PriorGeometryAndRows`.

`tail_sentences` : "Discarding the tails beyond 49.4 and refitting the receiver leaves at most 4.32162e-23 to gain over J(ι)",
"After three iterations, each tail costs at least 2.15590e-23", "Thus J(ι)-J* < (4.32162-2·2.15590)e-23 = 9.82e-26", the
strict positivity and Eq. (finecost), derived in this order.
`local_sentences` : the localization list, the display before Eq. (centraldebit), Eq. (centraldebit), Eq. (bootradius),
Eq. (coreprice) and the table of the three passes, on both sides, for the signal or its reflection. -/
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Proof61
open Inward Inward.Jumps Inward.Jumps.Claims
open Parameters Reference ClassicalBounds ClassicalBounds.Strips Trace
open Reach Remote MatrixProof Joint Outer.Debit ClosedGrid Outer.Rows.Thirteen
open V13.FixedPath SplitTotals Allocation
open Wits.Gaussian.V14.Third (tailCost)
set_option maxHeartbeats 6000000
set_option maxRecDepth 26000
set_option autoImplicit false
set_option Elab.async false
variable {S h T t : ℝ → ℝ} {θ : ℝ} {c : Fin 14 → ℝ} {u : Bool → ℝ}

/-- On the last cell of the reference signal, up to 49.4, `lastRef` is the reference signal itself. -/
theorem lastRef_eq {x : ℝ} (hx : x ∈ Icc (40.37166311092356640315780129706419:ℝ) 49.4) (s : Bool) :
    lastRef s (if s then x else -x) = I94 x := by
  have e : lastRef s (if s then x else -x) = InlineTransfer.Rebase.continued94 pc6 x := by
    cases s <;> simp [lastRef,InlineTransfer.Rebase.ref]
  have h₀ : (0:ℝ) < x := lt_of_lt_of_le (by norm_num) hx.1
  have h₁ : pc6.1 ≤ x := le_trans (by norm_num [pc6]) hx.1
  have h₂ : x < pc6.2.1 := hx.2.trans_lt (by norm_num [pc6])
  have hn {p : Piece} (hp : p.2.1 ≤ 40.37166311092356640315780129706419) : ¬ x < p.2.1 :=
    not_lt.mpr (hp.trans hx.1)
  rw [e,InlineTransfer.Rebase.continuation ⟨h₁,h₂⟩,I94,odd,if_neg h₀.ne',if_pos h₀]
  unfold pieces
  rw [choose,if_neg (hn (by norm_num [pc0])),choose,if_neg (hn (by norm_num [pc1])),
    choose,if_neg (hn (by norm_num [pc2])),choose,if_neg (hn (by norm_num [pc3])),
    choose,if_neg (hn (by norm_num [pc4])),choose,if_neg (hn (by norm_num [pc5])),choose,if_pos h₂]

/-- The table of the three passes for the signal `t` on both sides, with the printed numbers. The last column is the lower
bound for `tailCost t s`, the share of side `s` in `J*-J_D(t)`. -/
def PassTable (t : ℝ → ℝ) (θ : ℝ) (c : Fin 14 → ℝ) : Prop := ∀ s : Bool,
  (Row t θ c s 0 0.002748 44.6058 44.6115 44.6124 44.6431 ∧ 2.1503250588e-23 ≤ tailCost t s) ∧
  (Row t θ c s 2.1503250588 0.000219 44.6083 44.6090 44.6097 44.6120 ∧ 2.1557988283e-23 ≤ tailCost t s) ∧
  (Row t θ c s 2.1557988283 0.000161 44.6084 44.6089 44.6097 44.6119 ∧ 2.1559030540e-23 ≤ tailCost t s)

/-- Everything the printed proof says about a localized optimal signal `t`. -/
structure Local (t : ℝ → ℝ) (θ : ℝ) (c : Fin 14 → ℝ) : Prop where
  /-- items 1 and 2 of the localization list -/
  cells : CellBounds t θ c
  /-- `𝗎` on each displaced cell: the nominal polynomial in its original coordinate plus `q_i`, `q = Q v` -/
  trial : ∀ i : Fin 13, ∀ x ∈ Ioc (c i.castSucc) (c i.succ), trialSignal θ c x = nominalPoly θ i x +
    ∑ k : Fin 11, ((atIndex (Arc.liftRows i) k.val:ℝ)/Arc.liftScale)*
      (c (Arc.freeIndex k)-refcut θ (Arc.freeIndex k))
  /-- `p_θ` on each nominal cell, for `j(θ) = J_D(p_θ)` -/
  nominal : ∀ i : Fin 13, ∀ x ∈ Ioc (refcut θ i.castSucc) (refcut θ i.succ), nominal13 θ x = nominalPoly θ i x
  /-- the display before Eq. (centraldebit) -/
  display : j θ + 0.042*(switchSize θ c)^2 + 0.04*(signalSize t θ c)^2 -
      0.043*switchSize θ c*signalSize t θ c -
      (13.3*1.34e-15+1.04*0.18e-15)*switchSize θ c - 5*1.34e-15*signalSize t θ c ≤
    Allocation.inside classical (Icc (-49.4) 49.4) t
  /-- Eq. (centraldebit) and Eq. (bootradius) -/
  debit : CentralDebit t θ c
  /-- the two tails share `J*-J_D(t)` -/
  shares : tailCost t true+tailCost t false = classical.optimum-Allocation.inside classical (Icc (-49.4) 49.4) t
  /-- the table of the passes -/
  table : PassTable t θ c

theorem tail_of_entry (ht : T ∈ classical.canonical) (a : Earlier T θ c u) (m : Middle T c) (s : Bool) :
    2.1559030540e-23 ≤ tailCost T s :=
  (le_trans (by norm_num) (Third.side_bound Third.price_knots ht a m s)).trans (Third.exact_le_tail ht s)

theorem table_of_entry (ht : T ∈ classical.canonical) (a : Earlier T θ c u) (m : Middle T c) :
    PassTable T θ c := by
  have hb := (debit_of_entry ht a m).bootradius
  have hh := Third.canonical_split ht
  have h₁ := tail_of_entry ht a m true
  have h₂ := tail_of_entry ht a m false
  have hr {b : ℝ} (h : 2*b*1e-23 ≤ 2*2.1559030540e-23) :
      Real.sqrt ((switchSize θ c)^2+(signalSize T θ c)^2) ≤ Rb b :=
    hb b (h.trans (by
      change _ ≤ classical.optimum-Allocation.inside classical TwoPass.D T
      linarith only [hh,h₁,h₂]))
  obtain ⟨v₁,v₂,v₃⟩ := InlineTransfer.Envelope.mesh
  intro s
  have h₃ := tail_of_entry ht a m s
  exact ⟨⟨row_of_entry ht a m le_rfl (hr (by norm_num)) v₁ s,le_trans (by norm_num) h₃⟩,
    ⟨row_of_entry ht a m (by norm_num) (hr (by norm_num)) v₂ s,le_trans (by norm_num) h₃⟩,
    ⟨row_of_entry ht a m (by norm_num) (hr (by norm_num)) v₃ s,h₃⟩⟩

theorem local_of_entry (ht : T ∈ classical.canonical) (a : Earlier T θ c u) (m : Middle T c)
    (he : t =ᵐ[classical.source] T) : Local t θ c := by
  have hi : Allocation.inside classical (Icc (-49.4) 49.4) t = Allocation.inside classical (Icc (-49.4) 49.4) T := inside_ae he
  refine ⟨(cells_of_entry ht a m).transfer he,fun i _ hx => trial_cell a.phaseBox a.layout i hx,
    fun i _ hx => nominal_cell a.phaseBox i hx,?_,(debit_of_entry ht a m).transfer he,?_,?_⟩
  · rw [signal_ae he,hi]
    exact display_of_entry ht a m
  · rw [Third.tailCost_congr he,Third.tailCost_congr he,hi]
    exact Third.canonical_split ht
  intro s
  obtain ⟨⟨r₁,q₁⟩,⟨r₂,q₂⟩,r₃,q₃⟩ := table_of_entry ht a m s
  rw [Third.tailCost_congr he]
  exact ⟨⟨r₁.transfer he,q₁⟩,⟨r₂.transfer he,q₂⟩,r₃.transfer he,q₃⟩

/-- Eq. (coreprice), the two bounds on `j`, and the numbers quoted below Eq. (centraldebit). They concern no optimal signal. -/
theorem constants :
    (4.32112011e-23 < benchmark-j 3.29462462351828166 ∧ benchmark-j 3.29462462351828166 < 4.32112013e-23) ∧
    (|deriv j 3.29462462351828166| ≤ 5e-18 ∧ ∀ s, |s-3.29462462351828166| ≤ 3.5e-8 →
      DifferentiableAt ℝ j s ∧ DifferentiableAt ℝ (deriv j) s ∧ 2e-7 ≤ deriv (deriv j) s) ∧
    (∀ V W : ℝ, 0.019*(V^2+W^2) ≤ 0.042*V^2+0.04*W^2-0.043*V*W) ∧
    Real.sqrt (((13.3*1.34e-15+1.04*0.18e-15)/0.038)^2+(5*1.34e-15/0.038)^2) < (5.1e-13:ℝ) ∧
    (4.32112013e-23:ℝ)+(5e-18)^2/(4*1e-7)+
      0.019*(((13.3*1.34e-15+1.04*0.18e-15)/0.038)^2+(5*1.34e-15/0.038)^2) < 4.32162e-23 :=
  ⟨coreprice,phase_bounds,Fine.coarse_psd,shift_facts⟩

/-- The localized sentences for every optimal pair, after reflection if necessary. -/
theorem local_sentences (g : PriorGeometryAndRows)
    (hs : Admissible classical.source S h) (hp : classical.cost S h = classical.optimum) :
    ∃ t, (t = S ∨ t = flipLaw S) ∧
      Allocation.inside classical (Icc (-49.4) 49.4) t = Allocation.inside classical (Icc (-49.4) 49.4) S ∧
      ∃ T ∈ classical.canonical, t =ᵐ[classical.source] T ∧ ∃ θ c, Reached T θ c ∧ Local t θ c := by
  obtain ⟨⟨U,hu,he,_⟩,_⟩ := sharp_of_prior g _ _ hs hp
  obtain ⟨T,ht,hf,θ,c,u,a,m,_⟩ := g U hu
  rcases hf with hf|hf
  · exact ⟨S,Or.inl rfl,rfl,T,ht,he.trans hf,θ,c,reached_of_entry ht a m,local_of_entry ht a m (he.trans hf)⟩
  have e : flipLaw S =ᵐ[classical.source] T := by
    have := flip_ae (he.trans hf)
    rwa [flip_flip] at this
  exact ⟨flipLaw S,Or.inr rfl,inside_window_flip hs.sig,T,ht,e,θ,c,reached_of_entry ht a m,local_of_entry ht a m e⟩

/-- The third paragraph of the printed proof, sentence by sentence, for the signal `S` itself and any optimal receiver. -/
structure Tails (S : ℝ → ℝ) : Prop where
  /-- what `J_D(S)` is: the cost over `[-49.4,49.4]`, minimized over the receiver -/
  refitted : Allocation.inside classical (Icc (-49.4) 49.4) S = (∫ x in Icc (-49.4:ℝ) 49.4,
      (0.04*(S x-x)^2+R (innerFit classical (Icc (-49.4) 49.4) S) (S x)) ∂classical.source) ∧
    ∀ d, Admissible classical.source S d → Allocation.inside classical (Icc (-49.4) 49.4) S ≤
      ∫ x in Icc (-49.4:ℝ) 49.4, (0.04*(S x-x)^2+R d (S x)) ∂classical.source
  discard : Allocation.inside classical (Icc (-49.4) 49.4) S ≤ classical.optimum
  gain : benchmark-Allocation.inside classical (Icc (-49.4) 49.4) S < 4.32162e-23
  shares : tailCost S true+tailCost S false = classical.optimum-Allocation.inside classical (Icc (-49.4) 49.4) S
  each : ∀ s, 2.15590e-23 ≤ tailCost S s
  thus : benchmark-classical.optimum < (4.32162-2*2.15590)*1e-23
  value : ((4.32162-2*2.15590)*1e-23:ℝ) = 9.82e-26
  positive : 0 < benchmark-classical.optimum
  reference : 0.16692231009554064768261826809 < benchmark ∧ benchmark < 0.16692231009554064768261826810
  fine : 0.166922310095540647682618169 < classical.optimum ∧ classical.optimum < 0.166922310095540647682618269

theorem tail_sentences (g : PriorGeometryAndRows)
    (hs : Admissible classical.source S h) (hp : classical.cost S h = classical.optimum) : Tails S := by
  obtain ⟨h₁,_,h₂,h₃,h₄⟩ := central_gain g hs hp
  have h₅ : tailCost S true+tailCost S false =
      classical.optimum-Allocation.inside classical (Icc (-49.4) 49.4) S := Third.tails_split hs hp
  have h₆ := Third.each_tail_costs g hs hp
  have hr : 0.16692231009554064768261826809 < benchmark ∧ benchmark < 0.16692231009554064768261826810 :=
    sharp_anchor.1
  have h₇ : benchmark-classical.optimum < (4.32162-2*2.15590)*1e-23 := by
    linarith only [h₁,h₅,h₆ true,h₆ false]
  have h₈ : 0 < benchmark-classical.optimum := eq_6_4_left
  refine ⟨⟨h₃,h₄⟩,h₂,h₁,h₅,h₆,h₇,by norm_num,h₈,hr,?_,?_⟩
  · linarith only [h₇,hr.1]
  linarith only [h₈,hr.2]

#print axioms lastRef_eq
#print axioms constants
#print axioms local_sentences
#print axioms tail_sentences
end Wits.Gaussian.V14.Proof61
end
