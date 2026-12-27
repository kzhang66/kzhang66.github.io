/- AI-assisted. Measurable selection on a discrete lattice and one-step order. -/
import PhaseLift
import ContactOrder
import LBExpected
namespace ContactsV3.Link
open Four MeasureTheory
noncomputable section
set_option maxHeartbeats 2000000

def offer (c b h δ : ℝ) (R : ℝ → ℝ) (x : ℝ) (j : ℤ) :=
  c*h^2*((j:ℝ)+δ)^2 + R (b*x+h*((j:ℝ)+δ))
def best (c b h δ : ℝ) (R : ℝ → ℝ) (x : ℝ) :=
  ⨅ j : ℤ, offer c b h δ R x j

theorem offer_nn {c h : ℝ} (hc : 0 < c) {R : ℝ → ℝ} (hr : ∀ y, 0 ≤ R y)
    (b δ x : ℝ) (j : ℤ) : 0 ≤ offer c b h δ R x j :=
  add_nonneg (by positivity) (hr _)

theorem exists_letter {c h : ℝ} (hc : 0 < c) (hh : 0 < h)
    {R : ℝ → ℝ} (hr : ∀ y, 0 ≤ R y) (b δ x : ℝ) :
    ∃ i : ℤ, ∀ j : ℤ, offer c b h δ R x i ≤ offer c b h δ R x j := by
  let F := offer c b h δ R x
  obtain ⟨n,hn⟩ := exists_nat_gt (F 0/(c*h^2)+|δ|+1)
  let S := Finset.Icc (-(n:ℤ)) (n:ℤ)
  have h0 : (0:ℤ) ∈ S := Finset.mem_Icc.mpr ⟨by omega,by omega⟩
  obtain ⟨i,hi,he⟩ := Finset.exists_min_image S F ⟨_,h0⟩
  refine ⟨i,fun j => ?_⟩
  by_cases hj : j ∈ S
  · exact he j hj
  apply le_trans (he 0 h0)
  have h1 : (n:ℝ) < |(j:ℝ)| := by
    have hj' : (n:ℤ) < |j| := by
      by_contra! hn'
      exact hj (Finset.mem_Icc.mpr (abs_le.mp hn'))
    exact_mod_cast hj'
  have h2 : |(j:ℝ)| ≤ |(j:ℝ)+δ|+|δ| := by
    simpa only [add_sub_cancel_right] using abs_sub ((j:ℝ)+δ) δ
  have h3 : F 0/(c*h^2) ≤ ((j:ℝ)+δ)^2 := by
    nlinarith only [hn,h1,h2,sq_nonneg (|(j:ℝ)+δ|-1/2),sq_abs ((j:ℝ)+δ)]
  unfold offer
  apply le_trans _ (le_add_of_nonneg_right (hr _))
  rw [mul_comm]
  exact (div_le_iff₀ (by positivity : 0 < c*h^2)).mp h3

theorem selector {c h : ℝ} (hc : 0 < c) (hh : 0 < h)
    {R : ℝ → ℝ} (hr : ∀ y, 0 ≤ R y) (hm : Measurable R) (b δ : ℝ) :
    ∃ a : ℝ → ℤ, Measurable a ∧ ∀ x j, offer c b h δ R x (a x) ≤ offer c b h δ R x j := by
  classical
  let e := Denumerable.eqv ℤ
  let P (x : ℝ) (n : ℕ) := ∀ j, offer c b h δ R x (e.symm n) ≤ offer c b h δ R x j
  have he (x) : ∃ n, P x n := by
    obtain ⟨i,hi⟩ := exists_letter hc hh hr b δ x
    exact ⟨e i, by simpa only [P,Equiv.symm_apply_apply] using hi⟩
  have hf (j : ℤ) : Measurable (fun x => offer c b h δ R x j) := by unfold offer; fun_prop
  have hp (n) : MeasurableSet {x | P x n} := by
    simp only [P,Set.setOf_forall]
    exact MeasurableSet.iInter fun j => measurableSet_le (hf _) (hf j)
  exact ⟨fun x => e.symm (Nat.find (he x)),
    (measurable_of_countable _).comp (measurable_find he hp),fun x => Nat.find_spec (he x)⟩

theorem charged {c b h δ : ℝ} {R : ℝ → ℝ} {a : ℝ → ℤ}
    (ha : ∀ x j, offer c b h δ R x (a x) ≤ offer c b h δ R x j) (x : ℝ) :
    best c b h δ R x = offer c b h δ R x (a x) :=
  le_antisymm (ciInf_le (show BddBelow (Set.range (offer c b h δ R x)) from
    ⟨offer c b h δ R x (a x),fun _ ⟨j,hj⟩ => hj ▸ ha x j⟩) (a x))
    (le_ciInf (ha x))

theorem step {c b h δ : ℝ} (hc : 0 < c) (hb : 0 < b) (hh : 0 < h)
    {R : ℝ → ℝ} {a : ℝ → ℤ}
    (ha : ∀ x j, offer c b h δ R x (a x) ≤ offer c b h δ R x j)
    (x : ℝ) : a x-1 ≤ a (x+h/b) := by
  let i := a x
  let j := a (x+h/b)
  let U := b*x+h*((i:ℝ)+δ)
  let V := b*x+h+h*((j:ℝ)+δ)
  have h1 := ha x (j+1)
  have h2 := ha (x+h/b) (i-1)
  unfold offer at h1 h2
  rw [show a x=i by rfl] at h1
  rw [show a (x+h/b)=j by rfl,show b*(x+h/b)=b*x+h by field_simp; ring] at h2
  push_cast at h1 h2
  rw [show b*x+h*((j:ℝ)+1+δ)=V by unfold V; ring] at h1
  rw [show b*x+h+h*((i:ℝ)-1+δ)=U by unfold U; ring] at h2
  have hu : c*(U-b*x)^2+R U ≤ c*(V-b*x)^2+R V := by
    unfold U V at *
    linarith only [h1]
  have hv : c*(V-(b*x+h))^2+R V ≤ c*(U-(b*x+h))^2+R U := by
    unfold U V at *
    linarith only [h2]
  exact ContactOrder.order_implies_step i j (b*x) δ h hh
    (PhaseLift.contact_order hc (by linarith) hu hv)
end
end ContactsV3.Link
