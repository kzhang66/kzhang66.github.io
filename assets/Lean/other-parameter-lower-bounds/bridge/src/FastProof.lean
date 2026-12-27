/- AI-assisted. Soundness of 96-bit parallel mass and first-moment lanes.
   No operation uses a machine integer. -/
import FastKernel
namespace Four.Row
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

def shift (x t : Nat) := x >>> (96*t)

theorem shift_add (x j t : Nat) : shift (shift x j) t = shift x (j+t) := by
  unfold shift
  rw [Nat.shiftRight_eq_div_pow,Nat.shiftRight_eq_div_pow,
    Nat.shiftRight_eq_div_pow,Nat.div_div_eq_div_mul,Nat.mul_add,Nat.pow_add]

theorem lane_shift (x j t : Nat) : lane (shift x j) t = lane x (j+t) := by
  exact congrArg (· % W) (shift_add x j t)

theorem shift_step (x t : Nat) : shift x (t+1) = shift x t / W := by
  rw [← shift_add]
  unfold shift W
  rw [Nat.shiftRight_eq_div_pow]

theorem lane_combine (x y c : Nat) (safe : ∀ t, c * lane x t + lane y t < W) :
    ∀ t, lane (c*x+y) t = c*lane x t+lane y t := by
  have step (t) (ht : shift (c*x+y) t = c*shift x t + shift y t) :
      shift (c*x+y) t = c*lane x t+lane y t + W*(c*shift x (t+1)+shift y (t+1)) := by
    rw [ht,shift_step,shift_step,Nat.mul_add,Nat.add_add_add_comm,
      Nat.mul_left_comm W c,← Nat.mul_add]
    change c * shift x t + shift y t =
      c * (shift x t % W + W * (shift x t / W)) + (shift y t % W + W * (shift y t / W))
    rw [Nat.mod_add_div,Nat.mod_add_div]
  have eq (t) : shift (c*x+y) t = c*shift x t + shift y t := by
    induction t with
    | zero => simp [shift]
    | succ t ih =>
      rw [shift_step,step t ih,Nat.add_mul_div_left _ _ (by decide : 0 < W),
        Nat.div_eq_of_lt (safe t),Nat.zero_add]
  intro t
  change shift (c*x+y) t % W = _
  rw [step t (eq t),Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (safe t)]

def streamOK (g : Grid) (P : Nat → Nat) (i : Nat) : Bool :=
  shift (P i) (2*g.rad+1) == 0 &&
  (List.range (2*g.rad+1)).all fun t =>
    lane (P i) t == mass g i t && decide (mass g i t ≤ 2^56)

theorem stream_spec (g : Grid) (P : Nat → Nat) (i : Nat) (hs : streamOK g P i = true)
    (t : Nat) : lane (P i) t = mass g i t ∧ mass g i t ≤ 2^56 := by
  simp only [streamOK,Bool.and_eq_true,beq_iff_eq,List.all_eq_true,
    List.mem_range,decide_eq_true_eq] at hs
  by_cases ht : t < 2*g.rad+1
  · exact hs.2 t ht
  have e : lane (P i) t = lane (shift (P i) (2*g.rad+1)) (t-(2*g.rad+1)) := by
    rw [lane_shift,Nat.add_sub_of_le (by omega)]
  rw [e,hs.1]
  simp [mass,lane,Nat.not_le.mpr (show 2*g.rad < t by omega), Nat.shiftRight_eq_div_pow]

