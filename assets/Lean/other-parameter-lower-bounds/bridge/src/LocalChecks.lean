/- AI-assisted. Reusable mathematical lemmas. These do not assert acceptance of any large trie. -/
import GaussianGrid
namespace Four

/-- r counts the steps still to be paid on a fixed path. The digit ell is the
length of a suffix matching this path. claim uses the current action. -/
def budget (charge : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | r+1 => charge r + budget charge r

theorem suffix_induction (N : ℕ) (fits : ℕ → ℕ → Prop)
    (claim : ℕ → ℕ → ℕ) (charge : ℕ → ℕ)
    (terminal : ∀ l, fits 0 l → claim 0 l = 0)
    (step : ∀ r < N, ∀ l, fits (r+1) l →
      (∃ u < l, fits (r+1) u ∧ claim (r+1) l ≤ claim (r+1) u) ∨
      (∃ u, fits r u ∧ claim (r+1) l ≤ charge r + claim r u)) :
    ∀ r ≤ N, ∀ l, fits r l → claim r l ≤ budget charge r := by
  intro r
  induction r with
  | zero =>
    intro _ l hl
    rw [terminal _ hl, budget]
  | succ r ih =>
    intro hr l
    induction l using Nat.strong_induction_on with
    | h l shorter =>
      intro hl
      rcases step r hr l hl with ⟨u,hu,hm,hb⟩ | ⟨u,hm,hb⟩
      · exact hb.trans (shorter u hu hm)
      · rw [budget]
        exact hb.trans (Nat.add_le_add_left (ih (by omega) u hm) _)

theorem scatter_floors (b g m : ℕ) :
    (m * (m * g / (g+b)) / b) * (b * (g+b)) ≤ g*m^2 := by
  calc
    _ = (m * (m * g / (g+b)) / b * b) * (g+b) := by ring
    _ ≤ m * (m * g / (g+b)) * (g+b) :=
      Nat.mul_le_mul_right _ (Nat.div_mul_le_self _ _)
    _ = m * ((m * g / (g+b)) * (g+b)) := by ring
    _ ≤ m * (m*g) := Nat.mul_le_mul_left _ (Nat.div_mul_le_self _ _)
    _ = _ := by ring

theorem scatter_scale (s H : ℕ) :
    (s*1000*H*H / 2^56) * 2^56 ≤ s*1000*H^2 := by
  exact (Nat.div_mul_le_self _ _).trans (le_of_eq (by ring))

set_option maxHeartbeats 800000
theorem variance_update (b g u v z : ℝ) (h : 0 < b+g) :
    b*(u-z)^2 + g*(v-z)^2 =
    (b+g)*((b*u+g*v)/(b+g)-z)^2 + b*g/(b+g)*(u-v)^2 := by
  field_simp
  ring

theorem suffix_scatter (b g m s d : ℝ) (hb : 0 < b) (hg : 0 ≤ g)
    (hm : 0 ≤ m) (hs : 0 ≤ s) (hd : m ≤ b*d) :
    g*m^2/(b*(b+g)) ≤ g*(m+s*d)^2/((b+s)*(b+s+g)) := by
  have hbs : 0 < b+s := by positivity
  have hbg : 0 < b+g := by positivity
  have h1 : b/(b+g) ≤ (b+s)/(b+s+g) := by
    rw [div_le_div_iff₀ hbg (by positivity)]
    nlinarith only [mul_nonneg hs hg]
  have h2 : m/b ≤ (m+s*d)/(b+s) := by
    rw [div_le_div_iff₀ hb hbs]
    nlinarith only [mul_le_mul_of_nonneg_left hd hs]
  have e (x y : ℝ) (hx : 0 < x) (hxg : 0 < x+g) :
      g*y^2/(x*(x+g)) = g*(x/(x+g))*(y/x)^2 := by field_simp; ring
  rw [e b m hb hbg, e (b+s) (m+s*d) hbs (by positivity)]
  exact mul_le_mul (mul_le_mul_of_nonneg_left h1 hg)
    (pow_le_pow_left₀ (by positivity) h2 2) (by positivity) (by positivity)

theorem price_interpolation (v dp dq : ℝ) (hp : 0 ≤ dp) (hq : 0 ≤ dq) :
    v*(1-v)*dp*dq ≤ dp*dq/4 := by
  nlinarith only [mul_nonneg (sq_nonneg (v-1/2)) (mul_nonneg hp hq)]

theorem binary_harmonic (x y t : ℝ) (h : 0 < x+y) :
    x*y/(x+y) ≤ x*(1-t)^2+y*t^2 := by
  rw [div_le_iff₀ h]
  nlinarith only [sq_nonneg ((x+y)*t-x)]

theorem tail_pair_minimum (K v : ℝ) (h : 0 < K) :
    (3/5)*K/(K+3/10) ≤ K*(v-2)^2/2 + 3/20*v^2 := by
  rw [div_le_iff₀ (by positivity)]
  nlinarith only [sq_nonneg ((K+3/10)*v-2*K)]
end Four
