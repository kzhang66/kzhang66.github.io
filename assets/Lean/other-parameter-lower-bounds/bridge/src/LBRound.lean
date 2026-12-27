/- AI-assisted. Rounding transfer with explicit, non-circular analytic obligations. -/
import LBScore
import LBTranslate
import LatticeTotal
namespace Four.Post
open MeasureTheory Finset Source Sample Lattice
open scoped ENNReal
noncomputable section
set_option maxHeartbeats 1800000
variable {n : ℕ}
def P (w x u : Fin n → ℝ) := ∑ i, w i * (u i - x i)^2
def tau (h p : ℝ) := h*(p-1/2)
def label (h b p a : ℝ) : ℤ := ⌊b*a/h+p⌋
def epsilon (h b p a : ℝ) := (label h b p a:ℝ)*h - b*a - tau h p
def adjusted (w u : Fin n → ℝ) (h b c p y : ℝ) :=
  b * mean w u ((y - tau h p)/b) + (1+c)*tau h p
def cross (w u : Fin n → ℝ) (h b c : ℝ) : ℝ :=
  ∫ p in (0:ℝ)..1, ∑ i, w i * (epsilon h b p (u i) - c*tau h p) *
    ∫ z, noise z * (b * mean w u ((b*u i + epsilon h b p (u i) + z)/b))
def rounded (w x u : Fin n → ℝ) (h b c p : ℝ) : ℝ≥0∞ :=
  ∑ i, ENNReal.ofReal (w i) * offer c (risk (adjusted w u h b c p))
    (b * x i) (label h b p (u i)*h)

def KernelBound (w : Fin n → ℝ) (h b c : ℝ) : Prop :=
  ∀ u : Fin n → ℝ, Monotone u →
    t h*b*(1-h^2/8)*(a0 c*R w u-a2 h b c*S w u) ≤ cross w u h b c
def AverageBound (w x : Fin n → ℝ) (h b c : ℝ) : Prop :=
  ∀ u : Fin n → ℝ, Monotone u →
    (∫⁻ p in Set.Ioc (0:ℝ) 1, rounded w x u h b c p) ≤
    ENNReal.ofReal (c*b^2*P w x u + b^3*m h*R w u +
      (∑ i, w i)*(1+c)^2*t h - 2*cross w u h b c)
theorem label_mono {h b : ℝ} (hh : 0 < h) (hb : 0 < b) (p : ℝ)
    {u : Fin n → ℝ} (hu : Monotone u) : Monotone (fun i => label h b p (u i)) := by
  intro i j hij
  apply Int.floor_mono
  exact add_le_add_right (div_le_div_of_nonneg_right
    (mul_le_mul_of_nonneg_left (hu hij) hb.le) hh.le) _

theorem actual {K : ℝ} (hk : 0 < K) {w : Fin n → ℝ} (hw : ∀ i, 0 < w i)
    (x u : Fin n → ℝ) (g : ℝ → ℝ) (hg : Measurable g) [Nonempty (Fin n)] :
    ENNReal.ofReal (K*P w x u+R w u) ≤
      ∑ i, ENNReal.ofReal (w i) * offer K (risk g) (x i) (u i) := by
  simp only [offer,mul_add,sum_add_distrib]
  apply ENNReal.ofReal_add_le.trans
  refine add_le_add ?_ (projected hw u g hg)
  rw [P, Finset.mul_sum, ENNReal.ofReal_sum_of_nonneg
    (fun i _ => mul_nonneg hk.le (mul_nonneg (hw i).le (sq_nonneg _)))]
  apply sum_le_sum
  intro i _
  rw [mul_left_comm, ENNReal.ofReal_mul (hw i).le]

def weights (N : ℕ) (w : ℕ → ℕ) (i : Fin (2*N+1)) : ℝ := (w i:ℝ)/2^72
def points (N : ℕ) (D : ℝ) (i : Fin (2*N+1)) : ℝ := X N D i
theorem transfer {N j : ℕ} {D h b c q K W : ℝ} {p : Params} {w : ℕ → ℕ}
    (ok : Valid K h b c q) (hk : 0 < K) (hj : 0 < j)
    (data : ValidInput p c h) (hn : p.n = 2*N+1) (hd : D = p.d*h/b)
    (hw : ∀ i, 0 < weights N w i) (hsum : (∑ i, weights N w i) = W)
    (hB : Bellman p w j) (hSamp : Sampling p w N h)
    (hC : KernelBound (weights N w) h b c)
    (hA : AverageBound (weights N w) (points N D) h b c) :
    Test N D K (fun i => (w i:ℝ)/2^72) (V h b c q W (j/10^11)) := by
  intro u g hu hg
  have hb := ok.bpos
  have hm := mean_cont hw u
  have each (r : ℝ) : ENNReal.ofReal ((j:ℝ)/10^11) ≤
      rounded (weights N w) (points N D) u h b c r := by
    have he := from_sampling p w N j data ok.hpos hn hB hSamp _
      (label_mono ok.hpos hb r hu) (adjusted (weights N w) u h b c r)
      (by unfold adjusted; fun_prop)
    refine he.trans_eq (sum_congr rfl ?_)
    intro i _
    simp only [points,X,weights,hd]
    rw [show b * (((i.val:ℝ)-N)*(p.d*h/b)) = ((i.val:ℝ)-N)*p.d*h by field_simp; ring]
  have lim := (setLIntegral_const (s := Set.Ioc (0:ℝ) 1) (μ := volume)
    (ENNReal.ofReal ((j:ℝ)/10^11))).symm.trans_le ((lintegral_mono each).trans (hA u hu))
  rw [Real.volume_Ioc, sub_zero, ENNReal.ofReal_one,mul_one] at lim
  have hjj : 0 < (j:ℝ)/10^11 := by positivity
  have rr := (ENNReal.toReal_le_toReal ENNReal.ofReal_ne_top ENNReal.ofReal_ne_top).mpr lim
  rw [ENNReal.toReal_ofReal hjj.le, ENNReal.toReal_ofReal
    ((ENNReal.ofReal_pos.mp ((ENNReal.ofReal_pos.mpr hjj).trans_le lim)).le)] at rr
  rw [← hsum]
  exact (ENNReal.ofReal_le_ofReal (row_transfer ok (hS hw u ok.qpos) (hC u hu) rr)).trans
    (actual hk hw (points N D) u g hg)
end
end Four.Post
