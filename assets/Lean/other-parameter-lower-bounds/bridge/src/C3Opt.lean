/- AI-assisted. Existence and feasibility for arbitrary positive coefficients at σ=5. -/
import SmallLoss
import JointCost
import C3Finite
namespace ContactsV3
open Wits.Gaussian Four MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal
noncomputable section
set_option maxHeartbeats 2400000

def param (k : ℝ) (hk : 0 < k) : Parameters := ⟨k,5,hk,by norm_num,fun _ => 0⟩
theorem param_source {k : ℝ} (hk : 0 < k) : (param k hk).source = gaussianReal 0 25 := by
  unfold Parameters.source
  congr 1
  ext
  norm_num [param]

theorem original {k : ℝ} (hk : 0 < k) :
    (param k hk).optimum ≤ (Four.optimum k).toReal := by
  rw [← ENNReal.ofReal_le_iff_le_toReal (finite_optimum _).ne]
  refine le_iInf fun f => le_iInf fun hf => le_iInf fun g => le_iInf fun hg => ?_
  by_cases ht : expected k f g = ⊤
  · rw [ht]; exact le_top
  rw [ENNReal.ofReal_le_iff_le_toReal ht]
  obtain ⟨hu,hv,hw⟩ := finitePair hk hf hg ht
  let s := fun x : ℝ => x + f x
  have hd : ∀ x, s x - x = f x := fun x => by simp [s]
  have ha : Admissible (gaussianReal 0 25) s g :=
    ⟨measurable_id.add hf,hg,by simp_rw [hd]; exact hu,hv⟩
  rw [hw, Parameters.optimum, param_source]
  have hh := cost_lower (K := k^2) (sq_pos_of_pos hk) ha
  unfold J at hh
  simp_rw [hd] at hh
  exact hh

def effort (s : ℝ → ℝ) := ∫ x, (s x-x)^2 ∂gaussianReal 0 25
def riskTerm (s g : ℝ → ℝ) := ∫ p, squareErr s g p ∂(gaussianReal 0 25).prod Wits.Gaussian.noise

structure Winner (k : ℝ) (hk : 0 < k) where
  s : ℝ → ℝ
  g : ℝ → ℝ
  ready : Admissible (gaussianReal 0 25) s g
  fitted : g = post ((gaussianReal 0 25).map s)
  attained : (param k hk).optimum = k^2*effort s+riskTerm s g

theorem existsWinner {k : ℝ} (hk : 0 < k) : Nonempty (Winner k hk) := by
  let p := param k hk
  obtain ⟨r,_,ha,ho⟩ := p.optimum_attained
  have hf := p.optimal_receiver ho
  have he : p.source = gaussianReal 0 25 := param_source hk
  unfold Parameters.cost at ho
  rw [he] at ha ho hf
  exact ⟨⟨p.T r,p.d r,ha,hf,ho.symm⟩⟩

theorem feasible {k a : ℝ} {hk : 0 < k} (w : Winner k hk) (ha : 0 < a) :
    (param a ha).optimum ≤ a^2*effort w.s+riskTerm w.s w.g := by
  rw [Parameters.optimum,param_source]
  exact cost_lower (sq_pos_of_pos ha) w.ready

#print axioms original
#print axioms existsWinner
#print axioms feasible
end
end ContactsV3
