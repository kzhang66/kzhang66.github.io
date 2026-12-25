import V14Theorem31

/-!
Lemma 3.3 with every printed clause, for the program of Theorem 3.1.
Stage n in Lean is q = n+1 in the paper. Thus η n = 2^(-n-4) = 2^(-q-3)
and tau n = η n / 100.
-/
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Reading
open Parameters Search Grid Cutoff
set_option maxHeartbeats 1000000

/-- The stream `r` begins with the finite word `v`, i.e. `r ∈ [v]`. -/
def ExtendsWord {n : ℕ} (v : Machine.Word n) (r : Bits) : Prop :=
  ∀ i < n, r i = Machine.bits v i

/-- The clauses of Lemma 3.3 about grid sizes `N`, scores `f` and tables `s, d`.
All of them are uniform over the words `v` of `2 N^2` bits and their
infinite extensions `r`. -/
structure UniformEvaluation (p : Parameters) (N : ℕ → ℕ)
    (f : (n : ℕ) → Machine.Word (2*(N n)^2) → ℚ)
    (s d : (n : ℕ) → Machine.Word (2*(N n)^2) → ℝ → ℝ) : Prop where
  /-- The integers N_q are strictly increasing. -/
  increasing : StrictMono N
  /-- The tables are rational step functions and form a feasible pair. -/
  steps : ∀ n v, RationalStep (s n v) ∧ RationalStep (d n v) ∧
    Admissible p.source (s n v) (d n v)
  /-- Eq. (3.6), first inequality. -/
  score : ∀ n v r, ExtendsWord v r → |(f n v:ℝ) - p.F r| ≤ η n/2
  /-- Eq. (3.6), second inequality. -/
  cost : ∀ n v, p.cost (s n v) (d n v) ≤ (f n v:ℝ) + η n/2
  /-- The tables have a common linear growth bound. -/
  growth : ∃ B : ℝ, ∀ n v x, |s n v x| ≤ 2*|x|+B ∧ |d n v x| ≤ 2*|x|+B
  /-- On `[-M,M]` the receiver difference tends to zero uniformly. -/
  receiver : ∀ M ε : ℝ, 0 < ε → ∀ᶠ n in atTop, ∀ v r, ExtendsWord v r →
    ∀ y, |y| ≤ M → |d n v y - p.d r y| < ε
  /-- On `[-M,M]`, for all large q, the excess cost is at most `9 tau_q` outside
  a finite set of rational states. The set depends on q only. -/
  gap : ∀ M : ℝ, ∀ᶠ n in atTop, ∃ E : Finset ℚ, ∀ v r, ExtendsWord v r →
    ∀ x : ℝ, |x| ≤ M → (∀ e ∈ E, x ≠ (e:ℝ)) → p.excess (p.d r) x (s n v x) ≤ 9*tau n
  /-- At each fixed rational state the table approaches the prescribed value. -/
  prescribed : ∀ j, ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, ∀ v r, ExtendsWord v r →
    |s n v (p.x j) - p.family.tests.V r j| < ε

theorem excess_eq_gap (p : Parameters) (r : Bits) (x v : ℝ) :
    p.excess (p.d r) x v = p.gap r x v := by
  unfold excess
  rw [p.minimum_eq]
  rfl

