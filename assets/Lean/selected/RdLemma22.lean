import CanonicalPoints
import CellLoss

/-!
Lemma 2.2 with every printed clause. The first part is about the
right-continuous versions of the optimal signals. The second part is about
the fitted receiver of an arbitrary admissible signal.
-/
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Reading
open Dual Parameters

/-- A real convex function has a supporting line at every point. -/
theorem convex_supporting_line {g : ℝ → ℝ} (hg : ConvexOn ℝ univ g) (v : ℝ) :
    ∃ m, ∀ w, g v + m*(w-v) ≤ g w := by
  let A := (fun w => (g w - g v)/(w-v)) '' Ioi v
  have low (u : ℝ) (hu : u < v) : ∀ a ∈ A, (g v - g u)/(v-u) ≤ a := by
    rintro _ ⟨w,hw,rfl⟩
    exact hg.slope_mono_adjacent (mem_univ u) (mem_univ w) hu hw
  have hn : A.Nonempty := ⟨_,v+1,lt_add_one v,rfl⟩
  have hb : BddBelow A := ⟨_,low (v-1) (sub_one_lt v)⟩
  refine ⟨sInf A,fun w => ?_⟩
  rcases lt_trichotomy w v with h|h|h
  · have h1 := le_csInf hn (low w h)
    rw [div_le_iff₀ (sub_pos.mpr h)] at h1
    linarith
  · subst h
    simp
  · have h1 := csInf_le hb ⟨w,h,rfl⟩
    have h2 := (le_div_iff₀ (sub_pos.mpr h)).mp h1
    linarith

/-- The biconjugate `bic` is convex, lies below `H`, and lies above every
other convex function below `H`. A finite convex function on the line is
continuous, so this is the lower closed convex envelope. -/
theorem biconjugate_envelope {K : ℝ} {Q T : ℝ → ℝ} (hk : 0 < K) (ht : ∀ x, Opt K Q x (T x)) :
    ConvexOn ℝ univ (bic K Q) ∧ (∀ v, bic K Q v ≤ H K Q v) ∧
    ∀ g : ℝ → ℝ, ConvexOn ℝ univ g → (∀ v, g v ≤ H K Q v) → ∀ v, g v ≤ bic K Q v := by
  refine ⟨⟨convex_univ,?_⟩,fun v => (dual_chain hk ht 0 v).2,?_⟩
  · intro x _ y _ a b ha hb hab
    apply csSup_le (range_nonempty _)
    rintro _ ⟨z,rfl⟩
    have h1 := mul_le_mul_of_nonneg_left (dual_chain hk ht z x).1 ha
    have h2 := mul_le_mul_of_nonneg_left (dual_chain hk ht z y).1 hb
    have h3 : line K Q z (a*x+b*y) = a*line K Q z x + b*line K Q z y := by
      unfold line
      linear_combination (2*K*Phi K Q z)*hab
    simp only [smul_eq_mul]
    rw [h3]
    linarith
  · intro g hg hh v
    obtain ⟨m,hm⟩ := convex_supporting_line hg v
    apply le_trans _ (dual_chain hk ht (m/(2*K)) v).1
    have hp : Phi K Q (m/(2*K)) ≤ (m*v-g v)/(2*K) := by
      apply csSup_le (range_nonempty _)
      rintro _ ⟨w,rfl⟩
      dsimp only
      rw [div_mul_eq_mul_div,← sub_div]
      apply div_le_div_of_nonneg_right _ (by positivity)
      linarith [hh w,hm w]
    have h4 := mul_le_mul_of_nonneg_left hp (show 0 ≤ 2*K by positivity)
    rw [mul_div_cancel₀ _ (by positivity)] at h4
    unfold line
    rw [mul_sub,div_mul_eq_mul_div,mul_div_cancel₀ _ (by positivity)]
    linarith

theorem conjugate_supremum_finite {K : ℝ} {Q T : ℝ → ℝ} (hk : 0 < K) (ht : ∀ x, Opt K Q x (T x))
    (x : ℝ) : BddAbove (range fun v => x*v - H K Q v/(2*K)) := by
  refine ⟨Phi K Q x,?_⟩
  rintro _ ⟨v,rfl⟩
  have h := dual_le hk ht x v
  unfold line at h
  have h2 : x*v-Phi K Q x ≤ H K Q v/(2*K) := by
    rw [le_div_iff₀ (by positivity)]
    linarith
  dsimp only
  linarith

