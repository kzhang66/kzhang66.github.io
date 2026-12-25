import RemoteClassical

/-!
Theorem 4.2 with its last sentence about the classical parameters.
-/
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Reading
open Parameters Trace

/-- The two one-sided limits of a right-continuous optimal signal. The value
`leftSignal t r` is `t(r-)`, and `t r` is `t(r+)`. -/
theorem signal_one_sided_limits {p : Parameters} {t : ℝ → ℝ} (ht : t ∈ p.canonical) (r : ℝ) :
    Tendsto t (𝓝[<] r) (𝓝 (leftSignal t r)) ∧ Tendsto t (𝓝[>] r) (𝓝 (t r)) :=
  ⟨(mono_choice p.Kpos (Remote.canonical_policy ht).opt).tendsto_nhdsLT r,ht.2.2 r⟩

/-- v14, Theorem 4.2, line 520, with its last sentence.
Let `0 < k ≤ .21` and `σ ≥ 4.99`, and let `t` be a right-continuous version of an
optimal signal. For all sufficiently large `ρ`, each of `(ρ,2ρ)` and `(-2ρ,-ρ)`
contains `r` with `t(r+)-t(r-) > (1.075/σ^2)|r|`. For `k = 1/5` and `σ = 5` the
bound is `.043|r|`, and `t` has infinitely many jumps with this bound on each
half-line. Here `leftSignal t r` is `t(r-)` and `t r` is `t(r+)`, as the first
clause states. -/
theorem theorem_4_2 (p : Parameters) (t : ℝ → ℝ) (ht : t ∈ p.canonical) :
    (∀ r, Tendsto t (𝓝[<] r) (𝓝 (leftSignal t r)) ∧ Tendsto t (𝓝[>] r) (𝓝 (t r))) ∧
    (p.k ≤ 0.21 → 4.99 ≤ p.σ → ∀ᶠ ρ : ℝ in atTop,
      (∃ r ∈ Ioo ρ (2*ρ), 1.075/p.σ^2*|r| < t r - leftSignal t r) ∧
      (∃ r ∈ Ioo (-2*ρ) (-ρ), 1.075/p.σ^2*|r| < t r - leftSignal t r)) ∧
    (p.k = 1/5 → p.σ = 5 →
      (∀ᶠ ρ : ℝ in atTop,
        (∃ r ∈ Ioo ρ (2*ρ), 0.043*|r| < t r - leftSignal t r) ∧
        (∃ r ∈ Ioo (-2*ρ) (-ρ), 0.043*|r| < t r - leftSignal t r)) ∧
      {r : ℝ | 0 < r ∧ leftSignal t r < t r ∧ 0.043*|r| < t r - leftSignal t r}.Infinite ∧
      {r : ℝ | r < 0 ∧ leftSignal t r < t r ∧ 0.043*|r| < t r - leftSignal t r}.Infinite) := by
  refine ⟨signal_one_sided_limits ht,fun hk hs => Remote.theorem_3_2 hk hs ht,?_⟩
  obtain ⟨k,σ,hk,hs,x⟩ := p
  intro h1 h2
  dsimp only at h1 h2
  subst h1
  subst h2
  have hc : t ∈ Reference.classical.canonical := ht
  have pos (r : ℝ) (h : 0.043*|r| < t r - leftSignal t r) : leftSignal t r < t r :=
    sub_pos.mp ((show (0:ℝ) ≤ 0.043*|r| by positivity).trans_lt h)
  obtain ⟨hp,hn⟩ := Remote.infinitely_many hc
  exact ⟨Remote.classical_switches hc,
    hp.mono fun r hr => ⟨hr.1,pos r hr.2,hr.2⟩,hn.mono fun r hr => ⟨hr.1,pos r hr.2,hr.2⟩⟩

end Wits.Gaussian.V14.Reading
