/- AI-assisted. Weighted-variance potential and suffix monotonicity. -/
import LocalChecks
import RowHistory
namespace Four.Row
noncomputable section
set_option maxHeartbeats 2000000

def inc (u m : ℕ) (p : ℕ × ℕ) : ℝ :=
  m * ((p.1 : ℝ)*u - p.2)^2 / ((p.1 : ℝ)*(p.1+m))

def potential (z : ℝ) (p : ℕ × ℕ) : ℝ :=
  p.1 * ((p.2 : ℝ)/p.1 - z)^2

theorem potential_nonneg (z : ℝ) (p : ℕ × ℕ) : 0 ≤ potential z p := by
  unfold potential
  positivity

theorem update (u m : ℕ) (p : ℕ × ℕ) (z : ℝ) (hp : p.2 ≤ p.1*u) :
    inc u m p + potential z (m+p.1,m*u+p.2) ≤ potential z p + m*((u : ℝ)-z)^2 := by
  rcases p with ⟨b,y⟩
  simp only [inc,potential] at *
  push_cast
  by_cases hb : b = 0
  · have hy : y = 0 := by simp [hb] at hp; exact hp
    rw [hb,hy]
    by_cases hm : m = 0
    · simp [hm]
    · have h : (m : ℝ) ≠ 0 := by exact_mod_cast hm
      simp [h]
  · have hb' : 0 < (b : ℝ) := by exact_mod_cast Nat.pos_of_ne_zero hb
    have hbm : 0 < (b : ℝ) + m := by positivity
    rw [Four.variance_update _ _ _ _ _ hbm]
    apply le_of_eq
    rw [add_comm (m : ℝ) b]
    field_simp
    ring

theorem inc_snoc (g : Grid) (i u w m a : ℕ) (h : List ℕ)
    (ho : ordered g i u (h ++ [a])) :
    inc u m (totals g w i h) ≤ inc u m (totals g w i (h ++ [a])) := by
  let b := totals g w i h
  let c := totals g w i (h ++ [a])
  let v := pos g (i-h.length-1) a
  let s := weight g (i-h.length-1) a w
  have t : v ≤ u ∧ b.1*v ≤ b.2 ∧ c.1 = b.1+s ∧ c.2 = b.2+s*v :=
    snoc_totals g i u w a h ho
  have hu : b.2 ≤ b.1*u := weighted_bound g w i u h
    (ordered_prefix _ _ _ (List.prefix_append _ _) ho)
  change inc u m b ≤ inc u m c
  unfold inc
  by_cases hz : b.1 = 0
  · simp only [hz, Nat.cast_zero, zero_mul, div_zero]
    positivity
  have hb : 0 < (b.1 : ℝ) := by exact_mod_cast Nat.pos_of_ne_zero hz
  have hv : (b.1 : ℝ) * v ≤ b.2 := by exact_mod_cast t.2.1
  have hm : 0 ≤ (b.1 : ℝ)*u - b.2 := sub_nonneg.mpr (by exact_mod_cast hu)
  rw [t.2.2.1,t.2.2.2]
  push_cast
  convert Four.suffix_scatter b.1 m ((b.1 : ℝ)*u-b.2) s ((u : ℝ)-v) hb
    (by positivity) hm (by positivity) (by linarith) using 1
  ring

theorem inc_prefix (g : Grid) (i u w m : ℕ) {x y : List ℕ} (hp : x <+: y)
    (ho : ordered g i u y) :
    inc u m (totals g w i x) ≤ inc u m (totals g w i y) := by
  obtain ⟨z,rfl⟩ := hp
  induction z using List.reverseRecOn with
  | nil => simp
  | append_singleton z a ih =>
    rw [← List.append_assoc] at *
    exact le_trans (ih (ordered_prefix _ _ _ (List.prefix_append _ _) ho))
      (inc_snoc _ _ _ _ _ _ _ ho)

theorem sample_le_inc (g : Grid) (i a t : ℕ) (h : List ℕ)
    (ho : ordered g i (pos g i a) h) :
    (sample g i a h t : ℝ) ≤ inc (pos g i a) (mass g i t)
      (totals g (pos g i a*g.obs+t) i h) := by
  let p := totals g (pos g i a*g.obs+t) i h
  let bm := old g i a t 1 h
  let m := mass g i t
  have e : bm.1 = p.1 ∧ bm.2 + p.2 = p.1*pos g i a :=
    total_old g i a t 1 h ho
  have e2 : (p.1 : ℝ)*pos g i a - p.2 = bm.2 := by
    rw [sub_eq_iff_eq_add]
    exact_mod_cast e.2.symm
  change ((bm.2 * (bm.2 * m / (m+bm.1)) / bm.1 : ℕ) : ℝ) ≤ inc (pos g i a) m p
  unfold inc
  rw [e2, ← e.1]
  by_cases hzero : bm.1 = 0
  · simp [hzero]
  have hb : 0 < (bm.1 : ℝ) := by exact_mod_cast Nat.pos_of_ne_zero hzero
  rw [le_div_iff₀ (by positivity),add_comm (bm.1 : ℝ)]
  exact_mod_cast Four.scatter_floors bm.1 m bm.2

end
end Four.Row
