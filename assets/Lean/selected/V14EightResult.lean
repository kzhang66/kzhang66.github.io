import V14EightBoth
import V14EightStep
import V14E5InlinePrices
import V14E7AllPairs
open MeasureTheory ProbabilityTheory Set
noncomputable section
namespace Wits.Gaussian.V14.Geo.OuterTrial.FineGate
open Parameters Local Local.Low TableBound Trace Packet Central Saving.Near Reference
open PacketEstimate Opening.IntegerFront.ConeLaw.Next.Each.Eight
set_option maxHeartbeats 16000000
set_option maxRecDepth 45000
set_option Elab.async false
variable {p : Parameters}

theorem classical_interval :
    0.165771925745309 < classical.optimum ∧
    classical.optimum < 0.166922310095540647682618269 :=
  ⟨(E5.sharpened (p:=classical) (by norm_num [classical]) (by norm_num [classical])).1,
    cost_bracket.2⟩

theorem from_low_to_41 (hp : p.σ=5) (hk : p.k=0.2) (hc : FirstTrace p)
    (h₀ : ∀ i j t k : ℕ, j < 149 → (j,t,k,i) ∈ residual 149 → Opening.costCheck p i j t k)
    (h₁ : Force.Sharp.Rest p false) (h₂ : Force.Sharp.Rest p true) :
    Orientations p :=
  both_ways hp hk hc ((stage149 hp).2.2.2.mpr (fun i j t k hx =>
    h₀ i j t k (only_low hx) hx)) h₁ h₂
end Wits.Gaussian.V14.Geo.OuterTrial.FineGate
