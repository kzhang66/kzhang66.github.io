import RdLemma33
import OracleCover

/-!
Theorem 3.4 for the tables and the retained lists of the search of
Theorem 3.1. Stage n in Lean is q = n+1 in the paper.
-/
open MeasureTheory ProbabilityTheory Set Filter Topology
noncomputable section
namespace Wits.Gaussian.V14.Reading
open Parameters Search Grid Cutoff
set_option maxHeartbeats 1000000

/-- The retained list is `{v : f(v) ≤ min f + 3 η}`. -/
theorem retained_list_iff {m : ℕ} (n : ℕ) (f : Machine.Word m → ℚ) (v : Machine.Word m) :
    v ∈ Machine.survivors n f ↔ ∀ w, (f v:ℝ) ≤ f w + 3*η n := by
  have key : v ∈ Machine.survivors n f ↔ f v ≤ Machine.minScore f + 3*Machine.delta n := by
    simp [Machine.survivors,Machine.words]
  have cast (a b : ℚ) : a ≤ b + 3*Machine.delta n ↔ (a:ℝ) ≤ b + 3*η n := by
    rw [← Rat.cast_le (K := ℝ)]
    push_cast
    rw [Machine.delta_eq]
  rw [key]
  constructor
  · intro h w
    refine (cast _ _).mp (h.trans ?_)
    have hw : Machine.minScore f ≤ f w :=
      Finset.min'_le _ _ (Finset.mem_image_of_mem _ (Finset.mem_univ _))
    linarith
  · intro h
    obtain ⟨w,_,hw⟩ := Finset.mem_image.mp
      (show Machine.minScore f ∈ (Machine.words m).image f from Finset.min'_mem _ _)
    rw [← hw]
    exact (cast _ _).mpr (h w)

/-- v14, Theorem 3.4, lines 444-446, for the tables of Theorem 3.1.
Lean stage `n` is `q = n+1`.
First part. Let `k, σ > 0` be real numbers given by rational approximations. For
every `b ≥ 1` the program `Oracle.stage` gives a stage with `b ≤ q ≤ C b` at which
every optimal pair is closer than `2^(-b)`, in the distance `d_act` of both
actions, to the tables of some word in the retained list `A_q`. The list consists
of the words whose score is at most the least score plus `3 η_q`.
Second part. For fixed positive rational `k, σ` the same holds for the search that
reads the parameters exactly, and computing all stages through `q`, with the
list, takes at most `2^(D b^2)` bit operations in the model of `BitCost`.
`CountedScan` says that the counted scan returns exactly this list. -/
theorem theorem_3_4_tables :
    (∀ (k σ : ℝ) (hk : 0 < k) (hs : 0 < σ) (f g : ℕ → ℚ) (hf : NameOf f k) (hg : NameOf g σ),
      let p : Parameters := ⟨k,σ,hk,hs,RationalOrder.states⟩
      let a := tableInput p f g hf hg
      (∀ n v, v ∈ Oracle.keep a n ↔
        ∀ w, (Oracle.scores a n v:ℝ) ≤ Oracle.scores a n w + 3*η n) ∧
      ∃ C : ℕ, ∀ b : ℕ, 1 ≤ b →
        let n := Oracle.stage a b
        b ≤ n+1 ∧ n+1 ≤ C*b ∧
        ∀ t h, Admissible p.source t h → p.cost t h = p.optimum →
          ∃ v ∈ Oracle.keep a n,
            let s := Oracle.sent a n (Oracle.rad a n) (Machine.bits v)
            let d := Oracle.received a n (Oracle.rad a n) (Machine.bits v)
            RationalStep s ∧ RationalStep d ∧ Admissible p.source s d ∧
            p.act s d t h < (1/2:ℝ)^b) ∧
    (∀ (k σ : ℚ) (hk : 0 < k) (hs : 0 < σ),
      let p : Parameters := ⟨k,σ,by exact_mod_cast hk,by exact_mod_cast hs,RationalOrder.states⟩
      (∀ n v, v ∈ Quad.listQ k hs n ↔
        ∀ w, (Quad.inputs k hs n v:ℝ) ≤ Quad.inputs k hs n w + 3*η n) ∧
      ∃ H T S C D : ℕ, BitCost.Rates k hs H T S ∧ CountedScan k hs H T S ∧
        ∀ b : ℕ, 1 ≤ b →
        let n := Quad.coverIndex k hs b
        b ≤ n+1 ∧ n+1 ≤ C*b ∧ BitCost.through k hs H T S n ≤ 2^(D*b^2) ∧
        ∀ t h, Admissible p.source t h → p.cost t h = p.optimum →
          ∃ v ∈ Quad.listQ k hs n,
            let s := Quad.signalReal p k σ n (Quad.cutoffQ k hs n) (Machine.bits v)
            let d := Quad.receiveReal σ n (Quad.cutoffQ k hs n) (Machine.bits v)
            RationalStep s ∧ RationalStep d ∧ Admissible p.source s d ∧
            p.act s d t h < (1/2:ℝ)^b) := by
  constructor
  · intro k σ hk hs f g hf hg p a
    have m : Oracle.Matches a p := tableInput_matches p hf hg
    refine ⟨fun n v => retained_list_iff n _ v,?_⟩
    obtain ⟨C,hC⟩ := Oracle.stage_linear a
    refine ⟨C,fun b hb => ⟨(hC b hb).1,(hC b hb).2,fun t h ht ho => ?_⟩⟩
    obtain ⟨v,hv,h1,h2,h3,_,h5⟩ := Oracle.coverage m b t h ht ho
    rw [Oracle.program_scores m] at hv
    exact ⟨v,hv,h1,h2,h3,h5⟩
  · intro k σ hk hs p
    refine ⟨fun n v => retained_list_iff n _ v,?_⟩
    obtain ⟨H,T,S,C,D,hr,h⟩ :=
      BitCost.theorem_4_5_bits (p := p) (k := k) (σ := σ) rfl rfl hs
    refine ⟨H,T,S,C,D,hr,check_scan hr,fun b hb => ?_⟩
    obtain ⟨h1,h2,h3,h4⟩ := h b hb
    refine ⟨h1.trans (Nat.le_succ _),h2,h3,fun t d ht ho => ?_⟩
    obtain ⟨v,hv,g1,g2,g3,_,g5⟩ := h4 t d ht ho
    exact ⟨v,hv,g1,g2,g3,g5⟩

end Wits.Gaussian.V14.Reading
