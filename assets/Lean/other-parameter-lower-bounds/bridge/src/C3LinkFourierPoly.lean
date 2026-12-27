/- AI-assisted. Signed normalized Bernoulli polynomials are specified by
explicit rational coefficients. The derivative, boundary and magnitude
certificates below are checked by the kernel. -/
import PhaseLift
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Tactic.IntervalCases

noncomputable section
namespace ContactsV3.Link
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

def Q : ℕ → ℝ → ℝ
  | 0 => fun _ => (-1)
  | 1 => fun x => (-1/2) + (1) * x^1
  | 2 => fun x => (-1/12) + (1/2) * x^1 + (-1/2) * x^2
  | 3 => fun x => (1/12) * x^1 + (-1/4) * x^2 + (1/6) * x^3
  | 4 => fun x => (1/720) + (-1/24) * x^2 + (1/12) * x^3 + (-1/24) * x^4
  | 5 => fun x => (-1/720) * x^1 + (1/72) * x^3 + (-1/48) * x^4 + (1/120) * x^5
  | 6 => fun x => (-1/30240) + (1/1440) * x^2 + (-1/288) * x^4 + (1/240) * x^5 + (-1/720) * x^6
  | 7 => fun x => (1/30240) * x^1 + (-1/4320) * x^3 + (1/1440) * x^5 + (-1/1440) * x^6 + (1/5040) * x^7
  | 8 => fun x => (1/1209600) + (-1/60480) * x^2 + (1/17280) * x^4 + (-1/8640) * x^6 + (1/10080) * x^7 + (-1/40320) * x^8
  | 9 => fun x => (-1/1209600) * x^1 + (1/181440) * x^3 + (-1/86400) * x^5 + (1/60480) * x^7 + (-1/80640) * x^8 + (1/362880) * x^9
  | 10 => fun x => (-1/47900160) + (1/2419200) * x^2 + (-1/725760) * x^4 + (1/518400) * x^6 + (-1/483840) * x^8 + (1/725760) * x^9 + (-1/3628800) * x^10
  | 11 => fun x => (1/47900160) * x^1 + (-1/7257600) * x^3 + (1/3628800) * x^5 + (-1/3628800) * x^7 + (1/4354560) * x^9 + (-1/7257600) * x^10 + (1/39916800) * x^11
  | 12 => fun x => (691/1307674368000) + (-1/95800320) * x^2 + (1/29030400) * x^4 + (-1/21772800) * x^6 + (1/29030400) * x^8 + (-1/43545600) * x^10 + (1/79833600) * x^11 + (-1/479001600) * x^12
  | 13 => fun x => (-691/1307674368000) * x^1 + (1/287400960) * x^3 + (-1/145152000) * x^5 + (1/152409600) * x^7 + (-1/261273600) * x^9 + (1/479001600) * x^11 + (-1/958003200) * x^12 + (1/6227020800) * x^13
  | 14 => fun x => (-1/74724249600) + (691/2615348736000) * x^2 + (-1/1149603840) * x^4 + (1/870912000) * x^6 + (-1/1219276800) * x^8 + (1/2612736000) * x^10 + (-1/5748019200) * x^12 + (1/12454041600) * x^13 + (-1/87178291200) * x^14
  | _ => fun _ => 0

