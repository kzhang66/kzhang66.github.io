/- AI-assisted. The only projection identity needed by the upper comparison
   is equality of the expected posterior derivative and the receiver risk. -/
import C3UpperSite
namespace ContactsV3.Upper
open MeasureTheory ProbabilityTheory Four.Average PhaseLift
noncomputable section
set_option maxHeartbeats 4500000
variable {K h b q l y v : ℝ}

def correction (h b y v : ℝ) :=
  (1-v)^2*(b^3*m h + Projected.T h b * rho*y/2)

theorem pointwise (ok : Shape h b) (hc : 0 < K*eta h b q)
    (hy : 0 < y) (hv : 0 ≤ v) (hw : v ≤ 1)
    {g D : ℝ → ℝ} {a : ℝ} (s : Site (err g a) D) (x l : ℝ) :
    shifted (K*eta h b q) b h (risk (receiver b v g)) x ≤
      b^2*eta h b q*(K*(a-x)^2+Expect D)-Projected.delta h b q l y v*Expect D+
      Projected.debit K h b q l y v+correction h b y v*(risk g a-Expect D) := by
  obtain ⟨hi,hm⟩ := projected ok s hv hw
  have hi' := trial hc ok.hpos b x a (risk_nn _) hi
  have hu := (bare_bound ok s).2
  have hC := cross_lower ok s
  have hs := centered (l:=l) hy s.diff s.cost s.slope s.second
  have he : risk g a = Expect (sq (err g a)) := density g a
  let X := rho*y/2*(risk g a-Expect D)
  let E := b^3*m h*(risk g a-Expect D)+Projected.T h b * X
  let S := rho*Expect (timesZ2 D) - X
  let C := avg (fun p => ∫ z, cross h b (err g a) p z) + Projected.T h b * X/2
  let U := avg (bare h b (err g a))-E
  let M := avg (main b h a (risk (receiver b v g)))-(1-v)^2*E
  have h1 : S ≤ Projected.a l y*Expect D+Projected.d0 l y := by
    unfold S X Projected.a Projected.d0
    rw [he];linarith only [hs]
  have h2 : t h*b*r h*(Expect D-(b^2-1)/2*S) ≤ C := by
    unfold C S Projected.T
    linarith only [hC]
  have h3 : U ≤ b^3*m h*Expect D+t h-2*C := by
    unfold U C E
    rw [he];linarith only [hu]
  have h4 : M ≤ (1-v)^2*U+2*v*(1-v)*(b*m h*Expect D)+v^2 := by
    unfold M U
    linarith only [hm]
  have hm' := Projected.integrated h b (Expect D) S l y v C U (b*m h*Expect D) M
    ok.bpos ok.bbig ok.rpos hv hw h1 h2 h3 le_rfl h4
  rw [← sub_le_iff_le_add]
  apply Projected.regroup _ _ _ _ _ _ _ _ _ _ _ hm'
  unfold M E X correction
  linarith only [hi']

abbrev src := gaussianReal 0 25
def slope (d : ℝ → ℝ) (a : ℝ) := Expect (fun z => d (a+z))

structure Moments (s g d : ℝ → ℝ) (R : ℝ) : Prop where
  local_data : ∀ᵐ x ∂src, Site (err g (s x)) (fun z => d (s x+z))
  risk_int : Integrable (fun x => risk g (s x)) src
  risk_eq : (∫ x, risk g (s x) ∂src) = R
  slope_int : Integrable (fun x => slope d (s x)) src
  slope_eq : (∫ x, slope d (s x) ∂src) = R

theorem total (ok : Shape h b) (hc : 0 < K*eta h b q)
    (hy : 0 < y) (hv : 0 ≤ v) (hw : v ≤ 1)
    {s g d : ℝ → ℝ} {R : ℝ} (hs : Moments s g d R)
    (hp : Integrable (fun x => (s x-x)^2) src) (l : ℝ) :
    Link.average (K*eta h b q) b h (risk (receiver b v g)) ≤
      b^2*eta h b q*(K*(∫ x, (s x-x)^2 ∂src)+R)-Projected.delta h b q l y v*R+
      Projected.debit K h b q l y v := by
  let A := b^2*eta h b q
  let B := Projected.delta h b q l y v
  let C := Projected.debit K h b q l y v
  let D := correction h b y v
  let U := fun x => A*(K*(s x-x)^2+slope d (s x))-B*slope d (s x)+C+
    D*(risk g (s x)-slope d (s x))
  have h1 : Integrable (fun x => K*(s x-x)^2+slope d (s x)) src :=
    (hp.const_mul K).add hs.slope_int
  have h2 : Integrable (fun x => A*(K*(s x-x)^2+slope d (s x))-B*slope d (s x)) src :=
    (h1.const_mul A).sub (hs.slope_int.const_mul B)
  have h3 : Integrable (fun x => A*(K*(s x-x)^2+slope d (s x))-B*slope d (s x)+C) src :=
    h2.add (integrable_const C)
  have h4 : Integrable (fun x => risk g (s x)-slope d (s x)) src :=
    hs.risk_int.sub hs.slope_int
  have hu : Integrable U src := h3.add (h4.const_mul _)
  have hh : Link.average (K*eta h b q) b h (risk (receiver b v g)) ≤ ∫ x, U x ∂src := by
    refine integral_mono_of_nonneg (Filter.Eventually.of_forall (fun x =>
      shifted_nn hc b h x (risk_nn _))) hu ?_
    filter_upwards [hs.local_data] with x hx
    exact pointwise ok hc hy hv hw hx x l
  apply hh.trans_eq
  unfold U
  rw [integral_add h3 (h4.const_mul _),integral_add h2 (integrable_const _),
    integral_sub (h1.const_mul _) (hs.slope_int.const_mul _),
    integral_const_mul,integral_const_mul,integral_const_mul,
    integral_add (hp.const_mul _) hs.slope_int,integral_const_mul,
    integral_sub hs.risk_int hs.slope_int,hs.risk_eq,hs.slope_eq,sub_self,mul_zero,add_zero]
  simp [A,B,C]

#print axioms pointwise
#print axioms total
end
end ContactsV3.Upper
