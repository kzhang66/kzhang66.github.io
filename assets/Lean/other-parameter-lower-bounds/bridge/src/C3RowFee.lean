/- AI-assisted. Convert signed displacements to the WITSROW2 action alphabet.
   Prices are deducted before multiplication and flooring. An overflowing
   displacement has zero price and clears all links. -/
import C3RowSample
namespace ContactsV3.Row
open Four.Row Finset
noncomputable section
set_option maxHeartbeats 2000000

def inside (g : Grid) (u : ℤ) := -(g.r:ℤ) ≤ u ∧ u ≤ (g.r:ℤ)
instance (g : Grid) (u : ℤ) : Decidable (inside g u) := by unfold inside;infer_instance

def act (g : Grid) (u : ℤ) : ℕ :=
  if inside g u then (u+g.r).toNat else g.star

theorem act_le (g : Grid) (u : ℤ) : act g u ≤ g.star := by
  unfold act inside Grid.star
  split <;> omega

theorem ordinary {g : Grid} {u : ℤ} (ha : act g u ≠ g.star) :
    ((act g u:ℤ)-g.r) = u := by
  unfold act inside at *
  split at ha
  next h => rw [if_pos h];omega
  next h => exact (ha rfl).elim

theorem can_follow {g : Grid} {u v : ℤ} (ord : u ≤ g.d+v) (l : List ℕ) :
    allowed g (act g v) (advance g (act g u) l) = true := by
  by_cases ha : act g v = g.star
  · simp [allowed,ha]
  by_cases hb : act g u = g.star
  · simp [advance,hb,allowed,List.headD]
  have h1 := ordinary ha
  have h2 := ordinary hb
  have h : act g u ≤ g.d + act g v := by omega
  simp [advance,hb,allowed,List.headD,h]

def path (g : Grid) (u : ℕ → ℤ) (i : ℕ) : ℕ → List ℕ
  | 0 => []
  | m+1 => act g (u i) :: path g u (i+1) m

def Ordered (g : Grid) (u : ℕ → ℤ) := ∀ i, i+1 < g.n → u i ≤ g.d + u (i+1)

theorem path_legal {g : Grid} {u : ℕ → ℤ} (hu : Ordered g u) :
    Legal g 0 [] (path g u 0 g.n) := by
  suffices ∀ i m l, i+m = g.n → (i < g.n → allowed g (act g (u i)) l = true) →
      Legal g i l (path g u i m) from this 0 g.n [] (by omega) (by simp [allowed,List.headD])
  intro i m
  induction m generalizing i with
  | zero =>
    intro l hn _
    rw [Nat.add_zero] at hn
    rw [path,hn]
    exact .stop l
  | succ m ih =>
    intro l hn ok
    rw [path]
    apply Legal.step _ _ _ _ (by omega) (act_le _ _) (ok (by omega))
    exact ih _ _ (by omega) (fun h => can_follow (hu i h) l)

def net (c h δ : ℝ) (p : ℤ → ℝ) (u : ℤ) := c*h^2*((u:ℝ)+δ)^2-p u

def edge (w : ℕ → ℝ) (p : ℤ → ℝ) (d i : ℕ) (b a : ℤ) :=
  min (w (i-1)) (w i) / ((d:ℝ)-1) * ∑ k ∈ Finset.Ioo a b, p k

structure Fees (g : Grid) (links : Links) (w : ℕ → ℝ) (p : ℤ → ℝ) (c h δ : ℝ) : Prop where
  d_ok : 2 ≤ g.d
  phase : |δ| ≤ 1/2
  cost_nn : 0 ≤ c
  weight_nn : ∀ i < g.n, 0 ≤ w i
  price_nn : ∀ u, 0 ≤ p u
  price_out : ∀ u, ¬inside g u → p u = 0
  move : ∀ i < g.n, ∀ a < g.star, (movement g i a:ℝ)/10^11 ≤
    w i * net c h δ p ((a:ℤ)-g.r)
  overflow : ∀ i < g.n, (movement g i g.star:ℝ)/10^11 ≤
    w i * (c*h^2*((g.r:ℝ)+1-|δ|)^2)
  adjacent : ∀ i < g.n, 0 < i → ∀ b < g.star, ∀ a ≤ b, b ≤ g.d+a →
    (links i b a:ℝ)/10^11 ≤ edge w p g.d i ((b:ℤ)-g.r) ((a:ℤ)-g.r)

variable {g : Grid} {links : Links} {w : ℕ → ℝ} {p : ℤ → ℝ} {c h δ : ℝ}

theorem movement_le (ok : Fees g links w p c h δ) {i : ℕ} (hi : i < g.n) (u : ℤ) :
    (movement g i (act g u):ℝ)/10^11 ≤ w i * net c h δ p u := by
  by_cases hu : inside g u
  · have ha : act g u < g.star := by unfold act Grid.star;rw [if_pos hu];unfold inside at hu;omega
    simpa only [ordinary ha.ne] using ok.move i hi (act g u) ha
  rw [act,if_neg hu,net,ok.price_out u hu,sub_zero]
  apply le_trans (ok.overflow _ hi)
  apply mul_le_mul_of_nonneg_left _ (ok.weight_nn _ hi)
  apply mul_le_mul_of_nonneg_left _ (mul_nonneg ok.cost_nn (sq_nonneg _))
  have he : (g.r:ℝ)+1 ≤ |(u:ℝ)| := by
    have e : (g.r:ℤ)+1 ≤ |u| := by unfold inside at hu;rw [le_abs];omega
    exact_mod_cast e
  have e : (g.r:ℝ)+1-|δ| ≤ |(u:ℝ)+δ| := by
    have t := abs_sub ((u:ℝ)+δ) δ
    rw [add_sub_cancel_right] at t
    linarith
  simpa only [sq_abs] using pow_le_pow_left₀ (by linarith [ok.phase,Nat.cast_nonneg (α:=ℝ) g.r]) e 2

theorem edge_le (ok : Fees g links w p c h δ) {i : ℕ} (hi : i < g.n) (hi' : 0 < i)
    (u v : ℤ) (l : List ℕ) :
    (link g links i (act g v) (advance g (act g u) l):ℝ)/10^11 ≤ edge w p g.d i u v := by
  have hn : 0 ≤ edge w p g.d i u v := by
    have e : (2:ℝ) ≤ g.d := by exact_mod_cast ok.d_ok
    exact mul_nonneg (div_nonneg (le_min (ok.weight_nn (i-1) (by omega)) (ok.weight_nn i hi))
      (by linarith)) (Finset.sum_nonneg fun _ _ => ok.price_nn _)
  unfold advance
  split
  · simpa only [link,Nat.cast_zero,zero_div] using hn
  · rw [link]
    split
    next h =>
      simpa only [ordinary h.2.1.ne,ordinary h.2.2.1.ne] using
        ok.adjacent i hi hi' _ h.2.2.1 _ h.2.2.2.1 h.2.2.2.2
    · simpa only [Nat.cast_zero,zero_div] using hn

end
end ContactsV3.Row
