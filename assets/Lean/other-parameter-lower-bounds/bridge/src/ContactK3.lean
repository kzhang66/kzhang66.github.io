import Projected
namespace ContactK3
open PhaseLift
noncomputable section
set_option maxHeartbeats 7000000
set_option maxRecDepth 8192
def stepSize : ℝ := (4/25)
def spacing : ℝ := (200000000000000000/250267094093270477)
def dilation : ℝ := (250267094093270477/250000000000000000)
def mass0 : ℝ := 4737419901785083522934/2^72
def mass1 : ℝ := 4717316463333659722779/2^72
def B0 : ℝ := (31537247227+31548370612+31561752621+31548318523)/(4*10^11)
def B1 : ℝ := (31401263104+31411131861+31424652922+31410761122)/(4*10^11)
def endpoint : ℝ := (1563893732573/5000000000000)
theorem parameters :
    0 < stepSize ∧ stepSize < 1/4 ∧ 0 < dilation ∧ 1 ≤ dilation^2 ∧
    1 ≤ dilation^2*(1-t stepSize) ∧ 0 ≤ r stepSize ∧
    0 < eta stepSize dilation 9 ∧ eta stepSize dilation 9 < 1 ∧
    spacing = 5*stepSize/dilation ∧ 0 < spacing ∧ spacing < 2 ∧
    spacing^2*28/50 < 1 ∧ 0 < m0 spacing ∧ 0 < m1 spacing ∧
    dilation^2*(stepSize^2/20-3*stepSize^4/1120) ≥
      (dilation^2-1)*r stepSize*(1-rho) ∧
    dilation^4*stepSize^4*(1-stepSize^2/8)/1120 ≥
      (dilation^2-1)^2*r stepSize*(1/2-rho) := by
  norm_num [stepSize,spacing,dilation,eta,m,t,r,m0,m1,rho]

/-- Comparison of explicit constants. The row data are inputs. -/
theorem arithmetic :
    endpoint < value (9/100) spacing stepSize dilation 9 mass0 mass1 B0 B1 := by
  norm_num [endpoint,value,stepSize,spacing,dilation,mass0,mass1,B0,B1,eta,A,t,r,m,m0,m1,err,residual,rho]
def projectedTarget : ℝ := (1563917402599/5000000000000)
def center : ℝ := (25116687/500000000)
def youngScale : ℝ := (11214269743/1000000000)
def weight : ℝ := (532514763/250000000000)
def ratio : ℝ := (4/9)
def prior : ℝ := (166922310095540647682618169/1000000000000000000000000000)
def penalty : ℝ := Projected.delta stepSize dilation 9 center youngScale weight
def shiftCost : ℝ := Projected.debit (9/100) stepSize dilation 9 center youngScale weight
def mainScale : ℝ := dilation^2*eta stepSize dilation 9
def floorRows : ℝ :=
  m0 spacing*(B0-mass0*err stepSize)+m1 spacing*(B1-mass1*err stepSize)-
    (9/100)*eta stepSize dilation 9*stepSize^2/96

theorem weights_ok : 0 < youngScale ∧ 0 ≤ weight ∧ weight ≤ 1 ∧
    0 ≤ ratio ∧ ratio < 1 ∧ 0 < mainScale ∧ 0 ≤ penalty ∧
    ratio*(9/100) = 4/100 := by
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
end ContactK3
