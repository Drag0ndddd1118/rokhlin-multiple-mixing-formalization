import OAI.Dynamics.MultipleMixing.Main

namespace Rokhlin

/-- Solution to Rokhlin's multiple-mixing problem (1949):
every strong mixing invertible measure-preserving transformation of a probability space
is mixing of all finite orders `k ≥ 3`. -/
theorem mixing_all_finite_orders {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.Measure Ω) [MeasureTheory.IsProbabilityMeasure μ]
    (T : Ω ≃ᵐ Ω) (h_pres : MeasureTheory.MeasurePreserving T μ μ)
    (h_mix : OAI.Rokhlin.IsMixing μ T) :
    ∀ k : ℕ, 3 ≤ k → OAI.Rokhlin.MixingOfOrder μ T k :=
  OAI.Rokhlin.mixing_all_finite_orders μ T h_pres h_mix

end Rokhlin