/-- The stagewise estimates and the growth of the cutoff give all clauses. -/
theorem collectEvaluation {p : Parameters} (hx : p.x = RationalOrder.states) (w : p.Plan)
    {f : (n : ℕ) → Machine.Word (2*(w.N n)^2) → ℚ}
    {s d : (n : ℕ) → Machine.Word (2*(w.N n)^2) → ℝ → ℝ}
    (h : ∀ n v r, ExtendsWord v r → p.Evaluation n (w.m n) r (f n v) (s n v) (d n v)) :
    UniformEvaluation p w.N f s d := by
  have self (n) (v : Machine.Word (2*(w.N n)^2)) : ExtendsWord v (Machine.bits v) := fun _ _ => rfl
  have hk := p.hk
  have hσ := p.hs
  have hD : 0 < p.D := p.family.hd
  refine ⟨w.growing,fun n v => ?_,fun n v r hr => ?_,fun n v => ?_,⟨p.growthCap,?_⟩,?_,?_,?_⟩
  · have e := h n v _ (self n v)
    exact ⟨e.finite.1,e.finite.2,e.adm⟩
  · refine (h n v r hr).score.trans ?_
    unfold tau
    linarith [eta_pos n]
  · refine (h n v _ (self n v)).cost.trans ?_
    unfold tau
    linarith [eta_pos n]
  · intro n v x
    have e := h n v _ (self n v)
    have h1 : 0 < 1/p.k := by positivity
    constructor
    · refine (e.sig x).trans ?_
      unfold growthCap
      linarith
    · refine (e.receiver.growth x).trans ?_
      unfold growthCap
      linarith
  · intro M ε he
    filter_upwards [w.inside M,tau_zero.eventually (gt_mem_nhds (show 0 < ε/2 by positivity))]
      with n hn ht
    intro v r hr y hy
    have hm := Nat.cast_nonneg (α := ℝ) (w.m n)
    refine ((h n v r hr).receiver.uniform y (by linarith)).trans_lt ?_
    unfold precision
    refine lt_of_le_of_lt (mul_le_mul_of_nonneg_left
      (div_le_self (tau_pos n).le (by linarith : 1 ≤ 20*((w.m n:ℝ)+(p.σ+1)+1))) zero_le_two) ?_
    linarith
  · intro M
    filter_upwards [w.inside M] with n hn
    refine ⟨(Finset.range (gridN (w.m n))).image RationalOrder.atIndex,?_⟩
    intro v r hr x hxM hE
    rw [excess_eq_gap]
    refine (h n v r hr).gap x (hxM.trans hn) ?_
    intro j hj he
    refine hE _ (Finset.mem_image_of_mem _ (Finset.mem_range.mpr hj)) ?_
    rw [he,hx]
    rfl
  · intro j ε he
    filter_upwards [w.included j,tau_zero.eventually (gt_mem_nhds (show 0 < ε/2 by positivity))]
      with n hn ht
    intro v r hr
    exact ((h n v r hr).prescribed j hn).trans_lt (by linarith)

/-- The input of the search of Theorem 3.1: rational numbers `f b`, `g b` within
`2^(-b)` of `k` and `σ`. This is the input used in `V14.theorem_3_1`. -/
def tableInput (p : Parameters) (f g : ℕ → ℚ) (hf : NameOf f p.k) (hg : NameOf g p.σ) :
    Oracle.Plant :=
  Oracle.plant (fun n => f (n+1)) (fun n => g (n+1))
    ((Oracle.readBits _ (shift_name hf)).safe_of p.hk)
    ((Oracle.readBits _ (shift_name hg)).safe_of p.hs)

theorem tableInput_matches (p : Parameters) {f g : ℕ → ℚ} (hf : NameOf f p.k) (hg : NameOf g p.σ) :
    Oracle.Matches (tableInput p f g hf hg) p :=
  Oracle.entered p _ _ (shift_name hf) (shift_name hg)

/-- All clauses for the search that reads real parameters by approximation. -/
theorem real_evaluation {p : Parameters} {a : Oracle.Plant} (m : Oracle.Matches a p) :
    UniformEvaluation p.orderedModel (Oracle.dims a) (Oracle.scores a)
      (fun n v => Oracle.sent a n (Oracle.rad a n) (Machine.bits v))
      (fun n v => Oracle.received a n (Oracle.rad a n) (Machine.bits v)) :=
  collectEvaluation (p := p.orderedModel) rfl (Oracle.plan m.ordered)
    fun n v r hr => (uniform_3_6 m n v r hr).1

/-- All clauses for the search that reads rational parameters exactly. -/
theorem rational_evaluation (p : Parameters) {k σ : ℚ} (hk : (k:ℝ) = p.k)
    (hσ : (σ:ℝ) = p.σ) (hs : 0 < σ) :
    UniformEvaluation p.orderedModel (Quad.sizeQ k hs) (Quad.inputs k hs)
      (fun n v => Quad.signalReal p k σ n (Quad.cutoffQ k hs n) (Machine.bits v))
      (fun n v => Quad.receiveReal σ n (Quad.cutoffQ k hs n) (Machine.bits v)) := by
  let w := Quad.schedule p hk hσ hs
  refine collectEvaluation (p := p.orderedModel) rfl w fun n v r hr => ?_
  have hw : 2*(gridN (w.m n))^2 ≤ 2*(w.N n)^2 := by
    gcongr
    exact (w.dimensions n).1
  exact Quad.complete_grid p hk hσ (w.cutoff_checks n)
    (agree_rank fun i hi => hr i (hi.trans_le hw))

