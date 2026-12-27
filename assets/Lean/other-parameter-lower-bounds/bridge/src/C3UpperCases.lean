/- AI-assisted. Equation (3), standalone and projected row estimates. -/
import C3UpperTotal
import ContactK3
import ContactK4
import ContactK5
namespace ContactsV3.Upper
open MeasureTheory ProbabilityTheory PhaseLift
noncomputable section
set_option maxHeartbeats 4000000
variable {B K h b q l y v : ℝ} {s g d : ℝ → ℝ} {R : ℝ}
def Floor (B c b h : ℝ) : Prop :=
  ∀ G : ℝ → ℝ, Continuous G → (∃ C, ∀ y, |G y| ≤ C*(1+|y|)) →
    B ≤ Link.average c b h (risk G)

def Growth (g : ℝ → ℝ) := Continuous g ∧ ∃ B, 0 ≤ B ∧ ∀ y, |g y| ≤ 2*|y|+B
def P (s : ℝ → ℝ) := ∫ x, (s x-x)^2 ∂src

theorem test (hf : Floor B (K*eta h b q) b h)
    (ok : Shape h b) (hc : 0 < K*eta h b q)
    (hy : 0 < y) (hv : 0 ≤ v) (hw : v ≤ 1)
    (hs : Moments s g d R) (hp : Integrable (fun x => (s x-x)^2) src)
    (hg : Growth g) (l : ℝ) :
    B ≤ b^2*eta h b q*(K*P s+R)-Projected.delta h b q l y v*R+
      Projected.debit K h b q l y v := by
  obtain ⟨hcg,C,hC,hg⟩ := hg
  apply le_trans _ (total ok hc hy hv hw hs hp l)
  apply hf
  · unfold receiver;fun_prop
  refine ⟨3+b*C,fun x => ?_⟩
  have hb := ok.bpos
  apply (abs_add_le _ _).trans
  rw [abs_mul,abs_mul,abs_mul,abs_of_nonneg hv,abs_of_pos hb,abs_of_nonneg (sub_nonneg.mpr hw)]
  have hu := hg (x/b)
  rw [abs_div,abs_of_pos hb] at hu
  have hm := mul_le_mul_of_nonneg_left hu hb.le
  rw [mul_add,mul_left_comm b 2,mul_div_cancel₀ _ hb.ne'] at hm
  have ha := mul_le_mul_of_nonneg_right (show 1-v ≤ 1 by linarith) (mul_nonneg hb.le (abs_nonneg (g (x/b))))
  linarith only [ha,hm,mul_le_mul_of_nonneg_right hw (abs_nonneg x),show 0 ≤ b*C*|x| by positivity]

theorem plain_constants (hb : 0 < b) (hq : 0 < q) (h K : ℝ) :
    0 < (q+2-2*rho)/rho ∧ Projected.delta h b q 0 ((q+2-2*rho)/rho) 0 = 0 ∧
    Projected.debit K h b q 0 ((q+2-2*rho)/rho) 0 = A h b q (K*eta h b q) := by
  have hr : 0 < rho := by norm_num [rho]
  have hq' : 0 < q+2-2*rho := by unfold rho;linarith
  refine ⟨by positivity,?_,?_⟩
  · unfold Projected.delta Projected.slope Projected.T Projected.a eta
    field_simp;ring
  · unfold Projected.debit Projected.d0 Projected.T A PhaseLift.residual
    field_simp;ring

theorem eq3 (ok : Shape h b) (hc : 0 < K*eta h b q) (hq : 0 < q)
    (hs : Moments s g d R) (hp : Integrable (fun x => (s x-x)^2) src) :
    Link.average (K*eta h b q) b h (risk (fun x => b*g (x/b))) ≤
      b^2*eta h b q*(K*P s+R)+A h b q (K*eta h b q) := by
  obtain ⟨hy,ha,he⟩ := plain_constants ok.bpos hq h K
  have ht := total ok hc hy le_rfl zero_le_one hs hp 0
  rw [ha,he,zero_mul,sub_zero] at ht
  rw [show receiver b 0 g=(fun x => b*g (x/b)) by funext z;simp [receiver]] at ht
  exact ht

theorem eq6 (hf : Floor B (K*eta h b q) b h)
    (ok : Shape h b) (hc : 0 < K*eta h b q) (hq : 0 < q) (hk : 0 < eta h b q)
    (hs : Moments s g d R) (hp : Integrable (fun x => (s x-x)^2) src) (hg : Growth g) :
    (B-A h b q (K*eta h b q))/(b^2*eta h b q) ≤ K*P s+R := by
  obtain ⟨hy,ha,he⟩ := plain_constants ok.bpos hq h K
  have ht := test hf ok hc hy le_rfl zero_le_one hs hp hg 0
  rw [ha,he,zero_mul,sub_zero] at ht
  have hb := ok.bpos
  rw [div_le_iff₀ (by positivity)]
  linarith only [ht]

section
open ContactK3
theorem row3 (hf : Floor floorRows ((9/100)*eta stepSize dilation 9) dilation stepSize)
    (hs : Moments s g d R) (hp : Integrable (fun x => (s x-x)^2) src) (hg : Growth g) :
    floorRows ≤ mainScale*(9/100*P s+R)-penalty*R+shiftCost := by
  obtain ⟨h0,h1,h2,h3,h4,h5,h6,_,_,_,_,_,_,_,h7,h8⟩ := parameters
  obtain ⟨hy,hv,hw,_⟩ := weights_ok
  exact test hf ⟨h0,h1.le,h2,h3,h4,h5,h7,h8⟩ (mul_pos (by norm_num) h6) hy hv hw hs hp hg center
#print axioms row3
end

section
open ContactK4
theorem row4 (hf : Floor floorRows ((16/100)*eta stepSize dilation 7) dilation stepSize)
    (hs : Moments s g d R) (hp : Integrable (fun x => (s x-x)^2) src) (hg : Growth g) :
    floorRows ≤ mainScale*(16/100*P s+R)-penalty*R+shiftCost := by
  obtain ⟨h0,h1,h2,h3,h4,h5,h6,_,_,_,_,_,_,_,h7,h8⟩ := parameters
  obtain ⟨hy,hv,hw,_⟩ := weights_ok
  exact test hf ⟨h0,h1.le,h2,h3,h4,h5,h7,h8⟩ (mul_pos (by norm_num) h6) hy hv hw hs hp hg center
#print axioms row4
end

section
open ContactK5
theorem row5 (hf : Floor floorRows ((25/100)*eta stepSize dilation 5) dilation stepSize)
    (hs : Moments s g d R) (hp : Integrable (fun x => (s x-x)^2) src) (hg : Growth g) :
    floorRows ≤ mainScale*(25/100*P s+R)-penalty*R+shiftCost := by
  obtain ⟨h0,h1,h2,h3,h4,h5,h6,_,_,_,_,_,_,_,h7,h8⟩ := parameters
  obtain ⟨hy,hv,hw,_⟩ := weights_ok
  exact test hf ⟨h0,h1.le,h2,h3,h4,h5,h7,h8⟩ (mul_pos (by norm_num) h6) hy hv hw hs hp hg center
#print axioms row5
end

#print axioms eq3
#print axioms eq6
end
end ContactsV3.Upper