/-- v14, Lemma 2.2, lines 224-243, all clauses.
First part. Let `t` be a right-continuous version of an optimal signal, let
`h` be its fitted receiver and `K = k^2`. Then `t(X)` has mean zero and root
mean square at most `2σ`, `|t(x)| ≤ 2|x|+2σ`, and `t` is strictly increasing and
unbounded in both directions. On each compact interval `t` is analytic with
positive derivative outside a finite set. At each `x`, `t(x)` is the largest
minimizer and the right derivative of `Phi`. On the support of `t(X)` the
function `H` equals its envelope `bic`. If `t` jumps at `c` from the left limit
`a` to `t(c)`, then on `[a,t(c)]` the envelope is the chord and the excess cost
`G_h(c,v)` is `H(v)` minus the envelope.
Second part. For the fitted receiver of any admissible signal `s` the supremum
defining `Phi` is finite, `bic` is the greatest convex function below `H`, a
largest minimizer exists at every state, and it is the right derivative of
`Phi` at every state. -/
theorem lemma_2_2_printed (p : Parameters) :
    let K := p.k^2
    (∀ t ∈ p.canonical,
      let h := p.fit t
      Integrable (fun x => (t x)^2) p.source ∧ (∫ x, t x ∂p.source) = 0 ∧
      Real.sqrt (∫ x, (t x)^2 ∂p.source) ≤ 2*p.σ ∧
      (∀ x, |t x| ≤ 2*|x|+2*p.σ) ∧
      StrictMono t ∧ Tendsto t atTop atTop ∧ Tendsto t atBot atBot ∧
      (∀ a b : ℝ, ∃ E : Set ℝ, E.Finite ∧
        ∀ x ∈ Icc a b, x ∉ E → AnalyticAt ℝ t x ∧ 0 < deriv t x) ∧
      (∀ x, Last K (R h) x (t x)) ∧
      (∀ x, HasDerivWithinAt (Phi K (R h)) (t x) (Ioi x) x) ∧
      (∀ v, supports (p.source.map t) v → H K (R h) v = bic K (R h) v) ∧
      ∀ c a : ℝ, Tendsto t (𝓝[<] c) (𝓝 a) → a < t c → ∀ v ∈ Icc a (t c),
        bic K (R h) v = H K (R h) a + (v-a)/(t c-a)*(H K (R h) (t c)-H K (R h) a) ∧
        p.excess h c v = H K (R h) v - bic K (R h) v) ∧
    (∀ s d : ℝ → ℝ, Admissible p.source s d →
      let Q := R (p.fit s)
      (∀ x, BddAbove (range fun v => x*v - H K Q v/(2*K))) ∧
      (ConvexOn ℝ univ (bic K Q) ∧ (∀ v, bic K Q v ≤ H K Q v) ∧
        ∀ g : ℝ → ℝ, ConvexOn ℝ univ g → (∀ v, g v ≤ H K Q v) → ∀ v, g v ≤ bic K Q v) ∧
      (∃ b : ℝ → ℝ, ∀ x, Last K Q x (b x)) ∧
      ∀ b : ℝ → ℝ, (∀ x, Last K Q x (b x)) →
        ∀ x, HasDerivWithinAt (Phi K Q) (b x) (Ioi x) x) := by
  intro K
  refine ⟨?_,?_⟩
  · intro t ht h
    obtain ⟨h1,h2,h3,h4,h5,h6,h7,h8,h9,h10⟩ := p.lemma_2_2 ht.1 ht.2.1 ht.2.2
    have hl : ∀ x, Last K (R h) x (t x) := by
      obtain ⟨r,hr,he⟩ := p.canonical_stream ht
      have hf : h = p.d r := by
        change p.fit t = _
        rw [he]
        exact (p.in_canonical hr).2
      rw [hf,he]
      exact p.signal_last r
    have hq : (∫ u, u^2 ∂p.source.map t) = ∫ x, (t x)^2 ∂p.source :=
      integral_map ht.1.sig.aemeasurable (by fun_prop)
    rw [hq] at h2
    refine ⟨(signal_moment p.source_moment.1 ht.1).1,h1,h2,h3,h4,h5,h6,h7,hl,h8,
      fun v hv => (h9 v hv).symm,?_⟩
    intro c a ha hac v hv
    have hs : a = sSup (t '' Iio c) :=
      tendsto_nhds_unique ha (h4.monotone.tendsto_nhdsLT c)
    obtain ⟨⟨z,_,hz,hb⟩,hg⟩ := h10 c v (by rwa [← hs])
    rw [← hs] at hz hb
    refine ⟨?_,hg⟩
    have hd : t c - a ≠ 0 := (sub_pos.mpr hac).ne'
    have hz' : (v-a)/(t c-a) = z := by
      rw [div_eq_iff hd,hz]
      ring
    rw [hz']
    refine hb.trans ?_
    ring
  · intro s d hs Q
    haveI : IsProbabilityMeasure (p.source.map s) := isProbabilityMeasure_map hs.sig.aemeasurable
    have hi := (signal_moment p.source_moment.1 hs).2.1
    obtain ⟨b,_,hb,_⟩ := fitted_geometry hi p.Kpos
    have ho := fun x => (hb x).1
    exact ⟨conjugate_supremum_finite p.Kpos ho,biconjugate_envelope p.Kpos ho,⟨b,hb⟩,
      fun b' hb' => right_derivative p.Kpos (posterior_risk_cont hi) hb'⟩

end Wits.Gaussian.V14.Reading
