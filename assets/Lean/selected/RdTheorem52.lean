import BoxConclusions

/-!
Theorem 5.2 with the coefficient written as the printed sum over jumps.
-/
open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped NNReal
noncomputable section
namespace Wits.Gaussian.V14.Reading
open Parameters Trace

/-- The coefficient of Eq. (5.4): the sum over the jumps `c` of `t` of `f(c)` times
the integral of `G_{h_t}(c,v)` from `t(c-)` to `t(c+)`. Here `leftSignal t c` is
`t(c-)`, `t c` is `t(c+)`, and the Gaussian density is that of the source. -/
def jumpCost (p : Parameters) (t : ℝ → ℝ) : ℝ :=
  ∑' c : {c : ℝ | leftSignal t c < t c},
    gaussianPDFReal 0 (⟨p.σ^2,sq_nonneg _⟩ : ℝ≥0) c *
      ∫ v in leftSignal t c..t c, p.excess (p.fit t) c v

/-- `B_*`, the infimum of the coefficient over the optimal signals. -/
def jumpCostInf (p : Parameters) : ℝ := sInf (jumpCost p '' p.canonical)

/-- The least cost when the first control law is `L`-Lipschitz. -/
def lipschitzCost (p : Parameters) (L : ℝ) : ℝ :=
  sInf {c | ∃ s h, Admissible p.source s h ∧
    (∀ x y, |(s x-x)-(s y-y)| ≤ L*|x-y|) ∧ p.cost s h = c}

theorem jump_cost_eq {p : Parameters} {t : ℝ → ℝ} (ht : t ∈ p.canonical) :
    jumpCost p t = Gain.coeff p t := (Gain.B_eq ht).symm

theorem jump_cost_inf_eq (p : Parameters) : jumpCostInf p = Gain.Bstar p :=
  congrArg sInf (image_congr fun _ ht => jump_cost_eq ht)

/-- v14, Theorem 5.2, line 623, with the coefficient of Eq. (5.4) as printed.
For all `k, σ > 0` and every optimal signal `t`, the one-sided limits at each `c` are
`leftSignal t c` and `t c`, and the series defining `B(t)` converges. The limit of
`L (J_L - J*)` as `L → ∞` is `B_*`, and `B_*` is the least value of `B` and is attained.
If signals `s_n` with Lipschitz bounds `L_n → ∞` have cost `J_{L_n} + o(1/L_n)`, with any
receivers, and converge in `L^2` to `v`, then `v` equals almost everywhere an
optimal signal minimizing `B`. The number `B_*` is positive exactly when every
optimal signal has a jump. On the rectangle `.1998 ≤ k ≤ .2002`,
`4.998 ≤ σ ≤ 5.002` one has `J_L - J* ≥ min(.002, .017/(1+L))` for every `L ≥ 0`. -/
theorem theorem_5_2 (p : Parameters) :
    (∀ t ∈ p.canonical,
      (∀ c, Tendsto t (𝓝[<] c) (𝓝 (leftSignal t c)) ∧ Tendsto t (𝓝[>] c) (𝓝 (t c))) ∧
      Summable fun c : {c : ℝ | leftSignal t c < t c} =>
        gaussianPDFReal 0 (⟨p.σ^2,sq_nonneg _⟩ : ℝ≥0) c *
          ∫ v in leftSignal t c..t c, p.excess (p.fit t) c v) ∧
    Tendsto (fun L => L*(lipschitzCost p L-p.optimum)) atTop (𝓝 (jumpCostInf p)) ∧
    (∃ t ∈ p.canonical, jumpCost p t = jumpCostInf p ∧
      ∀ s ∈ p.canonical, jumpCost p t ≤ jumpCost p s) ∧
    (∀ (s h : ℕ → ℝ → ℝ) (L : ℕ → ℝ) (v : ℝ → ℝ),
      (∀ n, Admissible p.source (s n) (h n)) →
      (∀ n x y, |(s n x-x)-(s n y-y)| ≤ L n*|x-y|) → Tendsto L atTop atTop →
      Tendsto (fun n => L n*(p.cost (s n) (h n)-lipschitzCost p (L n))) atTop (𝓝 0) →
      MemLp v 2 p.source →
      Tendsto (fun n => ∫ x, (s n x-v x)^2 ∂p.source) atTop (𝓝 0) →
      ∃ t ∈ p.canonical, v =ᵐ[p.source] t ∧ jumpCost p t = jumpCostInf p) ∧
    (0 < jumpCostInf p ↔ ∀ t ∈ p.canonical, ∃ c, leftSignal t c < t c) ∧
    (0.1998 ≤ p.k → p.k ≤ 0.2002 → 4.998 ≤ p.σ → p.σ ≤ 5.002 → ∀ L : ℝ, 0 ≤ L →
      min 0.002 (0.017/(1+L)) ≤ lipschitzCost p L-p.optimum) := by
  obtain ⟨h1,⟨t,ht,hB⟩,h3,h4⟩ := TableBound.theorem_5_3 p
  rw [jump_cost_inf_eq]
  refine ⟨fun t ht => ⟨fun c => ⟨?_,ht.2.2 c⟩,(Gain.coefficient_series ht).summable⟩,h1,
    ⟨t,ht,(jump_cost_eq ht).trans hB,fun s hs => ?_⟩,?_,h3,h4⟩
  · exact (mono_choice p.Kpos (Remote.canonical_policy ht).opt).tendsto_nhdsLT c
  · obtain ⟨u,hu⟩ := Gain.attained p
    rw [jump_cost_eq ht,hB,jump_cost_eq hs,Gain.inf_eq hu]
    exact hu.2 s hs
  · intro s h L v ha hg hL hc hv hs
    have hn (n) : 0 ≤ L n := by
      have h0 := (abs_nonneg _).trans (hg n 1 0)
      simpa using h0
    obtain ⟨u,hu,he,hb⟩ := Gain.selection ha hg hn hL hc hv hs
    exact ⟨u,hu,he,(jump_cost_eq hu).trans hb⟩

end Wits.Gaussian.V14.Reading
