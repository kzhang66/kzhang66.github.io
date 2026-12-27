import Projected
namespace ContactK5
open PhaseLift
noncomputable section
set_option maxHeartbeats 7000000
set_option maxRecDepth 8192
def stepSize : ℝ := (409/2000)
def spacing : ℝ := (204500000000000000/250436769549525739)
def dilation : ℝ := (250436769549525739/250000000000000000)
def mass0 : ℝ := 4738094525028740802582/2^72
def mass1 : ℝ := 4717103856049801008960/2^72
def B0 : ℝ := (63955814096+63973704178+64016044117+63973702197)/(4*10^11)
def B1 : ℝ := (63667076329+63683175980+63726702548+63683648483)/(4*10^11)
def endpoint : ℝ := (6353608273763/10000000000000)
theorem parameters :
    0 < stepSize ∧ stepSize < 1/4 ∧ 0 < dilation ∧ 1 ≤ dilation^2 ∧
    1 ≤ dilation^2*(1-t stepSize) ∧ 0 ≤ r stepSize ∧
    0 < eta stepSize dilation 5 ∧ eta stepSize dilation 5 < 1 ∧
    spacing = 4*stepSize/dilation ∧ 0 < spacing ∧ spacing < 2 ∧
    spacing^2*28/50 < 1 ∧ 0 < m0 spacing ∧ 0 < m1 spacing ∧
    dilation^2*(stepSize^2/20-3*stepSize^4/1120) ≥
      (dilation^2-1)*r stepSize*(1-rho) ∧
    dilation^4*stepSize^4*(1-stepSize^2/8)/1120 ≥
      (dilation^2-1)^2*r stepSize*(1/2-rho) := by
  norm_num [stepSize,spacing,dilation,eta,m,t,r,m0,m1,rho]

/-- Comparison of explicit constants. The row data are inputs. -/
theorem arithmetic :
    endpoint < value (25/100) spacing stepSize dilation 5 mass0 mass1 B0 B1 := by
  norm_num [endpoint,value,stepSize,spacing,dilation,mass0,mass1,B0,B1,eta,A,t,r,m,m0,m1,err,residual,rho]
def projectedTarget : ℝ := (6353741076769/10000000000000)
def center : ℝ := (93512257/500000000)
def youngScale : ℝ := (6281851021/1000000000)
def weight : ℝ := (870354481/250000000000)
def ratio : ℝ := (16/25)
def prior : ℝ := (4739682537791/10000000000000)
def penalty : ℝ := Projected.delta stepSize dilation 5 center youngScale weight
def shiftCost : ℝ := Projected.debit (25/100) stepSize dilation 5 center youngScale weight
def mainScale : ℝ := dilation^2*eta stepSize dilation 5
def floorRows : ℝ :=
  m0 spacing*(B0-mass0*err stepSize)+m1 spacing*(B1-mass1*err stepSize)-
    (25/100)*eta stepSize dilation 5*stepSize^2/96

theorem weights_ok : 0 < youngScale ∧ 0 ≤ weight ∧ weight ≤ 1 ∧
    0 ≤ ratio ∧ ratio < 1 ∧ 0 < mainScale ∧ 0 ≤ penalty ∧
    ratio*(25/100) = 16/100 := by
  norm_num [youngScale,weight,ratio,mainScale,penalty,Projected.delta,Projected.slope,
    stepSize,dilation,eta,m,t,r,Projected.T,Projected.a,rho,center]

theorem projected_arithmetic :
    ((1-ratio)*mainScale+ratio*penalty)*projectedTarget <
      (1-ratio)*(floorRows-shiftCost)+penalty*prior := by
  norm_num [projectedTarget,youngScale,weight,ratio,mainScale,penalty,Projected.delta,
    Projected.slope,stepSize,dilation,eta,m,t,r,Projected.T,Projected.a,rho,center,
    floorRows,spacing,m0,m1,B0,B1,mass0,mass1,err,shiftCost,Projected.debit,Projected.d0,prior]

theorem combine {J R : ℝ} (hp : prior ≤ ratio*J+(1-ratio)*R)
    (hr : floorRows ≤ mainScale*J-penalty*R+shiftCost) :
    projectedTarget < J := by
  obtain ⟨_,_,_,ha,hb,hc,hd,_⟩ := weights_ok
  exact Projected.eliminate ha hb hc hd hp hr projected_arithmetic

end
end ContactK5