/-- v14, Lemma 3.3, lines 319-331, all clauses. Lean stage `n` is `q = n+1`.
First part. Let `k, σ > 0` be real numbers given by rational approximations.
For the grid sizes, rational scores and tables of the search of Theorem 3.1,
every clause of `UniformEvaluation` holds: strictly increasing `N_q`, both
inequalities of Eq. (3.6), a common linear growth bound, uniform convergence of
the receivers on compact intervals, excess cost at most `9 tau_q` on compact
state intervals outside finitely many rational states for all large `q`, and
convergence to the prescribed values. The tables take the values of the two
rational programs `readFirst` and `readSecond` at rational inputs. Also `N_q = O(q)`.
Second part. For fixed positive rational `k, σ`, the search that reads the
parameters exactly satisfies the same clauses, `N_q = O(q)`, and one description
with its score and tables takes at most `2^(C q)` bit operations, in the
bit-cost model of `BitCost`. -/
theorem lemma_3_3 :
    (∀ (k σ : ℝ) (hk : 0 < k) (hs : 0 < σ) (f g : ℕ → ℚ) (hf : NameOf f k) (hg : NameOf g σ),
      let p : Parameters := ⟨k,σ,hk,hs,RationalOrder.states⟩
      let a := tableInput p f g hf hg
      UniformEvaluation p (Oracle.dims a) (Oracle.scores a)
        (fun n v => Oracle.sent a n (Oracle.rad a n) (Machine.bits v))
        (fun n v => Oracle.received a n (Oracle.rad a n) (Machine.bits v)) ∧
      (∀ n (v : Machine.Word (Oracle.width a n)) (x : ℚ),
        (Oracle.readFirst a n (Oracle.rad a n) (Machine.bits v) x:ℝ) =
          Oracle.sent a n (Oracle.rad a n) (Machine.bits v) x ∧
        (Oracle.readSecond a n (Oracle.rad a n) (Machine.bits v) x:ℝ) =
          Oracle.received a n (Oracle.rad a n) (Machine.bits v) x) ∧
      ∃ D : ℕ, ∀ n, Oracle.dims a n ≤ D*(n+1)) ∧
    (∀ (k σ : ℚ) (hk : 0 < k) (hs : 0 < σ),
      let p : Parameters := ⟨k,σ,by exact_mod_cast hk,by exact_mod_cast hs,RationalOrder.states⟩
      UniformEvaluation p (Quad.sizeQ k hs) (Quad.inputs k hs)
        (fun n v => Quad.signalReal p k σ n (Quad.cutoffQ k hs n) (Machine.bits v))
        (fun n v => Quad.receiveReal σ n (Quad.cutoffQ k hs n) (Machine.bits v)) ∧
      (∀ n (v : Machine.Word (Quad.widthQ k hs n)) (x : ℚ),
        (Quad.gridFirst k σ n (Quad.cutoffQ k hs n) (Machine.bits v) x:ℝ) =
          Quad.signalReal p k σ n (Quad.cutoffQ k hs n) (Machine.bits v) x ∧
        (Quad.gridSecond σ n (Quad.cutoffQ k hs n) (Machine.bits v) x:ℝ) =
          Quad.receiveReal σ n (Quad.cutoffQ k hs n) (Machine.bits v) x) ∧
      (∃ D : ℕ, ∀ n, Quad.sizeQ k hs n ≤ D*(n+1)) ∧
      ∃ C : ℕ, BitCost.Batch (BitCost.atWord k hs)
        (BitCost.description (BitCost.atWord k hs) k hs) (fun x => 2^(C*(x.1+1)))) := by
  constructor
  · intro k σ hk hs f g hf hg p a
    have m : Oracle.Matches a p := tableInput_matches p hf hg
    exact ⟨real_evaluation m,
      fun n v x => ⟨Oracle.read_first _ _ _ _ _,Quad.read_ok _ _ _ _⟩,
      (Oracle.plan_correct m).2.2⟩
  · intro k σ hk hs p
    obtain ⟨_,_,_,hD,hC⟩ := BitCost.lemma_4_3_bits (p := p) (k := k) (σ := σ) rfl rfl hs
    exact ⟨rational_evaluation p rfl rfl hs,
      fun n v x => Quad.read_grid p rfl rfl _ _ _ x x,hD,hC⟩

end Wits.Gaussian.V14.Reading
