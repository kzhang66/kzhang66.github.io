/- AI-assisted. Combine the measurable optimal letter with the integral
   restoration. No boundedness of the price schedule is needed. -/
import C3Link
import C3LinkContact
namespace ContactsV3.Link
open Four MeasureTheory
noncomputable section
set_option maxHeartbeats 800000

def phase (c b h δ : ℝ) (R : ℝ → ℝ) :=
  ∫ x, density x * best c b h δ R x

def reduced (c b h δ : ℝ) (R : ℝ → ℝ) (a : ℝ → ℤ) (p : ℤ → ℝ) (x : ℝ) :=
  density x * (c*h^2*((a x:ℝ)+δ)^2 - p (a x) + R (b*x+h*((a x:ℝ)+δ)))

def restored (c b h δ : ℝ) (R : ℝ → ℝ) (a : ℝ → ℤ) (p : ℤ → ℝ) (d : ℕ) (x : ℝ) :=
  reduced c b h δ R a p x + link a p d ((d:ℝ)*(h/b)) x

theorem selected_meas {R : ℝ → ℝ} (hm : Measurable R) {a : ℝ → ℤ}
    (ha : Measurable a) (c b h δ : ℝ) :
    Measurable (fun x => offer c b h δ R x (a x)) := by
  have hz : Measurable (fun x => (a x:ℝ)) :=
    (measurable_of_countable (fun j : ℤ => (j:ℝ))).comp ha
  unfold offer; fun_prop

theorem jump {a : ℝ → ℤ} {u : ℝ} (hs : ∀ x, a x-1 ≤ a (x+u))
    (x : ℝ) (d : ℕ) : a x-d ≤ a (x+d*u) := by
  induction d with
  | zero => simp
  | succ d ih =>
    have hh := hs (x+d*u)
    rw [show x+((d.succ:ℕ):ℝ)*u=x+d*u+u by push_cast; ring]
    omega

theorem reduced_nn {c b h δ : ℝ} {R : ℝ → ℝ} (hr : ∀ y, 0 ≤ R y) (a : ℝ → ℤ)
    {p : ℤ → ℝ} (hb : ∀ j : ℤ, p j ≤ c*h^2*((j:ℝ)+δ)^2)
    (x : ℝ) : 0 ≤ reduced c b h δ R a p x :=
  mul_nonneg (density_nn _) (add_nonneg (sub_nonneg.mpr (hb _)) (hr _))

theorem restore_offer {c b h δ : ℝ} {R : ℝ → ℝ} (hr : ∀ y, 0 ≤ R y)
    {a : ℝ → ℤ} (ha : Measurable a) (hs : ∀ x, a x-1 ≤ a (x+h/b))
    (hi : Integrable (fun x => density x * offer c b h δ R x (a x)))
    {p : ℤ → ℝ} (hp : ∀ j, 0 ≤ p j) (hb : ∀ j : ℤ, p j ≤ c*h^2*((j:ℝ)+δ)^2)
    {d : ℕ} (hd : 2 ≤ d) (hu : 0 ≤ h/b) :
    Integrable (restored c b h δ R a p d) ∧
    (∫ x, restored c b h δ R a p d x) ≤ ∫ x, density x * offer c b h δ R x (a x) := by
  have hP : Integrable (priced a p) := by
    apply hi.mono' (priced_meas ha _).aestronglyMeasurable
    filter_upwards with x
    rw [Real.norm_eq_abs,priced,abs_of_nonneg (mul_nonneg (density_nn x) (hp _))]
    exact mul_le_mul_of_nonneg_left ((hb _).trans (le_add_of_nonneg_right (hr _))) (density_nn _)
  obtain ⟨hL,hv⟩ := restore ha hp hP hd hu hs
  have he : restored c b h δ R a p d =
      fun x => (density x * offer c b h δ R x (a x) - priced a p x) +
        link a p d (d*(h/b)) x := by
    funext x
    unfold restored reduced offer priced
    ring
  rw [he]
  refine ⟨(hi.sub hP).add hL,?_⟩
  rw [integral_add (f := fun x => density x * offer c b h δ R x (a x)-priced a p x) (hi.sub hP) hL,integral_sub hi hP]
  linarith only [hv]

theorem recover {c b h δ : ℝ} (hc : 0 < c) (hb : 0 < b) (hh : 0 < h)
    {R : ℝ → ℝ} (hr : ∀ y, 0 ≤ R y) (hm : Measurable R)
    (hi : Integrable (fun x => density x * offer c b h δ R x 0))
    {p : ℤ → ℝ} (hp : ∀ j, 0 ≤ p j) (hcap : ∀ j : ℤ, p j ≤ c*h^2*((j:ℝ)+δ)^2)
    {d : ℕ} (hd : 2 ≤ d) :
    ∃ a : ℝ → ℤ, Measurable a ∧ (∀ x, a x-1 ≤ a (x+h/b)) ∧
      (∀ x, a x-d ≤ a (x+d*(h/b))) ∧
      (∀ x, best c b h δ R x = offer c b h δ R x (a x)) ∧
      Integrable (fun x => density x * best c b h δ R x) ∧
      (∀ x, 0 ≤ restored c b h δ R a p d x) ∧
      Integrable (restored c b h δ R a p d) ∧
      (∫ x, restored c b h δ R a p d x) ≤ phase c b h δ R := by
  obtain ⟨a,ha,he⟩ := selector hc hh hr hm b δ
  have hs := step hc hb hh he
  have hi' : Integrable (fun x => density x * offer c b h δ R x (a x)) := by
    apply hi.mono' (density_meas.mul (selected_meas hm ha c b h δ)).aestronglyMeasurable
    filter_upwards with x
    rw [Real.norm_eq_abs,abs_of_nonneg (mul_nonneg (density_nn _) (offer_nn hc hr _ _ _ _))]
    exact mul_le_mul_of_nonneg_left (he x 0) (density_nn _)
  obtain ⟨hI,hL⟩ := restore_offer hr ha hs hi' hp hcap hd (by positivity)
  refine ⟨a,ha,hs,fun x => jump hs x d,charged he,?_,fun x =>
    add_nonneg (reduced_nn hr a hcap x) (link_nn a hp hd _ _),hI,?_⟩
  · simp_rw [charged he]
    exact hi'
  · unfold phase
    simp_rw [charged he]
    exact hL
end
end ContactsV3.Link
