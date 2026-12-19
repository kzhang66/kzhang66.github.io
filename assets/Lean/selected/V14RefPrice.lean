import V14RefReflect
import PracRulePrecision
import V13Linear
noncomputable section
namespace Wits.Gaussian.Reference.Rule.Block.Half
set_option maxRecDepth 60000
set_option maxHeartbeats 9000000
set_option Elab.async false
set_option exponentiation.threshold 1600

theorem reflect_sum (v : ℕ → ℤ) (hv : ∀ t ≤ 174720, v (174720-t) = v t)
    (h₀ : v 174720 = 0) :
    (∑ j ∈ Finset.range 174720, v j) =
      2*(∑ j ∈ Finset.range 87360, v j) + v 87360 := by
  have hz : v 0 = 0 := by simpa only [Nat.sub_self] using (hv 174720 le_rfl).trans h₀
  have hu : (∑ j ∈ Finset.range 87360, v (87360+j)) =
      ∑ j ∈ Finset.range 87360, v (j+1) := by
    rw [← Finset.sum_range_reflect (fun j => v (87360+j))]
    refine Finset.sum_congr rfl ?_
    intro j hj
    rw [Finset.mem_range] at hj
    exact (congrArg v (show 87360+(87360-1-j)=174720-(j+1) by omega)).trans (hv (j+1) (by omega))
  have hh := Finset.sum_range_succ' v 87360
  rw [Finset.sum_range_succ v 87360,hz,add_zero] at hh
  rw [show 174720=87360+87360 by rfl,Finset.sum_range_add,hu,← hh]
  ring

theorem terminal :
    (totalD basis0 174720 : ℤ) = 0 ∧ difference 174720 = 0 := by
  unfold difference
  rw [← basis_Ref,read_d all_reference inner_reference,read_e all_reference inner_reference,
      read_p all_reference inner_reference]
  rw [show ((174720:ℕ):ℤ)-87360=87360 by norm_num]
  simp [imom,wts_last inner_reference]

theorem as_sums (ps : List Head) (a n : ℕ) (d e p : ℕ) (h : Answers ps a n d e p) :
    (∑ j ∈ Finset.range n, (totalD ps (a+j):ℤ)) = d ∧
    (∑ j ∈ Finset.range n, ((totalE ps (a+j):ℤ) - totalP ps (a+j))) = (e:ℤ)-p := by
  rw [h.density,h.second,h.proj]
  simp only [portion,Nat.cast_sum,Finset.sum_sub_distrib,and_self]

theorem full_sums :
    (portion (totalD basis0) 0 174720 : ℤ) = referenceAccount.kept ∧
    (portion (totalE basis0) 0 174720 : ℤ) - portion (totalP basis0) 0 174720 =
        referenceAccount.second-referenceAccount.projected := by
  obtain ⟨h₁,h₂⟩ := half_and_center
  obtain ⟨hd,he⟩ := as_sums _ _ _ _ _ _ h₁
  obtain ⟨hd',he'⟩ := as_sums _ _ _ _ _ _ h₂
  simp only [Nat.zero_add] at hd he
  simp only [Finset.sum_range_one,add_zero] at hd' he'
  change (∑ j ∈ Finset.range 87360, difference j) = (halfE:ℤ)-halfP at he
  change difference 87360 = (midE:ℤ)-midP at he'
  simp only [portion,Nat.zero_add,Nat.cast_sum,← Finset.sum_sub_distrib]
  change _ ∧ (∑ j ∈ Finset.range 174720, difference j) = _
  rw [reflect_sum (fun j => (totalD basis0 j:ℤ))
        (fun t ht => congrArg Nat.cast (invariance t ht).1) terminal.1,
      reflect_sum difference (fun t ht => (invariance t ht).2) terminal.2,
      hd,hd',he,he']
  decide +kernel

theorem exact_parts :
    (statement (doubled pieces)).kept = referenceAccount.kept ∧
    (statement (doubled pieces)).second-(statement (doubled pieces)).projected =
      referenceAccount.second-referenceAccount.projected := by
  have he := full_sums
  rw [← basis_Ref,density_sum all_reference inner_reference,second_sum all_reference inner_reference,
      projection_sum all_reference inner_reference] at he
  exact he

theorem reference_totals :
    (statement (doubled pieces)).lost = referenceAccount.lost ∧
    (statement (doubled pieces)).total = referenceAccount.total := by
  constructor
  · rw [Account.lost,computed_mass_ref,exact_parts.1];rfl
  · rw [Account.total,computed_effort_ref,exact_parts.2];rfl

theorem benchmark_error :
    |referenceAccount.total-benchmark| < 1/10^32 := by
  have hr : fixedRef = packedPrice (doubled pieces) := packed_optimal all_reference inner_reference
  have hp : (statement (doubled pieces)).lost < 2/10^40 := by
    rw [reference_totals.1]
    exact actual_lost.1.2
  have he := actual_error all_reference inner_reference hp
  rw [reference_totals.2,← hr] at he
  exact (abs_sub_le _ fixedRef _).trans_lt ((add_lt_add he rounded_benchmark).trans (by norm_num))

theorem eq_6_3 :
    0.16692231009554064768261826809 < benchmark ∧
    benchmark < 0.16692231009554064768261826810 := by
  have hh := abs_lt.mp benchmark_error
  constructor <;> linarith only [hh.1,hh.2,actual_decimals.1,actual_decimals.2.1]

theorem eq_6_6_right : classical.optimum < 0.166922310095540647682618269 := by
  linarith only [eq_6_4_left,eq_6_3.2]

theorem upper_strict :
    classical.optimum < benchmark ∧ benchmark < 0.16692231009554064768261826810 :=
  ⟨sub_pos.mp eq_6_4_left,eq_6_3.2⟩

theorem full_scaled :
    166922310095540647682618268095939 < benchmark*10^33 ∧
    benchmark*10^33 < 166922310095540647682618268095960 := by
  obtain ⟨hu,hv⟩ := abs_lt.mp benchmark_error
  constructor <;> linarith only [hu,hv,stored_intervals.1,stored_intervals.2.1]

open V13 V11

theorem global_gap {a : ℝ} (ha : a*(1-a) = 1/25) :
    classical.optimum < 0.167 ∧
    0.793 < classical.cost (lin a) (lin a) - classical.optimum := by
  rw [(fixed_linear ha).2.2]
  constructor <;> linarith only [eq_6_6_right]

end Wits.Gaussian.Reference.Rule.Block.Half
