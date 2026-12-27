/- AI-assisted. From a finite Bellman certificate to an arbitrary sampled receiver.
   The shifted integer positions are in lattice units. The receiver is measured
   in the same shifted units. The cost is in 10^-11 units. -/
import RowPotential
namespace Four.Row
noncomputable section
open Finset
set_option maxHeartbeats 2000000

def slots (g : Grid) := range ((g.n*g.d + g.star)*g.obs + 2*g.rad + 1)
def unit (g : Grid) : ℝ := 1000 * (g.mesh : ℝ)^2 / 2^56

def phi (g : Grid) (z : ℕ → ℝ) (i : ℕ) (h : List ℕ) : ℝ :=
  ∑ w ∈ slots g, potential (z w) (totals g w i h)

def charge (g : Grid) (z : ℕ → ℝ) (i a : ℕ) : ℝ :=
  if a = g.star then 0 else
  ∑ w ∈ slots g, (weight g i a w : ℝ) * ((pos g i a : ℝ) - z w)^2

def sampled (g : Grid) (z : ℕ → ℝ) (i : ℕ) : List ℕ → ℝ
  | [] => 0
  | a::xs => fee g i a + unit g * charge g z i a + sampled g z (i+1) xs

theorem seq_cast (f : ℕ → ℕ) (n : ℕ) :
    (sumSeq f n : ℝ) = ∑ t ∈ range n, (f t : ℝ) := by
  induction n with
  | zero => simp [sumSeq]
  | succ n ih => rw [sumSeq,Nat.cast_add, ih,sum_range_succ,add_comm]

theorem inc_nonneg (u m : ℕ) (p : ℕ × ℕ) : 0 ≤ inc u m p := by
  unfold inc
  positivity

theorem seq_bound (g : Grid) (i a : ℕ) (h x : List ℕ)
    (hi : i < g.n) (ha : a ≤ g.star)
    (hp : x <+: h) (ho : ordered g i (pos g i a) h) :
    (sumSeq (sample g i a x) (2*g.rad+1) : ℝ) ≤
      ∑ w ∈ slots g, inc (pos g i a) (weight g i a w) (totals g w i h) := by
  let loc := fun t => pos g i a*g.obs+t
  let obs := range (2*g.rad+1)
  have sub : obs.image loc ⊆ slots g := by
    intro w hw
    obtain ⟨t,ht,rfl⟩ := mem_image.mp hw
    have e := Nat.mul_le_mul_right g.obs
      (Nat.add_le_add (Nat.mul_le_mul_right g.d hi.le) ha)
    simp only [obs,mem_range] at ht
    simp only [slots,loc,pos,mem_range]
    omega
  refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg sub (fun _ _ _ => inc_nonneg _ _ _))
  rw [seq_cast, sum_image (by intro t _ r _ eq; exact Nat.add_left_cancel eq)]
  apply sum_le_sum
  intro t _
  have hw : weight g i a (loc t) = mass g i t := by simp [weight,loc]
  rw [hw]
  exact le_trans (sample_le_inc _ _ _ _ _ (ordered_prefix _ _ _ hp ho))
    (inc_prefix _ _ _ _ _ hp ho)

theorem sc_bound (g : Grid) (i a : ℕ) (h x : List ℕ)
    (hi : i < g.n) (ha : a ≤ g.star)
    (hp : x <+: h) (ho : ordered g i (pos g i a) h) :
    (scatter g i a x : ℝ) ≤ unit g *
      ∑ w ∈ slots g, inc (pos g i a) (weight g i a w) (totals g w i h) := by
  have hu : 0 ≤ unit g := by unfold unit; positivity
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (seq_bound _ _ _ _ _ hi ha hp ho) hu)
  unfold scatter
  split
  · rw [Nat.cast_zero]; positivity
  · let s := sumSeq (sample g i a x) (2*g.rad+1)
    unfold unit
    rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
    rw [mul_comm _ (s : ℝ), ← mul_assoc]
    exact_mod_cast Four.scatter_scale s g.mesh

