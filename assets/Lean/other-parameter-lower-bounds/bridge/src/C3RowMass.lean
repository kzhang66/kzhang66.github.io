/- AI-assisted. Directed Gaussian checks at all nonnegative offsets, followed
   by the mass floor in the precision of the observation certificate. -/
import C3RowPrice
import C3RowPhysical
namespace ContactsV3.Row
open Four Four.Row
noncomputable section
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

def weight72 (w : ℕ → ℕ) (i : ℕ) : ℝ := (w i:ℝ)/2^72

def kernelLow (H t : ℕ) := negVal (t^2*H^2) (2*30000^2)
def checkObs (H t y : ℕ) :=
  y*10^17*30000*scale ≤ 39894228040143267*H*kernelLow H t*2^72
instance (H t y : ℕ) : Decidable (checkObs H t y) := by unfold checkObs; infer_instance

def obsOK (H rad : ℕ) (y : ℕ → ℕ) :=
  (List.range (rad+1)).all (fun t => decide (checkObs H t (y t)))

theorem obs_bound {H t y : ℕ} {h : ℝ} (hh : h = (H:ℝ)/10^4)
    (ok : checkObs H t y) : (y:ℝ)/2^72 ≤ h/3*noise (t*(h/3)) := by
  have hs := posS
  have e := negVal_le (t^2*H^2) (2*30000^2) (by decide)
  have hh3 : h/3 = (H:ℝ)/30000 := by rw [hh];ring
  rw [hh3]
  push_cast at e
  rw [show -((t:ℝ)^2*H^2)/1800000000 = -(t*(H/30000:ℝ))^2/2 by ring] at e
  have hk : (y:ℝ)*10^17*30000*scale ≤ 39894228040143267*H*(kernelLow H t:ℝ)*2^72 := by
    unfold checkObs at ok
    exact_mod_cast ok
  unfold noise
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (mul_le_mul norm_const e
    (by positivity) (by unfold phi0;positivity)) (by positivity : (0:ℝ)≤H/30000))
  change (y:ℝ)/2^72 ≤ H/30000 * (39894228040143267/10^17*((kernelLow H t:ℝ)/scale))
  rw [div_mul_div_comm,div_mul_div_comm,div_le_div_iff₀ (by positivity) (by positivity)]
  linarith only [hk]

theorem get_map {α : Type} (f : ℕ → α) {n i : ℕ} (hi : i < n) (a : α) :
    ((List.range n).map f).getD i a = f i := by
  rw [List.getD_eq_getElem?_getD,List.getElem?_map,List.getElem?_range hi]
  rfl

def massRows (n rad : ℕ) (w y : ℕ → ℕ) :=
  (List.range n).map fun i => (List.range (rad+1)).map fun t => w i*y t/2^88

theorem masses_of_rows {g : Grid} {w y : ℕ → ℕ} {h : ℝ}
    (hh : h=(g.mesh:ℝ)/10^4) (hp : 0<h) (ho : g.obs=3)
    (ok : obsOK g.mesh g.rad y = true)
    (hm : g.masses = massRows g.n g.rad w y) : Masses g (weight72 w) h := by
  refine ⟨hh,hp,ho,fun _ _ => by unfold weight72;positivity,?_⟩
  intro i hi t ht
  have hj : Four.Row.dist t g.rad < g.rad+1 := by unfold Four.Row.dist;omega
  have hv : checkObs g.mesh (Four.Row.dist t g.rad) (y (Four.Row.dist t g.rad)) :=
    of_decide_eq_true (List.all_eq_true.mp ok _ (List.mem_range.mpr hj))
  have e := obs_bound hh hv
  have eq : noise (((Four.Row.dist t g.rad):ℝ)*(h/3)) = noise (((t:ℝ)-g.rad)*(h/3)) := by
    unfold noise
    rw [dist_cast,mul_pow,sq_abs,← mul_pow]
  rw [eq] at e
  rw [mass,if_pos ht,hm,massRows,get_map _ hi,get_map _ hj,mul_assoc]
  apply le_trans _ (mul_le_mul_of_nonneg_left e (by unfold weight72;positivity))
  apply le_trans (div_le_div_of_nonneg_right Nat.cast_div_le (by positivity : (0:ℝ) ≤ 2^56))
  unfold weight72
  push_cast
  exact le_of_eq (by ring)

end
end ContactsV3.Row
