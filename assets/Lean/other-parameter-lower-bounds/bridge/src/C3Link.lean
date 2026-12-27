/- AI-assisted. Formula (5) for a measurable integer contact. -/
import Intermediate
import LBExpected
namespace ContactsV3.Link
open Four MeasureTheory ProbabilityTheory Finset
noncomputable section
set_option maxHeartbeats 400000

def priced (a : ℝ → ℤ) (p : ℤ → ℝ) (x : ℝ) := density x * p (a x)

def levels (a : ℝ → ℤ) (p : ℤ → ℝ) (D x : ℝ) :=
  ∑ j ∈ Finset.Ioo (a (x+D)) (a x), p j

def link (a : ℝ → ℤ) (p : ℤ → ℝ) (d : ℕ) (D x : ℝ) :=
  min (density x) (density (x+D)) / ((d:ℝ)-1) * levels a p D x

theorem density_nn (x : ℝ) : 0 ≤ density x := by
  rw [source_eq]; exact gaussianPDFReal_nonneg _ _ _

theorem density_meas : Measurable density := by
  unfold density noise; fun_prop

theorem density_int : Integrable density := by
  rw [show density = gaussianPDFReal 0 25 from funext source_eq]
  exact integrable_gaussianPDFReal _ _

theorem density_order {x y : ℝ} (h : |x| ≤ |y|) : density y ≤ density x := by
  have h2 := pow_le_pow_left₀ (abs_nonneg _) h 2
  rw [sq_abs,sq_abs] at h2
  unfold density noise
  apply div_le_div_of_nonneg_right _ (by norm_num)
  apply mul_le_mul_of_nonneg_left _ (by unfold phi0; positivity)
  exact Real.exp_le_exp.mpr (by linarith)

theorem interior_density (x : ℝ) {u : ℝ} (hu : 0 ≤ u) {i d : ℕ} (hi : i ≤ d) :
    min (density x) (density (x+d*u)) ≤ density (x+i*u) := by
  have h0 : x ≤ x+i*u := le_add_of_nonneg_right (by positivity)
  have h1 : x+i*u ≤ x+d*u := by gcongr
  rcases le_total (x+i*u) 0 with h|h
  · apply le_trans (min_le_left _ _) (density_order _)
    rw [abs_of_nonpos h,abs_of_nonpos (h0.trans h)]
    exact neg_le_neg h0
  · apply le_trans (min_le_right _ _) (density_order _)
    rw [abs_of_nonneg h,abs_of_nonneg (h.trans h1)]
    exact h1

theorem priced_meas {a : ℝ → ℤ} (ha : Measurable a) (p : ℤ → ℝ) :
    Measurable (priced a p) :=
  density_meas.mul ((measurable_of_countable p).comp ha)

theorem priced_int {a : ℝ → ℤ} (ha : Measurable a)
    {p : ℤ → ℝ} (hp : ∀ j, 0 ≤ p j) {B : ℝ} (hb : ∀ j, p j ≤ B) :
    Integrable (priced a p) := by
  apply (density_int.mul_const B).mono' (priced_meas ha p).aestronglyMeasurable
  filter_upwards with x
  rw [Real.norm_eq_abs,priced,abs_of_nonneg (mul_nonneg (density_nn x) (hp _))]
  exact mul_le_mul_of_nonneg_left (hb _) (density_nn x)

theorem priced_finite {a : ℝ → ℤ} (ha : Measurable a)
    {p : ℤ → ℝ} (hp : ∀ j, 0 ≤ p j) (hs : (Function.support p).Finite) :
    Integrable (priced a p) := by
  classical
  apply priced_int ha hp (B := ∑ j ∈ hs.toFinset, p j)
  intro j
  by_cases h : p j = 0
  · rw [h]; exact Finset.sum_nonneg (fun i _ => hp i)
  · exact Finset.single_le_sum (fun i _ => hp i) (hs.mem_toFinset.mpr h)

theorem link_meas {a : ℝ → ℤ} (ha : Measurable a) (p : ℤ → ℝ) (d : ℕ) (D : ℝ) :
    Measurable (link a p d D) := by
  have hD : Measurable (fun x : ℝ => x + D) := by fun_prop
  let F := fun t : ℤ × ℤ => ∑ j ∈ Finset.Ioo t.1 t.2, p j
  have hl : Measurable (levels a p D) := by
    change Measurable (F ∘ (fun x => (a (x+D),a x)))
    exact (measurable_of_countable F).comp ((ha.comp hD).prodMk ha)
  exact ((density_meas.min (density_meas.comp hD)).div_const ((d:ℝ)-1)).mul hl