theorem best_bound (g : Grid) (i a l : ℕ) (h : List ℕ)
    (hi : i < g.n) (ha : a ≤ g.star)
    (ho : ordered g i (pos g i a) h) :
    (best (scatter g i a) h l : ℝ) ≤ unit g *
      ∑ w ∈ slots g, inc (pos g i a) (weight g i a w) (totals g w i h) := by
  induction l with
  | zero => rw [best]; exact sc_bound _ _ _ _ _ hi ha List.nil_prefix ho
  | succ l ih =>
    rw [best,Nat.cast_max]
    exact max_le (sc_bound _ _ _ _ _ hi ha (List.take_prefix _ _) ho) ih

theorem ordinary_step (g : Grid) (i a : ℕ) (h : List ℕ) (z : ℕ → ℝ)
    (hi : i < g.n) (ha : a < g.star) (ho : ordered g i (pos g i a) h) :
    (best (scatter g i a) h g.limit : ℝ) + unit g * phi g z (i+1) (a::h)
       ≤ unit g * (phi g z i h + charge g z i a) := by
  have hu : 0 ≤ unit g := by unfold unit; positivity
  refine le_trans (add_le_add_right (best_bound _ _ _ _ _ hi ha.le ho) _) ?_
  rw [← mul_add]
  apply mul_le_mul_of_nonneg_left _ hu
  rw [phi, phi, charge, if_neg ha.ne, ← sum_add_distrib, ← sum_add_distrib]
  apply sum_le_sum
  intro w _
  exact update _ _ _ _ (weighted_bound _ _ _ _ _ ho)

theorem phi_empty (g : Grid) (z : ℕ → ℝ) (i : ℕ) : phi g z i [] = 0 := by
  simp [phi,potential,totals]

theorem phi_nonneg (g : Grid) (z : ℕ → ℝ) (i : ℕ) (h : List ℕ) : 0 ≤ phi g z i h :=
  sum_nonneg (fun _ _ => potential_nonneg _ _)

theorem star_zero (g : Grid) (i l : ℕ) (h : List ℕ) : best (scatter g i g.star) h l = 0 := by
  induction l with
  | zero => simp [best,scatter]
  | succ l ih => rw [best,ih]; simp [scatter]

theorem path_bound (g : Grid) (z : ℕ → ℝ) {i : ℕ} {h xs : List ℕ}
    (legal : Legal g i h xs) (ready : ∃ u, ordered g i u h) :
    (cost g i h xs : ℝ) ≤ sampled g z i xs + unit g * phi g z i h := by
  have hu : 0 ≤ unit g := by unfold unit; positivity
  induction legal with
  | stop h =>
    rw [cost,sampled,Nat.cast_zero,zero_add]
    exact mul_nonneg hu (phi_nonneg _ _ _ _)
  | step i h a xs hi ha ok _ ih =>
    rw [cost,sampled,Nat.cast_add,Nat.cast_add]
    by_cases eq : a = g.star
    · subst a
      rw [advance, if_pos rfl, star_zero, Nat.cast_zero, charge, if_pos rfl]
      have t := ih ⟨0,by simp [advance,ordered]⟩
      rw [advance, if_pos rfl, phi_empty] at t
      linarith only [t,mul_nonneg hu (phi_nonneg g z i h)]
    · have ho : ordered g i (pos g i a) h := by
        obtain ⟨u,hu'⟩ := ready
        cases h with
        | nil => trivial
        | cons b xs =>
          rw [ordered] at hu' ⊢
          simp [allowed,eq,List.headD] at ok
          refine ⟨hu'.1, ?_, hu'.2.2⟩
          unfold pos
          have e : (i-1)*g.d + g.d = i*g.d := by
            rw [← Nat.succ_mul,show (i-1).succ = i by omega]
          omega
      rw [advance, if_neg eq] at ih ⊢
      have t := ih ⟨pos g i a,by rw [ordered]; simp [ho]⟩
      linarith only [t,ordinary_step _ _ _ _ z hi (lt_of_le_of_ne ha eq) ho]

theorem sampled_sound (g : Grid) (table : List Node) (target : ℕ)
    (checked : verify g table target = true)
    (xs : List ℕ) (legal : Legal g 0 [] xs) (z : ℕ → ℝ) :
    (target : ℝ) ≤ sampled g z 0 xs := by
  have h := path_bound g z legal ⟨0,True.intro⟩
  rw [phi_empty,mul_zero,add_zero] at h
  exact le_trans (by exact_mod_cast verify_sound _ _ _ checked xs legal) h

end
end Four.Row
