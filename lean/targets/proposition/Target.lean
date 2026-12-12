import Mathlib

def wishpool_target_prop : Prop := (
∀ (K : Type*) [Field K] [NumberField K],
  ∀ Z : ℂ → ℂ,
    (DifferentiableOn ℂ Z ({1}ᶜ : Set ℂ) ∧
      ∀ s : ℂ, 1 < s.re → Z s = NumberField.dedekindZeta K s) →
    ∀ s : ℂ, 0 < s.re → s.re < 1 → Z s = 0 → s.re = (1 : ℝ) / 2
)