theorem link_nn (a : ℝ → ℤ) {p : ℤ → ℝ} (hp : ∀ j, 0 ≤ p j)
    {d : ℕ} (hd : 2 ≤ d) (D x : ℝ) : 0 ≤ link a p d D x := by
  have hd' : (2:ℝ) ≤ d := by exact_mod_cast hd
  exact mul_nonneg (div_nonneg (le_min (density_nn _) (density_nn _)) (by linarith))
    (Finset.sum_nonneg (fun i _ => hp i))

theorem point {a : ℝ → ℤ} {p : ℤ → ℝ} (hp : ∀ j, 0 ≤ p j)
    {d : ℕ} (hd : 2 ≤ d) {u : ℝ} (hu : 0 ≤ u) (hstep : ∀ x, a x - 1 ≤ a (x+u))
    (x : ℝ) :
    ((d:ℝ)-1) * link a p d (d*u) x ≤
      ∑ i ∈ Finset.Ioo 0 d, priced a p (x+i*u) := by
  have hd' : (2:ℝ) ≤ d := by exact_mod_cast hd
  have hstep' (i : ℕ) (_ : i < d) : a (x+i*u) - 1 ≤ a (x+((i+1:ℕ):ℝ)*u) := by
    rw [show x+((i+1:ℕ):ℝ)*u = x+i*u+u by push_cast; ring]
    exact hstep _
  have h := Intermediate.charge (fun i => a (x+i*u)) p (fun i => density (x+i*u)) d
    hstep' hp (fun i => density_nn _) (by
      intro i hi
      simp only [Nat.cast_zero,zero_mul,add_zero]
      exact interior_density x hu (Finset.mem_Ioo.mp hi).2.le)
  simp only [Nat.cast_zero,zero_mul,add_zero] at h
  unfold link levels
  rw [← mul_assoc,mul_div_cancel₀ _ (by linarith : (d:ℝ)-1 ≠ 0)]
  exact h

theorem restore {a : ℝ → ℤ} (ha : Measurable a) {p : ℤ → ℝ}
    (hp : ∀ j, 0 ≤ p j) (hi : Integrable (priced a p))
    {d : ℕ} (hd : 2 ≤ d) {u : ℝ} (hu : 0 ≤ u) (hstep : ∀ x, a x - 1 ≤ a (x+u)) :
    Integrable (link a p d (d*u)) ∧
    (∫ x, link a p d (d*u) x) ≤ ∫ x, priced a p x := by
  have hd' : (2:ℝ) ≤ d := by exact_mod_cast hd
  let f := fun (i : ℕ) (x : ℝ) => priced a p (x+i*u)
  have hf (i : ℕ) (_ : i ∈ Finset.Ioo 0 d) : Integrable (f i) := hi.comp_add_right _
  have hs := integrable_finset_sum _ hf
  have hl : Integrable (link a p d (d*u)) := by
    apply hs.mono' (link_meas ha _ _ _).aestronglyMeasurable
    filter_upwards with x
    rw [Real.norm_eq_abs,abs_of_nonneg (link_nn a hp hd _ _)]
    exact le_trans (le_mul_of_one_le_left (link_nn a hp hd _ _) (by linarith : 1 ≤ (d:ℝ)-1))
      (point hp hd hu hstep x)
  refine ⟨hl,?_⟩
  have h := integral_mono (hl.const_mul ((d:ℝ)-1)) hs (point hp hd hu hstep)
  rw [integral_const_mul, integral_finset_sum _ hf] at h
  have he (i : ℕ) : (∫ x, f i x) = ∫ x, priced a p x := integral_add_right_eq_self (μ:=volume) (priced a p) (i*u)
  simp only [he, Finset.sum_const,Nat.card_Ioo,Nat.sub_zero,nsmul_eq_mul,
    Nat.cast_sub (show 1 ≤ d by omega),Nat.cast_one] at h
  exact le_of_mul_le_mul_left h (by linarith)
end
end ContactsV3.Link