theorem aggregate_spec (g : Grid) (P : Nat → Nat) (i a j : Nat) (h : List Nat)
    (hs : ∀ k, j ≤ k → k < j+h.length → streamOK g P (i-k) = true)
    (hd : g.d ≤ 250) (ha : a ≤ 255) (hl : j+h.length ≤ 60) :
    ∀ t,
    let p := aggregate P g.d g.obs i a j h
    let z := old g i a t j h
    lane p.1 t = z.1 ∧ lane p.2 t = z.2 ∧
      z.1 ≤ h.length*2^56 ∧ z.2 ≤ h.length*2^72 := by
  induction h generalizing j with
  | nil => simp [aggregate,old,lane,Nat.shiftRight_eq_div_pow]
  | cons b xs ih =>
    simp only [List.length_cons] at hs hl
    have hr := ih (j+1) (fun k hk hk' => hs k (by omega) (by omega)) (by omega)
    let gap := g.d*j+a-b
    let x := shift (P (i-j)) (gap*g.obs)
    let y := aggregate P g.d g.obs i a (j+1) xs
    have hg : gap ≤ 65536 := by
      have hle := Nat.mul_le_mul_right j hd
      unfold gap
      omega
    have hnow (t) : lane x t = mass g (i-j) (t+gap*g.obs) ∧ lane x t ≤ 2^56 := by
      have p := stream_spec g P (i-j) (hs j (by omega) (by omega)) (t+gap*g.obs)
      unfold x
      rw [lane_shift, Nat.add_comm _ t, p.1]
      exact ⟨rfl,p.2⟩
    have hm (t) : gap*lane x t ≤ 2^72 := by
      exact Nat.le_trans (Nat.mul_le_mul hg (hnow t).2) (by decide)
    have b1 (t) : lane x t + lane y.1 t ≤ (xs.length+1)*2^56 := by
      have hh : lane y.1 t ≤ xs.length*2^56 := (hr t).1.symm ▸ (hr t).2.2.1
      have := (hnow t).2
      omega
    have b2 (t) : gap*lane x t + lane y.2 t ≤ (xs.length+1)*2^72 := by
      have hh : lane y.2 t ≤ xs.length*2^72 := (hr t).2.1.symm ▸ (hr t).2.2.2
      have := hm t
      omega
    have e1 := lane_combine x y.1 1 (fun t => by rw [Nat.one_mul]; have := b1 t; unfold W; omega)
    have e2 := lane_combine x y.2 gap (fun t => by have := b2 t; unfold W; omega)
    simp only [Nat.one_mul] at e1
    intro t
    simp only [aggregate,old,List.length_cons]
    have et := (hnow t).1
    have e3 := (hr t).1
    have e4 := (hr t).2.1
    change lane y.1 t = _ at e3
    change lane y.2 t = _ at e4
    change lane (x+y.1) t = _ ∧ lane (gap*x+y.2) t = _ ∧ _
    rw [e1,e2,← et,← e3,← e4]
    exact ⟨rfl,rfl,b1 t,b2 t⟩


def scopeOK (g : Grid) (P : Nat → Nat) (i len : Nat) : Bool :=
  (List.range (len+1)).all fun k => streamOK g P (i-k)

theorem faster_eq (g : Grid) (P : Nat → Nat) (i a : Nat) (h : List Nat) (len : Nat)
    (hs : scopeOK g P i len = true) (hd : g.d ≤ 250) (ha : a ≤ 255)
    (hl : h.length ≤ len) (cap : len ≤ 59) :
    faster P g i a h = scatter g i a h := by
  simp only [scopeOK,List.all_eq_true,List.mem_range] at hs
  have e := aggregate_spec g P i a 1 h (fun k _ hk => hs k (by omega)) hd ha (by omega)
  let p := aggregate P g.d g.obs i a 1 h
  have es (n) : subtotal p.1 p.2 (P i) n = sumSeq (sample g i a h) n := by
    induction n with
    | zero => rfl
    | succ t ih =>
      have he := stream_spec g P i (hs 0 (by omega)) t
      rw [subtotal,sumSeq,ih,he.1]
      have h1 := (e t).1
      have h2 := (e t).2.1
      change lane p.1 t = _ at h1
      change lane p.2 t = _ at h2
      rw [h1,h2]
      rfl
  unfold faster scatter
  split
  · rfl
  · exact congrArg (fun n => n * 1000 * g.mesh * g.mesh / 2^56) (es _)

def fastFollows (P : Nat → Nat) (g : Grid) (x : Node) (a : Nat) (y : Node) : Bool :=
  y.site == x.site + 1 && decide (y.hist <+: advance g a x.hist) &&
    (decide (claim x a ≤ fee g x.site a + base y) ||
     decide (claim x a ≤ fee g x.site a + faster P g x.site a x.hist + base y))

def fastLocal (P : Nat → Nat) (g : Grid) (table : List Node) (x : Node) : Bool :=
  if x.site = g.n then base x == 0 else
    decide (x.hist.length ≤ g.limit) &&
    (List.range (g.star+1)).all fun a =>
       !allowed g a x.hist ||
       (decide (base x ≤ claim x a) &&
       (table.any (inherits x a) || table.any (fastFollows P g x a)))

theorem fast_local_sound (P : Nat → Nat) (g : Grid) (table : List Node) (x : Node)
    (len : Nat) (hs : scopeOK g P x.site len = true) (hd : g.d ≤ 250)
    (ha : g.star ≤ 255) (hl : x.hist.length ≤ len) (cap : len ≤ 59)
    (ok : fastLocal P g table x = true) : localOK g table x = true := by
  unfold fastLocal at ok
  unfold localOK
  by_cases endCase : x.site = g.n
  · rw [if_pos endCase] at ok ⊢
    exact ok
  rw [if_neg endCase,Bool.and_eq_true,List.all_eq_true] at ok ⊢
  refine ⟨ok.1,?_⟩
  intro a h
  have h' := ok.2 a h
  rw [List.mem_range] at h
  have eq : fastFollows P g x a = follows g x a := by
    funext y
    unfold fastFollows follows
    simp only [faster_eq g P x.site a x.hist len hs hd (by omega) hl cap]
  rw [eq] at h'
  exact h'

end Four.Row
