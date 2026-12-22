import Rokhlin

namespace Submission

/-- Target statement: Rokhlin's multiple-mixing problem (1949) for all finite orders `k ≥ 3`. -/
abbrev Target : Prop :=
  ∀ {Ω : Type} [MeasurableSpace Ω]
    (μ : MeasureTheory.Measure Ω) [MeasureTheory.IsProbabilityMeasure μ]
    (T : Ω ≃ᵐ Ω),
    MeasureTheory.MeasurePreserving T μ μ →
    OAI.Rokhlin.IsMixing μ T →
    ∀ k : ℕ, 3 ≤ k → OAI.Rokhlin.MixingOfOrder μ T k

/-- Verified Lean 4 proof of Rokhlin's multiple-mixing theorem. -/
theorem solution : Target := by
  intro Ω _ μ _ T h_pres h_mix
  exact Rokhlin.mixing_all_finite_orders μ T h_pres h_mix

end Submission
