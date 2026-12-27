/- AI-assisted. Only prices strictly between consecutive displacement
   indices are included. Site weights are combined by a minimum. -/
import C3RowMass
namespace ContactsV3.Row
open Four.Row Finset
noncomputable section
set_option maxHeartbeats 3000000

def between (p : ℕ → ℕ) (b a : ℕ) := sumSeq (fun j => p (a+1+j)) (b-a-1)

theorem between_eq {a b r : ℕ} (p : ℕ → ℕ) (hb : b < 2*r+1) :
    (between p b a : ℝ)/10^6 =
      ∑ j ∈ Finset.Ioo ((a:ℤ)-r) ((b:ℤ)-r), price r p j := by
  rw [between,seq_cast,Finset.sum_div]
  apply Finset.sum_bij (fun i _ => ((a+1+i:ℕ):ℤ)-r)
  · intro i hi
    rw [Finset.mem_range] at hi
    rw [Finset.mem_Ioo];omega
  · intro i _ j _ he
    omega
  · intro j hj
    rw [Finset.mem_Ioo] at hj
    refine ⟨(j+r-a-1).toNat,Finset.mem_range.mpr (by omega),by omega⟩
  · intro i hi
    rw [Finset.mem_range] at hi
    rw [price_at (by omega : a+1+i < 2*r+1)]

def edgeFloor (p w : ℕ → ℕ) (d i b a : ℕ) :=
  min (w (i-1)) (w i)*between p b a*10^5/(2^72*(d-1))

theorem edgeFloor_le {d i b a r : ℕ} (hd : 2 ≤ d) (hb : b < 2*r+1) (p w : ℕ → ℕ) :
    (edgeFloor p w d i b a:ℝ)/10^11 ≤
    edge (weight72 w) (price r p) d i ((b:ℤ)-r) ((a:ℤ)-r) := by
  unfold edge weight72 edgeFloor
  rw [← between_eq p hb,min_div_div_right (by norm_num : (0:ℝ) ≤ 2^72)]
  apply le_trans (div_le_div_of_nonneg_right Nat.cast_div_le (by positivity : (0:ℝ)≤10^11))
  rw [Nat.cast_mul,Nat.cast_mul,Nat.cast_min,Nat.cast_mul,Nat.cast_sub (by omega)]
  push_cast
  have hs : (1:ℝ)<d := by exact_mod_cast (show 1<d by omega)
  have hh := sub_pos.mpr hs
  exact le_of_eq (by field_simp;ring)

def linksOK (g : Grid) (links : Links) (p w : ℕ → ℕ) :=
  (List.range g.n).all fun i =>
   i == 0 || (List.range g.star).all fun b =>
    (List.range (min (g.d+1) (b+1))).all fun q =>
      decide (links i b (b-q) ≤ edgeFloor p w g.d i b (b-q))

theorem links_sound {g : Grid} {links : Links} {p w : ℕ → ℕ}
    (hd : 2 ≤ g.d) (ok : linksOK g links p w = true)
    {i b a : ℕ} (hi : i < g.n) (hi' : 0 < i) (hb : b < g.star) (ha : a ≤ b)
    (h : b ≤ g.d+a) : (links i b a:ℝ)/10^11 ≤
      edge (weight72 w) (price g.r p) g.d i ((b:ℤ)-g.r) ((a:ℤ)-g.r) := by
  simp only [linksOK,List.all_eq_true,List.mem_range,Bool.or_eq_true,beq_iff_eq,
    decide_eq_true_eq] at ok
  have e := (ok i hi).resolve_left hi'.ne' b hb (b-a) (by omega)
  rw [Nat.sub_sub_self ha] at e
  exact le_trans (div_le_div_of_nonneg_right (Nat.cast_le.mpr e) (by positivity))
    (edgeFloor_le hd hb p w)

end
end ContactsV3.Row