theorem Qstep (i : ℕ) (hi : i < 14) (x : ℝ) :
    HasDerivAt (Q (i+1)) (-Q i x) x := by
  have d := hasDerivAt_id' x
  interval_cases i
  · convert ((hasDerivAt_const x (-1/2 : ℝ)).add ((d.pow 1).const_mul (1 : ℝ))) using 1; norm_num [Q]
  · convert (((hasDerivAt_const x (-1/12 : ℝ)).add ((d.pow 1).const_mul (1/2 : ℝ))).add ((d.pow 2).const_mul (-1/2 : ℝ))) using 1; norm_num [Q]; ring
  · convert ((((d.pow 1).const_mul (1/12 : ℝ)).add ((d.pow 2).const_mul (-1/4 : ℝ))).add ((d.pow 3).const_mul (1/6 : ℝ))) using 1; norm_num [Q]; ring
  · convert ((((hasDerivAt_const x (1/720 : ℝ)).add ((d.pow 2).const_mul (-1/24 : ℝ))).add ((d.pow 3).const_mul (1/12 : ℝ))).add ((d.pow 4).const_mul (-1/24 : ℝ))) using 1; norm_num [Q]; ring
  · convert (((((d.pow 1).const_mul (-1/720 : ℝ)).add ((d.pow 3).const_mul (1/72 : ℝ))).add ((d.pow 4).const_mul (-1/48 : ℝ))).add ((d.pow 5).const_mul (1/120 : ℝ))) using 1; norm_num [Q]; ring
  · convert (((((hasDerivAt_const x (-1/30240 : ℝ)).add ((d.pow 2).const_mul (1/1440 : ℝ))).add ((d.pow 4).const_mul (-1/288 : ℝ))).add ((d.pow 5).const_mul (1/240 : ℝ))).add ((d.pow 6).const_mul (-1/720 : ℝ))) using 1; norm_num [Q]; ring
  · convert ((((((d.pow 1).const_mul (1/30240 : ℝ)).add ((d.pow 3).const_mul (-1/4320 : ℝ))).add ((d.pow 5).const_mul (1/1440 : ℝ))).add ((d.pow 6).const_mul (-1/1440 : ℝ))).add ((d.pow 7).const_mul (1/5040 : ℝ))) using 1; norm_num [Q]; ring
  · convert ((((((hasDerivAt_const x (1/1209600 : ℝ)).add ((d.pow 2).const_mul (-1/60480 : ℝ))).add ((d.pow 4).const_mul (1/17280 : ℝ))).add ((d.pow 6).const_mul (-1/8640 : ℝ))).add ((d.pow 7).const_mul (1/10080 : ℝ))).add ((d.pow 8).const_mul (-1/40320 : ℝ))) using 1; norm_num [Q]; ring
  · convert (((((((d.pow 1).const_mul (-1/1209600 : ℝ)).add ((d.pow 3).const_mul (1/181440 : ℝ))).add ((d.pow 5).const_mul (-1/86400 : ℝ))).add ((d.pow 7).const_mul (1/60480 : ℝ))).add ((d.pow 8).const_mul (-1/80640 : ℝ))).add ((d.pow 9).const_mul (1/362880 : ℝ))) using 1; norm_num [Q]; ring
  · convert (((((((hasDerivAt_const x (-1/47900160 : ℝ)).add ((d.pow 2).const_mul (1/2419200 : ℝ))).add ((d.pow 4).const_mul (-1/725760 : ℝ))).add ((d.pow 6).const_mul (1/518400 : ℝ))).add ((d.pow 8).const_mul (-1/483840 : ℝ))).add ((d.pow 9).const_mul (1/725760 : ℝ))).add ((d.pow 10).const_mul (-1/3628800 : ℝ))) using 1; norm_num [Q]; ring
  · convert ((((((((d.pow 1).const_mul (1/47900160 : ℝ)).add ((d.pow 3).const_mul (-1/7257600 : ℝ))).add ((d.pow 5).const_mul (1/3628800 : ℝ))).add ((d.pow 7).const_mul (-1/3628800 : ℝ))).add ((d.pow 9).const_mul (1/4354560 : ℝ))).add ((d.pow 10).const_mul (-1/7257600 : ℝ))).add ((d.pow 11).const_mul (1/39916800 : ℝ))) using 1; norm_num [Q]; ring
  · convert ((((((((hasDerivAt_const x (691/1307674368000 : ℝ)).add ((d.pow 2).const_mul (-1/95800320 : ℝ))).add ((d.pow 4).const_mul (1/29030400 : ℝ))).add ((d.pow 6).const_mul (-1/21772800 : ℝ))).add ((d.pow 8).const_mul (1/29030400 : ℝ))).add ((d.pow 10).const_mul (-1/43545600 : ℝ))).add ((d.pow 11).const_mul (1/79833600 : ℝ))).add ((d.pow 12).const_mul (-1/479001600 : ℝ))) using 1; norm_num [Q]; ring
  · convert (((((((((d.pow 1).const_mul (-691/1307674368000 : ℝ)).add ((d.pow 3).const_mul (1/287400960 : ℝ))).add ((d.pow 5).const_mul (-1/145152000 : ℝ))).add ((d.pow 7).const_mul (1/152409600 : ℝ))).add ((d.pow 9).const_mul (-1/261273600 : ℝ))).add ((d.pow 11).const_mul (1/479001600 : ℝ))).add ((d.pow 12).const_mul (-1/958003200 : ℝ))).add ((d.pow 13).const_mul (1/6227020800 : ℝ))) using 1; norm_num [Q]; ring
  · convert (((((((((hasDerivAt_const x (-1/74724249600 : ℝ)).add ((d.pow 2).const_mul (691/2615348736000 : ℝ))).add ((d.pow 4).const_mul (-1/1149603840 : ℝ))).add ((d.pow 6).const_mul (1/870912000 : ℝ))).add ((d.pow 8).const_mul (-1/1219276800 : ℝ))).add ((d.pow 10).const_mul (1/2612736000 : ℝ))).add ((d.pow 12).const_mul (-1/5748019200 : ℝ))).add ((d.pow 13).const_mul (1/12454041600 : ℝ))).add ((d.pow 14).const_mul (-1/87178291200 : ℝ))) using 1; norm_num [Q]; ring


theorem Qeq (i : ℕ) (h0 : 0 < i) (hi : i < 14) :
    Q (i+1) 0 = Q (i+1) 1 := by
  interval_cases i <;> norm_num [Q]

theorem Qcont : Continuous (Q 14) := by
  simp only [Q]
  fun_prop

def cap14 : ℝ := 1/74724249600

theorem cap14_le : cap14 ≤ 2*(1+1/13)/(628/100)^14 := by
  norm_num [cap14]

theorem Qbound {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) : |Q 14 x| ≤ cap14 := by
  have hn : 0 ≤ x*(1-x) := mul_nonneg h0 (sub_nonneg.mpr h1)
  have hm : x*(1-x) ≤ 1/4 := by nlinarith [sq_nonneg (x-1/2)]
  have h : Q 14 x = (-1/74724249600) + (691/2615348736000) * (x*(1-x))^2 + (691/1307674368000) * (x*(1-x))^3 + (59/130767436800) * (x*(1-x))^4 + (41/186810624000) * (x*(1-x))^5 + (1/14944849920) * (x*(1-x))^6 + (1/87178291200) * (x*(1-x))^7 := by
    simp only [Q]
    ring
  rw [h, abs_le]
  unfold cap14
  constructor
  · linarith only [pow_nonneg hn 2, pow_nonneg hn 3, pow_nonneg hn 4, pow_nonneg hn 5, pow_nonneg hn 6, pow_nonneg hn 7]
  · linarith only [pow_le_pow_left₀ hn hm 2, pow_le_pow_left₀ hn hm 3, pow_le_pow_left₀ hn hm 4, pow_le_pow_left₀ hn hm 5, pow_le_pow_left₀ hn hm 6, pow_le_pow_left₀ hn hm 7]

end ContactsV3.Link
